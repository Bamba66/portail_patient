class Recommandation {
  final int id;
  final String titre;
  final String categorie;

  Recommandation({
    required this.id,
    required this.titre,
    required this.categorie,
  });

  factory Recommandation.fromJson(Map<String, dynamic> json) {
    return Recommandation(
      id: json['id'],
      titre: json['titre'],
      categorie: json['categorie'],
    );
  }
}
