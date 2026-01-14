import 'package:flutter/material.dart';
import 'package:chess/components/piece.dart';
import 'package:chess/values/color.dart';

class Square extends StatelessWidget {
  final bool isWhite;
  final ChessPiece? piece;
  final bool isSelected;
  final bool isValidMove;
  final bool isInCheck; // NEW
  final void Function()? onTap;

  const Square({
    super.key,
    required this.isWhite,
    required this.piece,
    required this.isSelected,
    required this.onTap,
    required this.isValidMove,
    this.isInCheck = false, // default false
  });

  @override
  Widget build(BuildContext context) {
    final Color baseColor = isWhite ? foregroundColor! : backgroundColor!;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: baseColor, // keep board color visible
        child: Stack(
          children: [
            // selected highlight (semi transparent)
            if (isSelected)
              Container(color: Colors.green.withValues(alpha: 0.50)),

            // valid move dot for empty squares
            if (isValidMove && piece == null)
              Center(
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(176, 45, 40, 40).withValues(alpha: 0.75),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

            // capture highlight (border)
            if (isValidMove && piece != null)
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.redAccent, width: 3),
                ),
              ),

            // KING-in-CHECK overlay (stronger red border)
            if (piece?.type == ChessPieceType.king && isInCheck)
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.redAccent, width: 4),
                ),
              ),

            // piece image
            if (piece != null)
              Center(
                child: Image.asset(
                  piece!.imagePath,
                  color: piece!.isWhite ? Colors.white : Colors.black,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
