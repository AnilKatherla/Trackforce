class TenantModel {
  final String name;
  final String id;
  final String plan;
  final String billing;
  final String renewalDate;
  final int managed;
  final int limit;
  final int available;

  TenantModel({
    required this.name,
    required this.id,
    required this.plan,
    required this.billing,
    required this.renewalDate,
    required this.managed,
    required this.limit,
    required this.available,
  });
}