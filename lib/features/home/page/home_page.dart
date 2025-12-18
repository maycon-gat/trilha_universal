import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/services/user_prefs_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _prefs = UserPrefsService();
  String? _name;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final name = await _prefs.getName();
    if (mounted) {
      setState(() => _name = name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF051025),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// BOAS-VINDAS
              if (_name != null) ...[
                Text(
                  'Olá, $_name 👋',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Bem-vindo(a) de volta!',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
                const SizedBox(height: 32),
              ],

              /// CARDS
              Expanded(
                child: Center(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isDesktop = constraints.maxWidth >= 900;

                      return Wrap(
                        spacing: 30,
                        runSpacing: 30,
                        alignment: WrapAlignment.center,
                        children: menuItems.map((item) {
                          return MenuCard(
                            item: item,
                            width: isDesktop ? 300 : constraints.maxWidth * 0.8,
                            onTap: () => context.go(item.route),
                          );
                        }).toList(),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuItem {
  final String image;
  final String route;
  final Color color;

  const MenuItem({
    required this.image,
    required this.route,
    required this.color,
  });
}

const List<MenuItem> menuItems = [
  MenuItem(
    image: 'assets/images/intellimen-logo.png',
    route: '/intellimen',
    color: Color(0xFF1E88E5),
  ),
  MenuItem(
    image: 'assets/images/godllywood-logo.png',
    route: '/godllywood',
    color: Color(0xFFE91E63),
  ),
  MenuItem(
    image: 'assets/images/jejum-daniel-logo.png',
    route: '/jejum-daniel',
    color: Color(0xFF43A047),
  ),
];

class MenuCard extends StatefulWidget {
  final MenuItem item;
  final VoidCallback onTap;
  final double width;

  const MenuCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.width,
  });

  @override
  State<MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<MenuCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: _hovered ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        child: Material(
          color: widget.item.color,
          borderRadius: BorderRadius.circular(12),
          elevation: _hovered ? 12 : 4,
          shadowColor: Colors.black54,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onTap,
            child: SizedBox(
              height: 200,
              width: widget.width,
              child: Image.asset(
                widget.item.image,
                fit: BoxFit.fill, // igual ao CSS object-fit: fill
              ),
            ),
          ),
        ),
      ),
    );
  }
}
