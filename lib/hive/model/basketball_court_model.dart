import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
part 'basketball_court_model.g.dart';

@HiveType(typeId: 1)
class BasketballCourtModel {
  @HiveField(0)
  String nameOfTheBasketballCourt;
  @HiveField(1)
  String locationOfTheBasketballCourt;
  @HiveField(2)
  String sizeOfBasketballCourt;
  @HiveField(3)
  String basketballCourtCovering;
  @HiveField(4)
  String pricePerHour;
  @HiveField(5)
  String lighting;
  @HiveField(6)
  List<Uint8List> images;
  BasketballCourtModel({
    required this.nameOfTheBasketballCourt,
    required this.locationOfTheBasketballCourt,
    required this.sizeOfBasketballCourt,
    required this.basketballCourtCovering,
    required this.pricePerHour,
    required this.lighting,
    required this.images,
  });
}
