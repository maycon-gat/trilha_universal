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

const List<MenuItem> menuItemsMasculino = [
  MenuItem(
    image: 'assets/images/jejum-daniel-logo.png',
    route: '/jejum-daniel',
    label: 'Jejum de Daniel',
    stepIndex: 0,
  ),
  MenuItem(
    image: 'assets/images/intellimen-logo.png',
    route: '/intellimen',
    label: 'Intellimen',
    stepIndex: 1,
  ),
];

const List<MenuItem> menuItemsFeminino = [
  MenuItem(
    image: 'assets/images/jejum-daniel-logo.png',
    route: '/jejum-daniel',
    label: 'Jejum de Daniel',
    stepIndex: 0,
  ),
  MenuItem(
    image: 'assets/images/godllywood-logo.png',
    route: '/godllywood',
    label: 'Godllywood',
    stepIndex: 1,
  ),
];

List<MenuItem> getMenuItemsByGender(String gender) {
  return (gender == 'Masculino' ? menuItemsMasculino : menuItemsFeminino)
      .toList()
    ..sort((a, b) => a.stepIndex.compareTo(b.stepIndex));
}