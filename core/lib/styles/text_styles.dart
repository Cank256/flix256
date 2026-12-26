import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

final TextStyle kHeading5 =
    GoogleFonts.poppins(fontSize: 23, fontWeight: FontWeight.w400);
final TextStyle kHeading6 = GoogleFonts.poppins(
    fontSize: 19, fontWeight: FontWeight.w500, letterSpacing: 0.15);
final TextStyle kSubtitle = GoogleFonts.poppins(
    fontSize: 15, fontWeight: FontWeight.w400, letterSpacing: 0.15);
final TextStyle kBodyText = GoogleFonts.poppins(
    fontSize: 13, fontWeight: FontWeight.w400, letterSpacing: 0.25);

final kTextTheme = TextTheme(
  headlineSmall: kHeading5,
  headlineMedium: kHeading6,
  titleMedium: kSubtitle,
  bodyMedium: kBodyText,
);
