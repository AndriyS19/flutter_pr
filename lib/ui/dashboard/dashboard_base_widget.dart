import 'package:flutter/material.dart';

class BaseWindowWidget extends StatefulWidget {
  const BaseWindowWidget({
    super.key,
    required this.childWidget,
    this.fullScreen = false,
  });

  final Widget childWidget;

  /// When true, content fills the screen with a small margin so the background
  /// is visible as a thin frame. When false, content is centered with max size.
  final bool fullScreen;

  @override
  State<BaseWindowWidget> createState() => _BaseWindowWidgetState();
}

class _BaseWindowWidgetState extends State<BaseWindowWidget> {
  static const double _cardMaxWidth = 1440.0;
  static const double _cardMaxHeight = 800.0;
  static const double _defaultPadding = 16.0;
  static const double _fullScreenPadding = 8.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);

    final card = Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.onInverseSurface,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: widget.childWidget,
    );

    final Widget body;
    if (widget.fullScreen) {
      body = Padding(
        padding: const EdgeInsets.all(_fullScreenPadding),
        child: SizedBox.expand(child: card),
      );
    } else {
      final needsScroll = size.height < _cardMaxHeight + 32;
      final centeredCard = Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: _cardMaxWidth,
            maxHeight: _cardMaxHeight,
          ),
          child: card,
        ),
      );
      body = needsScroll
          ? SingleChildScrollView(
              padding: const EdgeInsets.all(_defaultPadding),
              child: centeredCard,
            )
          : Padding(
              padding: const EdgeInsets.all(_defaultPadding),
              child: centeredCard,
            );
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceDim,
      body: body,
    );
  }
}
