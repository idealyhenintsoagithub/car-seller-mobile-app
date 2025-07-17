import 'package:ecommerce/cart/modele/cart.dart';
import 'package:ecommerce/repository/cart_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_events.dart';

part 'cart_state.dart';

class CartBloc extends Bloc<CartEvents, CartState> {
  CartBloc({required this.cartRepository}) : super(CartLoading()) {
    on<CartStarted>(onCartStarted);
  }

  final CartRepository cartRepository;

  Future<void> onCartStarted(CartEvents event, Emitter<CartState> emit) async {
    try {
      final cart = await cartRepository.loadCart();
      emit(CartLoaded(cart));
    } catch (e) {
      emit(CartError());
    }
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    print('Product bloc have errors');
    print('$error, $stackTrace');
    super.onError(error, stackTrace);
  }
}
