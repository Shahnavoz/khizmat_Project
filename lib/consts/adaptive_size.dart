import 'package:flutter/widgets.dart';

class AdaptiveSize {
  final BuildContext context;
  late final double screenWidth;
  late final double screenHeight;
  //Heights
  late final double height300;
  late final double height100;
  late final double height45;
  late final double height50;
  late final double height35;
  late final double height25;
  late final double height20;
  late final double height10;
  late final double height0;
  late final double height8;
  late final double height18;
  late final double height15;

  //Width
  late final double width200;
  late final double width25;
  late final double width20;
  late final double width30;
  late final double width50;
  late final double width65;
  late final double width70;
  late final double width60;
  late final double width0;

  late final double iconSize40;
  late final double iconSize50;
  late final double iconSize80;
  late final double iconSize70;
  late final double iconSize100;
  late final double iconSize130;
  late final double iconSize35;

  late final double borderRadiusSize55;
  late final double borderRadiusSize25;
  late final double borderRadiusSize15;

  late final double mainCrossAxisSpasing;

  //ImageSize
  late final double imageSize100;

  late final double fontSize18;
  late final double fontSize16;
  late final double fontSize14;
  late final double fontSize25;
  late final double fontSize20;
  late final double fontSize22;
  late final double fontSize34;

  AdaptiveSize(this.context) {
    final media = MediaQuery.of(context).size;
    screenWidth = media.width;
    screenHeight = media.height;
    //heights
    height300 = screenHeight * 0.25;
    height100 = screenHeight * 0.09;
    height45 = screenHeight * 0.04;
    height50 = screenHeight * 0.05;
    height35 = screenHeight * 0.03;
    height25 = screenHeight * 0.025;
    height20 = screenHeight * 0.02;
    height18 = screenHeight * 0.018;
    height15 = screenHeight * 0.015;
    height10 = screenHeight * 0.010;
    height8 = screenHeight * 0.008;
    height0 = screenHeight * 0.0;

    //width
    width200 = screenWidth * 0.2;
    width25=screenWidth*0.025;
    width20=screenWidth*0.020;
    width30=screenWidth*0.030;
    width50=screenWidth*0.050;
    width65=screenWidth*0.065;
    width60=screenWidth*0.060;
    width70=screenWidth*0.070;
    width0=screenWidth*0.0;

    //iconSize
    iconSize40 = screenWidth * 0.050;
    iconSize50 = screenWidth * 0.060;
    iconSize35 = screenWidth * 0.040;
    iconSize80 = screenWidth * 0.080;
    iconSize70 = screenWidth * 0.070;
    iconSize100 = screenWidth * 0.10;
    iconSize130 = screenWidth * 0.13;

    //borderSize
    borderRadiusSize55 = screenWidth * 0.055;
    borderRadiusSize25 = screenWidth * 0.025;
    borderRadiusSize15 = screenWidth * 0.015;

    //MainCrossAxisSpasing
    mainCrossAxisSpasing = screenWidth * 0.05;

    //imagesSize

    imageSize100 = screenWidth * 0.1;

    //fontSize
    fontSize18 = screenHeight * 0.018;
    fontSize16 = screenHeight * 0.016;
    fontSize14 = screenHeight * 0.014;
    fontSize25 = screenHeight * 0.025;
    fontSize20 = screenHeight * 0.020;
    fontSize22 = screenHeight * 0.022;
    fontSize34 = screenHeight * 0.030;
  }
}
