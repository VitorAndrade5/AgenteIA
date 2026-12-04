// lib/main_sample.dart
//
// Showcase do Design System do CampusNav.
// Execute com:  flutter run -t lib/main_sample.dart

import 'package:flutter/material.dart';

import 'app_button.dart';
import 'app_text_field.dart';
import 'app_tokens.dart';
import 'location_card.dart';

void main() => runApp(const DesignSystemSampleApp());

/// Raiz do app de showcase.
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

/// Item do menu principal.
class _ShowcaseEntry {
  const _ShowcaseEntry(this.title, this.subtitle, this.icon, this.builder);

  final String title;
  final String subtitle;
  final IconData icon;
  final WidgetBuilder builder;
}

/// Menu com a lista de componentes disponíveis.
class ShowcaseMenuPage extends StatelessWidget {
  const ShowcaseMenuPage({super.key});

  static final List<_ShowcaseEntry> _entries = [
    _ShowcaseEntry('Tokens', 'Cores, tipografia e espaçamentos',
        Icons.palette_outlined, (_) => const _TokensPage()),
    _ShowcaseEntry('AppButton', 'Variantes e estados',
        Icons.smart_button_outlined, (_) => const _ButtonShowcasePage()),
    _ShowcaseEntry('AppTextField', 'Validação, ícones e estados',
        Icons.text_fields, (_) => const _TextFieldShowcasePage()),
    _ShowcaseEntry('LocationCard', 'Salas, blocos e status',
        Icons.meeting_room_outlined, (_) => const _LocationCardShowcasePage()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CampusNav • Design System')),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: _entries.length,
        separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, i) {
          final e = _entries[i];
          return Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                side: const BorderSide(color: AppColors.border),
              ),
              leading: Icon(e.icon, color: AppColors.primary),
              title: Text(e.title, style: AppTypography.title),
              subtitle: Text(e.subtitle, style: AppTypography.label),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: e.builder),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Helpers de layout compartilhados pelas páginas do showcase
// ---------------------------------------------------------------------------

/// Scaffold padrão das páginas de showcase.
class _ShowcaseScaffold extends StatelessWidget {
  const _ShowcaseScaffold({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: children,
      ),
    );
  }
}

/// Seção com título e conteúdo.
class _Section extends StatelessWidget {
  const _Section(this.title, this.children);

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.title),
          const SizedBox(height: AppSpacing.sm),
          for (final c in children) ...[
            c,
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ),
    );
  }
}

/// Pequeno rótulo que identifica o estado exibido abaixo dele.
class _StateLabel extends StatelessWidget {
  const _StateLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: AppTypography.caption);
}

// ---------------------------------------------------------------------------
// Página: Tokens
// ---------------------------------------------------------------------------

class _TokensPage extends StatelessWidget {
  const _TokensPage();

  @override
  Widget build(BuildContext context) {
    const colors = <String, Color>{
      'primary': AppColors.primary,
      'surface': AppColors.surface,
      'background': AppColors.background,
      'error': AppColors.error,
      'success': AppColors.success,
      'warning': AppColors.warning,
    };

    return _ShowcaseScaffold(
      title: 'Tokens',
      children: [
        _Section('Cores', [
          for (final entry in colors.entries)
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: entry.value,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    border: Border.all(color: AppColors.border),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Text(entry.key, style: AppTypography.body),
              ],
            ),
        ]),
        const _Section('Tipografia', [
          Text('Headline', style: AppTypography.headline),
          Text('Title', style: AppTypography.title),
          Text('Body', style: AppTypography.body),
          Text('Label', style: AppTypography.label),
          Text('Caption', style: AppTypography.caption),
        ]),
        _Section('Espaçamentos', [
          for (final s in const {
            'xs (4)': AppSpacing.xs,
            'sm (8)': AppSpacing.sm,
            'md (16)': AppSpacing.md,
            'lg (24)': AppSpacing.lg,
            'xl (32)': AppSpacing.xl,
          }.entries)
            Row(
              children: [
                SizedBox(
                    width: 72,
                    child: Text(s.key, style: AppTypography.label)),
                Container(
                    width: s.value, height: 16, color: AppColors.primary),
              ],
            ),
        ]),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Página: AppButton
// ---------------------------------------------------------------------------

class _ButtonShowcasePage extends StatefulWidget {
  const _ButtonShowcasePage();

  @override
  State<_ButtonShowcasePage> createState() => _ButtonShowcasePageState();
}

class _ButtonShowcasePageState extends State<_ButtonShowcasePage> {
  int _taps = 0;
  bool _simulatedLoading = false;

  void _onTap() => setState(() => _taps++);

  /// Simula uma chamada assíncrona para demonstrar o estado loading real.
  Future<void> _simulateRequest() async {
    setState(() => _simulatedLoading = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _simulatedLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return _ShowcaseScaffold(
      title: 'AppButton',
      children: [
        Text('Toques registrados: $_taps', style: AppTypography.label),
        const SizedBox(height: AppSpacing.md),
        _Section('Primary', [
          const _StateLabel('enabled'),
          AppButton(label: 'Buscar sala', onPressed: _onTap),
          const _StateLabel('enabled + ícone'),
          AppButton(
              label: 'Iniciar rota', icon: Icons.navigation, onPressed: _onTap),
          const _StateLabel('disabled'),
          const AppButton(label: 'Buscar sala', onPressed: null),
          const _StateLabel('loading'),
          AppButton(label: 'Buscar sala', isLoading: true, onPressed: _onTap),
        ]),
        _Section('Outline', [
          const _StateLabel('enabled'),
          AppButton(
              label: 'Ver no mapa',
              variant: AppButtonVariant.outline,
              onPressed: _onTap),
          const _StateLabel('enabled + ícone'),
          AppButton(
              label: 'Ver no mapa',
              icon: Icons.map_outlined,
              variant: AppButtonVariant.outline,
              onPressed: _onTap),
          const _StateLabel('disabled'),
          const AppButton(
              label: 'Ver no mapa',
              variant: AppButtonVariant.outline,
              onPressed: null),
          const _StateLabel('loading'),
          AppButton(
              label: 'Ver no mapa',
              variant: AppButtonVariant.outline,
              isLoading: true,
              onPressed: _onTap),
        ]),
        _Section('Interativo (loading real de 2s)', [
          AppButton(
            label: _simulatedLoading ? 'Carregando...' : 'Simular requisição',
            isLoading: _simulatedLoading,
            onPressed: _simulateRequest,
          ),
        ]),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Página: AppTextField
// ---------------------------------------------------------------------------

class _TextFieldShowcasePage extends StatefulWidget {
  const _TextFieldShowcasePage();

  @override
  State<_TextFieldShowcasePage> createState() => _TextFieldShowcasePageState();
}

class _TextFieldShowcasePageState extends State<_TextFieldShowcasePage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  String? _submitMessage;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() => _submitMessage =
        valid ? 'Formulário válido ✔' : 'Corrija os campos destacados');
  }

  @override
  Widget build(BuildContext context) {
    return _ShowcaseScaffold(
      title: 'AppTextField',
      children: [
        const _Section('Estados', [
          _StateLabel('default (com hint)'),
          AppTextField(label: 'Sala', hint: 'Ex.: Laboratório 204'),
          _StateLabel('com ícone à esquerda'),
          AppTextField(
              label: 'Buscar local',
              hint: 'Digite o nome da sala',
              prefixIcon: Icons.search),
          _StateLabel('com ícone à direita'),
          AppTextField(
              label: 'Bloco', hint: 'Ex.: B', suffixIcon: Icons.apartment),
          _StateLabel('com helper text'),
          AppTextField(
              label: 'Andar',
              helperText: 'Use 0 para o térreo',
              keyboardType: TextInputType.number),
          _StateLabel('erro externo (ex.: resposta da API)'),
          AppTextField(
              label: 'Sala',
              prefixIcon: Icons.meeting_room_outlined,
              errorText: 'Sala não encontrada'),
          _StateLabel('disabled'),
          AppTextField(
              label: 'Campo bloqueado',
              hint: 'Não editável',
              enabled: false,
              prefixIcon: Icons.lock_outline),
        ]),
        _Section('Validação (formulário real)', [
          Form(
            key: _formKey,
            child: Column(
              children: [
                AppTextField(
                  label: 'E-mail institucional',
                  controller: _emailCtrl,
                  prefixIcon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: (v) =>
                      AppValidators.required(v) ?? AppValidators.email(v),
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  label: 'Senha',
                  controller: _passCtrl,
                  prefixIcon: Icons.lock_outline,
                  obscureText: true,
                  validator: (v) =>
                      AppValidators.required(v) ??
                      AppValidators.minLength(v, 6),
                ),
              ],
            ),
          ),
          AppButton(label: 'Validar', onPressed: _submit),
          if (_submitMessage != null)
            Text(_submitMessage!, style: AppTypography.label),
        ]),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Página: LocationCard
// ---------------------------------------------------------------------------

class _LocationCardShowcasePage extends StatefulWidget {
  const _LocationCardShowcasePage();

  @override
  State<_LocationCardShowcasePage> createState() =>
      _LocationCardShowcasePageState();
}

class _LocationCardShowcasePageState extends State<_LocationCardShowcasePage> {
  LocationStatus _status = LocationStatus.available;
  String _lastTap = 'nenhum';

  void _handleTap(String name) {
    setState(() => _lastTap = name);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Abrir detalhes de $name')));
  }

  @override
  Widget build(BuildContext context) {
    return _ShowcaseScaffold(
      title: 'LocationCard',
      children: [
        Text('Último card tocado: $_lastTap', style: AppTypography.label),
        const SizedBox(height: AppSpacing.md),
        _Section('Todos os status', [
          LocationCard(
              name: 'Laboratório 204',
              block: 'B',
              floor: 2,
              status: LocationStatus.available,
              onTap: () => _handleTap('Laboratório 204')),
          LocationCard(
              name: 'Auditório Central',
              block: 'A',
              floor: 0,
              status: LocationStatus.occupied,
              onTap: () => _handleTap('Auditório Central')),
          LocationCard(
              name: 'Biblioteca',
              block: 'C',
              floor: 1,
              status: LocationStatus.closed,
              onTap: () => _handleTap('Biblioteca')),
          LocationCard(
              name: 'Sala 305',
              block: 'D',
              floor: 3,
              status: LocationStatus.maintenance,
              onTap: () => _handleTap('Sala 305')),
        ]),
        const _Section('Sem interação (onTap = null)', [
          LocationCard(
              name: 'Cantina',
              block: 'A',
              floor: 0,
              status: LocationStatus.available),
        ]),
        const _Section('Nome longo (ellipsis)', [
          LocationCard(
              name: 'Laboratório de Pesquisa Avançada em Computação Móvel',
              block: 'E',
              floor: 4,
              status: LocationStatus.occupied),
        ]),
        _Section('Alternar status ao vivo', [
          LocationCard(
              name: 'Sala 101', block: 'A', floor: 1, status: _status),
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final s in LocationStatus.values)
                ChoiceChip(
                  label: Text(s.label),
                  selected: _status == s,
                  onSelected: (_) => setState(() => _status = s),
                ),
            ],
          ),
        ]),
      ],
    );
  }
}
