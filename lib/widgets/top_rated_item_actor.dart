import 'package:fade_shimmer/fade_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movies/api/api.dart';
import 'package:movies/models/actor.dart';
import 'package:movies/screens/details_screen_actor.dart';
import 'package:movies/widgets/index_number.dart';
import 'package:movies/api/api_service.dart';

class TopRatedItemActor extends StatelessWidget {
  const TopRatedItemActor({
    super.key,
    required this.actor,
    required this.index,
  });

  final Actor actor;
  final int index;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () async {
            final actorDetails = await ApiService.getActorDetails(actor.id);

            if (actorDetails != null) {
              Get.to(
                    () => DetailsScreenActor(
                  actor: actorDetails,
                ),
              );
            } else {
              Get.snackbar(
                'Error',
                'Could not load actor details',
                snackPosition: SnackPosition.BOTTOM,
              );
            }
          },
          child: Container(
            margin: const EdgeInsets.only(left: 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                Api.imageBaseUrl + actor.profilePath,
                fit: BoxFit.cover,
                height: 280,
                width: 210,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.broken_image,
                  size: 210,
                ),
                loadingBuilder: (_, __, ___) {
                  // ignore: no_wildcard_variable_uses
                  if (___ == null) return __;
                  return const FadeShimmer(
                    width: 210,
                    height: 280,
                    highlightColor: Color(0xff22272f),
                    baseColor: Color(0xff20252d),
                  );
                },
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomLeft,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              IndexNumber(number: index),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  actor.name.split(' ').first,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
