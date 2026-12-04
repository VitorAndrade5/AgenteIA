import 'package:flutter/material.dart';

import 'app_button.dart';
import 'app_text_field.dart';
import 'app_tokens.dart';
import 'location_card.dart';

void main() => runApp(const DesignSystemSampleApp());

class DesignSystemSampleApp extends StatelessWidget {
  const DesignSystemSampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusNav • Design System',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const ShowcaseMenuPage(),
    );
  }
}

class ShowcaseMenuPage extends StatelessWidget {
  const ShowcaseMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CampusNav • Design System')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          _buildEntry(context, 'Tokens', 'Cores e Tipografia', Icons.palette),
          _buildEntry(context, 'AppButton', 'Botões e Estados', Icons.smart_button),
          _buildEntry(context, 'AppTextField', 'Inputs e Validação', Icons.text_fields),
          _buildEntry(context, 'LocationCard', 'Cards de Salas', Icons.meeting_room),
        ],
      ),
    );
  }

  Widget _buildEntry(BuildContext context, String title, String sub, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: AppTypography.title),
        subtitle: Text(sub, style: AppTypography.label),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
           // Navegação simplificada para demonstração
           ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(content: Text('Abrindo showcase de $title...'))
           );
        },
      ),
    );
  }
}
