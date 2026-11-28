class EventItem {
  final String id;
  final String title;
  final String category; // AI, Mobile, IoT, Cybersecurity
  final String speaker;
  final String dateLabel;
  final String timeLabel;
  final String venue;
  final int availableSeats;
  final int baseFee;
  final String posterBadge;
  final String description;

  const EventItem({
    required this.id,
    required this.title,
    required this.category,
    required this.speaker,
    required this.dateLabel,
    required this.timeLabel,
    required this.venue,
    required this.availableSeats,
    required this.baseFee,
    required this.posterBadge,
    required this.description,
  });
}