import 'package:bloc/bloc.dart';
import 'package:lavendera/core/error/api_exception.dart';
import 'package:lavendera/features/subscription/domain/entities/subscription.dart';
import 'package:lavendera/features/subscription/domain/usecases/get_subscription_use_case.dart';
import 'package:meta/meta.dart';

part 'subscription_event.dart';
part 'subscription_state.dart';

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  final GetSubscriptionUseCase _getSubscriptionUseCase;
  SubscriptionBloc({required this._getSubscriptionUseCase})
    : super(SubscriptionInitial()) {
    on<GetSubscriptionEvent>((event, emit) async {
      emit(SubscriptionLoading());
      try {
        final subscription = await _getSubscriptionUseCase.call();
        emit(SubscriptionLoaded(subscription: subscription));
      } on ApiException {
        emit(SubscriptionError(message: "Gagal memuat data subscription akun"));
      } catch (e) {
        emit(SubscriptionError(message: "Gagal memuat data subscription akun"));
      }
    });
  }
}
