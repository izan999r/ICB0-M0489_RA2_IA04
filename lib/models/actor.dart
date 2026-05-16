import 'dart:convert';

class Actor {
  int id;
  String name;
  String profilePath;
  String biography;
  String birthday;
  String placeOfBirth;
  String deathday;
  String knownForDepartment;
  double popularity;
  bool adult;
  int gender;
  String homepage;
  List<String> alsoKnownAs;

  Actor({
    required this.id,
    required this.name,
    required this.profilePath,
    required this.biography,
    required this.birthday,
    required this.placeOfBirth,
    required this.deathday,
    required this.knownForDepartment,
    required this.popularity,
    required this.adult,
    required this.gender,
    required this.homepage,
    required this.alsoKnownAs,
  });

  factory Actor.fromMap(Map<String, dynamic> map) {
    return Actor(
      id: map['id'] as int,
      name: map['name'] ?? '',
      profilePath: map['profile_path'] ?? '',
      biography: map['biography'] ?? '',
      birthday: map['birthday'] ?? '',
      placeOfBirth: map['place_of_birth'] ?? '',
      deathday: map['deathday'] ?? '',
      knownForDepartment: map['known_for_department'] ?? '',
      popularity: (map['popularity'] ?? 0).toDouble(),
      adult: map['adult'] ?? false,
      gender: map['gender'] ?? 0,
      homepage: map['homepage'] ?? '',
      alsoKnownAs: List<String>.from(map['also_known_as'] ?? []),
    );
  }

  factory Actor.fromJson(String source) =>
      Actor.fromMap(json.decode(source));
}