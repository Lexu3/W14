class UserProfile {
  String name;
  String surname;
  String city;
  bool hasWorkExperience;
  String workExperienceDuration;
  String aboutMe;
  String? photoPath;

  UserProfile({
    required this.name,
    required this.surname,
    required this.city,
    required this.hasWorkExperience,
    required this.workExperienceDuration,
    required this.aboutMe,
    this.photoPath,
  });

  UserProfile copyWith({
    String? name,
    String? surname,
    String? city,
    bool? hasWorkExperience,
    String? workExperienceDuration,
    String? aboutMe,
    String? photoPath,
  }) {
    return UserProfile(
      name: name ?? this.name,
      surname: surname ?? this.surname,
      city: city ?? this.city,
      hasWorkExperience: hasWorkExperience ?? this.hasWorkExperience,
      workExperienceDuration: workExperienceDuration ?? this.workExperienceDuration,
      aboutMe: aboutMe ?? this.aboutMe,
      photoPath: photoPath ?? this.photoPath,
    );
  }
}