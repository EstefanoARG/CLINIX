import type { FormEvent } from 'react';
import { useState, useEffect } from 'react';
import {
  Alert,
  Box,
  Button,
  Checkbox,
  CircularProgress,
  Container,
  FormControlLabel,
  Grid,
  MenuItem,
  Snackbar,
  Step,
  StepLabel,
  Stepper,
  TextField,
  Typography,
} from '@mui/material';
import { motion } from 'framer-motion';
import { Building2, CheckCircle, CreditCard, Rocket, UserRound } from 'lucide-react';
import { useContactForm } from '../../hooks/useContactForm';

const implementationAreas = [
  { value: 'private', label: 'En mi propio consultorio' },
  { value: 'clinic', label: 'En una clinica / centro de salud / hospital' },
  { value: 'lab', label: 'En centro de diagnostico / laboratorio' },
  { value: 'agency', label: 'Para mis clientes, represento a una agencia' },
  { value: 'partnership', label: 'Busco una alianza con CLINIX' },
  { value: 'other', label: 'Otro' },
];

const plans = [
  { value: 'starter', label: 'Starter' },
  { value: 'plus', label: 'Plus' },
  { value: 'premium', label: 'Premium' },
];

const steps = ['Responsable', 'Clinica', 'Plan y pago', 'Activacion'];

export default function ContactForm() {
  const [activeStep, setActiveStep] = useState(0);
  const [snackOpen, setSnackOpen] = useState(false);
  const {
    form, errors, submitting, cooldown, status, errorMessage, touched,
    updateField, validateStep, handleSubmit,
  } = useContactForm();

  useEffect(() => {
    if (status === 'success') {
      setSnackOpen(true);
      setActiveStep(0);
    }
  }, [status]);

  const next = () => {
    if (validateStep(activeStep)) {
      setActiveStep((step) => Math.min(step + 1, steps.length - 1));
    }
  };
  const back = () => setActiveStep((step) => Math.max(step - 1, 0));

  const onSubmit = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    if (activeStep < steps.length - 1) {
      next();
      return;
    }
    const errorStep = await handleSubmit();
    if (typeof errorStep === 'number' && errorStep >= 0) {
      setActiveStep(errorStep);
    }
  };

  return (
    <Box id="contact" sx={{ bgcolor: '#0F172A', py: { xs: 6, md: 10 }, px: { xs: 2, md: 0 }, scrollMarginTop: '80px' }}>
      <Container maxWidth="md">
        <motion.div
          initial={{ opacity: 0, y: 40 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true, margin: '-50px' }}
          transition={{ duration: 0.6, ease: 'easeOut' }}
        >
          <Box
            component="form"
            onSubmit={onSubmit}
            sx={{
              bgcolor: '#FFFFFF',
              borderRadius: '16px',
              p: { xs: 3, md: 5 },
              boxShadow: '0 25px 60px -12px rgba(0,0,0,0.4), 0 8px 24px -6px rgba(0,0,0,0.2)',
            }}
          >
            <Box sx={{ display: 'flex', alignItems: 'center', gap: 1.5, mb: 1 }}>
              <Box sx={{ display: 'grid', placeItems: 'center', bgcolor: '#DBEAFE', borderRadius: '12px', width: 42, height: 42 }}>
                <Rocket size={21} color="#2563EB" />
              </Box>
              <Box>
                <Typography variant="h4" sx={{ color: '#0F172A', fontWeight: 800, fontSize: { xs: '1.5rem', md: '1.8rem' } }}>
                  Crea tu clinica en CLINIX
                </Typography>
                <Typography variant="body2" sx={{ color: '#64748B' }}>
                  Completa el onboarding y recibe tus accesos por correo.
                </Typography>
              </Box>
            </Box>

            <Stepper activeStep={activeStep} alternativeLabel sx={{ my: 4 }}>
              {steps.map((label) => (
                <Step key={label}>
                  <StepLabel>{label}</StepLabel>
                </Step>
              ))}
            </Stepper>

            {status === 'success' && (
              <Alert severity="success" sx={{ mb: 3 }} icon={<CheckCircle size={20} />}>
                Clinica creada exitosamente. Revisa tu correo con las credenciales de acceso.
              </Alert>
            )}
            {status === 'error' && (
              <Alert severity="error" sx={{ mb: 3 }}>
                {errorMessage || 'Error al crear la clinica. Verifica los datos e intenta de nuevo.'}
              </Alert>
            )}

            {activeStep === 0 && (
              <Grid container spacing={2.5}>
                <Grid size={{ xs: 12 }}>
                  <Typography variant="subtitle1" sx={{ fontWeight: 800, display: 'flex', gap: 1, alignItems: 'center' }}>
                    <UserRound size={18} /> Datos del responsable
                  </Typography>
                </Grid>
                <Grid size={{ xs: 12, sm: 6 }}>
                  <TextField fullWidth label="Nombre(s)" required value={form.firstName} error={!!errors.firstName && touched.firstName} helperText={errors.firstName && touched.firstName ? errors.firstName : ' '} onChange={(event) => updateField('firstName', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 12, sm: 6 }}>
                  <TextField fullWidth label="Apellidos" required value={form.lastName} error={!!errors.lastName && touched.lastName} helperText={errors.lastName && touched.lastName ? errors.lastName : ' '} onChange={(event) => updateField('lastName', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 12, sm: 6 }}>
                  <TextField fullWidth label="Correo del administrador" required type="email" value={form.email} error={!!errors.email && touched.email} helperText={errors.email && touched.email ? errors.email : ' '} onChange={(event) => updateField('email', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 12, sm: 6 }}>
                  <TextField fullWidth label="Telefono celular" required value={form.phone} placeholder="+51 999888777" error={!!errors.phone && touched.phone} helperText={errors.phone && touched.phone ? errors.phone : ' '} onChange={(event) => updateField('phone', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 12 }}>
                  <TextField fullWidth label="Horario para contactar" type="datetime-local" value={form.contactSchedule} onChange={(event) => updateField('contactSchedule', event.target.value)} slotProps={{ inputLabel: { shrink: true } }} />
                </Grid>
              </Grid>
            )}

            {activeStep === 1 && (
              <Grid container spacing={2.5}>
                <Grid size={{ xs: 12 }}>
                  <Typography variant="subtitle1" sx={{ fontWeight: 800, display: 'flex', gap: 1, alignItems: 'center' }}>
                    <Building2 size={18} /> Datos de la clinica
                  </Typography>
                </Grid>
                <Grid size={{ xs: 12, sm: 7 }}>
                  <TextField fullWidth label="Nombre de la clinica" required value={form.clinicName} error={!!errors.clinicName && touched.clinicName} helperText={errors.clinicName && touched.clinicName ? errors.clinicName : ' '} onChange={(event) => updateField('clinicName', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 12, sm: 5 }}>
                  <TextField fullWidth label="RUC / Identificador fiscal" required value={form.clinicRuc} placeholder="12345678901" error={!!errors.clinicRuc && touched.clinicRuc} helperText={errors.clinicRuc && touched.clinicRuc ? errors.clinicRuc : ' '} onChange={(event) => updateField('clinicRuc', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 12 }}>
                  <TextField fullWidth label="Direccion de la sede principal" required value={form.clinicAddress} error={!!errors.clinicAddress && touched.clinicAddress} helperText={errors.clinicAddress && touched.clinicAddress ? errors.clinicAddress : ' '} onChange={(event) => updateField('clinicAddress', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 12 }}>
                  <TextField fullWidth select label="Donde necesitas implementar CLINIX" required value={form.implementationArea} error={!!errors.implementationArea && touched.implementationArea} helperText={errors.implementationArea && touched.implementationArea ? errors.implementationArea : ' '} onChange={(event) => updateField('implementationArea', event.target.value)}>
                    <MenuItem value="" disabled>- Seleccionar -</MenuItem>
                    {implementationAreas.map((item) => <MenuItem key={item.value} value={item.value}>{item.label}</MenuItem>)}
                  </TextField>
                </Grid>
              </Grid>
            )}

            {activeStep === 2 && (
              <Grid container spacing={2.5}>
                <Grid size={{ xs: 12 }}>
                  <Typography variant="subtitle1" sx={{ fontWeight: 800, display: 'flex', gap: 1, alignItems: 'center' }}>
                    <CreditCard size={18} /> Plan y pago demo
                  </Typography>
                  <Typography variant="caption" color="text.secondary">
                    Para esta demo no se almacena el numero completo de tarjeta ni el CVV.
                  </Typography>
                </Grid>
                <Grid size={{ xs: 12 }}>
                  <TextField fullWidth select label="Plan" required value={form.selectedPlan} error={!!errors.selectedPlan && touched.selectedPlan} helperText={errors.selectedPlan && touched.selectedPlan ? errors.selectedPlan : ' '} onChange={(event) => updateField('selectedPlan', event.target.value)}>
                    {plans.map((item) => <MenuItem key={item.value} value={item.value}>{item.label}</MenuItem>)}
                  </TextField>
                </Grid>
                <Grid size={{ xs: 12 }}>
                  <TextField fullWidth label="Titular de la tarjeta" required value={form.cardholderName} error={!!errors.cardholderName && touched.cardholderName} helperText={errors.cardholderName && touched.cardholderName ? errors.cardholderName : ' '} onChange={(event) => updateField('cardholderName', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 12, sm: 6 }}>
                  <TextField fullWidth label="Numero de tarjeta" required value={form.cardNumber} placeholder="1234 5678 9012 3456" error={!!errors.cardNumber && touched.cardNumber} helperText={errors.cardNumber && touched.cardNumber ? errors.cardNumber : ' '} onChange={(event) => updateField('cardNumber', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 6, sm: 3 }}>
                  <TextField fullWidth label="MM/AA" required value={form.cardExpiry} placeholder="12/28" error={!!errors.cardExpiry && touched.cardExpiry} helperText={errors.cardExpiry && touched.cardExpiry ? errors.cardExpiry : ' '} onChange={(event) => updateField('cardExpiry', event.target.value)} />
                </Grid>
                <Grid size={{ xs: 6, sm: 3 }}>
                  <TextField fullWidth label="CVV" required type="password" value={form.cardCvv} placeholder="123" error={!!errors.cardCvv && touched.cardCvv} helperText={errors.cardCvv && touched.cardCvv ? errors.cardCvv : ' '} onChange={(event) => updateField('cardCvv', event.target.value)} />
                </Grid>
              </Grid>
            )}

            {activeStep === 3 && (
              <Box>
                <Typography variant="subtitle1" sx={{ fontWeight: 800, mb: 1 }}>
                  Pasos para tener tu clinica activa
                </Typography>
                <Typography variant="body2" color="text.secondary" sx={{ mb: 2 }}>
                  Al confirmar, CLINIX creara la clinica, generara un usuario administrador, generara un usuario demo limitado y enviara ambos accesos al correo indicado.
                </Typography>
                <Alert severity="info">
                  El usuario demo se crea con rol Recepcionista para que pueda navegar por funciones limitadas sin permisos administrativos completos.
                </Alert>
              </Box>
            )}

            <FormControlLabel
              sx={{ mt: 3, alignItems: 'flex-start' }}
              control={<Checkbox checked={form.acceptsMarketing} onChange={(event) => updateField('acceptsMarketing', event.target.checked)} />}
              label={<Typography variant="caption" sx={{ display: 'block', color: '#64748B', lineHeight: 1.5 }}>Acepto recibir informacion de CLINIX por correo electronico y WhatsApp.</Typography>}
            />

            <Box sx={{ display: 'flex', gap: 1.5, mt: 3 }}>
              <Button variant="outlined" size="large" disabled={activeStep === 0 || submitting} onClick={back} sx={{ minWidth: 120 }}>
                Atras
              </Button>
              <Button fullWidth type="submit" variant="contained" size="large" disabled={submitting || cooldown} sx={{ py: 1.5, fontWeight: 700, textTransform: 'none' }}>
                {submitting ? <CircularProgress size={24} color="inherit" /> : activeStep < steps.length - 1 ? 'Continuar' : 'Crear clinica y enviar accesos'}
              </Button>
            </Box>

            <Snackbar
              open={snackOpen}
              autoHideDuration={6000}
              onClose={() => setSnackOpen(false)}
              anchorOrigin={{ vertical: 'top', horizontal: 'center' }}
            >
              <Alert severity="success" variant="filled" onClose={() => setSnackOpen(false)}>
                Clinica creada correctamente. Revisa tu correo.
              </Alert>
            </Snackbar>
          </Box>
        </motion.div>
      </Container>
    </Box>
  );
}
