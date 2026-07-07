import smtplib
import logging
from pathlib import Path
from email.mime.text import MIMEText
from email.mime.image import MIMEImage
from email.mime.multipart import MIMEMultipart
from email.mime.base import MIMEBase
from email import encoders

from app.core.config import settings
from app.core.email_template import (
    email_template,
    credentials_email,
    confirmation_email,
    admission_email,
    reserva_received_email,
    reserva_rejected_email,
    reminder_email,
    password_reset_email,
)

logger = logging.getLogger(__name__)

LOGO_FILE = Path(__file__).resolve().parent.parent.parent / "email_assets" / "logo.png"


def send_email(
    to: str,
    subject: str,
    body: str,
    html: bool = True,
) -> bool:
    if not settings.SMTP_HOST or not settings.SMTP_PORT:
        logger.warning("SMTP not configured, email not sent")
        return False

    try:
        has_logo = LOGO_FILE.is_file()

        if has_logo:
            body = body.replace("{LOGO}", """<table align="center" cellspacing="0" cellpadding="0" border="0">
  <tr>
    <td style="vertical-align:middle"><img src="cid:logo" alt="" style="height:36px;width:auto;display:block"></td>
    <td style="vertical-align:middle;padding-left:10px"><span style="font-size:24px;font-weight:800;color:#0F4C81;font-family:Arial,Helvetica,sans-serif">CLINIX</span></td>
  </tr>
</table>""")
            msg = MIMEMultipart("related")
            part = MIMEText(body, "html" if html else "plain")
            logo_img = MIMEImage(LOGO_FILE.read_bytes())
            logo_img.add_header("Content-ID", "<logo>")
            logo_img.add_header("Content-Disposition", "inline", filename="logo.png")
            msg.attach(part)
            msg.attach(logo_img)
        else:
            body = body.replace("{LOGO}", """<span style="font-size:24px;font-weight:800;color:#0F4C81;font-family:Arial,Helvetica,sans-serif">CLINIX</span>""")
            msg = MIMEMultipart("alternative")
            part = MIMEText(body, "html" if html else "plain")
            msg.attach(part)

        msg["From"] = settings.SMTP_FROM
        msg["To"] = to
        msg["Subject"] = subject

        with smtplib.SMTP(settings.SMTP_HOST, settings.SMTP_PORT) as server:
            if settings.SMTP_TLS:
                server.starttls()
            if settings.SMTP_USER:
                server.login(settings.SMTP_USER, settings.SMTP_PASSWORD)
            server.send_message(msg)

        logger.info(f"Email sent to {to}: {subject}")
        return True
    except Exception as e:
        logger.error(f"Failed to send email to {to}: {e}")
        return False


def send_appointment_confirmation(to: str, paciente_nombre: str, medico_nombre: str, fecha: str, especialidad: str) -> bool:
    subject = "CLINIX - Confirmacion de Cita Medica"
    body = confirmation_email(paciente_nombre, medico_nombre, fecha, especialidad)
    return send_email(to, subject, body)


def send_admission_notification(to: str, paciente_nombre: str, medico_nombre: str, habitacion: str, fecha: str) -> bool:
    subject = "CLINIX - Notificacion de Admision Hospitalaria"
    body = admission_email(paciente_nombre, medico_nombre, habitacion, fecha)
    return send_email(to, subject, body)


def send_reserva_received(to: str, paciente_nombre: str, especialidad: str, fecha: str) -> bool:
    subject = "CLINIX - Solicitud de Cita Recibida"
    body = reserva_received_email(paciente_nombre, especialidad, fecha)
    return send_email(to, subject, body)


def send_reserva_rejected(to: str, paciente_nombre: str, motivo: str, especialidad: str) -> bool:
    subject = "CLINIX - Solicitud de Cita Rechazada"
    body = reserva_rejected_email(paciente_nombre, motivo, especialidad)
    return send_email(to, subject, body)


def send_cita_reminder(to: str, paciente_nombre: str, medico_nombre: str, fecha: str, especialidad: str, ubicacion: str = "") -> bool:
    subject = "CLINIX - Recordatorio de Cita Medica"
    body = reminder_email(paciente_nombre, medico_nombre, fecha, especialidad, ubicacion)
    return send_email(to, subject, body)


def send_password_reset(to: str, token: str, paciente: bool = False) -> bool:
    prefix = "paciente" if paciente else "admin"
    reset_link = f"{settings.FRONTEND_URL}/reset-password?token={token}&type={prefix}"
    subject = "CLINIX - Recuperacion de Contrasena"
    body = password_reset_email(reset_link, prefix)
    return send_email(to, subject, body)


def send_clinic_onboarding_credentials(
    to: str,
    clinic_name: str,
    admin_email: str,
    admin_password: str,
    demo_email: str,
    demo_password: str,
) -> bool:
    subject = "CLINIX - Credenciales de tu clinica"
    body = credentials_email(
        clinic_name,
        admin_email,
        admin_password,
        demo_email,
        demo_password,
        settings.ADMIN_FRONTEND_URL,
        settings.FRONTEND_URL,
    )
    return send_email(to, subject, body)


def send_email_with_attachment(
    to: str,
    subject: str,
    body: str,
    attachment_bytes: bytes,
    attachment_filename: str,
    attachment_mime: str = "application/pdf",
) -> bool:
    if not settings.SMTP_HOST or not settings.SMTP_PORT:
        logger.warning("SMTP not configured, email not sent")
        return False

    try:
        has_logo = LOGO_FILE.is_file()

        if has_logo:
            body = body.replace("{LOGO}", """<table align="center" cellspacing="0" cellpadding="0" border="0">
  <tr>
    <td style="vertical-align:middle"><img src="cid:logo" alt="" style="height:36px;width:auto;display:block"></td>
    <td style="vertical-align:middle;padding-left:10px"><span style="font-size:24px;font-weight:800;color:#0F4C81;font-family:Arial,Helvetica,sans-serif">CLINIX</span></td>
  </tr>
</table>""")
            msg = MIMEMultipart("related")
            part = MIMEText(body, "html")
            logo_img = MIMEImage(LOGO_FILE.read_bytes())
            logo_img.add_header("Content-ID", "<logo>")
            logo_img.add_header("Content-Disposition", "inline", filename="logo.png")
            msg.attach(part)
            msg.attach(logo_img)
        else:
            body = body.replace("{LOGO}", """<span style="font-size:24px;font-weight:800;color:#0F4C81;font-family:Arial,Helvetica,sans-serif">CLINIX</span>""")
            msg = MIMEMultipart("mixed")
            part = MIMEText(body, "html")
            msg.attach(part)

        att = MIMEBase("application", "pdf")
        att.set_payload(attachment_bytes)
        encoders.encode_base64(att)
        att.add_header("Content-Disposition", "attachment", filename=attachment_filename)
        msg.attach(att)

        msg["From"] = settings.SMTP_FROM
        msg["To"] = to
        msg["Subject"] = subject

        with smtplib.SMTP(settings.SMTP_HOST, settings.SMTP_PORT) as server:
            if settings.SMTP_TLS:
                server.starttls()
            if settings.SMTP_USER:
                server.login(settings.SMTP_USER, settings.SMTP_PASSWORD)
            server.send_message(msg)

        logger.info(f"Email with attachment sent to {to}: {subject}")
        return True
    except Exception as e:
        logger.error(f"Failed to send email with attachment to {to}: {e}")
        return False


def send_historial_email(
    to: str,
    paciente_nombre: str,
    pdf_bytes: bytes,
) -> bool:
    subject = "CLINIX - Historial Clinico"
    body = f"""
    <div style="text-align:center;margin-bottom:16px">
      <h1 style="margin:0;font-size:20px;color:#0F172A;font-weight:700">Historial Clinico</h1>
    </div>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Hola <strong>{paciente_nombre}</strong>,</p>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Adjuntamos tu historial cl&iacute;nico completo para tu referencia.</p>
    <p style="font-size:14px;color:#64748B;margin:0">Si tienes alguna duda, contacta a tu m&eacute;dico de cabecera.</p>
    <p style="font-size:14px;color:#64748B;margin:16px 0 0">Saludos,<br><strong>Equipo CLINIX</strong></p>
    """
    html = email_template(body)
    return send_email_with_attachment(to, subject, html, pdf_bytes, "historial_clinico.pdf")
