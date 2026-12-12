import 'package:flutter/widgets.dart';

/// Every Font Awesome glyph the site uses, as plain `IconData` constants.
///
/// Flutter's icon tree-shaker (const_finder) subsets the Font Awesome fonts to
/// the `IconData` constants it can find in the compiled kernel. Icons reached
/// through `FontAwesomeIcons.x.data` in non-const widgets were not being seen,
/// so their glyphs were stripped and rendered as tofu boxes in release builds.
/// This list pins the exact code points so the subset always contains them.
///
/// Regenerate after adding icons (names come from `FontAwesomeIcons.*` usages):
///   grep -rhoE "FontAwesomeIcons\.[a-zA-Z0-9]+" lib | sort -u
const List<IconData> faIconsKeepAlive = [
  IconData(0xf17b, fontFamily: 'FontAwesomeBrands', fontPackage: 'font_awesome_flutter'), // android
  IconData(0xf370, fontFamily: 'FontAwesomeBrands', fontPackage: 'font_awesome_flutter'), // appStoreIos
  IconData(0xf179, fontFamily: 'FontAwesomeBrands', fontPackage: 'font_awesome_flutter'), // apple
  IconData(0xf061, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // arrowRight
  IconData(0xf021, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // arrowsRotate
  IconData(0xf559, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // award
  IconData(0xf49e, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // boxOpen
  IconData(0xf0b1, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // briefcase
  IconData(0xf133, fontFamily: 'FontAwesomeRegular', fontPackage: 'font_awesome_flutter'), // calendar
  IconData(0xf201, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // chartLine
  IconData(0xf00c, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // check
  IconData(0xf058, fontFamily: 'FontAwesomeRegular', fontPackage: 'font_awesome_flutter'), // circleCheck
  IconData(0xf06a, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // circleExclamation
  IconData(0xf121, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // code
  IconData(0xf1b3, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // cubes
  IconData(0xe693, fontFamily: 'FontAwesomeBrands', fontPackage: 'font_awesome_flutter'), // dartLang
  IconData(0xf542, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // diagramProject
  IconData(0xf0e0, fontFamily: 'FontAwesomeRegular', fontPackage: 'font_awesome_flutter'), // envelope
  IconData(0xf06e, fontFamily: 'FontAwesomeRegular', fontPackage: 'font_awesome_flutter'), // eye
  IconData(0xf56d, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // fileArrowDown
  IconData(0xf06d, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // fire
  IconData(0xe694, fontFamily: 'FontAwesomeBrands', fontPackage: 'font_awesome_flutter'), // flutter
  IconData(0xf09b, fontFamily: 'FontAwesomeBrands', fontPackage: 'font_awesome_flutter'), // github
  IconData(0xf0ac, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // globe
  IconData(0xf3ab, fontFamily: 'FontAwesomeBrands', fontPackage: 'font_awesome_flutter'), // googlePlay
  IconData(0xf19d, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // graduationCap
  IconData(0xf21e, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // heartPulse
  IconData(0xf252, fontFamily: 'FontAwesomeRegular', fontPackage: 'font_awesome_flutter'), // hourglassHalf
  IconData(0xf5fd, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // layerGroup
  IconData(0xf0eb, fontFamily: 'FontAwesomeRegular', fontPackage: 'font_awesome_flutter'), // lightbulb
  IconData(0xf0e1, fontFamily: 'FontAwesomeBrands', fontPackage: 'font_awesome_flutter'), // linkedinIn
  IconData(0xf3c5, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // locationDot
  IconData(0xf023, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // lock
  IconData(0xf3cd, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // mobileScreenButton
  IconData(0xf1d8, fontFamily: 'FontAwesomeRegular', fontPackage: 'font_awesome_flutter'), // paperPlane
  IconData(0xf095, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // phone
  IconData(0xf2a0, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // phoneVolume
  IconData(0xf10d, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // quoteLeft
  IconData(0xf135, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // rocket
  IconData(0xf7d9, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // screwdriverWrench
  IconData(0xf071, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // triangleExclamation
  IconData(0xf09c, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // unlock
  IconData(0xf500, fontFamily: 'FontAwesomeSolid', fontPackage: 'font_awesome_flutter'), // userGroup
  IconData(0xf167, fontFamily: 'FontAwesomeBrands', fontPackage: 'font_awesome_flutter'), // youtube
];
