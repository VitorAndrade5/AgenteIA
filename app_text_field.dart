// lib/app_text_field.dart
import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Validadores reutilizáveis para usar em [AppTextField.validator].
class AppValidators {
  AppValidators._();

  static String? required(String? value,
      {String message = 'Campo obrigatório'}) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  static String? minLength(String? value, int min) {
    if (value == null || value.trim().length < min) {
      return 'Mínimo de $min caracteres';
    }
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return regex.hasMatch(v) ? null : 'E-mail inválido';
  }
}

/// Campo de texto padrão do CampusNav.
///
/// Suporta: label, hint, ícone à esquerda ([prefixIcon]), ícone à direita
/// ([suffixIcon]), modo senha com botão mostrar/ocultar, validação,
/// estado desabilitado e erro externo ([errorText], ex.: resposta da API).
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.obscureText = false,
    this.enabled = true,
    this.keyboardType,
    this.textInputAction,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final String? helperText;

  /// Erro forçado externamente. Tem prioridade visual sobre o validator.
  final String? errorText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final bool obscureText;
  final bool enabled;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final AutovalidateMode autovalidateMode;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscured = widget.obscureText;

  OutlineInputBorder _border(Color color, {double width = 1.5}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  /// Ícone à direita: toggle de senha tem prioridade sobre [suffixIcon].
  Widget? _buildSuffix() {
    if (widget.obscureText) {
      return IconButton(
        tooltip: _obscured ? 'Mostrar senha' : 'Ocultar senha',
        icon: Icon(_obscured ? Icons.visibility_off : Icons.visibility),
        onPressed: widget.enabled
            ? () => setState(() => _obscured = !_obscured)
            : null,
      );
    }
    if (widget.suffixIcon != null) return Icon(widget.suffixIcon);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      enabled: widget.enabled,
      obscureText: _obscured,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      onChanged: widget.onChanged,
      autovalidateMode: widget.autovalidateMode,
      style: AppTypography.body.copyWith(
        color: widget.enabled ? AppColors.textPrimary : AppColors.textDisabled,
      ),
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        helperText: widget.helperText,
        errorText: widget.errorText,
        labelStyle: AppTypography.label,
        hintStyle: AppTypography.body.copyWith(color: AppColors.textDisabled),
        prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
        suffixIcon: _buildSuffix(),
        prefixIconColor: AppColors.textSecondary,
        suffixIconColor: AppColors.textSecondary,
        filled: true,
        fillColor: widget.enabled ? AppColors.surface : AppColors.disabledFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        enabledBorder: _border(AppColors.border),
        disabledBorder: _border(AppColors.border, width: 1),
        focusedBorder: _border(AppColors.primary, width: 2),
        errorBorder: _border(AppColors.error),
        focusedErrorBorder: _border(AppColors.error, width: 2),
      ),
    );
  }
}
