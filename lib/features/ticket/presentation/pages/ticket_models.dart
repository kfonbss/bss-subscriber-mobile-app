import 'package:kfon_subscriber/features/ticket/domain/entity/ticket_entity.dart';

enum TicketStatus { open, progress, closed, resolved }

enum TicketPriority { instant, high, medium, low }

class TicketItem {
  final String uuid;
  final String title;
  final String? subtitle;
  final String ticketId;

  /// Raw ticket number (e.g. 1000000025); [ticketId] is the display text.
  final int? ticketNo;
  final TicketStatus status;
  final TicketPriority priority;
  final String resolutionTime;
  final List<TicketAttachmentEntity> attachments;

  TicketItem({
    required this.uuid,
    required this.title,
    this.subtitle,
    required this.ticketId,
    this.ticketNo,
    required this.status,
    required this.priority,
    required this.resolutionTime,
    this.attachments = const [],
  });
}

class VisibilityOption {
  final String code;
  final String name;

  const VisibilityOption({required this.code, required this.name});
}
