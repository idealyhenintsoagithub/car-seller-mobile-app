import 'dart:developer';

import 'package:ecommerce/brand/brand.dart';
import 'package:ecommerce/config/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_network/image_network.dart';

class BrandsList extends StatefulWidget {
  const BrandsList({super.key});

  @override
  State<BrandsList> createState() => _BrandsListState();
}

class _BrandsListState extends State<BrandsList> {
  int page = 1;
  ScrollController scrollController = ScrollController();
  bool loading = false;
  bool haveMore = true;

  @override
  void initState() {
    loading = true;
    super.initState();
    context.read<BrandBloc>().add(GetAllBrandsEvent());
    scrollController.addListener(() {
      inspect(scrollController.position.pixels);
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        inspect('should update');
        final state = context.read<BrandBloc>().state as BrandLoaded;

        inspect(state);
        if (state.hasMore) {
          context.read<BrandBloc>().add(GetAllBrandsEvent());
        }
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tout les marques',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<BrandBloc, BrandState>(
        builder: (context, state) {
          if (state is BrandLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state is BrandLoaded) {
            return GridView.builder(
              controller: scrollController,
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 80,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              shrinkWrap: true,
              itemCount: state.allBrands.length,
              itemBuilder: (context, index) {
                final brand = state.allBrands[index];
                return GestureDetector(
                  onTap: () {
                    context.go(
                      brandProductRoute.replaceAll(':brandName', brand.name),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color.fromARGB(255, 242, 242, 242),
                      ),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: EdgeInsets.all(4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IgnorePointer(
                          child: ImageNetwork(
                            image:
                                'http://localhost:8001/images/logos/original/${brand.logo}',
                            height: 50,
                            width: 50,
                            fitWeb: BoxFitWeb.contain,
                            fitAndroidIos: BoxFit.contain,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          if (state is BrandError) {
            return Text('Failed to load brands');
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}
