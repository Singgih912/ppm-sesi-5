class RegistrationTicket {
  final String ticketCode;
  final String eventId;
  final String eventTitle;
  final String category;
  final String fullName;
  final String nim;
  final String email;
  final String whatsapp;
  final String participantType; // Mahasiswa, Dosen / Umum, Komunitas
  final DateTime attendanceDate;
  final String kitPackage; // Standard Kit, Pro Kit + Merch
  final int donationAmount;
  final int totalFee;
  final bool agreedToRules;

  const RegistrationTicket({
    required this.ticketCode,
    required this.eventId,
    required this.eventTitle,
    required this.category,
    required this.fullName,
    required this.nim,
    required this.email,
    required this.whatsapp,
    required this.participantType,
    required this.attendanceDate,
    required this.kitPackage,
    required this.donationAmount,
    required this.totalFee,
    required this.agreedToRules,
  });
}