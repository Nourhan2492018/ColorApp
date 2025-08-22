import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum ColorMode { dark, light }

class ColorState {
  const ColorState({
    required this.backgroundColor,
    required this.colorMode,
  });

  final Color backgroundColor;
  final ColorMode colorMode;

  ColorState copyWith({
    Color? backgroundColor,
    ColorMode? colorMode,
  }) {
    return ColorState(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      colorMode: colorMode ?? this.colorMode,
    );
  }
}

class ColorCubit extends Cubit<ColorState> {
  ColorCubit() : super(const ColorState(
    backgroundColor: Colors.white,
    colorMode: ColorMode.light,
  ));

  final Random _random = Random();

  void changeColor() {
    switch (state.colorMode) {
      case ColorMode.dark:
        changeToDarkColor();
      case ColorMode.light:
        changeToLightColor();
    }
  }

  void resetToWhite() {
    emit(state.copyWith(
      backgroundColor: Colors.white,
      colorMode: ColorMode.light,
    ));
  }

  void changeToDarkColor() {
    final red = _random.nextInt(128);
    final green = _random.nextInt(128);
    final blue = _random.nextInt(128);
    
    final newColor = Color.fromRGBO(red, green, blue, 1.0);
    emit(state.copyWith(backgroundColor: newColor));
  }

  void changeToLightColor() {
    final red = 128 + _random.nextInt(128);
    final green = 128 + _random.nextInt(128);
    final blue = 128 + _random.nextInt(128);
    
    final newColor = Color.fromRGBO(red, green, blue, 1.0);
    emit(state.copyWith(backgroundColor: newColor));
  }

  void setColorMode(ColorMode mode) {
    emit(state.copyWith(colorMode: mode));
  }
}
