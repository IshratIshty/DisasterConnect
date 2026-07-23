class AlertModel {
  final String title;
  final String region;
  final String signal;
  final String time;
  final String severity;

  AlertModel({
    required this.title,
    required this.region,
    required this.signal,
    required this.time,
    required this.severity,
  });
}