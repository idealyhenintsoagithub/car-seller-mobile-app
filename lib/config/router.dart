import 'dart:developer';

import 'package:ecommerce/cart/views/cart_view.dart';
import 'package:ecommerce/config/route.dart';
import 'package:ecommerce/home/home.dart';
import 'package:ecommerce/product/views/product_by_brand.dart';
import 'package:ecommerce/product/views/product_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: homeRoute,
      name: homeRouteName,
      builder: (context, state) => Home(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        inspect(state);
        return Scaffold(
          body: Container(margin: EdgeInsets.all(8.0), child: child),
          appBar: AppBar(
            title: Text(
              'Car-seller',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontStyle: FontStyle.italic),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.notification_add_outlined),
              ),
            ],
          ),
          floatingActionButton: Card(
            elevation: 16.0,
            margin: EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {
                    context.go(productRoute);
                  },
                  icon: Icon(
                    state.matchedLocation == productRoute
                        ? Icons.home
                        : Icons.home_outlined,
                    color:
                        state.matchedLocation == productRoute
                            ? Theme.of(context).colorScheme.tertiary
                            : null,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    context.go(cartRoute);
                  },
                  icon: Icon(
                    state.matchedLocation == cartRoute
                        ? Icons.shopping_bag
                        : Icons.shopping_bag_outlined,
                    color:
                        state.matchedLocation == cartRoute
                            ? Theme.of(context).colorScheme.tertiary
                            : null,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.favorite_outline),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.account_circle_outlined),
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
          path: productByBrandRoute,
          name: productByBrandName,
          builder: (context, state) => ProductByBrand(),
        ),
      ],
    ),
  ],
);
