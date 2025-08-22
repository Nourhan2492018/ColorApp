import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hello/features/home/color_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ColorCubit, ColorState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: state.backgroundColor,
          body: InkWell(
            onTap: () {
              context.read<ColorCubit>().changeColor();
            },
            child: Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Hello there',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Random Dark Color'),
                      const SizedBox(width: 16),
                      Switch(
                        value: state.colorMode == ColorMode.light,
                        onChanged: (value) {
                          if (value) {
                            context.read<ColorCubit>().setColorMode(
                              ColorMode.light,
                            );
                          } else {
                            context.read<ColorCubit>().setColorMode(
                              ColorMode.dark,
                            );
                          }
                        },
                        //activeColor: const Color.fromARGB(255, 198, 223, 243),
                        //inactiveThumbColor: const Color.fromARGB(255, 198, 223, 243),
                        activeTrackColor: Colors.blue.withOpacity(0.5),
                        inactiveTrackColor: Colors.blue.withOpacity(0.5),
                      ),
                      const SizedBox(width: 16),
                      const Text('Random Light Color'),
                    ],
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ColorCubit>().resetToWhite();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    child: const Text('Reset'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
