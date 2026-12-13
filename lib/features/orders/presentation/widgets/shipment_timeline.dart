import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/theme_context.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/order_enums.dart';
import 'order_l10n.dart';

/// Где статус находится относительно текущего.
enum TimelineStage { done, current, upcoming }

/// Вертикальная лента всех 8 статусов отправления. Свой виджет, без
/// библиотек: слева кружок и линия к следующему статусу, справа название,
/// время и данные статуса.
///
/// - пройденные — кружок с галочкой цвета «успех»;
/// - текущий — кольцо основного цвета, название жирным; для «Ожидает
///   покупателя» крупно код получения;
/// - будущие — пустой серый кружок, без даты и данных.
class ShipmentTimeline extends StatelessWidget {
  const ShipmentTimeline({super.key, required this.shipment});

  final Shipment shipment;

  /// Стадия статуса [status] у [shipment]. Вручённое отправление
  /// пройдено целиком: текущего и будущих статусов у него нет.
  static TimelineStage stageOf(Shipment shipment, ShipmentStatus status) {
    if (shipment.isDelivered) return TimelineStage.done;
    final int current = shipment.status.index;
    if (status.index < current) return TimelineStage.done;
    if (status.index == current) return TimelineStage.current;
    return TimelineStage.upcoming;
  }

  @override
  Widget build(BuildContext context) {
    const List<ShipmentStatus> statuses = ShipmentStatus.values;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (int i, ShipmentStatus status) in statuses.indexed)
          _TimelineStep(
            key: ValueKey(status),
            status: status,
            stage: stageOf(shipment, status),
            entry: shipment.entryFor(status),
            // Линия к следующему статусу «пройдена», если он уже наступил.
            lineDone:
                i + 1 < statuses.length &&
                stageOf(shipment, statuses[i + 1]) != TimelineStage.upcoming,
            isLast: i == statuses.length - 1,
          ),
      ],
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    super.key,
    required this.status,
    required this.stage,
    required this.entry,
    required this.lineDone,
    required this.isLast,
  });

  final ShipmentStatus status;
  final TimelineStage stage;
  final ShipmentHistoryEntry? entry;
  final bool lineDone;
  final bool isLast;

  static const double _indicatorWidth = 28;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final Color doneColor = context.appColors.success;
    final ShipmentHistoryEntry? entry = stage == TimelineStage.upcoming
        ? null
        : this.entry;

    final TextStyle? titleStyle = switch (stage) {
      TimelineStage.done => theme.textTheme.titleSmall,
      TimelineStage.current => theme.textTheme.titleMedium?.copyWith(
        color: scheme.primary,
        fontWeight: FontWeight.bold,
      ),
      TimelineStage.upcoming => theme.textTheme.titleSmall?.copyWith(
        color: scheme.outline,
      ),
    };
    final TextStyle? muted = theme.textTheme.bodySmall?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    final String stageLabel = switch (stage) {
      TimelineStage.done => l10n.shipmentStepDone,
      TimelineStage.current => l10n.shipmentStepCurrent,
      TimelineStage.upcoming => l10n.shipmentStepUpcoming,
    };
    final ShipmentStatusDetails? details = entry?.details;

    // IntrinsicHeight: линия слева тянется на всю высоту текста справа.
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: _indicatorWidth,
            child: Column(
              children: [
                Semantics(
                  label: stageLabel,
                  child: _Indicator(stage: stage, doneColor: doneColor),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: lineDone ? doneColor : scheme.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(shipmentStatusTitle(l10n, status), style: titleStyle),
                  if (entry != null)
                    Text(l10n.shipmentStatusTime(entry.at), style: muted),
                  if (details != null)
                    for (final String line in shipmentDetailLines(
                      l10n,
                      details,
                    ))
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(line, style: theme.textTheme.bodyMedium),
                      ),
                  if ((stage, details)
                      case (
                        TimelineStage.current,
                        AwaitingCustomerDetails(:final pickupCode),
                      )
                      when pickupCode.isNotEmpty)
                    _PickupCode(code: pickupCode),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Кружок статуса.
class _Indicator extends StatelessWidget {
  const _Indicator({required this.stage, required this.doneColor});

  final TimelineStage stage;
  final Color doneColor;

  static const double _size = 22;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      key: ValueKey('timeline-${stage.name}'),
      width: _size,
      height: _size,
      child: switch (stage) {
        TimelineStage.done => DecoratedBox(
          decoration: BoxDecoration(color: doneColor, shape: BoxShape.circle),
          child: Icon(Icons.check, size: 14, color: scheme.surface),
        ),
        // Кольцо: толстая граница основного цвета и точка в центре.
        TimelineStage.current => DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: scheme.primary, width: 3),
          ),
          child: Center(
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: scheme.primary,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        TimelineStage.upcoming => Padding(
          padding: const EdgeInsets.all(3),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: scheme.outlineVariant, width: 2),
            ),
          ),
        ),
      },
    );
  }
}

/// Крупный код получения: его показывают на кассе или курьеру.
class _PickupCode extends StatelessWidget {
  const _PickupCode({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      key: const ValueKey('pickup-code'),
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.shipmentPickupCode,
            style: theme.textTheme.labelLarge?.copyWith(
              color: scheme.onPrimaryContainer,
            ),
          ),
          Text(
            code,
            style: theme.textTheme.displaySmall?.copyWith(
              color: scheme.onPrimaryContainer,
              fontWeight: FontWeight.bold,
              letterSpacing: 6,
            ),
          ),
        ],
      ),
    );
  }
}
