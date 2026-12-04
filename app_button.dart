// lib/design_system/app_button.dart
import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Variantes visuais do botão.
enum AppButtonVariant { primary, outline }

/// Botão padrão do CampusNav.
///
/// Estados:
/// - enabled:  [onPressed] != null e [isLoading] == false
/// - disabled: [onPressed] == null
/// - loading:  [isLoading] == true (mostra spinner e bloqueia toques)
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.expanded = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;

  /// Ícone opcional exibido à esquerda do texto.
  final IconData? icon;

  /// Se true, ocupa toda a largura disponível.
  final bool expanded;

  bool get _isDisabled => onPressed == null;
  bool get _isInteractive => !_isDisabled && !isLoading;

  @override
  Widget build(BuildContext context) {
    final isPrimary = variant == AppButtonVariant.primary;
    final borderRadius = BorderRadius.circular(AppRadius.md);

    // Cores resolvidas conforme variante + estado.
    final Color foreground = _isDisabled
        ? AppColors.textDisabled
        : (isPrimary ? AppColors.onPrimary : AppColors.primary);
    final Color background = _isDisabled
        ? (isPrimary ? AppColors.disabledFill : Colors.transparent)
        : (isPrimary ? AppColors.primary : Colors.transparent);
    final Color borderColor = isPrimary
        ? Colors.transparent
        : (_isDisabled ? AppColors.border : AppColors.primary);

    final Widget content = isLoading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(foreground),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: foreground),
                const SizedBox(width: AppSpacing.sm),
              ],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: AppTypography.button.copyWith(color: foreground),
                ),
              ),
            ],
          );

    return Semantics(
      button: true,
      enabled: _isInteractive,
      label: isLoading ? '$label, carregando' : label,
      child: SizedBox(
        width: expanded ? double.infinity : null,
        child: Material(
          color: background,
          borderRadius: borderRadius,
          child: InkWell(
            onTap: _isInteractive ? onPressed : null,
            borderRadius: borderRadius,
            child: Container(
              constraints: const BoxConstraints(minHeight: 48),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm + 4,
              ),
              decoration: BoxDecoration(
                borderRadius: borderRadius,
                border: Border.all(color: borderColor, width: 1.5),
              ),
              alignment: Alignment.center,
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}
