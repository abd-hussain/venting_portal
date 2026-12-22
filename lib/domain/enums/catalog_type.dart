enum CatalogType {
  languages,
  comfortAreas,
  lifeExperiences,
  boundaries;

  String get label => switch (this) {
    CatalogType.languages => 'Languages',
    CatalogType.comfortAreas => 'Comfort areas',
    CatalogType.lifeExperiences => 'Life experiences',
    CatalogType.boundaries => 'Boundaries',
  };

  String get description => switch (this) {
    CatalogType.languages =>
      'Speaking languages used by ventors and listeners during registration and matching',
    CatalogType.comfortAreas =>
      'Interests / comfort topics for both ventor and listener onboarding',
    CatalogType.lifeExperiences => 'Life experience tags for listener profiles',
    CatalogType.boundaries => 'Boundaries listeners can declare',
  };
}
