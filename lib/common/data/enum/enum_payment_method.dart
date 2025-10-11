enum EnumPaymentMethod {
  qris(
    name: "QRIS",
    icon: 'assets/images/qris.png',
  ),
  cash(
    name: "Tunai",
    icon: 'assets/images/cash.png',
  );

  final String name;
  final String icon;
  const EnumPaymentMethod({required this.name, required this.icon});
}
