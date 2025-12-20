import 'package:trilha_universal/features/home/widgets/menu_item.dart';

class AppMenuItems {
  // Items individuais
  static const MenuItem jejumDaniel = MenuItem(
    image: 'assets/images/jejum-daniel-logo.webp',
    route: '/jejum-daniel',
    label: 'Jejum de Daniel',
    stepIndex: 0,
  );

  static const MenuItem intellimen = MenuItem(
    image: 'assets/images/intellimen-logo.webp',
    route: '/intellimen',
    label: 'Intellimen',
    stepIndex: 1,
  );

  static const MenuItem godllywood = MenuItem(
    image: 'assets/images/godllywood-logo.webp',
    route: '/godllywood',
    label: 'Godllywood',
    stepIndex: 1,
  );

  // Listas por gênero
  static const List<MenuItem> masculino = [jejumDaniel, intellimen];

  static const List<MenuItem> feminino = [jejumDaniel, godllywood];

  // Método para obter items filtrados por gênero
  static List<MenuItem> getByGender(String gender) {
    return (gender == 'Masculino' ? masculino : feminino).toList()
      ..sort((a, b) => a.stepIndex.compareTo(b.stepIndex));
  }
}
