import 'dart:math' show min;

import '../../../../core/core.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/dash_icons.dart';
import '../../../../core/widgets/dashboard/status_item.dart';
import '../../domain/entity/outpatient_data.dart';
import '../cubit/outpatient_state.dart';

/// Pure presentation mapper: turns the [OutpatientData] domain entity into the
/// chart-ready [OutpatientState].
class OutpatientMapper {
  const OutpatientMapper._();

  // Position-based icon/colour config for the 5 outpatient status types.
  static const _statusIcons = [
    DashIcons.newArrival, DashIcons.hourglass, DashIcons.cancel,
    DashIcons.followUp, DashIcons.apology,
  ];
  static const _statusColors = [
    AppColors.green, AppColors.amber, AppColors.coral,
    AppColors.purple, AppColors.pink,
  ];
  static const _statusColorEnds = [
    AppColors.greenDark, AppColors.amberDark, AppColors.coralDark,
    AppColors.purpleDark, AppColors.pinkDark,
  ];

  static OutpatientState toState(OutpatientData data) {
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

    final barItems = [
      for (var i = 0; i < statusCount; i++)
        BarItem(
          data.statusBreakdown[i].label,
          data.statusBreakdown[i].count.toDouble(),
          _statusColors[i],
        ),
    ];

    return OutpatientState(
      totalToday: data.totalToday,
      cashCount: data.cashSummary,
      creditCount: data.creditSummary,
      consultationTypes: CardData([
        DonutSegment(label: 'Cash', value: data.cashConsultations.toDouble(), color: AppColors.green),
        DonutSegment(label: 'Credit', value: data.creditConsultations.toDouble(), color: AppColors.purple),
      ]),
      statusBreakdown: statusItems,
      statusDistribution: CardData(barItems),
    );
  }
}
