import 'package:flutter/material.dart';

import '../theme/colors.dart';

class SafePillTabs extends StatefulWidget {
  const SafePillTabs({
    super.key,
    required this.items,                 // ['General','Quotes','Documents']
    this.initialIndex = 0,
    this.height = 44,
    this.minItemWidth = 110,            // reduce if you want earlier wrap
    this.onChanged,
  });

  final List<String> items;
  final int initialIndex;
  final double height;
  final double minItemWidth;
  final ValueChanged<int>? onChanged;

  @override
  State<SafePillTabs> createState() => _SafePillTabsState();
}

class _SafePillTabsState extends State<SafePillTabs> {
  late int index;

  @override
  void initState() {
    super.initState();
    index = widget.initialIndex.clamp(0, widget.items.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    final active = primary900;
    final inactive = Theme.of(context).colorScheme.onSurface;
    final thumbBg = grayBackGround;

    return LayoutBuilder(builder: (context, c) {
      const outerPad = 6.0;
      final count = widget.items.length;
      final trackWidth = c.maxWidth - outerPad * 2;
      final evenSegWidth = trackWidth / count;

      final useScrollable = evenSegWidth < widget.minItemWidth;

      Widget pillShell({double? width, required Widget child}) {
        final shell = Container(
          height: widget.height,
          padding: const EdgeInsets.all(outerPad),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(999),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha:.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: child,
          ),
        );
        return width == null ? shell : SizedBox(width: width, child: shell);
      }

      if (!useScrollable) {
        // Evenly distributed, no overflow possible.
        return pillShell(
          child: Stack(
            children: [
              // moving thumb
              AnimatedPositioned(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                left: evenSegWidth * index,
                top: 0,
                bottom: 0,
                width: evenSegWidth,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: thumbBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              Row(
                children: List.generate(
                  count,
                      (i) => Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () => _setIndex(i),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 150),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight:
                            i == index ? FontWeight.w600 : FontWeight.w500,
                            color: i == index ? active : inactive,
                            overflow: TextOverflow.ellipsis,
                          ),
                          child: Text(widget.items[i], maxLines: 1),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }

      // Scrollable mode: give explicit width and fixed tile widths
      final totalWidth = widget.minItemWidth * count + outerPad * 2;

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: pillShell(
          width: totalWidth,
          child: Stack(
            children: [
              Positioned(
                left: outerPad + widget.minItemWidth * index,
                top: 0,
                bottom: 0,
                width: widget.minItemWidth,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: thumbBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              Row(
                children: List.generate(
                  count,
                      (i) => SizedBox(
                    width: widget.minItemWidth,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () => _setIndex(i),
                      child: Center(
                        child: AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 150),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight:
                            i == index ? FontWeight.w600 : FontWeight.w500,
                            color: i == index ? active : inactive,
                            overflow: TextOverflow.ellipsis,
                          ),
                          child: Text(widget.items[i], maxLines: 1),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  void _setIndex(int i) {
    if (i == index) return;
    setState(() => index = i);
    widget.onChanged?.call(i);
  }
}
