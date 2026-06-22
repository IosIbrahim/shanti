import '../../../../core/core.dart';
import '../../../../core/dashboard/dashboard_cubit.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../domain/entity/hr_data.dart';
import '../../domain/usecase/get_hr_data_usecase.dart';
import 'hr_state.dart';

class HrCubit extends DashboardCubit<HrState> {
  final GetHrDataUseCase _getData;

  HrCubit(this._getData) : super(const HrState());

  // Cyclic colour palette applied to staff categories by position.
  static const _categoryColors = [
    AppColors.green, AppColors.purple, AppColors.amber, AppColors.blue,
    AppColors.pink, AppColors.coral,
  ];

  @override
  HrState withChartsLoading() =>
      state.copyWith(staffByCategory: const CardLoading());

  @override
  Future<HrState> fetch() async {
    final result = await _getData(const NoParams());
    return result.when(
      success: _toState,
      error: (f) => state.copyWith(
        staffByCategory: CardError(message: f.message, onRetry: () { load(); }),
      ),
    );
  }

  HrState _toState(HrData data) => HrState(
        totalStaff: data.totalStaff,
        doctors: data.doctors,
        nursing: data.nursing,
        staffByCategory: CardData([
          for (var i = 0; i < data.staffCategories.length; i++)
            DonutSegment(
              label: data.staffCategories[i].label,
              value: data.staffCategories[i].count.toDouble(),
              color: _categoryColors[i % _categoryColors.length],
            ),
        ]),
      );
}
