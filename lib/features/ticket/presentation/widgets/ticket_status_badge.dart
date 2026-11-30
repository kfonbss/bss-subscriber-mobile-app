import 'package:flutter/material.dart';
import 'package:kfon_subscriber/core/constant/constant_colors.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/features/ticket/presentation/pages/ticket_models.dart';
import 'package:kfon_subscriber/l10n/l10n_ext.dart';

/// Outlined status badge shared by the ticket list and ticket detail screens,
/// so both always show the same style.
class TicketStatusBadge extends StatelessWidget {
  final TicketStatus status;

  /// Text to show; defaults to the translated status name.
  final String? label;

  const TicketStatusBadge({super.key, required this.status, this.label});

  static const _resolvedColor = Color(0xFF8D0247);

  static Color colorFor(TicketStatus status) => switch (status) {
    TicketStatus.open => AppColor.kTicketOpenBlue,
    TicketStatus.progress => AppColor.kTicketProgressOrange,
    TicketStatus.closed => AppColor.kTicketClosedGreen,
    TicketStatus.resolved => _resolvedColor,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.bssSubL10n;
    final color = colorFor(status);
    final text =
        label ??
        switch (status) {
          TicketStatus.open => l10n.open,
          TicketStatus.progress => l10n.progress,
          TicketStatus.closed => l10n.closed,
          TicketStatus.resolved => l10n.resolved,
        };

    return Container(
      height: 28.h,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: ShapeDecoration(
        color: color.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.w, color: color),
          borderRadius: BorderRadius.circular(8),
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 3.80,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        widthFactor: 1,
        child: Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'GeneralSans',
          ),
        ),
      ),
    );
  }
}
