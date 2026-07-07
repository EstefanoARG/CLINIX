import json
import re
import secrets
import string
from decimal import Decimal

from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session, joinedload

from app.core.email_sender import send_clinic_onboarding_credentials
from app.core.exceptions import ConflictError
from app.core.security import hash_password
from app.models import (
    Clinica,
    LandingComparisonRow,
    LandingFAQ,
    LandingLead,
    LandingMetric,
    LandingPlan,
    LandingTestimonial,
    Paciente,
    Role,
    Usuario,
)
from app.modules.landing.schemas import (
    LandingComparisonRowResponse,
    LandingContactCreate,
    LandingDataResponse,
    LandingFAQResponse,
    LandingMetricResponse,
    LandingPlanFeatureResponse,
    LandingPlanResponse,
    LandingTestimonialResponse,
)


def _number(value: Decimal | int | float | None) -> float:
    if value is None:
        return 0
    return float(value)


def _ensure_role(db: Session, name: str) -> Role:
    role = db.query(Role).filter(Role.NombreRole == name).first()
    if not role:
        role = Role(NombreRole=name)
        db.add(role)
        db.flush()
    return role


def _temporary_password(length: int = 12) -> str:
    alphabet = string.ascii_letters + string.digits
    return "".join(secrets.choice(alphabet) for _ in range(length))


def _card_brand(card_number: str) -> str:
    digits = re.sub(r"\D", "", card_number)
    if digits.startswith("4"):
        return "Visa"
    if digits[:2] in {"51", "52", "53", "54", "55"} or 2221 <= int(digits[:4] or 0) <= 2720:
        return "Mastercard"
    if digits.startswith(("34", "37")):
        return "American Express"
    return "Tarjeta"


def _safe_email_slug(value: str) -> str:
    slug = re.sub(r"[^a-z0-9]+", ".", value.lower()).strip(".")
    return slug or "clinica"


def _subscription_plan(selected_plan: str) -> str:
    normalized = selected_plan.strip().lower()
    if normalized in {"starter", "basic"}:
        return "Basic"
    if normalized in {"plus", "standard"}:
        return "Standard"
    return "Premium"


class LandingService:
    def __init__(self, db: Session):
        self.db = db

    def _metric_value(self, metric: LandingMetric) -> float:
        if metric.Fuente == "clinicas_count":
            return float(
                self.db.query(Clinica)
                .filter(Clinica.Activo == True)
                .count()
            )
        if metric.Fuente == "pacientes_count":
            return float(
                self.db.query(Paciente)
                .filter(Paciente.Activo == True)
                .count()
            )
        return _number(metric.Valor)

    def get_public_data(self) -> LandingDataResponse:
        plans = (
            self.db.query(LandingPlan)
            .options(joinedload(LandingPlan.features))
            .filter(LandingPlan.Activo == True)
            .order_by(LandingPlan.Orden, LandingPlan.PlanID)
            .all()
        )
        metrics = (
            self.db.query(LandingMetric)
            .filter(LandingMetric.Activo == True)
            .order_by(LandingMetric.Orden, LandingMetric.MetricID)
            .all()
        )
        testimonials = (
            self.db.query(LandingTestimonial)
            .filter(LandingTestimonial.Activo == True)
            .order_by(LandingTestimonial.Orden, LandingTestimonial.TestimonialID)
            .all()
        )
        faqs = (
            self.db.query(LandingFAQ)
            .filter(LandingFAQ.Activo == True)
            .order_by(LandingFAQ.Orden, LandingFAQ.FAQID)
            .all()
        )
        comparison_rows = (
            self.db.query(LandingComparisonRow)
            .filter(LandingComparisonRow.Activo == True)
            .order_by(LandingComparisonRow.Orden, LandingComparisonRow.RowID)
            .all()
        )

        def parse_json(value: str | None) -> list[str]:
            if not value:
                return []
            try:
                result = json.loads(value)
                return result if isinstance(result, list) else []
            except (json.JSONDecodeError, TypeError):
                return []

        return LandingDataResponse(
            plans=[
                LandingPlanResponse(
                    id=plan.Slug,
                    name=plan.Nombre,
                    description=plan.Descripcion,
                    price=_number(plan.Precio),
                    precio_con_web=_number(plan.PrecioConWeb),
                    period=plan.Periodo,
                    accent_color=plan.ColorAcento,
                    icon=plan.Icono,
                    benefits_intro=plan.IntroBeneficios,
                    popular=bool(plan.Popular),
                    popular_label=plan.EtiquetaPopular,
                    button_text=plan.TextoBoton,
                    button_href=plan.EnlaceBoton,
                    features=[
                        LandingPlanFeatureResponse(
                            text=feature.Texto,
                            tooltip=feature.Tooltip,
                        )
                        for feature in plan.features
                        if feature.Activo
                    ],
                )
                for plan in plans
            ],
            metrics=[
                LandingMetricResponse(
                    id=metric.Slug,
                    icon=metric.Icono,
                    value=self._metric_value(metric),
                    suffix=metric.Sufijo,
                    label=metric.Etiqueta,
                )
                for metric in metrics
            ],
            testimonials=[
                LandingTestimonialResponse(
                    name=item.Nombre,
                    specialty=item.Especialidad,
                    location=item.Ubicacion,
                    avatar=item.AvatarURL,
                    text=item.Texto,
                )
                for item in testimonials
            ],
            faqs=[
                LandingFAQResponse(
                    question=item.Pregunta,
                    answer=item.Respuesta,
                )
                for item in faqs
            ],
            comparison_rows=[
                LandingComparisonRowResponse(
                    category=item.Categoria,
                    feature=item.Caracteristica or "",
                    tooltip=item.Tooltip or "",
                    values=parse_json(item.ValoresJSON),
                )
                for item in comparison_rows
            ],
        )

    def create_contact(self, data: LandingContactCreate) -> dict:
        card_digits = re.sub(r"\D", "", data.card_number)
        if len(card_digits) < 12:
            raise ConflictError("Invalid card number")
        if self.db.query(Clinica).filter(Clinica.RUC == data.clinic_ruc.strip()).first():
            raise ConflictError("Clinic RUC already registered")
        # NOTE: Duplicate email validation removed for testing

        admin_role = _ensure_role(self.db, "Administrador")
        demo_role = _ensure_role(self.db, "Recepcionista")
        admin_password = _temporary_password()
        demo_password = _temporary_password()
        clinic_slug = _safe_email_slug(data.clinic_name)
        demo_email = f"demo.{clinic_slug}@clinix.demo"

        suffix = 1
        base_demo_email = demo_email
        while self.db.query(Usuario).filter(Usuario.Email == demo_email).first():
            suffix += 1
            demo_email = f"{base_demo_email.rsplit('@', 1)[0]}.{suffix}@clinix.demo"

        admin_email = data.email
        base_admin_email = admin_email
        while self.db.query(Usuario).filter(Usuario.Email == admin_email).first():
            suffix += 1
            local, domain = base_admin_email.rsplit("@", 1)
            admin_email = f"{local}+{suffix}@{domain}"

        clinic = Clinica(
            Nombre=data.clinic_name.strip(),
            RUC=data.clinic_ruc.strip(),
            Direccion=data.clinic_address.strip(),
            Telefono=data.phone.strip(),
            Email=data.email,
            PlanSuscripcion=_subscription_plan(data.selected_plan),
        )
        self.db.add(clinic)
        self.db.flush()

        admin = Usuario(
            ClinicalID=clinic.ClinicalID,
            RoleID=admin_role.RoleID,
            UbicacionID=None,
            Nombre=data.first_name.strip(),
            Apellido=data.last_name.strip(),
            DNI=f"ADM{clinic.ClinicalID:05d}",
            Email=admin_email,
            Telefono=data.phone.strip(),
            PasswordHash=hash_password(admin_password),
        )
        demo_user = Usuario(
            ClinicalID=clinic.ClinicalID,
            RoleID=demo_role.RoleID,
            UbicacionID=None,
            Nombre="Usuario",
            Apellido="Demo",
            DNI=f"DEM{clinic.ClinicalID:05d}",
            Email=demo_email,
            Telefono=data.phone.strip(),
            PasswordHash=hash_password(demo_password),
        )
        self.db.add_all([admin, demo_user])

        lead = LandingLead(
            Nombres=data.first_name.strip(),
            Apellidos=data.last_name.strip(),
            Email=data.email,
            Telefono=data.phone.strip(),
            HorarioContacto=data.contact_schedule.strip() if data.contact_schedule else None,
            AreaImplementacion=data.implementation_area,
            ClinicaID=clinic.ClinicalID,
            NombreClinica=clinic.Nombre,
            RUCClinica=clinic.RUC,
            DireccionClinica=clinic.Direccion,
            PlanSeleccionado=data.selected_plan,
            TarjetaTitular=data.cardholder_name.strip(),
            TarjetaMarca=_card_brand(card_digits),
            TarjetaUltimos4=card_digits[-4:],
            TarjetaExpiracion=data.card_expiry.strip(),
            AdminEmail=admin_email,
            DemoEmail=demo_email,
            AceptaMarketing=data.accepts_marketing,
            Estado="Clinica creada",
        )
        self.db.add(lead)
        try:
            self.db.commit()
            self.db.refresh(lead)
        except SQLAlchemyError:
            self.db.rollback()
            raise

        send_clinic_onboarding_credentials(
            data.email,
            clinic.Nombre,
            admin_email,
            admin_password,
            demo_email,
            demo_password,
        )

        return {
            "lead_id": lead.LeadID,
            "message": "Clinica creada correctamente. Las credenciales fueron enviadas al correo del solicitante.",
            "admin_email": admin.Email,
            "demo_email": demo_email,
        }
