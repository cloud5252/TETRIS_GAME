import 'package:flutter/material.dart';

int rowlength = 10;
int colmnlength = 15;

enum Direction { left, right, down }

enum Tetromino { L, J, I, O, S, Z, T }

final Map<Tetromino, Color> tetrominoColors = {
  Tetromino.L: Colors.orange,
  Tetromino.J: Colors.blue,
  Tetromino.I: Colors.cyan,
  Tetromino.O: Colors.yellow,
  Tetromino.S: Colors.green,
  Tetromino.T: Colors.purple,
  Tetromino.Z: Colors.red,
};
