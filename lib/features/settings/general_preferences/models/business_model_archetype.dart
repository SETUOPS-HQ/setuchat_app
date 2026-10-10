enum BusinessModelArchetype {
  physicalRetail(
    id: 'physical_retail',
    title: 'Physical Retail & Delivery',
    badge: 'E-COMMERCE',
    description:
        'For shops selling physical goods with parcel stock, courier delivery, and parcel tracking.',
    footerText: 'Product catalog · Shipping charges · Courier API',
  ),
  servicesAppointments(
    id: 'services_appointments',
    title: 'Services & Appointments',
    badge: 'CLINICS & AGENCIES',
    description:
        'For clinics, consultancies, agencies, salons, and coaching centers booking client sessions.',
    footerText: 'Service menu · Appointment booking · Reminders',
  ),
  hybridOperations(
    id: 'hybrid_operations',
    title: 'Hybrid Operations',
    badge: 'GOODS + SERVICES',
    description:
        'For businesses that sell both physical merchandise and offer bookable consultations or services.',
    footerText: 'Dual catalog · Both orders & bookings supported',
  );

  final String id;
  final String title;
  final String badge;
  final String description;
  final String footerText;

  const BusinessModelArchetype({
    required this.id,
    required this.title,
    required this.badge,
    required this.description,
    required this.footerText,
  });
}
