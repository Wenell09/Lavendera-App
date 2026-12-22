import 'package:bloc/bloc.dart';
import 'package:lavendera/core/error/api_exception.dart';
import 'package:lavendera/features/subscription/domain/entities/plans.dart';
import 'package:lavendera/features/subscription/domain/usecases/get_plans_use_case.dart';
import 'package:meta/meta.dart';

part 'plans_event.dart';
part 'plans_state.dart';

class PlansBloc extends Bloc<PlansEvent, PlansState> {
  final GetPlansUseCase getPlansUseCase;
  PlansBloc({required this.getPlansUseCase}) : super(PlansInitial()) {
    on<GetPlansEvent>((event, emit) async {
      emit(PlansLoading());
      try {
        final plans = await getPlansUseCase.call();
        emit(PlansLoaded(plans: plans));
      } on ApiException {
        emit(PlansError());
      } catch (e) {
        emit(PlansError());
      }
    });
  }
}
