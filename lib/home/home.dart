import 'package:ecommerce/config/route.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color.fromRGBO(0, 0, 0, 0.8),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                'Car-seller',
                style: Theme.of(
                  context,
                ).textTheme.displayLarge!.copyWith(color: Colors.white),
              ),
              Expanded(child: Image(image: AssetImage('images/car.png'))),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'Find your dream cars',
                  style: Theme.of(
                    context,
                  ).textTheme.displayLarge!.copyWith(color: Colors.white),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(
                  'Find a variety of the car of your dreams at a price and quality premium',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: Colors.white),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: FilledButton(
                  onPressed: () {
                    context.go(productRoute);
                  },
                  style: ButtonStyle(
                    minimumSize: WidgetStatePropertyAll<Size>(
                      Size(MediaQuery.of(context).size.width - 32, 40),
                    ),
                  ),
                  child: Text(
                    "Let's get started",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontStyle: FontStyle.italic,
                      color: Theme.of(context).colorScheme.tertiary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
