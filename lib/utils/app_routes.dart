abstract final class AppRoutes {
  static const String login = '/login';
  static const String dashboard = '/';
  static const String reviews = '/reviews';
  static const String users = '/users';
  static const String userDetail = '/users/:id';
  static const String sessions = '/sessions';
  static const String reports = '/reports';
  static const String payouts = '/payouts';
  static const String catalogs = '/catalogs';
  static const String rewards = '/rewards';
  static const String promos = '/promos';
  static const String training = '/training';
  static const String achievements = '/achievements';
  static const String notifications = '/notifications';
  static const String config = '/config';
  static const String cmsPages = '/cms/pages';
  static const String cmsBanners = '/cms/banners';
  static const String staff = '/staff';
  static const String audit = '/audit';
  static const String analytics = '/analytics';

  static String userDetailPath(String id) => '/users/$id';
}
