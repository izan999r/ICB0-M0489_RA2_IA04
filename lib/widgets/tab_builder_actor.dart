import 'package:fade_shimmer/fade_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movies/models/actor.dart';
import 'package:movies/screens/details_screen_actor.dart';
import 'package:movies/api/api_service.dart';

class TabBuilderActor extends StatelessWidget {
  const TabBuilderActor({
    required this.future,
    super.key,
  });
  final Future<List<Actor>?> future;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0, left: 12.0),
      child: FutureBuilder<List<Actor>?>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return GridView.builder(
              scrollDirection: Axis.horizontal,
              //physics: const NeverScrollableScrollPhysics(),
              // shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                crossAxisSpacing: 15.0,
                mainAxisSpacing: 15.0,
                childAspectRatio: 300 / 180,
              ),
              itemCount: 7,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () async {
                  final actor = snapshot.data![index];

                  final actorDetails = await ApiService.getActorDetails(actor.id);

                  if (actorDetails != null) {
                    Get.to(
                          () => DetailsScreenActor(actor: actorDetails),
                    );
                  } else {
                    Get.snackbar(
                      'Error',
                      'Could not load actor details',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Stack(
                    children: [
                      Image.network(
                        'https://image.tmdb.org/t/p/w500/${snapshot.data![index].profilePath}',
                        height: 300,
                        width: 180,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.broken_image,
                          size: 180,
                        ),
                        loadingBuilder: (_, child, progress) {
                          if (progress == null) return child;
                          return const FadeShimmer(
                            width: 180,
                            height: 300,
                            highlightColor: Color(0xff22272f),
                            baseColor: Color(0xff20252d),
                          );
                        },
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 80,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black87,
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 12,
                        left: 12,
                        right: 12,
                        child: Text(
                          snapshot.data![index].name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          } else {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
        },
      ),
    );
  }
}
