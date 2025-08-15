import 'package:get/get.dart';
import 'package:movieapp/models/genre.dart';

class PersonalizationController extends GetxController {
  // List of genres
  var genres = <Genre>[
    Genre(name: 'Action', image: 'assets/images/genre1.png', likes: 1000),
    Genre(name: 'Adventure', image: 'assets/images/genre2.png', likes: 2000),
    Genre(name: 'Comedy', image: 'assets/images/genre3.png', likes: 1500),
    Genre(name: 'Drama', image: 'assets/images/genre4.png', likes: 1800),
    Genre(name: 'Horror', image: 'assets/images/genre5.png', likes: 2200),
    Genre(name: 'Sci-Fi', image: 'assets/images/genre6.png', likes: 2500),
  ].obs;

  // Count of selected genres
  int get selectedCount => genres.where((genre) => genre.isSelected.value).length;

  // Toggle the selection of a genre
  void toggleSelection(int index) {
    genres[index].isSelected.value = !genres[index].isSelected.value;
  }
}
