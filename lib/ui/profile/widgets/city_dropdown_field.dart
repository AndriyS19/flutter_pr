import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:heimwatt_flutter/core/injectable_config.dart';
import 'package:heimwatt_flutter/core/services/city_search_service.dart';
import 'package:heimwatt_flutter/ui/theme/theme.dart';

/// Debounce duration before calling the city search API.
const _debounceDuration = Duration(milliseconds: 400);

/// Minimum query length to trigger search (avoids too many results for 1 character).
const _minQueryLength = 2;

/// A labeled, searchable city field that fetches suggestions from an API as the user types.
/// Uses [CitySearchService] (Nominatim) for city search worldwide.
/// Selection uses [showMenu] so the chosen city is reliably written into the field.
class CityDropdownField extends StatefulWidget {
  const CityDropdownField({super.key, this.value, this.onChanged});

  final String? value;
  final ValueChanged<String?>? onChanged;

  @override
  State<CityDropdownField> createState() => _CityDropdownFieldState();
}

class _CityDropdownFieldState extends State<CityDropdownField> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final GlobalKey _fieldKey = GlobalKey();

  CitySearchService get _citySearch => getIt<CitySearchService>();

  List<String> _suggestions = [];
  bool _isLoading = false;
  bool _showOverlay = false;
  Timer? _debounceTimer;
  String _lastQuery = '';
  bool _isSettingFromSelection = false;
  bool _menuScheduled = false;

  @override
  void initState() {
    super.initState();
    _controller.text = widget.value ?? '';
    _controller.addListener(_onTextChanged);
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(covariant CityDropdownField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _controller.text = widget.value ?? '';
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _controller.removeListener(_onTextChanged);
    _focusNode.removeListener(_onFocusChange);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    if (_isSettingFromSelection) return;
    _debounceTimer?.cancel();
    final query = _controller.text.trim();
    if (query.length < _minQueryLength) {
      setState(() {
        _suggestions = [];
        _showOverlay = query.isNotEmpty;
        _isLoading = false;
        _menuScheduled = false;
      });
      return;
    }
    _debounceTimer = Timer(_debounceDuration, () => _search(query));
    setState(() {
      _showOverlay = true;
      _isLoading = true;
      _suggestions = [];
      _menuScheduled = false;
    });
  }

  void _onFocusChange() {
    setState(() {
      _showOverlay =
          _focusNode.hasFocus &&
          (_controller.text.trim().isNotEmpty || _suggestions.isNotEmpty);
    });
  }

  Future<void> _search(String query) async {
    if (query != _controller.text.trim()) return;
    _lastQuery = query;
    final results = await _citySearch.searchCities(query);
    if (!mounted) return;
    if (_lastQuery != _controller.text.trim()) return;
    setState(() {
      _suggestions = results;
      _isLoading = false;
      _showOverlay = _focusNode.hasFocus;
      _menuScheduled = true;
    });
  }

  void _applySelectedCity(String? city) {
    if (city == null) return;
    _isSettingFromSelection = true;
    _controller.text = city;
    _controller.selection = TextSelection.collapsed(offset: city.length);
    _focusNode.unfocus();
    setState(() {
      _suggestions = [];
      _showOverlay = false;
      _menuScheduled = false;
    });
    widget.onChanged?.call(city);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _isSettingFromSelection = false;
    });
  }

  void _openCityMenu(BuildContext context) {
    if (!mounted || _suggestions.isEmpty) return;
    final box = _fieldKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return;
    final position = box.localToGlobal(Offset.zero);
    final size = box.size;
    final menuPosition = RelativeRect.fromLTRB(
      position.dx,
      position.dy + size.height,
      position.dx + size.width,
      position.dy + size.height,
    );
    showMenu<String>(
      context: context,
      position: menuPosition,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      items: _suggestions
          .map(
            (city) => PopupMenuItem<String>(
              value: city,
              child: Text(city),
            ),
          )
          .toList(),
    ).then((value) {
      if (mounted) _applySelectedCity(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_menuScheduled && _suggestions.isNotEmpty) {
      _menuScheduled = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _suggestions.isNotEmpty) _openCityMenu(context);
      });
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Profile.Account.Current.City'.tr(),
          style: AppTheme.textSmMedium,
        ),
        const SizedBox(height: 6),
        Builder(
          key: _fieldKey,
          builder: (context) {
            return Stack(
              clipBehavior: Clip.none,
              children: [
                TextFormField(
                  controller: _controller,
                  focusNode: _focusNode,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.6),
                    ),
                  ),
                ),
                if (_showOverlay && _isLoading)
                  Positioned(
                    left: 0,
                    top: 52,
                    child: Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        width: 400,
                        height: 80,
                        child: const Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      ),
                    ),
                  ),
                if (_showOverlay &&
                    !_isLoading &&
                    _suggestions.isEmpty &&
                    _controller.text.trim().isNotEmpty)
                  Positioned(
                    left: 0,
                    top: 52,
                    child: Material(
                      elevation: 4,
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          _controller.text.trim().length < _minQueryLength
                              ? 'Profile.Account.City.Search.Hint'.tr()
                              : 'Profile.Account.City.No.Results'.tr(),
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withValues(alpha: 0.6),
                              ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
