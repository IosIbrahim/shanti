import '../../../../core/core.dart';
import '../../../../core/dashboard/dashboard_cubit.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../domain/usecase/get_emergency_data_usecase.dart';
import '../mapper/emergency_mapper.dart';
import 'emergency_state.dart';

class EmergencyCubit extends DashboardCubit<EmergencyState> {
  final GetEmergencyDataUseCase _getData;

  EmergencyCubit(this._getData) : super(const EmergencyState());

  @override
  EmergencyState withChartsLoading() => state.copyWith(
        paymentTypes: const CardLoading(),
        nationalityDistribution: const CardLoading(),
      );

  @override
  Future<EmergencyState> fetch() async {
    final result = await _getData(const NoParams());
    return result.when(
      success: EmergencyMapper.toState,
      error: (f) => state.copyWith(
        paymentTypes: CardError(message: f.message, onRetry: () { load(); }),
        nationalityDistribution:
            CardError(message: f.message, onRetry: () { load(); }),
      ),
    );
  }
}
