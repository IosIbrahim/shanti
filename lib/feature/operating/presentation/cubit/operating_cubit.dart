import '../../../../core/core.dart';
import '../../../../core/dashboard/dashboard_cubit.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../domain/usecase/get_operating_data_usecase.dart';
import '../mapper/operating_mapper.dart';
import 'operating_state.dart';

class OperatingCubit extends DashboardCubit<OperatingState> {
  final GetOperatingDataUseCase _getData;

  OperatingCubit(this._getData) : super(const OperatingState());

  @override
  OperatingState withChartsLoading() =>
      state.copyWith(overallPayment: const CardLoading());

  @override
  Future<OperatingState> fetch() async {
    final result = await _getData(const NoParams());
    return result.when(
      success: OperatingMapper.toState,
      error: (f) => state.copyWith(
        overallPayment:
            CardError(message: f.message, onRetry: () { load(); }),
      ),
    );
  }
}
