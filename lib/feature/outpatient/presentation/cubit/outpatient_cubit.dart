import '../../../../core/core.dart';
import '../../../../core/dashboard/dashboard_cubit.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../domain/usecase/get_outpatient_data_usecase.dart';
import '../mapper/outpatient_mapper.dart';
import 'outpatient_state.dart';

class OutpatientCubit extends DashboardCubit<OutpatientState> {
  final GetOutpatientDataUseCase _getData;

  OutpatientCubit(this._getData) : super(const OutpatientState());

  @override
  OutpatientState withChartsLoading() => state.copyWith(
        consultationTypes: const CardLoading(),
        statusDistribution: const CardLoading(),
      );

  @override
  Future<OutpatientState> fetch() async {
    final result = await _getData(const NoParams());
    return result.when(
      success: OutpatientMapper.toState,
      error: (f) => state.copyWith(
        consultationTypes: CardError(message: f.message, onRetry: () { load(); }),
        statusDistribution:
            CardError(message: f.message, onRetry: () { load(); }),
      ),
    );
  }
}
