import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_tokens.dart';
import 'package:meal_mark/features/home/domain/entities/settings_banner.dart';
import 'package:meal_mark/features/home/presentation/widgets/banner_page_dots.dart';
import 'package:meal_mark/features/home/presentation/widgets/settings_banner_card.dart';

/// Shows the eligible settings banners, swiping between them automatically
/// every few seconds when there is more than one.
class SettingsBannerCarousel extends StatefulWidget {
  const SettingsBannerCarousel(this.banners, {super.key});

  final List<SettingsBanner> banners;

  @override
  State<SettingsBannerCarousel> createState() => _SettingsBannerCarouselState();
}

class _SettingsBannerCarouselState extends State<SettingsBannerCarousel> {
  static const _autoAdvance = Duration(seconds: 5);
  static const _slideDuration = Duration(milliseconds: 350);

  final _controller = ScrollController();
  Timer? _timer;
  var _current = 0;
  var _pageWidth = 0.0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncTimer();
  }

  @override
  void didUpdateWidget(SettingsBannerCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_current >= widget.banners.length) {
      _current = widget.banners.length - 1;
      if (_controller.hasClients && _pageWidth > 0) {
        _controller.jumpTo(_current * _pageWidth);
      }
    }
    _syncTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _syncTimer() {
    _timer?.cancel();
    if (widget.banners.length <= 1 || context.hasNoAnimations) return;
    _timer = Timer.periodic(_autoAdvance, (_) {
      if (!_controller.hasClients ||
          _pageWidth <= 0 ||
          widget.banners.length <= 1) {
        return;
      }
      final next = (_current + 1) % widget.banners.length;
      _animateTo(next);
    });
  }

  void _animateTo(int index) {
    if (!_controller.hasClients || _pageWidth <= 0) return;
    _controller.animateTo(
      index * _pageWidth,
      duration: _slideDuration,
      curve: Curves.easeInOut,
    );
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (_pageWidth <= 0) return false;
    final page = (_controller.offset / _pageWidth).round().clamp(
      0,
      widget.banners.length - 1,
    );
    if (page != _current) {
      setState(() => _current = page);
      _syncTimer();
    } else if (notification is ScrollEndNotification) {
      _syncTimer();
    }
    return false;
  }

  void _selectPage(int index) {
    if (index == _current) return;
    _animateTo(index);
    _syncTimer();
  }

  @override
  Widget build(BuildContext context) {
    final banners = widget.banners;
    if (banners.length == 1) return SettingsBannerCard(banners.first);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.xs,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            _pageWidth = constraints.maxWidth;
            return NotificationListener<ScrollNotification>(
              onNotification: _onScrollNotification,
              child: SingleChildScrollView(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                physics: const PageScrollPhysics(),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final banner in banners)
                        SizedBox(
                          width: constraints.maxWidth,
                          child: SettingsBannerCard(banner),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        BannerPageDots(
          count: banners.length,
          current: _current,
          onSelect: _selectPage,
        ),
      ],
    );
  }
}
