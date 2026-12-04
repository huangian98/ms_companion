import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:flutter/material.dart';

enum WindowSizeClass { compact, medium, expanded }

/// Maximum modal bottom-sheet width on unfolded tablet/foldable displays.
const BoxConstraints kFoldableSheetConstraints = BoxConstraints(maxWidth: 640);

/// Describes screen size class and any physical hinge/fold reported by the OS.
class FoldableLayoutInfo {
  const FoldableLayoutInfo({
    required this.size,
    required this.windowClass,
    this.verticalHinge,
    this.horizontalHinge,
  });

  final Size size;
  final WindowSizeClass windowClass;
  final Rect? verticalHinge;
  final Rect? horizontalHinge;

  bool get useNavigationRail => size.width >= 600;
  bool get extendNavigationRail => size.width >= 960;
  bool get isDualPane => verticalHinge != null || size.width >= 680;
  bool get isTabletop => horizontalHinge != null;

  static FoldableLayoutInfo of(BuildContext context) {
    final media = MediaQuery.of(context);
    final size = media.size;
    final windowClass = size.width >= 840
        ? WindowSizeClass.expanded
        : size.width >= 600
            ? WindowSizeClass.medium
            : WindowSizeClass.compact;

    Rect? vHinge;
    Rect? hHinge;

    for (final DisplayFeature feature in media.displayFeatures) {
      final isFoldOrHinge = feature.type == DisplayFeatureType.hinge ||
          feature.type == DisplayFeatureType.fold;
      if (!isFoldOrHinge) continue;

      final bounds = feature.bounds;
      final splitsHorizontally = bounds.height > bounds.width &&
          bounds.left > 120 &&
          bounds.right < size.width - 120;
      if (splitsHorizontally && vHinge == null) {
        vHinge = bounds;
      }

      final splitsVerticallyHalfOpen = bounds.width > bounds.height &&
          feature.state == DisplayFeatureState.postureHalfOpened &&
          bounds.top > 120 &&
          bounds.bottom < size.height - 120;
      if (splitsVerticallyHalfOpen && hHinge == null) {
        hHinge = bounds;
      }
    }

    return FoldableLayoutInfo(
      size: size,
      windowClass: windowClass,
      verticalHinge: vHinge,
      horizontalHinge: hHinge,
    );
  }
}

/// Centers single-column screens and detail forms on wide unfolded displays.
class AdaptiveContentContainer extends StatelessWidget {
  const AdaptiveContentContainer({
    super.key,
    required this.child,
    this.maxWidth = 760,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// Hinge-aware two-pane container adapting across cover screen, unfolded dual-pane,
/// book posture (vertical hinge avoidance), and optional tabletop posture.
class FoldableTwoPane extends StatelessWidget {
  const FoldableTwoPane({
    super.key,
    required this.startChildren,
    required this.endChildren,
    this.compactStickyHeader,
    this.startFlex = 1,
    this.endFlex = 1,
    this.padding = const EdgeInsets.all(16),
    this.paneGap = 16,
    this.enableTabletop = false,
  });

  final List<Widget> startChildren;
  final List<Widget> endChildren;
  final Widget? compactStickyHeader;
  final int startFlex;
  final int endFlex;
  final EdgeInsetsGeometry padding;
  final double paneGap;
  final bool enableTabletop;

  @override
  Widget build(BuildContext context) {
    final layout = FoldableLayoutInfo.of(context);
    final leadingChildren = compactStickyHeader == null
        ? startChildren
        : <Widget>[
            compactStickyHeader!,
            const SizedBox(height: 12),
            ...startChildren,
          ];

    return LayoutBuilder(
      builder: (context, constraints) {
        // 1. Tabletop posture (horizontal half-open hinge).
        final hHinge = enableTabletop ? layout.horizontalHinge : null;
        if (hHinge != null && constraints.maxHeight >= 360) {
          final verticalTrim =
              (layout.size.height - constraints.maxHeight).clamp(0.0, layout.size.height);
          final hingeGap = hHinge.height.clamp(8.0, 48.0);
          final maxTop = constraints.maxHeight - 160.0 - hingeGap;
          if (maxTop >= 160.0) {
            final topHeight =
                (hHinge.top - verticalTrim).clamp(160.0, maxTop);
            return Column(
              children: [
                SizedBox(
                  height: topHeight,
                  child: ListView(
                    padding: padding,
                    children: leadingChildren,
                  ),
                ),
                SizedBox(
                  key: const ValueKey('foldable-horizontal-hinge-spacer'),
                  height: hingeGap,
                ),
                Expanded(
                  child: ListView(
                    padding: padding,
                    children: endChildren,
                  ),
                ),
              ],
            );
          }
        }

        // 2. Book posture (physical vertical hinge inside body bounds).
        final vHinge = layout.verticalHinge;
        if (vHinge != null) {
          final leftTrim =
              (layout.size.width - constraints.maxWidth).clamp(0.0, layout.size.width);
          final hingeStart = vHinge.left - leftTrim;
          final hingeGap = vHinge.width > 0 ? vHinge.width : paneGap;
          final rightAvailable =
              constraints.maxWidth - hingeStart - hingeGap;

          if (hingeStart >= 220 && rightAvailable >= 220) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: hingeStart,
                  child: ListView(
                    padding: padding,
                    children: leadingChildren,
                  ),
                ),
                SizedBox(
                  key: const ValueKey('foldable-vertical-hinge-spacer'),
                  width: hingeGap,
                ),
                Expanded(
                  child: ListView(
                    padding: padding,
                    children: endChildren,
                  ),
                ),
              ],
            );
          }
        }

        // 3. Unfolded dual-pane (wide screen without physical hinge crease).
        if (layout.isDualPane && constraints.maxWidth >= 600) {
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1280),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    flex: startFlex,
                    child: ListView(
                      padding: padding,
                      children: leadingChildren,
                    ),
                  ),
                  SizedBox(width: paneGap),
                  Expanded(
                    flex: endFlex,
                    child: ListView(
                      padding: padding,
                      children: endChildren,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // 4. Compact cover screen / phone single column.
        if (compactStickyHeader != null && constraints.maxHeight >= 520) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
                child: compactStickyHeader!,
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView(
                  padding: padding,
                  children: [
                    ...startChildren,
                    SizedBox(height: paneGap),
                    ...endChildren,
                  ],
                ),
              ),
            ],
          );
        }

        return ListView(
          padding: padding,
          children: [
            ...leadingChildren,
            SizedBox(height: paneGap),
            ...endChildren,
          ],
        );
      },
    );
  }
}
