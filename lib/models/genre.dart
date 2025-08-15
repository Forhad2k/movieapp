import 'package:get/get.dart';
class Genre {
  String name;
  String image;
  int likes;
  RxBool isSelected;

  Genre({
    required this.name,
    required this.image,
    required this.likes,
    bool isSelected = false,
  }) : isSelected = RxBool(isSelected);
}
