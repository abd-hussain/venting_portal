enum BroadcastAudience {
  all('all', 'All users'),
  ventor('ventor', 'Ventors'),
  listener('listener', 'Listeners'),
  userIds('user_ids', 'Specific user IDs');

  const BroadcastAudience(this.apiValue, this.label);

  final String apiValue;
  final String label;
}
