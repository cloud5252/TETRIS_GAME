import 'package:flutter/material.dart';
import 'package:tetrisgame/value.dart';

import 'Home_page.dart';

class Piece {
  Tetromino type;
  List<int> position = [];
  int rowLength = 10;

  Piece({required this.type});

  Color get color {
    return tetrominoColors[type] ?? Colors.white;
  }

  void initieniledPiece() {
    switch (type) {
      case Tetromino.L:
        position = [-26, -16, -6, -5];
        break;
      case Tetromino.J:
        position = [-25, -15, -5, -6];
        break;
      case Tetromino.I:
        position = [-4, -5, -6, -7];
        break;
      case Tetromino.O:
        position = [-15, -16, -5, -6];
        break;
      case Tetromino.S:
        position = [-15, -14, -6, -5];
        break;
      case Tetromino.Z:
        position = [-17, -16, -6, -5];
        break;
      case Tetromino.T:
        position = [-26, -16, -6, -15];
        break;
      // ignore: unreachable_switch_default
      default:
    }
  }

  void movepiece(Direction dir) {
    switch (dir) {
      case Direction.down:
        for (int i = 0; i < position.length; i++) {
          position[i] += rowLength;
        }
        break;

      case Direction.left:
        for (int i = 0; i < position.length; i++) {
          position[i] -= 1;
        }
        break;

      case Direction.right:
        for (int i = 0; i < position.length; i++) {
          position[i] += 1;
        }
        break;
    }
  }

  int rotationstate = 0;

  void rotationpiecs() {
    List<int> newRotation = [];

    switch (type) {
      case Tetromino.L:
        switch (rotationstate) {
          case 0:
            newRotation = [
              position[1] - rowLength,
              position[1],
              position[1] + rowLength,
              position[1] + rowLength + 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 1:
            newRotation = [
              position[1] - 1,
              position[1],
              position[1] + 1,
              position[1] + rowLength - 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 2:
            newRotation = [
              position[1] + rowLength,
              position[1],
              position[1] - rowLength,
              position[1] - rowLength - 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 3:
            newRotation = [
              position[1] - rowLength + 1,
              position[1],
              position[1] + 1,
              position[1] - 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = 0;
            }
            break;
        }
        break;
      case Tetromino.J:
        switch (rotationstate) {
          case 0:
            newRotation = [
              position[1] - rowLength,
              position[1],
              position[1] + rowLength,
              position[1] + rowLength - 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 1:
            newRotation = [
              position[1] - rowLength - 1,
              position[1],
              position[1] - 1,
              position[1] + 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 2:
            newRotation = [
              position[1] - rowLength - 1,
              position[1] - rowLength,
              position[1],
              position[1] + rowLength,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 3:
            newRotation = [
              position[1] + 1,
              position[1],
              position[1] - 1,
              position[1] + rowLength + 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = 0;
            }
            break;
        }
        break;
      case Tetromino.I:
        switch (rotationstate) {
          case 0:
            newRotation = [
              position[1] - 1,
              position[1],
              position[1] + 1,
              position[1] + 2,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 1:
            newRotation = [
              position[1] - rowLength,
              position[1],
              position[1] + rowLength,
              position[1] + 2 * rowLength,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 2:
            newRotation = [
              position[1] + 1,
              position[1],
              position[1] - 1,
              position[1] - 2,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 3:
            newRotation = [
              position[1] + rowLength,
              position[1],
              position[1] - rowLength,
              position[1] - 2 * rowLength,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = 0;
            }
            break;
        }
        break;
      case Tetromino.O:
        break;
      case Tetromino.S:
        switch (rotationstate) {
          case 0:
            newRotation = [
              position[1],
              position[1] + 1,
              position[1] + rowLength - 1,
              position[1] + rowLength,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 1:
            newRotation = [
              position[0] - rowLength,
              position[0],
              position[0] + 1,
              position[0] + rowLength + 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 2:
            newRotation = [
              position[1],
              position[1] + 1,
              position[1] + rowLength - 1,
              position[1] + rowLength,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 3:
            newRotation = [
              position[0] - rowLength,
              position[0],
              position[0] + 1,
              position[0] + rowLength + 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = 0;
            }
            break;
        }
        break;
      case Tetromino.Z:
        {
          int rowLen = rowLength;
          int pivot = position[1];

          int getRow(int idx) => (idx / rowLen).floor();
          int getCol(int idx) => idx % rowLen;
          int toIndex(int r, int c) => r * rowLen + c;

          int pivotRow = getRow(pivot);
          int pivotCol = getCol(pivot);

          List<int> newRotation = [];

          for (int pos in position) {
            int row = getRow(pos) - pivotRow;
            int col = getCol(pos) - pivotCol;

            int newRow, newCol;
            if (rotationstate == 0) {
              newRow = -col + pivotRow;
              newCol = row + pivotCol;
            } else {
              newRow = -col + pivotRow;
              newCol = row + pivotCol;
            }

            newRotation.add(toIndex(newRow, newCol));
          }

          if (piecePositionIsValid(newRotation)) {
            position = newRotation;
            rotationstate = (rotationstate + 1) % 2;
          }
        }
        break;
      case Tetromino.T:
        switch (rotationstate) {
          case 0:
            newRotation = [
              position[2] - rowLength,
              position[2],
              position[2] + 1,
              position[2] + rowLength,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 1:
            newRotation = [
              position[1] - 1,
              position[1],
              position[1] + 1,
              position[1] + rowLength,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 2:
            newRotation = [
              position[1] - rowLength,
              position[1] - 1,
              position[1],
              position[1] + rowLength,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = (rotationstate + 1) % 4;
            }
            break;
          case 3:
            newRotation = [
              position[2] - rowLength,
              position[2] - 1,
              position[2],
              position[2] + 1,
            ];
            if (piecePositionIsValid(newRotation)) {
              position = newRotation;
              rotationstate = 0;
            }
            break;
        }

        break;
    }
  }

  bool positionIsvalid(int position) {
    int row = (position / rowLength).floor();
    int col = position % rowLength;
    if (row < 0 || col < 0 || gameBoard[row][col] != null) {
      return false;
    } else {
      return true;
    }
  }

  bool piecePositionIsValid(List<int> piecepositions) {
    bool firsColocupied = false;
    bool laseColocupied = false;
    for (int pos in piecepositions) {
      if (!positionIsvalid(pos)) {
        return false;
      }
      int col = pos % rowLength;
      if (col == 0) {
        firsColocupied = true;
      }
      if (col == rowLength - 1) {
        laseColocupied = true;
      }
    }
    return !(firsColocupied && laseColocupied);
  }
}
