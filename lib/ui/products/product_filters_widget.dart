import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/enum/product_enum.dart';
import '../custom_widgets/small_check_box.dart';
import '../theme/colors.dart';

class FilterCounts {
  /// null key = All Projects
  final Map<ProductEnum?, int> projectCounts;
  final Map<String, int> statusCounts;

  const FilterCounts({this.projectCounts = const {}, this.statusCounts = const {}});
}

class FilterResult {
  /// null included => All Projects selected
  final Set<ProductEnum?> projects;
  final Set<String> statuses;

  const FilterResult(this.projects, this.statuses);
}

/// Button you place in your toolbar.
/// It shows the popover anchored to itself.
class FilterButton extends StatefulWidget {
  const FilterButton({
    super.key,
    required this.onApply,
    this.initialProjects = const {null}, // null = All Projects
    this.initialStatuses = const {'All Statuses'},
    this.counts = const FilterCounts(),
    this.label = 'Filters',
  });

  final void Function(FilterResult) onApply;
  final Set<ProductEnum?> initialProjects;
  final Set<String> initialStatuses;
  final FilterCounts counts;
  final String label;

  @override
  State<FilterButton> createState() => _FilterButtonState();
}

class _FilterButtonState extends State<FilterButton> {
  final _anchorKey = GlobalKey();
  OverlayEntry? _entry;

  late Set<ProductEnum?> _projects;
  late Set<String> _statuses;

  @override
  void initState() {
    super.initState();
    _projects = {...widget.initialProjects};
    _statuses = {...widget.initialStatuses};
  }

  void _open() {
    if (_entry != null) return;

    final overlay = Overlay.of(context);
    final box = _anchorKey.currentContext!.findRenderObject() as RenderBox;
    final origin = box.localToGlobal(Offset.zero);
    final size = box.size;

    _entry = OverlayEntry(
      builder: (_) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(behavior: HitTestBehavior.translucent, onTap: _close),
          ),
          Positioned(
            left: origin.dx + size.width - 320,
            top: origin.dy + size.height + 8,
            width: 320,
            child: _FilterCard(
              initialProjects: _projects,
              initialStatuses: _statuses,
              counts: widget.counts,
              onApply: (projects, statuses) {
                setState(() {
                  _projects = projects;
                  _statuses = statuses;
                });
                widget.onApply(FilterResult(_projects, _statuses));
                _close();
              },
              onClose: _close,
            ),
          ),
        ],
      ),
    );

    overlay.insert(_entry!);
  }

  void _close() {
    _entry?.remove();
    _entry = null;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: _anchorKey,
        borderRadius: BorderRadius.circular(20),
        onTap: _open,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.filter_list, size: 16),
              const SizedBox(width: 6),
              Text(
                widget.label.tr(),
                style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ---- Internal popover card -------------------------------------------------

class _FilterCard extends StatefulWidget {
  const _FilterCard({
    required this.initialProjects,
    required this.initialStatuses,
    required this.counts,
    required this.onApply,
    required this.onClose,
  });

  final Set<ProductEnum?> initialProjects;
  final Set<String> initialStatuses;
  final FilterCounts counts;
  final void Function(Set<ProductEnum?> projects, Set<String> statuses) onApply;
  final VoidCallback onClose;

  @override
  State<_FilterCard> createState() => _FilterCardState();
}

class _FilterCardState extends State<_FilterCard> {
  // null = All Projects
  static const ProductEnum? _allProjects = null;

  static const List<ProductEnum> _projectOptions = [
    ProductEnum.heatPump,
    ProductEnum.photovoltaicSystem,
    ProductEnum.wallbox,
    ProductEnum.stromTarif,
    ProductEnum.smartY,
    ProductEnum.smartYMeter,
    ProductEnum.balkonkraftwerk,
  ];

  late Set<ProductEnum?> _projects;
  late Set<String> _statuses;

  @override
  void initState() {
    super.initState();
    _projects = {...widget.initialProjects};
    _statuses = {...widget.initialStatuses};

    // Ensure we always have at least "All Projects" if empty
    if (_projects.isEmpty) _projects.add(_allProjects);
  }

  void _toggleProject(ProductEnum? value) {
    setState(() {
      if (value == _allProjects) {
        _projects
          ..clear()
          ..add(_allProjects);
        return;
      }

      _projects.remove(_allProjects);
      if (!_projects.add(value)) _projects.remove(value);

      if (_projects.isEmpty) _projects.add(_allProjects);
    });
  }

  bool _isProjectChecked(ProductEnum? v) => _projects.contains(v);

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      borderRadius: BorderRadius.circular(16),
      color: Colors.white,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 540),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Row(
                children: [
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Filters'.tr(),
                      style: GoogleFonts.manrope(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                  IconButton(icon: const Icon(Icons.close, size: 18), onPressed: widget.onClose),
                ],
              ),
              const SizedBox(height: 4),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.only(top: 8, right: 4, left: 4),
                  children: [
                    _SectionTitle('By.Project'.tr()),

                    // All projects
                    _CheckRow(
                      label: 'All.Projects'.tr(),
                      checked: _isProjectChecked(_allProjects),
                      count: widget.counts.projectCounts[_allProjects],
                      onChanged: () => _toggleProject(_allProjects),
                    ),

                    ..._projectOptions.map(
                      (p) => _CheckRow(
                        label: p.label,
                        checked: _isProjectChecked(p),
                        count: widget.counts.projectCounts[p],
                        onChanged: () => _toggleProject(p),
                      ),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),

              // Footer Apply button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => widget.onApply(_projects, _statuses),
                  child: Text('Apply'.tr(), style: GoogleFonts.manrope(fontSize: 14)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ---- Small pieces ----------------------------------------------------------

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
      child: Text(
        text,
        style: GoogleFonts.manrope(fontSize: 14, color: notActiveIcon, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({
    required this.label,
    required this.checked,
    required this.onChanged,
    this.count,
  });

  final String label;
  final bool checked;
  final VoidCallback onChanged;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onChanged,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Row(
          children: [
            SmallCheckBox(value: checked, onChanged: (_) => onChanged()),
            const SizedBox(width: 6),
            Expanded(child: Text(label, style: GoogleFonts.manrope(fontSize: 14))),
            if (count != null)
              Text('$count', style: GoogleFonts.manrope(fontSize: 14, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
