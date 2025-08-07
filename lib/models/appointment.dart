class Appointment {
  final int id;
  final String medecin;
  final String specialite;
  final String date; // à parser si besoin en DateTime
  final String lieu;
  final String statut;

  Appointment({
    required this.id,
    required this.medecin,
    required this.specialite,
    required this.date,
    required this.lieu,
    required this.statut,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      medecin: json['medecin'],
      specialite: json['specialite'],
      date: json['date'],
      lieu: json['lieu'],
      statut: json['statut'],
    );
  }
}
