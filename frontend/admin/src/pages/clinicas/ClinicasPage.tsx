import { useEffect, useState } from 'react';
import {
  Alert,
  Box,
  Button,
  Chip,
  CircularProgress,
  Dialog,
  DialogActions,
  DialogContent,
  DialogTitle,
  MenuItem,
  Paper,
  Snackbar,
  Table,
  TableBody,
  TableCell,
  TableContainer,
  TableHead,
  TableRow,
  TextField,
  Typography,
} from '@mui/material';
import { useNavigate } from 'react-router-dom';
import api from '../../services/api';

interface Clinica {
  clinical_id: number;
  nombre: string;
  ruc: string;
  direccion: string;
  telefono: string;
  email: string;
  plan_suscripcion: string;
  activo: boolean;
}

export default function ClinicasPage() {
  const navigate = useNavigate();
  const [clinicas, setClinicas] = useState<Clinica[]>([]);
  const [cargando, setCargando] = useState(true);
  const [error, setError] = useState('');
  const [editing, setEditing] = useState<Clinica | null>(null);
  const [saving, setSaving] = useState(false);
  const [success, setSuccess] = useState(false);
  const [selectedClinicId, setSelectedClinicId] = useState(() => sessionStorage.getItem('selected_clinic_id'));

  const selectedClinic = clinicas.find((item) => String(item.clinical_id) === selectedClinicId) ?? null;

  useEffect(() => {
    let activo = true;

    api
      .get<Clinica[]>('/clinicas')
      .then(({ data }) => {
        if (activo) setClinicas(data);
      })
      .catch(() => {
        if (activo) setError('No se pudo cargar el listado de clinicas.');
      })
      .finally(() => {
        if (activo) setCargando(false);
      });

    return () => {
      activo = false;
    };
  }, []);

  const saveClinica = async () => {
    if (!editing) return;
    setSaving(true);
    try {
      const { data } = await api.put<Clinica>(`/clinicas/${editing.clinical_id}`, {
        nombre: editing.nombre,
        ruc: editing.ruc,
        direccion: editing.direccion,
        telefono: editing.telefono,
        email: editing.email,
        plan_suscripcion: editing.plan_suscripcion,
        activo: editing.activo,
      });
      setClinicas((current) => current.map((item) => item.clinical_id === data.clinical_id ? data : item));
      setEditing(null);
      setSuccess(true);
    } catch {
      setError('No se pudo actualizar la clinica.');
    } finally {
      setSaving(false);
    }
  };

  const selectClinica = (clinica: Clinica) => {
    sessionStorage.setItem('selected_clinic_id', String(clinica.clinical_id));
    sessionStorage.setItem('selected_clinic_name', clinica.nombre);
    window.dispatchEvent(new Event('clinix:selected-clinic-change'));
    setSelectedClinicId(String(clinica.clinical_id));
  };

  const manageClinica = (clinica: Clinica) => {
    selectClinica(clinica);
    navigate('/dashboard');
  };

  const updateSubscription = async (clinica: Clinica, changes: Pick<Clinica, 'activo'> | Pick<Clinica, 'plan_suscripcion'>) => {
    setSaving(true);
    try {
      const { data } = await api.put<Clinica>(`/clinicas/${clinica.clinical_id}`, changes);
      setClinicas((current) => current.map((item) => item.clinical_id === data.clinical_id ? data : item));
      if (String(data.clinical_id) === selectedClinicId) {
        sessionStorage.setItem('selected_clinic_name', data.nombre);
      }
      setSuccess(true);
    } catch {
      setError('No se pudo actualizar la suscripcion.');
    } finally {
      setSaving(false);
    }
  };

  if (cargando) {
    return (
      <Box sx={{ minHeight: 420, display: 'grid', placeItems: 'center' }}>
        <CircularProgress />
      </Box>
    );
  }

  return (
    <Box>
      <Box sx={{ mb: 3 }}>
        <Typography variant="h4" sx={{ fontWeight: 800 }}>
          Clinicas
        </Typography>
        <Typography variant="body2" color="text.secondary">
          Selecciona una clinica para gestionar su informacion, operacion y suscripcion.
        </Typography>
      </Box>

      {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}
      {selectedClinic && (
        <Alert
          severity="info"
          sx={{ mb: 2 }}
          action={
            <Button color="inherit" size="small" onClick={() => navigate('/dashboard')}>
              Ir al panel
            </Button>
          }
        >
          Clinica activa: <strong>{selectedClinic.nombre}</strong>. Todas las pantallas del panel usaran esta clinica.
        </Alert>
      )}

      <TableContainer component={Paper}>
        <Table>
          <TableHead>
            <TableRow>
              <TableCell>Clinica</TableCell>
              <TableCell>RUC</TableCell>
              <TableCell>Plan</TableCell>
              <TableCell>Contacto</TableCell>
              <TableCell>Direccion</TableCell>
              <TableCell align="center">Estado</TableCell>
              <TableCell align="right">Acciones</TableCell>
            </TableRow>
          </TableHead>
          <TableBody>
            {clinicas.map((clinica) => (
              <TableRow key={clinica.clinical_id} hover>
                <TableCell sx={{ fontWeight: 700 }}>{clinica.nombre}</TableCell>
                <TableCell>{clinica.ruc}</TableCell>
                <TableCell>
                  <Chip label={clinica.plan_suscripcion} color="primary" variant="outlined" size="small" />
                </TableCell>
                <TableCell>
                  <Typography variant="body2">{clinica.email}</Typography>
                  <Typography variant="caption" color="text.secondary">
                    {clinica.telefono}
                  </Typography>
                </TableCell>
                <TableCell>{clinica.direccion}</TableCell>
                <TableCell align="center">
                  <Chip
                    label={clinica.activo ? 'Activa' : 'Inactiva'}
                    color={clinica.activo ? 'success' : 'default'}
                    size="small"
                  />
                </TableCell>
                <TableCell align="right">
                  <Button size="small" onClick={() => manageClinica(clinica)}>
                    Gestionar
                  </Button>
                  <Button variant="outlined" size="small" onClick={() => setEditing(clinica)} sx={{ ml: 1 }}>
                    Editar
                  </Button>
                  <Button
                    color={clinica.activo ? 'error' : 'success'}
                    size="small"
                    disabled={saving}
                    onClick={() => updateSubscription(clinica, { activo: !clinica.activo })}
                    sx={{ ml: 1 }}
                  >
                    {clinica.activo ? 'Cancelar' : 'Reactivar'}
                  </Button>
                </TableCell>
              </TableRow>
            ))}
            {!clinicas.length && (
              <TableRow>
                <TableCell colSpan={7} align="center" sx={{ py: 4, color: 'text.secondary' }}>
                  No hay clinicas registradas.
                </TableCell>
              </TableRow>
            )}
          </TableBody>
        </Table>
      </TableContainer>

      <Dialog open={Boolean(editing)} onClose={() => setEditing(null)} fullWidth maxWidth="sm">
        <DialogTitle>Editar clinica</DialogTitle>
        <DialogContent sx={{ display: 'grid', gap: 2, pt: 2 }}>
          <TextField
            label="Nombre"
            value={editing?.nombre ?? ''}
            onChange={(event) => editing && setEditing({ ...editing, nombre: event.target.value })}
            fullWidth
          />
          <TextField
            label="RUC"
            value={editing?.ruc ?? ''}
            onChange={(event) => editing && setEditing({ ...editing, ruc: event.target.value })}
            fullWidth
          />
          <TextField
            label="Direccion"
            value={editing?.direccion ?? ''}
            onChange={(event) => editing && setEditing({ ...editing, direccion: event.target.value })}
            fullWidth
          />
          <TextField
            label="Telefono"
            value={editing?.telefono ?? ''}
            onChange={(event) => editing && setEditing({ ...editing, telefono: event.target.value })}
            fullWidth
          />
          <TextField
            label="Email"
            value={editing?.email ?? ''}
            onChange={(event) => editing && setEditing({ ...editing, email: event.target.value })}
            fullWidth
          />
          <TextField
            select
            label="Plan"
            value={editing?.plan_suscripcion ?? 'Basic'}
            onChange={(event) => editing && setEditing({ ...editing, plan_suscripcion: event.target.value })}
            fullWidth
          >
            <MenuItem value="Basic">Basic</MenuItem>
            <MenuItem value="Standard">Standard</MenuItem>
            <MenuItem value="Premium">Premium</MenuItem>
          </TextField>
          <TextField
            select
            label="Estado"
            value={editing?.activo ? 'true' : 'false'}
            onChange={(event) => editing && setEditing({ ...editing, activo: event.target.value === 'true' })}
            fullWidth
          >
            <MenuItem value="true">Activa</MenuItem>
            <MenuItem value="false">Inactiva</MenuItem>
          </TextField>
        </DialogContent>
        <DialogActions>
          <Button onClick={() => setEditing(null)} disabled={saving}>Cancelar</Button>
          <Button onClick={saveClinica} variant="contained" disabled={saving}>
            Guardar
          </Button>
        </DialogActions>
      </Dialog>

      <Snackbar
        open={success}
        autoHideDuration={2500}
        onClose={() => setSuccess(false)}
        message="Clinica actualizada"
      />
    </Box>
  );
}
