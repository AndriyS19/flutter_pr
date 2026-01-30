import 'package:flutter/material.dart';

class AuthBaseWidget extends StatefulWidget {
  final Widget childWidget;

  const AuthBaseWidget({super.key, required this.childWidget});

  @override
  State<AuthBaseWidget> createState() => _AuthBaseWidgetState();
}

class _AuthBaseWidgetState extends State<AuthBaseWidget> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;

    // tune these to your design's min comfortable size
    const cardMaxWidth = 1200.0;
    const cardMaxHeight = 700.0;
    const formMaxWidth = 357.0;

    final bool needsScroll = size.height < cardMaxHeight + 32;

    Widget card = Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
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
      child: Row(
        children: [
          // LEFT PANEL (form)
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 32.0,
                vertical: 32.0,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: formMaxWidth),
                  child: widget.childWidget, // <-- your form column
                ),
              ),
            ),
          ),

          // RIGHT PANEL (hide on narrow screens)
          if (size.width > 800)
            Expanded(
              flex: 1,
              child: Image.asset(
                'assets/images/login_welcome.png',
                fit: BoxFit.cover,
              ),
            ),
        ],
      ),
    );

    // This is the centered card with outer constraints
    Widget centeredCard = Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: cardMaxWidth,
          maxHeight: cardMaxHeight,
        ),
        child: card,
      ),
    );

    // If we need scroll (small viewport), wrap it in scroll + padding.
    // Otherwise, just show the centered card sitting in the middle of the screen.
    Widget body = needsScroll
        ? SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: centeredCard,
          )
        : Padding(
            // keep same outer padding so desktop doesn't feel glued to edges
            padding: const EdgeInsets.all(16.0),
            child: centeredCard,
          );

    return Scaffold(backgroundColor: theme.colorScheme.surfaceDim, body: body);
  }
}
