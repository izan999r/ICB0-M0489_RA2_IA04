import 'package:get/get.dart';
import 'package:movies/api/api_service.dart';
import 'package:movies/models/actor.dart';
import 'package:movies/models/movie.dart';

class ActorsController extends GetxController {
  var isLoading = false.obs;
  var mainTopRatedActors = <Actor>[].obs;

  @override
  void onInit() async {
    isLoading.value = true;
    mainTopRatedActors.value = (await ApiService.getTopRatedActors(0,6))!;
    isLoading.value = false;
    super.onInit();
  }
}
