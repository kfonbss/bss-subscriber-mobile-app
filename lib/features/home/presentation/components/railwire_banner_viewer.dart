import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kfon_subscriber/core/util/sizer.dart';
import 'package:kfon_subscriber/features/home/data/repository/railwire_banner_repository.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

/// RailWire's Home banners full screen, as the old RailWire app's image
/// viewer: pinch to zoom, drag to pan, swipe between banners, and close with
/// ✕ or back.
class RailwireBannerViewer extends StatefulWidget {
  final List<RailwireBanner> banners;
  final int initialIndex;

  const RailwireBannerViewer({
    super.key,
    required this.banners,
    this.initialIndex = 0,
  });

  /// Opens [banners] full screen at [initialIndex].
  static Future<void> open(
    BuildContext context, {
    required List<RailwireBanner> banners,
    int initialIndex = 0,
  }) => Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder<void>(
      opaque: false,
      barrierColor: Colors.black,
      pageBuilder:
          (_, _, _) => RailwireBannerViewer(
            banners: banners,
            initialIndex: initialIndex,
          ),
      transitionsBuilder:
          (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
    ),
  );

  @override
  State<RailwireBannerViewer> createState() => _RailwireBannerViewerState();
}

class _RailwireBannerViewerState extends State<RailwireBannerViewer> {
  late final PageController _controller = PageController(
    initialPage: widget.initialIndex,
  );
  late int _current = widget.initialIndex;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.banners.length;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            PhotoViewGallery.builder(
              pageController: _controller,
              itemCount: count,
              onPageChanged: (index) => setState(() => _current = index),
              backgroundDecoration: const BoxDecoration(color: Colors.black),
              loadingBuilder:
                  (_, _) => const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
              builder:
                  (_, index) => PhotoViewGalleryPageOptions(
                    imageProvider: NetworkImage(widget.banners[index].imageUrl),
                    minScale: PhotoViewComputedScale.contained,
                    maxScale: PhotoViewComputedScale.covered * 4,
                    initialScale: PhotoViewComputedScale.contained,
                    errorBuilder:
                        (_, _, _) => Center(
                          child: Icon(
                            Icons.broken_image_outlined,
                            size: 48.w,
                            color: Colors.white54,
                          ),
                        ),
                  ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                      color: Colors.white,
                      iconSize: 26.w,
                      tooltip:
                          MaterialLocalizations.of(context).closeButtonTooltip,
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.black.withValues(alpha: 0.4),
                      ),
                    ),
                    const Spacer(),
                    if (count > 1)
                      Padding(
                        padding: EdgeInsets.only(right: 8.w),
                        child: Text(
                          '${_current + 1} / $count',
                          style: TextStyle(
                            fontFamily: 'GeneralSans',
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
