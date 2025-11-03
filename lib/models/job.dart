class Job {
  final String title;
  final String? company;
  final String? location;
  final String? description;
  final String? experience;
  final String? field;
  final String? logo;
  final bool isFavorite; 

  const Job({
    required this.title,
    this.company,
    this.location,
    this.description,
    this.experience,
    this.field,
    this.logo,
    this.isFavorite = false, 
  });

  Job copyWith({
    String? title,
    String? company,
    String? location,
    String? description,
    String? experience,
    String? field,
    String? logo,
    bool? isFavorite,
  }) {
    return Job(
      title: title ?? this.title,
      company: company ?? this.company,
      location: location ?? this.location,
      description: description ?? this.description,
      experience: experience ?? this.experience,
      field: field ?? this.field,
      logo: logo ?? this.logo,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Job &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          company == other.company &&
          location == other.location &&
          description == other.description &&
          experience == other.experience &&
          field == other.field &&
          logo == other.logo &&
          isFavorite == other.isFavorite;

  @override
  int get hashCode =>
      title.hashCode ^
      company.hashCode ^
      location.hashCode ^
      description.hashCode ^
      experience.hashCode ^
      field.hashCode ^
      logo.hashCode ^
      isFavorite.hashCode;
}