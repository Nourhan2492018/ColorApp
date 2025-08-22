import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hello/features/home/color_cubit.dart';
import 'package:hello/features/home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello App',
      home: BlocProvider(
        create: (context) => ColorCubit(),
        child: const HomeScreen(),
      ),
    );
  }
}
