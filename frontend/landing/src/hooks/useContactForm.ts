import { useState, useCallback } from 'react';
import { submitLandingContact } from '../services/landingApi';
import type { LandingContactPayload } from '../types';

const COOLDOWN_MS = 30000;

interface FormErrors {
  firstName?: string;
  lastName?: string;
  email?: string;
  phone?: string;
  implementationArea?: string;
  clinicName?: string;
  clinicRuc?: string;
  clinicAddress?: string;
  selectedPlan?: string;
  cardholderName?: string;
  cardNumber?: string;
  cardExpiry?: string;
  cardCvv?: string;
}

const initialForm: LandingContactPayload = {
  firstName: '',
  lastName: '',
  email: '',
  phone: '',
  contactSchedule: '',
  implementationArea: '',
  clinicName: '',
  clinicRuc: '',
  clinicAddress: '',
  selectedPlan: 'starter',
  cardholderName: '',
  cardNumber: '',
  cardExpiry: '',
  cardCvv: '',
  acceptsMarketing: true,
};

type StepFields = (keyof FormErrors)[];

const STEP_FIELDS: StepFields[] = [
  ['firstName', 'lastName', 'email', 'phone'],
  ['clinicName', 'clinicRuc', 'clinicAddress', 'implementationArea'],
  ['selectedPlan', 'cardholderName', 'cardNumber', 'cardExpiry', 'cardCvv'],
  [],
];

type Touched = Record<string, boolean>;

export function useContactForm() {
  const [form, setForm] = useState<LandingContactPayload>(initialForm);
  const [submitting, setSubmitting] = useState(false);
  const [cooldown, setCooldown] = useState(false);
  const [status, setStatus] = useState<'idle' | 'success' | 'error'>('idle');
  const [errorMessage, setErrorMessage] = useState('');
  const [errors, setErrors] = useState<FormErrors>({});
  const [touched, setTouched] = useState<Touched>({});

  const markTouched = useCallback((fields: (keyof FormErrors)[]) => {
    setTouched((prev) => {
      const next = { ...prev };
      fields.forEach((f) => { next[f] = true; });
      return next;
    });
  }, []);

  const updateField = useCallback((field: keyof LandingContactPayload, value: string | boolean) => {
    setForm((current) => ({ ...current, [field]: value }));
    setErrors((prev) => ({ ...prev, [field]: undefined }));
    setTouched((prev) => ({ ...prev, [field]: true }));
  }, []);

  const validate = useCallback((): FormErrors => {
    const errs: FormErrors = {};
    if (form.firstName.trim().length < 2) errs.firstName = 'Mínimo 2 caracteres';
    if (form.lastName.trim().length < 2) errs.lastName = 'Mínimo 2 caracteres';
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(form.email)) errs.email = 'Correo inválido';
    if (!/^(\+51\s?)?\d{9}$/.test(form.phone.trim())) errs.phone = 'Ingrese un número válido (ej: +51 999888777)';
    if (!form.implementationArea) errs.implementationArea = 'Selecciona una opción';
    if (form.clinicName.trim().length < 2) errs.clinicName = 'Ingresa el nombre de la clinica';
    if (!/^\d{8,20}$/.test(form.clinicRuc.trim())) errs.clinicRuc = 'Ingresa un RUC valido';
    if (form.clinicAddress.trim().length < 5) errs.clinicAddress = 'Ingresa la direccion';
    if (!form.selectedPlan) errs.selectedPlan = 'Selecciona un plan';
    if (form.cardholderName.trim().length < 2) errs.cardholderName = 'Ingresa el titular';
    if (form.cardNumber.replace(/\D/g, '').length < 12) errs.cardNumber = 'Tarjeta invalida para demo';
    if (!/^(0[1-9]|1[0-2])\/?\d{2,4}$/.test(form.cardExpiry.trim())) errs.cardExpiry = 'Usa MM/AA';
    if (!/^\d{3,4}$/.test(form.cardCvv.trim())) errs.cardCvv = 'CVV invalido';
    return errs;
  }, [form]);

  const showErrors = useCallback((errs: FormErrors) => {
    setErrors(errs);
    setStatus('error');
    setErrorMessage('Hay campos obligatorios vacíos o inválidos.');
  }, []);

  const validateStep = useCallback((step: number): boolean => {
    const all = validate();
    setErrors(all);
    const stepErrs = STEP_FIELDS[step] ?? [];
    const hasErrors = !stepErrs.every((field) => !all[field]);
    if (hasErrors) {
      markTouched(stepErrs);
    }
    return !hasErrors;
  }, [validate, markTouched]);

  const firstErrorStep = useCallback((errs: FormErrors): number => {
    for (let step = 0; step < STEP_FIELDS.length; step++) {
      const hasError = (STEP_FIELDS[step] ?? []).some((field) => errs[field]);
      if (hasError) return step;
    }
    return -1;
  }, []);

  const handleSubmit = useCallback(async () => {
    const all = validate();
    setErrors(all);
    markTouched(Object.keys(all) as (keyof FormErrors)[]);
    if (Object.keys(all).length > 0) {
      const step = firstErrorStep(all);
      showErrors(all);
      return step;
    }
    setSubmitting(true);
    setStatus('idle');
    setErrorMessage('');
    try {
      await submitLandingContact(form);
      setForm(initialForm);
      setTouched({});
      setStatus('success');
      setCooldown(true);
      setTimeout(() => setCooldown(false), COOLDOWN_MS);
      window.scrollTo({ top: 0, behavior: 'smooth' });
    } catch (err: unknown) {
      setStatus('error');
      if (err && typeof err === 'object' && 'response' in err) {
        const axiosErr = err as { response?: { data?: { detail?: string } } };
        const detail = axiosErr.response?.data?.detail;
        if (detail) {
          setErrorMessage(detail);
        } else if (axiosErr.response?.data && typeof axiosErr.response.data === 'object' && 'detail' in (axiosErr.response.data as Record<string, unknown>) && Array.isArray((axiosErr.response.data as Record<string, unknown>).detail)) {
          const msgs = ((axiosErr.response.data as Record<string, unknown>).detail as Array<Record<string, unknown>>)
            .map((d) => String(d.msg ?? ''))
            .filter(Boolean)
            .join('. ');
          setErrorMessage(msgs || 'Error de validación. Revisa los campos.');
        } else {
          setErrorMessage('Error del servidor. Intenta de nuevo.');
        }
      } else {
        setErrorMessage('No se pudo conectar con el servidor. Verifica que el backend esté corriendo.');
      }
    } finally {
      setSubmitting(false);
    }
    return -1;
  }, [form, validate, firstErrorStep, showErrors, markTouched]);

  const reset = useCallback(() => {
    setForm(initialForm);
    setTouched({});
    setStatus('idle');
    setErrors({});
    setErrorMessage('');
  }, []);

  return {
    form, errors, submitting, cooldown, status, errorMessage, touched,
    updateField, validateStep, handleSubmit, reset, firstErrorStep,
  };
}
