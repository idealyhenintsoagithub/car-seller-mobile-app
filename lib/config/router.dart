import 'dart:developer';

import 'package:ecommerce/account/views/account_view.dart';
import 'package:ecommerce/brand/views/brand_products.dart';
import 'package:ecommerce/brand/views/brands_list.dart';
import 'package:ecommerce/cart/views/cart_view.dart';
import 'package:ecommerce/config/route.dart';
import 'package:ecommerce/favoris/views/favoris_view.dart';
import 'package:ecommerce/home/home.dart';
import 'package:ecommerce/product/views/product_by_brand.dart';
import 'package:ecommerce/product/views/product_details.dart';
import 'package:ecommerce/product/views/product_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

ButtonStyle getButtonStyle(
  GoRouterState state,
  BuildContext context,
  String routeToCheck,
) {
  return ButtonStyle(
    backgroundColor: WidgetStatePropertyAll<Color>(
      state.matchedLocation.split('/')[1] == routeToCheck.split('/')[1]
          ? Theme.of(context).colorScheme.tertiary
          : Theme.of(context).colorScheme.primary,
    ),
    iconColor: WidgetStatePropertyAll<Color>(
      state.matchedLocation.split('/')[1] == routeToCheck.split('/')[1]
          ? Theme.of(context).colorScheme.primary
          : Theme.of(context).colorScheme.onPrimary,
    ),
  );
}

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: homeRoute,
      name: homeRouteName,
      builder: (context, state) => Home(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return Scaffold(
          body: Container(margin: EdgeInsets.all(8.0), child: child),
          floatingActionButton: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32.0),
              color: Theme.of(context).colorScheme.primary,
              border: Border.all(color: Theme.of(context).colorScheme.outline),
            ),
            margin: EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: IconButton(
                    style: getButtonStyle(state, context, productRoute),
                    onPressed: () {
                      context.go(productRoute);
                    },
                    icon: Icon(
                      state.matchedLocation == productRoute
                          ? Icons.home
                          : Icons.home_outlined,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: IconButton(
                    style: getButtonStyle(state, context, cartRoute),
                    onPressed: () {
                      context.go(cartRoute);
                    },
                    icon: Icon(Icons.shopping_bag_outlined),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: IconButton(
                    style: getButtonStyle(state, context, favorisRoute),
                    onPressed: () {
                      context.go(favorisRoute);
                    },
                    icon: Icon(Icons.favorite_outline),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: IconButton(
                    style: getButtonStyle(state, context, accountRoute),
                    onPressed: () {
                      context.go(accountRoute);
                    },
                    icon: Icon(Icons.account_circle_outlined),
                  ),
                ),
              ],
            ),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
        );
      },
      routes: [
        GoRoute(
          path: productRoute,
          name: productRouteName,
          builder: (context, state) => ProductView(),
        ),
        GoRoute(
          path: cartRoute,
          name: cartRouteName,
          builder: (context, state) => CartView(),
        ),
        GoRoute(
          path: productDetailsRoute,
          name: productDetailsName,
          builder: (context, state) {
            return ProductDetails(
              productId: state.pathParameters['productId'] ?? '1',
            );
          },
        ),
        GoRoute(
          path: brandsRoute,
          name: brandsRouteName,
          builder: (context, state) {
            return BrandsList();
          },
        ),
        GoRoute(
          path: favorisRoute,
          name: favorisRouteName,
          builder: (context, state) {
            return FavorisView();
          },
        ),
        GoRoute(
          path: accountRoute,
          name: accountRouteName,
          builder: (context, state) {
            return AccountView();
          },
        ),
        GoRoute(
          path: brandProductRoute,
          name: brandProductsRouteName,
          builder: (context, state) {
            return BrandProducts(
              brand: state.pathParameters['brandName'] ?? '',
            );
          },
        ),
      ],
    ),
  ],
);
