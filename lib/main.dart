import 'package:flutter/widgets.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: const Color(0xFF142033),
      debugShowCheckedModeBanner: false,
      builder: _buildHome,
    );
  }

  static Widget _buildHome(BuildContext context, Widget? child) {
    return const ColoredBox(
      color: Color(0xFF142033),
      child: Center(
        child: Text(
          'Skill Tree',
          style: TextStyle(fontSize: 28, color: Color(0xFFFFFFFF)),
        ),
      ),
    );
  }
}
