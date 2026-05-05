class Pokemon {
  final int id;
  final String name;
  final List<String> types;
  final String emoji;
  final Map<String, int> stats;
  final String ability;
  final List<String> weakness;
  final String evolusi;
  final String description;
  final String role;
  final List<String> partners;

  const Pokemon({
    required this.id,
    required this.name,
    required this.types,
    required this.emoji,
    required this.stats,
    required this.ability,
    required this.weakness,
    required this.evolusi,
    required this.description,
    required this.role,
    required this.partners,
  });

  String get assetImageName => name.toLowerCase().replaceAll(' ', '_') + '.png';
  String get assetImagePath => 'lib/assets/images/$assetImageName';

  int get totalStats => stats.values.fold(0, (a, b) => a + b);
}
