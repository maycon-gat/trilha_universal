class MenuItem {
  final String image;
  final String route;
  final String label;

  const MenuItem({
    required this.image,
    required this.route,
    required this.label,
  });
}

const List<MenuItem> menuItems = [
  MenuItem(
    image: 'assets/images/intellimen-logo.png',
    route: '/intellimen',
    label: 'Intellimen',
  ),
  MenuItem(
    image: 'assets/images/godllywood-logo.png',
    route: '/godllywood',
    label: 'Godllywood',
  ),
  MenuItem(
    image: 'assets/images/jejum-daniel-logo.png',
    route: '/jejum-daniel',
    label: 'Jejum de Daniel',
  ),
];
