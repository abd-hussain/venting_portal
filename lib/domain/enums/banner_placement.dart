enum BannerPlacement {
  ventorHome('ventor_home', 'Ventor home'),
  listenerHome('listener_home', 'Listener home'),
  checkout('checkout', 'Checkout'),
  global('global', 'Global');

  const BannerPlacement(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static BannerPlacement fromApi(String value) {
    return BannerPlacement.values.firstWhere(
      (placement) => placement.apiValue == value,
      orElse: () => BannerPlacement.global,
    );
  }
}
