import 'package:material_ui/material_ui.dart';

import 'models/app_strings.dart';
import 'screens/home_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const EduFlowApp());
}

class EduFlowApp extends StatefulWidget {
  const EduFlowApp({super.key});

  @override
  State<EduFlowApp> createState() => _EduFlowAppState();
}

class _EduFlowAppState extends State<EduFlowApp> {
  AppLanguage _language = AppLanguage.bn;

  void _toggleLanguage() {
    setState(() {
      _language =
          _language == AppLanguage.bn ? AppLanguage.en : AppLanguage.bn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduFlow — School Management',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: HomePage(
        language: _language,
        onToggleLanguage: _toggleLanguage,
      ),
    );
  }
}
