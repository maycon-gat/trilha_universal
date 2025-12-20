import 'package:trilha_universal/core/constants/app_menu_items.dart';

class MenuItem {
  final String image;
  final String route;
  final String label;
  final int stepIndex;

  const MenuItem({
    required this.image,
    required this.route,
    required this.label,
    required this.stepIndex,
  });
}

List<MenuItem> getMenuItemsByGender(String gender) {
  return AppMenuItems.getByGender(gender);
}
