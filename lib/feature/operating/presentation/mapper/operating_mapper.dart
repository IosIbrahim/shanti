import 'package:flutter/material.dart' show Color;

import '../../../../core/core.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/dash_icons.dart';
import '../../../../core/widgets/dashboard/department_card.dart';
import '../../domain/entity/operating_data.dart';
import '../cubit/operating_state.dart';

/// Visual config for a department: icon + gradient colours.
typedef _DeptVisual = ({String icon, Color colorStart, Color colorEnd});

/// Pure presentation mapper: turns the [OperatingData] domain entity into the
/// chart-ready [OperatingState], including the backend-code → icon/colour map.
class OperatingMapper {
  const OperatingMapper._();

  static const _fallback = (
    icon: DashIcons.scissors,
    colorStart: AppColors.teal,
    colorEnd: AppColors.tealLight,
  );

  /// Maps the backend department code to its icon + gradient colours.
  static const Map<String, _DeptVisual> _deptVisuals = {
    'SURG': (
      icon: DashIcons.scissors,
      colorStart: AppColors.teal,
      colorEnd: AppColors.tealLight,
    ),
    'CATH': (
      icon: DashIcons.heart,
      colorStart: Color(0xFFFF5B5B),
      colorEnd: Color(0xFFE5342A),
    ),
    'ENDO': (
      icon: DashIcons.microscope,
      colorStart: Color(0xFF1FBFA8),
      colorEnd: Color(0xFF14A890),
    ),
  };

  static OperatingState toState(OperatingData data) => OperatingState(
        totalProcedures: data.totalProcedures,
        cash: data.cashPayments,
        credit: data.creditPayments,
        overallPayment: CardData([
          DonutSegment(label: 'Cash', value: data.cashPayments.toDouble(), color: AppColors.green),
          DonutSegment(label: 'Credit', value: data.creditPayments.toDouble(), color: AppColors.purple),
        ]),
        departments: data.departments.map(_toDeptData).toList(),
      );

  static DepartmentData _toDeptData(OperatingDeptEntry dept) {
    final visual = _deptVisuals[dept.deptCode.toUpperCase()] ?? _fallback;
    return DepartmentData(
      name: dept.name,
      iconAsset: visual.icon,
      iconColor: visual.colorStart,
      iconColorEnd: visual.colorEnd,
      total: dept.total,
      totalLabel: dept.totalLabel,
      cash: dept.cash,
      credit: dept.credit,
      completed: dept.completed,
      pending: dept.pending,
      cancelled: dept.cancelled,
    );
  }
}
