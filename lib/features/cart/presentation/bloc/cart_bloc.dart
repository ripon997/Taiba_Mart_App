import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<UpdateCartQuantity>(_onUpdateQuantity);
    on<ClearCart>(_onClearCart);
  }

  Future<void> _onLoadCart(
      LoadCart event,
      Emitter<CartState> emit,
      ) async {
    emit(CartLoading());
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      emit(const CartLoaded(
        itemCount: 3,
        totalAmount: 150.00,
      ));
    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  Future<void> _onAddToCart(
      AddToCart event,
      Emitter<CartState> emit,
      ) async {
    // Add item to cart logic
  }

  Future<void> _onRemoveFromCart(
      RemoveFromCart event,
      Emitter<CartState> emit,
      ) async {
    // Remove item from cart logic
  }

  Future<void> _onUpdateQuantity(
      UpdateCartQuantity event,
      Emitter<CartState> emit,
      ) async {
    // Update quantity logic
  }

  Future<void> _onClearCart(
      ClearCart event,
      Emitter<CartState> emit,
      ) async {
    emit(const CartLoaded(itemCount: 0, totalAmount: 0));
  }
}