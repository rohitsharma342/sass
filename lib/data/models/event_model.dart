class EventModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime dateTime;
  final String location;
  final String type;
  final String host;
  final int attendees;
  final int maxAttendees;
  final bool isOnline;
  final String meetingLink;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.dateTime,
    required this.location,
    required this.type,
    required this.host,
    required this.attendees,
    required this.maxAttendees,
    required this.isOnline,
    required this.meetingLink,
  });
}
