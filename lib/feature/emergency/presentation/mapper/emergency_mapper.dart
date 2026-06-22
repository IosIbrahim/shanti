import 'dart:math' show min;

import '../../../../core/core.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/dash_icons.dart';
import '../../../../core/widgets/dashboard/status_item.dart';
import '../../domain/entity/emergency_data.dart';
import '../cubit/emergency_state.dart';

/// Pure presentation mapper: turns the [EmergencyData] domain entity into the
/// chart-ready [EmergencyState]. Kept out of the cubit so the cubit only
/// orchestrates the use case + loading/error lifecycle.
class EmergencyMapper {
  const EmergencyMapper._();

  // Position-based icon/colour config for the 5 ER status types.
  static const _statusIcons = [
    DashIcons.newArrival, DashIcons.hourglass, DashIcons.inTreatment,
    DashIcons.discharged, DashIcons.admitted,
  ];
  static const _statusColors = [
    AppColors.green, AppColors.amber, AppColors.teal,
    AppColors.purple, AppColors.red,
  ];
  static const _statusColorEnds = [
    AppColors.greenDark, AppColors.amberDark, AppColors.tealLight,
    AppColors.purpleDark, AppColors.redDark,
  ];
  static const _nationalityColors = [
    AppColors.green, AppColors.blue, AppColors.purple,
    AppColors.amber, AppColors.pink,
  ];

  static EmergencyState toState(EmergencyData data) {
    final statusCount = min(data.statusBreakdown.length, _statusIcons.length);
    final statusItems = List.generate(
      statusCount,
      (i) => StatusItem(
        label: data.statusBreakdown[i].label,
        value: data.statusBreakdown[i].count,
        iconAsset: _statusIcons[i],
        color: _statusColors[i],
        colorEnd: _statusColorEnds[i],
      ),
    );

    final nationals = data.nationalityBreakdown.take(5).toList();

    return EmergencyState(
      totalEr: data.totalEr,
      saudiCount: data.saudiCount,
      nonSaudiCount: data.nonSaudiCount,
      paymentTypes: CardData([
        DonutSegment(label: 'Cash', value: data.cashPayments.toDouble(), color: AppColors.blue),
        DonutSegment(label: 'Credit', value: data.creditPayments.toDouble(), color: AppColors.green),
      ]),
      statusBreakdown: statusItems,
      nationalityDistribution: CardData([
        for (var i = 0; i < nationals.length; i++)
          BarItem(
            nationals[i].name,
            nationals[i].count.toDouble(),
            _nationalityColors[i % _nationalityColors.length],
          ),
      ]),
    );
  }
}
