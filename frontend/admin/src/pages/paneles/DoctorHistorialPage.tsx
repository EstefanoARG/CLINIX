import { useEffect, useState } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import {
  Box, Button, Grid, Paper, Typography, alpha, Snackbar, Alert,
} from '@mui/material';
import { ArrowLeft, ClipboardList, Calendar, Stethoscope, Pill, FileText, Activity, Send } from 'lucide-react';
import { motion } from 'framer-motion';
import api from '../../services/api';
import type { HistoriaClinica } from '../../types';

interface DoctorPatient {
  paciente_id: number;
  nombre: string;
  apellido: string;
  dni: string;
}

export default function DoctorHistorialPage() {
  const { pacienteId } = useParams();
  const navigate = useNavigate();
  const [paciente, setPaciente] = useState<DoctorPatient | null>(null);
  const [historias, setHistorias] = useState<HistoriaClinica[]>([]);
  const [snackbar, setSnackbar] = useState<{ message: string; severity: 'success' | 'error' } | null>(null);
  const [sending, setSending] = useState(false);

  useEffect(() => {
    if (!pacienteId) return;
    api.get<any>(`/pacientes/${pacienteId}`).then(({ data }) =>
      setPaciente({ paciente_id: data.paciente_id, nombre: data.nombre, apellido: data.apellido, dni: data.dni })
    );
    api.get<HistoriaClinica[]>(`/pacientes/${pacienteId}/historias`).then(({ data }) => setHistorias(data));
  }, [pacienteId]);

  const enviarHistorial = async () => {
    setSending(true);
    try {
      const { data } = await api.post(`/pacientes/${pacienteId}/enviar-historial`);
      setSnackbar({ message: `Historial enviado a ${data.email}`, severity: 'success' });
    } catch (err: any) {
      setSnackbar({ message: err?.response?.data?.detail || 'Error al enviar historial', severity: 'error' });
    } finally {
      setSending(false);
    }
  };

  const card = (label: string, value: string | null | undefined, icon: React.ReactNode) => (
    <Grid size={{ xs: 12, sm: 6, md: 4 }}>
      <Box sx={{ display: 'flex', gap: 1.5, alignItems: 'flex-start' }}>
        <Box sx={{ mt: 0.3, color: '#2563EB', flexShrink: 0 }}>{icon}</Box>
        <Box>
          <Typography variant="caption" sx={{ color: '#94A3B8', fontWeight: 500, textTransform: 'uppercase', letterSpacing: 0.5 }}>
            {label}
          </Typography>
          <Typography variant="body2" sx={{ color: '#1E293B', fontWeight: 600, whiteSpace: 'pre-wrap', wordBreak: 'break-word' }}>
            {value ?? '-'}
          </Typography>
        </Box>
      </Box>
    </Grid>
  );

  return (
    <Box sx={{ bgcolor: '#F8FAFC', minHeight: '100vh', p: { xs: 2, md: 4 } }}>
      <Box sx={{ display: 'flex', alignItems: 'center', gap: 2, mb: 3 }}>
        <Button
          startIcon={<ArrowLeft size={20} />}
          onClick={() => navigate('/panel/doctor/pacientes')}
          sx={{ color: '#2563EB', textTransform: 'none', fontWeight: 500, '&:hover': { bgcolor: alpha('#2563EB', 0.08) } }}
        >
          Volver
        </Button>
        <Box sx={{ display: 'flex', alignItems: 'center', gap: 1.5, flex: 1 }}>
          <ClipboardList size={28} color="#2563EB" />
          <Typography variant="h5" sx={{ fontWeight: 700, color: '#0F4C81' }}>
            Historial — {paciente?.nombre} {paciente?.apellido}
          </Typography>
        </Box>
        <Button
          variant="contained"
          startIcon={<Send size={18} />}
          onClick={enviarHistorial}
          disabled={sending}
          sx={{
            bgcolor: '#0F4C81', textTransform: 'none', fontWeight: 600, borderRadius: '10px',
            '&:hover': { bgcolor: '#0C3D6E' }, '&.Mui-disabled': { bgcolor: alpha('#0F4C81', 0.5) },
          }}
        >
          {sending ? 'Enviando...' : 'Enviar historial'}
        </Button>
      </Box>

      {paciente && (
        <Paper sx={{ display: 'inline-flex', alignItems: 'center', gap: 1, px: 2, py: 1, mb: 3, borderRadius: 2, bgcolor: '#FFFFFF', boxShadow: '0 1px 3px rgba(0,0,0,0.08)', border: '1px solid #E5E7EB' }}>
          <Typography variant="body2" sx={{ color: '#6B7280', fontWeight: 500 }}>DNI:</Typography>
          <Typography variant="body2" sx={{ color: '#111827', fontWeight: 600 }}>{paciente.dni}</Typography>
        </Paper>
      )}

      {historias.length === 0 ? (
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ duration: 0.5 }}
        >
          <Box sx={{ py: 8, textAlign: 'center', color: 'text.secondary' }}>
            <ClipboardList size={64} strokeWidth={1} color="#D1D5DB" style={{ marginBottom: 16 }} />
            <Typography variant="h6" sx={{ fontWeight: 500, color: '#6B7280' }}>Sin historias clínicas</Typography>
            <Typography variant="body2" color="#9CA3AF">Este paciente aún no tiene historias registradas. Las historias se crean desde la Agenda Médica al atender una cita.</Typography>
          </Box>
        </motion.div>
      ) : (
        <Box sx={{ display: 'flex', flexDirection: 'column', gap: 2 }}>
          {historias.map((h, index) => (
            <motion.div
              key={h.historial_id}
              initial={{ opacity: 0, y: 10 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ duration: 0.3, delay: index * 0.05 }}
            >
              <Paper sx={{ p: 3, borderRadius: 2, bgcolor: '#FFFFFF', boxShadow: '0 1px 3px rgba(0,0,0,0.08)', border: '1px solid #E5E7EB' }}>
                <Box sx={{ display: 'flex', alignItems: 'center', gap: 1, mb: 2, pb: 1.5, borderBottom: '1px solid #E5E7EB' }}>
                  <Calendar size={16} color="#2563EB" />
                  <Typography variant="body2" sx={{ color: '#64748B', fontWeight: 500 }}>
                    {new Date(h.fecha_registro).toLocaleString()}
                  </Typography>
                  <Box sx={{ ml: 'auto', px: 1.5, py: 0.3, borderRadius: 1, bgcolor: '#DBEAFE' }}>
                    <Typography variant="caption" sx={{ color: '#1E40AF', fontWeight: 600 }}>
                      #{index + 1}
                    </Typography>
                  </Box>
                </Box>
                <Grid container spacing={2.5}>
                  {card('Anamnesis', h.anamnesis, <FileText size={18} />)}
                  {card('Diagnóstico', h.diagnostico, <Stethoscope size={18} />)}
                  {card('Tratamiento', h.tratamiento, <Activity size={18} />)}
                  {card('Prescripción', h.prescripcion, <Pill size={18} />)}
                </Grid>
              </Paper>
            </motion.div>
          ))}
        </Box>
      )}
      <Snackbar
        open={!!snackbar}
        autoHideDuration={5000}
        onClose={() => setSnackbar(null)}
        anchorOrigin={{ vertical: 'bottom', horizontal: 'center' }}
      >
        {snackbar ? (
          <Alert severity={snackbar.severity} onClose={() => setSnackbar(null)} sx={{ borderRadius: '10px', fontWeight: 500 }}>
            {snackbar.message}
          </Alert>
        ) : undefined}
      </Snackbar>
    </Box>
  );
}
