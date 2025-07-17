import 'package:ecommerce/cart/bloc/cart_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        return switch (state) {
          CartLoading() => Center(child: CircularProgressIndicator()),
          CartLoaded() => Text('Cart loaded'),
          CartError() => Text('Cart errors'),
        };
      },
    );
  }
}
