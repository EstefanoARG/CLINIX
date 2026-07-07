from __future__ import annotations

import os
from datetime import datetime
from pathlib import Path
from typing import Any

from fpdf import FPDF

LOGO_FILE = Path(__file__).resolve().parent.parent.parent / "email_assets" / "logo.png"

CLINIX_BLUE = (15, 76, 129)
LIGHT_GRAY = (248, 250, 252)
BORDER_GRAY = (226, 232, 240)
TEXT_DARK = (15, 23, 42)
TEXT_MUTED = (100, 116, 139)
ACCENT = (37, 99, 235)
WHITE = (255, 255, 255)

_FONT_REGISTERED = False


def _ensure_font(pdf: FPDF):
    global _FONT_REGISTERED
    if not _FONT_REGISTERED:
        font_path = "C:/Windows/Fonts/Arial.ttf"
        if Path(font_path).is_file():
            pdf.add_font("Arial", "", font_path, uni=True)
            pdf.add_font("Arial", "B", font_path.replace("Arial.ttf", "Arialbd.ttf"), uni=True)
            pdf.add_font("Arial", "I", font_path.replace("Arial.ttf", "Ariali.ttf"), uni=True)
        _FONT_REGISTERED = True


def _set_font(pdf: FPDF, style: str = "", size: int = 10):
    _ensure_font(pdf)
    if _FONT_REGISTERED:
        pdf.set_font("Arial", style, size)
    else:
        pdf.set_font("Helvetica", style, size)


class HistorialPDF(FPDF):
    def header(self):
        if LOGO_FILE.is_file():
            self.image(str(LOGO_FILE), x=10, y=8, w=10)
            self.set_xy(22, 10)
        else:
            self.set_xy(10, 10)
        _set_font(self, "B", 16)
        self.set_text_color(*CLINIX_BLUE)
        self.cell(0, 10, "CLINIX", new_x="LMARGIN", new_y="NEXT")
        self.ln(2)

    def footer(self):
        self.set_y(-15)
        _set_font(self, "I", 8)
        self.set_text_color(*TEXT_MUTED)
        self.cell(0, 10, f"Generado por CLINIX - {datetime.now().strftime('%d/%m/%Y %H:%M')}", align="C")


def _estimar_lineas(texto: str, ancho_mm: int, font_size: int) -> int:
    """Estima cuántas líneas ocupará un texto en multi_cell."""
    if not texto:
        return 0
    # Aproximación: caracteres por línea según tamaño de fuente
    chars_por_linea = max(1, int(ancho_mm / (font_size * 0.22)))
    lineas = 0
    for parrafo in texto.split("\n"):
        if not parrafo.strip():
            lineas += 1
            continue
        lineas += max(1, (len(parrafo) + chars_por_linea - 1) // chars_por_linea)
    return lineas


def _draw_card(
    pdf: FPDF,
    x: float,
    y: float,
    width: float,
    height: float,
    fill_color: tuple[int, int, int] = LIGHT_GRAY,
    border_color: tuple[int, int, int] = BORDER_GRAY,
):
    """Dibuja un rectángulo con bordes redondeados manualmente."""
    pdf.set_draw_color(*border_color)
    pdf.set_fill_color(*fill_color)
    pdf.set_line_width(0.3)
    pdf.rect(x, y, width, height, style="DF")


def generar_pdf_historial(
    paciente: dict[str, Any],
    historias: list[dict[str, Any]],
) -> bytes:
    pdf = HistorialPDF(orientation="P", unit="mm", format="A4")
    pdf.set_auto_page_break(auto=True, margin=25)
    pdf.add_page()

    MARGIN = 10
    CARD_WIDTH = 190
    CONTENT_WIDTH = 180
    x0 = pdf.get_x()

    # ============================================================
    # ENCABEZADO / TÍTULO
    # ============================================================
    _set_font(pdf, "B", 18)
    pdf.set_text_color(*CLINIX_BLUE)
    pdf.cell(0, 10, "HISTORIA CLINICA", new_x="LMARGIN", new_y="NEXT")
    pdf.ln(1)

    # Línea decorativa
    pdf.set_draw_color(*ACCENT)
    pdf.set_line_width(0.6)
    pdf.line(MARGIN, pdf.get_y(), MARGIN + CARD_WIDTH, pdf.get_y())
    pdf.ln(4)

    # ============================================================
    # TARJETA DE INFORMACIÓN DEL PACIENTE
    # ============================================================
    card_h = 22
    _draw_card(pdf, MARGIN, pdf.get_y(), CARD_WIDTH, card_h, fill_color=WHITE, border_color=ACCENT)

    pdf.set_xy(MARGIN + 6, pdf.get_y() + 3)
    _set_font(pdf, "B", 11)
    pdf.set_text_color(*TEXT_DARK)
    pdf.cell(0, 6, f"Paciente: {paciente.get('nombre', '')} {paciente.get('apellido', '')}")

    pdf.set_xy(MARGIN + 6, pdf.get_y() + 7)
    _set_font(pdf, "", 9)
    pdf.set_text_color(*TEXT_MUTED)
    pdf.cell(0, 6, f"DNI: {paciente.get('dni', '-')}     |     Emitido: {datetime.now().strftime('%d/%m/%Y')}")

    pdf.set_y(pdf.get_y() + card_h + 4)

    # ============================================================
    # HISTORIAS CLÍNICAS
    # ============================================================
    if not historias:
        _set_font(pdf, "", 11)
        pdf.set_text_color(*TEXT_MUTED)
        pdf.cell(0, 10, "No hay historias clinicas registradas.", new_x="LMARGIN", new_y="NEXT")
        return pdf.output()

    for i, h in enumerate(historias):
        # --- Calcular altura dinámica ---
        altura_titulo = 8
        altura_medico = 6 if h.get("medico") else 0
        separacion = 2

        altura_campos = 0
        fields = [
            ("anamnesis", "Anamnesis"),
            ("diagnostico", "Diagnostico"),
            ("tratamiento", "Tratamiento"),
            ("prescripcion", "Prescripcion"),
            ("observaciones", "Observaciones"),
        ]

        for field, label in fields:
            val = h.get(field)
            if val:
                label_lines = 1
                value_lines = _estimar_lineas(str(val), CONTENT_WIDTH, 9)
                altura_campos += (label_lines * 5) + (value_lines * 4.5) + 1  # label + value + gap

        padding = 6
        total_height = altura_titulo + altura_medico + separacion + altura_campos + padding + 3

        # Verificar espacio en página
        if pdf.get_y() + total_height > pdf.h - 30:
            pdf.add_page()

        y_start = pdf.get_y()

        # --- FONDO de la tarjeta ---
        _draw_card(pdf, MARGIN, y_start, CARD_WIDTH, total_height, fill_color=WHITE)

        # --- HEADER de la tarjeta (número + fecha) ---
        pdf.set_fill_color(*ACCENT)
        pdf.set_draw_color(*ACCENT)
        pdf.rect(MARGIN + 0.3, y_start + 0.3, CARD_WIDTH - 0.6, altura_titulo - 0.3, style="DF")

        pdf.set_xy(MARGIN + 6, y_start + 1.5)
        _set_font(pdf, "B", 9)
        pdf.set_text_color(*WHITE)
        fecha = h.get("fecha_registro", "")
        try:
            dt = datetime.fromisoformat(fecha) if fecha else datetime.now()
            fecha_fmt = dt.strftime("%d/%m/%Y %H:%M")
        except (ValueError, TypeError):
            fecha_fmt = str(fecha)
        pdf.cell(0, 5, f"#{i + 1}  -  {fecha_fmt}")

        y_actual = y_start + altura_titulo + 1

        # --- MEDICO (si existe) ---
        medico = h.get("medico") or {}
        if medico:
            pdf.set_xy(MARGIN + 8, y_actual)
            _set_font(pdf, "I", 8)
            pdf.set_text_color(*TEXT_MUTED)
            med_name = f"{medico.get('nombre', '')} {medico.get('apellido', '')}".strip()
            esp = medico.get("especialidad", "")
            pdf.cell(0, 4, f"Medico: {med_name}  |  {esp}" if esp else f"Medico: {med_name}")
            y_actual += altura_medico + 1

        y_actual += 1

        # --- CAMPOS de la historia ---
        for field, label in fields:
            val = h.get(field)
            if val:
                # Label
                pdf.set_xy(MARGIN + 8, y_actual)
                _set_font(pdf, "B", 8)
                pdf.set_text_color(*CLINIX_BLUE)
                pdf.cell(0, 5, f"{label}:")

                y_actual += 5

                # Value
                pdf.set_xy(MARGIN + 10, y_actual)
                _set_font(pdf, "", 9)
                pdf.set_text_color(*TEXT_DARK)
                pdf.multi_cell(CONTENT_WIDTH - 4, 4.5, str(val))
                y_actual = pdf.get_y() + 1

                # Pequeña línea separadora entre campos
                if field != fields[-1][0]:
                    pdf.set_draw_color(*BORDER_GRAY)
                    pdf.set_line_width(0.2)
                    pdf.line(MARGIN + 8, y_actual - 0.5, MARGIN + CARD_WIDTH - 8, y_actual - 0.5)

        pdf.set_y(y_start + total_height + 3)

    return pdf.output()


def _check_page_break(pdf: FPDF, needed_mm: int = 20):
    if pdf.get_y() > pdf.h - needed_mm:
        pdf.add_page()