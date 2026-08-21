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
    CatalogType.languages => 'Languages available during listener registration',
    CatalogType.comfortAreas => 'Topics listeners can support',
    CatalogType.lifeExperiences => 'Life experience tags for listener profiles',
    CatalogType.boundaries => 'Boundaries listeners can declare',
  };
}
