import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Uppercase titles with a pixel / dot-matrix feel (Silkscreen).
class DotMatrixTitle extends StatelessWidget {
  const DotMatrixTitle(
    this.text, {
    super.key,
    this.fontSize = 14,
    this.color = Colors.white,
    this.letterSpacing = 2,
  });

  final String text;
  final double fontSize;
  final Color color;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: GoogleFonts.silkscreen(
        fontSize: fontSize,
        color: color,
        letterSpacing: letterSpacing,
        height: 1.2,
      ),
    );
  }
}