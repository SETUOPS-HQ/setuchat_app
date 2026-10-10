class PricingPlanModel {
  final String id;
  final String title;
  final String tagline;
  final int monthlyPrice;
  final int yearlyPricePerMonth;
  final bool isPopular;
  final List<String> features;
  final String buttonLabel;

  const PricingPlanModel({
    required this.id,
    required this.title,
    required this.tagline,
    required this.monthlyPrice,
    required this.yearlyPricePerMonth,
    this.isPopular = false,
    required this.features,
    required this.buttonLabel,
  });

  int priceForCycle(bool isYearly) => isYearly ? yearlyPricePerMonth : monthlyPrice;

  int totalYearlyPrice() => yearlyPricePerMonth * 12;
}
