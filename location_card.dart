// lib/location_card.dart
import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Status visual de uma sala. Fica no Design System para manter o componente
/// independente da camada de domínio (o mapeamento é feito na feature).
enum LocationStatus { available, occupied, closed, maintenance }

extension LocationStatusX on LocationStatus {
  String get label {
    switch (this) {
      case LocationStatus.available:
        return 'Disponível';
      case LocationStatus.occupied:
        return 'Ocupada';
      case LocationStatus.closed:
        return 'Fechada';
      case LocationStatus.maintenance:
        return 'Manutenção';
    }
  }

  Color get foreground {
    switch (this) {
      case LocationStatus.available:
        return AppColors.success;
      case LocationStatus.occupied:
        return AppColors.warning;
      case LocationStatus.closed:
        return AppColors.textSecondary;
      case LocationStatus.maintenance:
        return AppColors.error;
    }
  }

  Color get background {
    switch (this) {
      case LocationStatus.available:
        return AppColors.successSoft;
      case LocationStatus.occupied:
        return AppColors.warningSoft;
      case LocationStatus.closed:
        return AppColors.neutralSoft;
      case LocationStatus.maintenance:
        return AppColors.errorSoft;
    }
  }
}

/// Chip pequeno que mostra o status de um local.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final LocationStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: status.background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        status.label,
        style: AppTypography.caption.copyWith(
          color: status.foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Card que exibe nome da sala, bloco, andar e status.
class LocationCard extends StatelessWidget {
  const LocationCard({
    super.key,
    required this.name,
    required this.block,
    required this.floor,
    required this.status,
    this.onTap,
  });

  final String name;
  final String block;

  /// Andar (0 = térreo).
  final int floor;
  final LocationStatus status;

  /// Se null, o card fica não-interativo.
  final VoidCallback? onTap;

  String get _floorLabel => floor == 0 ? 'Térreo' : '${floor}º andar';

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$name, bloco $block, $_floorLabel, ${status.label}',
      button: onTap != null,
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                // Ícone da sala
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const Icon(Icons.meeting_room_outlined,
                      color: AppColors.primary),
                ),
                const SizedBox(width: AppSpacing.md),
                // Informações textuais
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.title),
                      const SizedBox(height: AppSpacing.xs),
                      Text('Bloco $block • $_floorLabel',
                          style: AppTypography.label),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                StatusChip(status: status),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
