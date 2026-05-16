import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movies/api/api.dart';
import 'package:movies/api/api_service.dart';
import 'package:movies/controllers/actors_controller.dart';
import 'package:movies/controllers/bottom_navigator_controller.dart';
import 'package:movies/controllers/search_controller.dart';
import 'package:movies/widgets/search_box.dart';
import 'package:movies/widgets/tab_builder_actor.dart';
import 'package:movies/widgets/top_rated_item_actor.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ActorsController controller = Get.put(ActorsController());
  final SearchController1 searchController = Get.put(SearchController1());
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 42,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Align(
              alignment: Alignment.center,
              child: Text(
                'TMDB Actors',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 50,
                ),
              ),
            ),
            // const SizedBox(
            //   height: 24,
            // ),
            // SearchBox(
            //   onSumbit: () {
            //     String search =
            //         Get.find<SearchController1>().searchController.text;
            //     Get.find<SearchController1>().searchController.text = '';
            //     Get.find<SearchController1>().search(search);
            //     Get.find<BottomNavigatorController>().setIndex(1);
            //     FocusManager.instance.primaryFocus?.unfocus();
            //   },
            // ),
            const SizedBox(
              height: 34,
            ),
            Obx(
              (() => controller.isLoading.value
                  ? const CircularProgressIndicator()
                  : SizedBox(
                      height: 300,
                      child: ListView.separated(
                        itemCount: controller.mainTopRatedActors.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (_, __) => const SizedBox(width: 24),
                        itemBuilder: (_, index) => TopRatedItemActor(
                            actor: controller.mainTopRatedActors[index],
                            index: index + 1),
                      ),
                    )),
            ),
            const SizedBox(
              height: 34,
            ),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Other popular\npeople',
                style: TextStyle(
                  // fontWeight: FontWeight.w600,
                  fontSize: 30,
                ),
              ),
            ),
            DefaultTabController(
              length: 4,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 200,
                    child: TabBarView(children: [
                      TabBuilderActor(
                       future: ApiService.getTopRatedActors(6,7),
                      ),
                    ]),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
