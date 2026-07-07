def _style(kv: dict[str, str]) -> str:
    return ";".join(f"{k}:{v}" for k, v in kv.items())


def email_template(body_html: str) -> str:
    return f"""<!DOCTYPE html>
<html lang="es">
<head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1.0"></head>
<body style="margin:0;padding:0;background-color:#F4F7FC;font-family:'Segoe UI',Arial,Helvetica,sans-serif">
<table role="presentation" cellspacing="0" cellpadding="0" border="0" align="center" width="100%" style="max-width:600px;margin:0 auto;padding:20px 10px">
  <tr>
    <td style="background-color:#FFFFFF;border-radius:12px;padding:30px 25px;box-shadow:0 2px 12px rgba(0,0,0,0.06)">
      <div style="text-align:center;margin-bottom:20px">
        {{LOGO}}
      </div>
      {body_html}
    </td>
  </tr>
  <tr>
    <td style="text-align:center;padding:20px 10px 10px;font-size:12px;color:#94A3B8">
      <p style="margin:0 0 4px">CLINIX — Sistema Integral de Gesti&oacute;n Hospitalaria</p>
      <p style="margin:0">&copy; 2026 CLINIX. Todos los derechos reservados.</p>
    </td>
  </tr>
</table>
</body>
</html>"""


def credentials_email(
    clinic_name: str,
    admin_email: str,
    admin_password: str,
    demo_email: str,
    demo_password: str,
    admin_url: str,
    public_url: str,
) -> str:
    body = f"""
    <div style="text-align:center;margin-bottom:20px">
      <h1 style="margin:0;font-size:20px;color:#0F172A;font-weight:700">Tu cl&iacute;nica ya est&aacute; lista</h1>
      <p style="margin:6px 0 0;font-size:14px;color:#64748B">Hemos creado el entorno inicial para <strong>{clinic_name}</strong></p>
    </div>
    <table role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="margin:20px 0;{_style({"background":"#F8FAFC","border-radius":"10px","border":"1px solid #E2E8F0","padding":"16px 20px"})}">
      <tr>
        <td style="padding:0 0 12px;border-bottom:1px solid #E2E8F0">
          <span style="font-size:13px;color:#2563EB;font-weight:600;text-transform:uppercase">Administrador</span>
        </td>
      </tr>
      <tr>
        <td style="padding:10px 0 0;font-size:14px;color:#334155">
          <strong style="color:#0F172A">Email:</strong> {admin_email}<br>
          <strong style="color:#0F172A">Contrase&ntilde;a temporal:</strong> <code style="background:#E2E8F0;padding:2px 6px;border-radius:4px;font-size:13px">{admin_password}</code>
        </td>
      </tr>
    </table>
    <table role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="margin:16px 0;{_style({"background":"#F8FAFC","border-radius":"10px","border":"1px solid #E2E8F0","padding":"16px 20px"})}">
      <tr>
        <td style="padding:0 0 12px;border-bottom:1px solid #E2E8F0">
          <span style="font-size:13px;color:#2563EB;font-weight:600;text-transform:uppercase">Usuario Demo (Recepcionista)</span>
        </td>
      </tr>
      <tr>
        <td style="padding:10px 0 0;font-size:14px;color:#334155">
          <strong style="color:#0F172A">Email:</strong> {demo_email}<br>
          <strong style="color:#0F172A">Contrase&ntilde;a temporal:</strong> <code style="background:#E2E8F0;padding:2px 6px;border-radius:4px;font-size:13px">{demo_password}</code>
        </td>
      </tr>
    </table>
    <table role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="margin:24px 0 8px">
      <tr>
        <td style="text-align:center;padding:0 0 8px">
          <a href="{admin_url}" style="display:inline-block;{_style({"background":"linear-gradient(135deg,#2563EB,#0F4C81)","color":"#FFFFFF","text-decoration":"none","padding":"12px 32px","border-radius":"10px","font-size":"15px","font-weight":"600"})}">Ir al panel administrativo</a>
        </td>
      </tr>
      <tr>
        <td style="text-align:center;padding:8px 0 0">
          <a href="{public_url}" style="font-size:13px;color:#2563EB;text-decoration:underline">Ir al portal p&uacute;blico</a>
        </td>
      </tr>
    </table>
    <p style="margin:20px 0 0;padding-top:16px;border-top:1px solid #E2E8F0;font-size:13px;color:#94A3B8;text-align:center">
      Por seguridad, cambia las contrase&ntilde;as despu&eacute;s del primer ingreso.
    </p>
    """
    return email_template(body)


def confirmation_email(paciente_nombre: str, medico_nombre: str, fecha: str, especialidad: str) -> str:
    body = f"""
    <div style="text-align:center;margin-bottom:16px">
      <h1 style="margin:0;font-size:20px;color:#0F172A;font-weight:700">Cita Confirmada</h1>
    </div>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Hola <strong>{paciente_nombre}</strong>,</p>
    <p style="font-size:15px;color:#334155;margin:0 0 20px">Tu cita m&eacute;dica ha sido confirmada:</p>
    <table role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="{_style({"background":"#F8FAFC","border-radius":"10px","border":"1px solid #E2E8F0","padding":"16px 20px","margin":"0 0 20px"})}">
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">M&eacute;dico:</strong> <span style="color:#334155">{medico_nombre}</span></td></tr>
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">Especialidad:</strong> <span style="color:#334155">{especialidad}</span></td></tr>
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">Fecha y hora:</strong> <span style="color:#334155">{fecha}</span></td></tr>
    </table>
    <p style="font-size:14px;color:#64748B;margin:0">Por favor, llega 15 minutos antes de tu cita.</p>
    <p style="font-size:14px;color:#64748B;margin:16px 0 0">Saludos,<br><strong>Equipo CLINIX</strong></p>
    """
    return email_template(body)


def admission_email(paciente_nombre: str, medico_nombre: str, habitacion: str, fecha: str) -> str:
    body = f"""
    <div style="text-align:center;margin-bottom:16px">
      <h1 style="margin:0;font-size:20px;color:#0F172A;font-weight:700">Admisi&oacute;n Registrada</h1>
    </div>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Se ha registrado la admisi&oacute;n de <strong>{paciente_nombre}</strong>:</p>
    <table role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="{_style({"background":"#F8FAFC","border-radius":"10px","border":"1px solid #E2E8F0","padding":"16px 20px","margin":"0 0 20px"})}">
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">M&eacute;dico:</strong> <span style="color:#334155">{medico_nombre}</span></td></tr>
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">Habitaci&oacute;n:</strong> <span style="color:#334155">{habitacion}</span></td></tr>
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">Fecha de ingreso:</strong> <span style="color:#334155">{fecha}</span></td></tr>
    </table>
    <p style="font-size:14px;color:#64748B;margin:0">Saludos,<br><strong>Equipo CLINIX</strong></p>
    """
    return email_template(body)


def reserva_received_email(paciente_nombre: str, especialidad: str, fecha: str) -> str:
    body = f"""
    <div style="text-align:center;margin-bottom:16px">
      <h1 style="margin:0;font-size:20px;color:#0F172A;font-weight:700">Solicitud Recibida</h1>
    </div>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Hola <strong>{paciente_nombre}</strong>,</p>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Hemos recibido tu solicitud de cita m&eacute;dica correctamente.</p>
    <table role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="{_style({"background":"#F8FAFC","border-radius":"10px","border":"1px solid #E2E8F0","padding":"16px 20px","margin":"0 0 20px"})}">
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">Especialidad:</strong> <span style="color:#334155">{especialidad}</span></td></tr>
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">Fecha y hora:</strong> <span style="color:#334155">{fecha}</span></td></tr>
    </table>
    <p style="font-size:14px;color:#64748B;margin:0">Un administrativo revisar&aacute; tu solicitud y te notificaremos cuando sea confirmada.</p>
    <p style="font-size:14px;color:#64748B;margin:16px 0 0">Gracias por confiar en CLINIX.</p>
    <p style="font-size:14px;color:#64748B;margin:16px 0 0">Saludos,<br><strong>Equipo CLINIX</strong></p>
    """
    return email_template(body)


def reserva_rejected_email(paciente_nombre: str, motivo: str, especialidad: str) -> str:
    body = f"""
    <div style="text-align:center;margin-bottom:16px">
      <h1 style="margin:0;font-size:20px;color:#0F172A;font-weight:700">Solicitud Rechazada</h1>
    </div>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Hola <strong>{paciente_nombre}</strong>,</p>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Lamentamos informarte que tu solicitud de cita para <strong>{especialidad}</strong> ha sido rechazada.</p>
    <table role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="{_style({"background":"#FEF2F2","border-radius":"10px","border":"1px solid #FECACA","padding":"16px 20px","margin":"0 0 20px"})}">
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#991B1B">Motivo:</strong> <span style="color:#7F1D1D">{motivo}</span></td></tr>
    </table>
    <p style="font-size:14px;color:#64748B;margin:0">Puedes intentar solicitar una nueva cita desde nuestro portal.</p>
    <p style="font-size:14px;color:#64748B;margin:16px 0 0">Saludos,<br><strong>Equipo CLINIX</strong></p>
    """
    return email_template(body)


def reminder_email(paciente_nombre: str, medico_nombre: str, fecha: str, especialidad: str, ubicacion: str = "") -> str:
    ubicacion_html = f"<tr><td style=\"padding:4px 0;font-size:14px\"><strong style=\"color:#0F172A\">Ubicaci&oacute;n:</strong> <span style=\"color:#334155\">{ubicacion}</span></td></tr>" if ubicacion else ""
    body = f"""
    <div style="text-align:center;margin-bottom:16px">
      <h1 style="margin:0;font-size:20px;color:#0F172A;font-weight:700">Recordatorio de Cita</h1>
    </div>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Hola <strong>{paciente_nombre}</strong>,</p>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Te recordamos que tienes una cita m&eacute;dica ma&ntilde;ana:</p>
    <table role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="{_style({"background":"#F8FAFC","border-radius":"10px","border":"1px solid #E2E8F0","padding":"16px 20px","margin":"0 0 20px"})}">
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">M&eacute;dico:</strong> <span style="color:#334155">{medico_nombre}</span></td></tr>
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">Especialidad:</strong> <span style="color:#334155">{especialidad}</span></td></tr>
      <tr><td style="padding:4px 0;font-size:14px"><strong style="color:#0F172A">Fecha y hora:</strong> <span style="color:#334155">{fecha}</span></td></tr>
      {ubicacion_html}
    </table>
    <p style="font-size:14px;color:#64748B;margin:0">Por favor, llega 15 minutos antes de tu cita.</p>
    <p style="font-size:14px;color:#EF4444;margin:8px 0 0;font-weight:600">Si no puedes asistir, cancela con anticipaci&oacute;n.</p>
    <p style="font-size:14px;color:#64748B;margin:16px 0 0">Saludos,<br><strong>Equipo CLINIX</strong></p>
    """
    return email_template(body)


def password_reset_email(reset_link: str, tipo: str = "admin") -> str:
    body = f"""
    <div style="text-align:center;margin-bottom:16px">
      <h1 style="margin:0;font-size:20px;color:#0F172A;font-weight:700">Recuperaci&oacute;n de Contrase&ntilde;a</h1>
    </div>
    <p style="font-size:15px;color:#334155;margin:0 0 16px">Has solicitado restablecer tu contrase&ntilde;a.</p>
    <p style="font-size:15px;color:#334155;margin:0 0 20px">Haz clic en el siguiente bot&oacute;n para crear una nueva contrase&ntilde;a:</p>
    <table role="presentation" cellspacing="0" cellpadding="0" border="0" width="100%" style="margin:0 0 20px">
      <tr><td style="text-align:center"><a href="{reset_link}" style="display:inline-block;{_style({"background":"linear-gradient(135deg,#2563EB,#0F4C81)","color":"#FFFFFF","text-decoration":"none","padding":"12px 32px","border-radius":"10px","font-size":"15px","font-weight":"600"})}">Restablecer contrase&ntilde;a</a></td></tr>
    </table>
    <p style="font-size:13px;color:#94A3B8;margin:0">Este enlace expirar&aacute; en 1 hora.</p>
    <p style="font-size:13px;color:#94A3B8;margin:16px 0 0">Si no solicitaste este cambio, ignora este mensaje.</p>
    <p style="font-size:14px;color:#64748B;margin:16px 0 0">Saludos,<br><strong>Equipo CLINIX</strong></p>
    """
    return email_template(body)
