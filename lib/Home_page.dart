import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:tetrisgame/piece.dart';
import 'package:tetrisgame/pixel.dart';
import 'package:tetrisgame/value.dart';

List<List<Tetromino?>> gameBoard = List.generate(
  colmnlength,
  (i) => List.generate(rowlength, (j) => null),
);

class gameboard extends StatefulWidget {
  const gameboard({super.key});

  @override
  State<gameboard> createState() => _gameboardState();
}

class _gameboardState extends State<gameboard> {
  Piece currentpiece = Piece(type: Tetromino.O);
  int currentscore = 0;
  bool gameisover = false;
  @override
  void initState() {
    super.initState();

    startGame();
  }

  void startGame() {
    currentpiece.initieniledPiece();
    Duration framRate = const Duration(milliseconds: 400);
    gameloop(framRate);
  }

  void gameloop(Duration framRate) {
    Timer.periodic(framRate, (timer) {
      setState(() {
        clearLines();
        if (checkcollecsion(Direction.down)) {
          checklanding();
        } else {
          currentpiece.movepiece(Direction.down);
        }
        if (gameisover == true) {
          timer.cancel();
          gameovermssgDailog();
        }
      });
    });
  }

  void gameovermssgDailog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Game Over'),
        content: Text('Your Score is: $currentscore'),
        actions: [
          TextButton(
            onPressed: () {
              restGame();
              Navigator.pop(context);
            },
            child: Text('Play Again'),
          ),
        ],
      ),
    );
  }

  void restGame() {
    gameBoard = List.generate(
      colmnlength,
      (i) => List.generate(rowlength, (j) => null),
    );
    gameisover = false;
    currentscore = 0;
    createNewpiece();
    startGame();
  }

  bool checkcollecsion(Direction direction) {
    for (var i = 0; i < currentpiece.position.length; i++) {
      int row = (currentpiece.position[i] / rowlength).floor();
      int col = currentpiece.position[i] % rowlength;

      if (direction == Direction.left) {
        col -= 1;
      } else if (direction == Direction.right) {
        col += 1;
      } else if (direction == Direction.down) {
        row += 1;
      }

      if (row >= colmnlength || col < 0 || col >= rowlength) {
        return true;
      }

      if (row >= 0 && gameBoard[row][col] != null) {
        return true;
      }
    }
    return false;
  }

  void checklanding() {
    if (checkcollecsion(Direction.down)) {
      for (var i = 0; i < currentpiece.position.length; i++) {
        int row = (currentpiece.position[i] / rowlength).floor();
        int col = (currentpiece.position[i] % rowlength);
        if (row >= 0 && col >= 0) {
          // if (row >= 0 && row < colmnlength && col >= 0 && col < rowlength) {
          gameBoard[row][col] = currentpiece.type;
        }
      }
      createNewpiece();
    }
  }

  void createNewpiece() {
    Random rand = Random();
    Tetromino randtype =
        Tetromino.values[rand.nextInt(Tetromino.values.length)];
    currentpiece = Piece(type: randtype);
    currentpiece.initieniledPiece();

    if (isGameover()) {
      gameisover = true;
    }
  }

  void rotatingLeft() {
    if (!checkcollecsion(Direction.left)) {
      setState(() {
        currentpiece.movepiece(Direction.left);
      });
    }

    if (isGameover()) {
      gameisover = true;
    }
  }

  void rotatingRight() {
    if (!checkcollecsion(Direction.right)) {
      setState(() {
        currentpiece.movepiece(Direction.right);
      });
    }
  }

  void rotatingPieces() {
    setState(() {
      currentpiece.rotationpiecs();
    });
  }

  void clearLines() {
    for (int row = colmnlength - 1; row >= 0; row--) {
      bool fullRow = true;

      for (int col = 0; col < rowlength; col++) {
        if (gameBoard[row][col] == null) {
          fullRow = false;
          break;
        }
      }

      if (fullRow) {
        for (int r = row; r > 0; r--) {
          gameBoard[r] = List.from(gameBoard[r - 1]);
        }

        gameBoard[0] = List.generate(rowlength, (index) => null);

        row++;

        currentscore++;
      }
    }
  }

  bool isGameover() {
    for (var col = 0; col < rowlength; col++) {
      if (gameBoard[0][col] != null) {
        return true;
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              itemCount: rowlength * colmnlength,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: rowlength,
              ),
              itemBuilder: (context, index) {
                int row = (index / rowlength).floor();
                int col = (index % rowlength);
                if (currentpiece.position.contains(index)) {
                  return Pixel(color: currentpiece.color, child: index);
                } else if (gameBoard[row][col] != null) {
                  final Tetromino? tetrominoType = gameBoard[row][col];
                  return Pixel(
                    child: '',
                    color: tetrominoColors[tetrominoType],
                  );
                } else {
                  return Pixel(color: Colors.grey, child: index);
                }
              },
            ),
          ),

          Text(
            'Score: ${currentscore.toString()}',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: () {
                  rotatingLeft();
                },
                icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
              ),
              IconButton(
                onPressed: () {
                  rotatingPieces();
                },
                icon: Icon(Icons.rotate_right, color: Colors.white),
              ),
              IconButton(
                onPressed: () {
                  rotatingRight();
                },
                icon: Icon(Icons.arrow_forward_ios, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 180),
        ],
      ),
    );
  }
}
