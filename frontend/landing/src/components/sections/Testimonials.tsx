import { useCallback, useEffect, useMemo, useState } from 'react';
import { Avatar, Box, Container, Typography } from '@mui/material';
import Autoplay from 'embla-carousel-autoplay';
import useEmblaCarousel from 'embla-carousel-react';
import { motion } from 'framer-motion';
import { Quote } from 'lucide-react';
import type { Review } from '../../types';

const AVATAR_COLORS = ['#2563EB', '#0F4C81', '#10B981', '#8B5CF6', '#EC4899', '#F59E0B', '#EF4444'];

function stringToColor(name: string): string {
  let hash = 0;
  for (let i = 0; i < name.length; i++) {
    hash = name.charCodeAt(i) + ((hash << 5) - hash);
  }
  return AVATAR_COLORS[Math.abs(hash) % AVATAR_COLORS.length];
}

interface TestimonialsProps {
  reviews: Review[];
}

export default function Testimonials({ reviews }: TestimonialsProps) {
  const [failedImages, setFailedImages] = useState<number[]>([]);
  const autoplayPlugin = useMemo(
    () => Autoplay({ delay: 5000, stopOnInteraction: false }),
    [],
  );
  const [emblaRef, emblaApi] = useEmblaCarousel(
    { loop: reviews.length > 1, align: 'center' },
    [autoplayPlugin],
  );
  const [selectedIndex, setSelectedIndex] = useState(0);
  const handleImageError = useCallback((idx: number) => {
    setFailedImages((prev) => (prev.includes(idx) ? prev : [...prev, idx]));
  }, []);

  const onSelect = useCallback(() => {
    if (!emblaApi) return;
    setSelectedIndex(emblaApi.selectedScrollSnap());
  }, [emblaApi]);

  useEffect(() => {
    if (!emblaApi) return undefined;
    onSelect();
    emblaApi.on('select', onSelect);
    return () => {
      emblaApi.off('select', onSelect);
    };
  }, [emblaApi, onSelect]);

  if (reviews.length === 0) return null;

  return (
    <Box sx={{ bgcolor: '#ffffff', py: { xs: 8, md: 12 } }}>
      <Container maxWidth="md">
        <motion.div
          initial={{ opacity: 0, y: 30 }}
          whileInView={{ opacity: 1, y: 0 }}
          viewport={{ once: true }}
          transition={{ duration: 0.6 }}
        >
          <Typography
            variant="h3"
            align="center"
            sx={{ fontWeight: 800, color: '#0F4C81', mb: 1, fontSize: { xs: '1.75rem', md: '2.25rem' } }}
          >
            Lo que dicen nuestros usuarios
          </Typography>
          <Typography
            variant="body1"
            align="center"
            sx={{ color: '#64748b', mb: 6, maxWidth: 600, mx: 'auto' }}
          >
            Médicos reales, resultados reales
          </Typography>
        </motion.div>

        <Box ref={emblaRef} sx={{ overflow: 'hidden', cursor: reviews.length > 1 ? 'grab' : 'default' }}>
          <Box sx={{ display: 'flex', touchAction: 'pan-y' }}>
            {reviews.map((review, idx) => {
              const localImages: Record<string, string> = {
                'Dr. Ricardo Munoz Leon': '/images/dr-ricardo-munoz-leon.png',
              };
              const avatarSrc = localImages[review.name] || review.avatar || undefined;
              const showSrc = avatarSrc && !failedImages.includes(idx) ? avatarSrc : undefined;
              return (
              <Box key={`${review.name}-${idx}`} sx={{ flex: '0 0 100%', minWidth: 0, px: { xs: 1, md: 4 } }}>
                <Box
                  sx={{
                    bgcolor: '#F8FAFC',
                    borderRadius: '24px',
                    p: { xs: 4, md: 5 },
                    textAlign: 'center',
                    border: '1px solid #E2E8F0',
                    boxShadow: '0 4px 24px rgba(0,0,0,0.04)',
                  }}
                >
                  <Quote size={32} color="#2563EB" style={{ marginBottom: 16 }} />
                  <Typography
                    variant="body1"
                    sx={{ color: '#334155', lineHeight: 1.8, fontSize: { xs: '1rem', md: '1.1rem' }, mb: 3, fontStyle: 'italic' }}
                  >
                    "{review.text}"
                  </Typography>
                  <Avatar
                    src={showSrc}
                    alt={review.name}
                    onError={() => handleImageError(idx)}
                    sx={{
                      width: 72, height: 72, mx: 'auto', mb: 2, border: '3px solid #DBEAFE',
                      bgcolor: !showSrc ? stringToColor(review.name) : undefined,
                      fontSize: '1.5rem',
                      fontWeight: 700,
                    }}
                  >
                    {review.name.slice(0, 1).toUpperCase()}
                  </Avatar>
                  <Typography variant="h6" sx={{ fontWeight: 700, color: '#0F172A' }}>
                    {review.name}
                  </Typography>
                  <Typography variant="body2" sx={{ color: '#64748B' }}>
                    {review.specialty} | {review.location}
                  </Typography>
                </Box>
              </Box>
            );
            })}
          </Box>
        </Box>

        {reviews.length > 1 && (
          <Box sx={{ display: 'flex', justifyContent: 'center', gap: 1, mt: 3 }}>
            {reviews.map((_, idx) => (
              <Box
                key={idx}
                onClick={() => emblaApi?.scrollTo(idx)}
                sx={{
                  width: selectedIndex === idx ? 24 : 8,
                  height: 8,
                  borderRadius: 4,
                  bgcolor: selectedIndex === idx ? '#2563EB' : '#CBD5E1',
                  transition: 'all 0.3s ease',
                  cursor: 'pointer',
                }}
              />
            ))}
          </Box>
        )}
      </Container>
    </Box>
  );
}
