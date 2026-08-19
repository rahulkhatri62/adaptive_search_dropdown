/// A mobile-friendly, adaptive search dropdown widget for Flutter.
///
/// Supports single & multi-select, async search with debounce, infinite-scroll
/// pagination, an "Add new" row, read-only mode, and full UI customisation via
/// [AdaptiveDropdownStyle] or per-part builder callbacks.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  STYLE
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/// Every visual knob the dropdown exposes.
///
/// Pass an instance to [AdaptiveSearchDropdown.style]. Anything left `null`
/// falls back to a sensible Material default so pub.dev users get a
/// good-looking widget without touching this class at all.
///
/// In your own app you can build one of these from your design tokens and
/// the dropdown will look exactly like the rest of your app.
class AdaptiveDropdownStyle {
  const AdaptiveDropdownStyle({
    // ─── field ───
    this.fieldDecoration,
    this.fieldTextStyle,
    this.readOnlyFillColor,
    this.readOnlyTextStyle,
    this.fieldBorderRadius,
    this.fieldContentPadding,
    // ─── label ───
    this.labelStyle,
    this.requiredAsteriskStyle,
    // ─── error ───
    this.errorTextStyle,
    this.errorBorderColor,
    this.errorPadding,
    // ─── suffix / arrow / clear ───
    this.arrowIcon,
    this.clearIcon,
    this.suffixPadding,
    // ─── panel ───
    this.panelBackgroundColor,
    this.panelDarkBackgroundColor,
    this.panelBorderColor,
    this.panelDarkBorderColor,
    this.panelBorderRadius,
    this.panelBoxShadow,
    // ─── search bar ───
    this.searchTextStyle,
    this.searchHintStyle,
    this.searchCursorColor,
    this.searchIcon,
    this.searchClearIcon,
    this.searchBarPadding,
    // ─── rows ───
    this.rowTextStyle,
    this.selectedRowTextStyle,
    this.subtitleTextStyle,
    this.selectedRowColor,
    this.selectedRowDarkColor,
    this.rowPadding,
    // ─── check / tick ───
    this.selectedCheckIcon,
    this.accentColor,
    this.tickBoxSize,
    this.tickBoxBorderRadius,
    this.tickBoxLockedColor,
    this.tickBoxBorderColor,
    this.tickBoxCheckColor,
    // ─── create / add row ───
    this.createRowTextStyle,
    this.createRowBackgroundColor,
    this.createRowDarkBackgroundColor,
    this.createRowIcon,
    this.createRowPadding,
    // ─── empty / loading ───
    this.emptyTextStyle,
    this.loadingIndicatorColor,
    this.loadingIndicatorStrokeWidth,
    // ─── separator ───
    this.separatorColor,
    this.separatorDarkColor,
    this.separatorHeight,
  });

  // ─── field ───
  /// The full [InputDecoration] for the closed field. When provided, it
  /// replaces the default decoration entirely (label, border, padding…).
  /// Individual properties like [fieldBorderRadius] are ignored when this
  /// is set.
  final InputDecoration? fieldDecoration;
  final TextStyle? fieldTextStyle;
  final Color? readOnlyFillColor;
  final TextStyle? readOnlyTextStyle;
  final BorderRadius? fieldBorderRadius;
  final EdgeInsets? fieldContentPadding;

  // ─── label ───
  final TextStyle? labelStyle;
  final TextStyle? requiredAsteriskStyle;

  // ─── error ───
  final TextStyle? errorTextStyle;
  final Color? errorBorderColor;
  final EdgeInsets? errorPadding;

  // ─── suffix ───
  final Widget? arrowIcon;
  final Widget? clearIcon;
  final EdgeInsets? suffixPadding;

  // ─── panel ───
  final Color? panelBackgroundColor;
  final Color? panelDarkBackgroundColor;
  final Color? panelBorderColor;
  final Color? panelDarkBorderColor;
  final BorderRadius? panelBorderRadius;
  final List<BoxShadow>? panelBoxShadow;

  // ─── search bar ───
  final TextStyle? searchTextStyle;
  final TextStyle? searchHintStyle;
  final Color? searchCursorColor;
  final Widget? searchIcon;
  final Widget? searchClearIcon;
  final EdgeInsets? searchBarPadding;

  // ─── rows ───
  final TextStyle? rowTextStyle;
  final TextStyle? selectedRowTextStyle;
  final TextStyle? subtitleTextStyle;
  final Color? selectedRowColor;
  final Color? selectedRowDarkColor;
  final EdgeInsets? rowPadding;

  // ─── check / tick ───
  final Widget? selectedCheckIcon;
  /// The main accent — selected text, tick box fill, check icon, add-row icon.
  /// Defaults to `Colors.green`.
  final Color? accentColor;
  final double? tickBoxSize;
  final BorderRadius? tickBoxBorderRadius;
  final Color? tickBoxLockedColor;
  final Color? tickBoxBorderColor;
  final Color? tickBoxCheckColor;

  // ─── create row ───
  final TextStyle? createRowTextStyle;
  final Color? createRowBackgroundColor;
  final Color? createRowDarkBackgroundColor;
  final Widget? createRowIcon;
  final EdgeInsets? createRowPadding;

  // ─── empty / loading ───
  final TextStyle? emptyTextStyle;
  final Color? loadingIndicatorColor;
  final double? loadingIndicatorStrokeWidth;

  // ─── separator ───
  final Color? separatorColor;
  final Color? separatorDarkColor;
  final double? separatorHeight;

  /// Creates a copy with the given fields replaced.
  AdaptiveDropdownStyle copyWith({
    InputDecoration? fieldDecoration,
    TextStyle? fieldTextStyle,
    Color? readOnlyFillColor,
    TextStyle? readOnlyTextStyle,
    BorderRadius? fieldBorderRadius,
    EdgeInsets? fieldContentPadding,
    TextStyle? labelStyle,
    TextStyle? requiredAsteriskStyle,
    TextStyle? errorTextStyle,
    Color? errorBorderColor,
    EdgeInsets? errorPadding,
    Widget? arrowIcon,
    Widget? clearIcon,
    EdgeInsets? suffixPadding,
    Color? panelBackgroundColor,
    Color? panelDarkBackgroundColor,
    Color? panelBorderColor,
    Color? panelDarkBorderColor,
    BorderRadius? panelBorderRadius,
    List<BoxShadow>? panelBoxShadow,
    TextStyle? searchTextStyle,
    TextStyle? searchHintStyle,
    Color? searchCursorColor,
    Widget? searchIcon,
    Widget? searchClearIcon,
    EdgeInsets? searchBarPadding,
    TextStyle? rowTextStyle,
    TextStyle? selectedRowTextStyle,
    TextStyle? subtitleTextStyle,
    Color? selectedRowColor,
    Color? selectedRowDarkColor,
    EdgeInsets? rowPadding,
    Widget? selectedCheckIcon,
    Color? accentColor,
    double? tickBoxSize,
    BorderRadius? tickBoxBorderRadius,
    Color? tickBoxLockedColor,
    Color? tickBoxBorderColor,
    Color? tickBoxCheckColor,
    TextStyle? createRowTextStyle,
    Color? createRowBackgroundColor,
    Color? createRowDarkBackgroundColor,
    Widget? createRowIcon,
    EdgeInsets? createRowPadding,
    TextStyle? emptyTextStyle,
    Color? loadingIndicatorColor,
    double? loadingIndicatorStrokeWidth,
    Color? separatorColor,
    Color? separatorDarkColor,
    double? separatorHeight,
  }) {
    return AdaptiveDropdownStyle(
      fieldDecoration: fieldDecoration ?? this.fieldDecoration,
      fieldTextStyle: fieldTextStyle ?? this.fieldTextStyle,
      readOnlyFillColor: readOnlyFillColor ?? this.readOnlyFillColor,
      readOnlyTextStyle: readOnlyTextStyle ?? this.readOnlyTextStyle,
      fieldBorderRadius: fieldBorderRadius ?? this.fieldBorderRadius,
      fieldContentPadding: fieldContentPadding ?? this.fieldContentPadding,
      labelStyle: labelStyle ?? this.labelStyle,
      requiredAsteriskStyle: requiredAsteriskStyle ?? this.requiredAsteriskStyle,
      errorTextStyle: errorTextStyle ?? this.errorTextStyle,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      errorPadding: errorPadding ?? this.errorPadding,
      arrowIcon: arrowIcon ?? this.arrowIcon,
      clearIcon: clearIcon ?? this.clearIcon,
      suffixPadding: suffixPadding ?? this.suffixPadding,
      panelBackgroundColor: panelBackgroundColor ?? this.panelBackgroundColor,
      panelDarkBackgroundColor: panelDarkBackgroundColor ?? this.panelDarkBackgroundColor,
      panelBorderColor: panelBorderColor ?? this.panelBorderColor,
      panelDarkBorderColor: panelDarkBorderColor ?? this.panelDarkBorderColor,
      panelBorderRadius: panelBorderRadius ?? this.panelBorderRadius,
      panelBoxShadow: panelBoxShadow ?? this.panelBoxShadow,
      searchTextStyle: searchTextStyle ?? this.searchTextStyle,
      searchHintStyle: searchHintStyle ?? this.searchHintStyle,
      searchCursorColor: searchCursorColor ?? this.searchCursorColor,
      searchIcon: searchIcon ?? this.searchIcon,
      searchClearIcon: searchClearIcon ?? this.searchClearIcon,
      searchBarPadding: searchBarPadding ?? this.searchBarPadding,
      rowTextStyle: rowTextStyle ?? this.rowTextStyle,
      selectedRowTextStyle: selectedRowTextStyle ?? this.selectedRowTextStyle,
      subtitleTextStyle: subtitleTextStyle ?? this.subtitleTextStyle,
      selectedRowColor: selectedRowColor ?? this.selectedRowColor,
      selectedRowDarkColor: selectedRowDarkColor ?? this.selectedRowDarkColor,
      rowPadding: rowPadding ?? this.rowPadding,
      selectedCheckIcon: selectedCheckIcon ?? this.selectedCheckIcon,
      accentColor: accentColor ?? this.accentColor,
      tickBoxSize: tickBoxSize ?? this.tickBoxSize,
      tickBoxBorderRadius: tickBoxBorderRadius ?? this.tickBoxBorderRadius,
      tickBoxLockedColor: tickBoxLockedColor ?? this.tickBoxLockedColor,
      tickBoxBorderColor: tickBoxBorderColor ?? this.tickBoxBorderColor,
      tickBoxCheckColor: tickBoxCheckColor ?? this.tickBoxCheckColor,
      createRowTextStyle: createRowTextStyle ?? this.createRowTextStyle,
      createRowBackgroundColor: createRowBackgroundColor ?? this.createRowBackgroundColor,
      createRowDarkBackgroundColor: createRowDarkBackgroundColor ?? this.createRowDarkBackgroundColor,
      createRowIcon: createRowIcon ?? this.createRowIcon,
      createRowPadding: createRowPadding ?? this.createRowPadding,
      emptyTextStyle: emptyTextStyle ?? this.emptyTextStyle,
      loadingIndicatorColor: loadingIndicatorColor ?? this.loadingIndicatorColor,
      loadingIndicatorStrokeWidth: loadingIndicatorStrokeWidth ?? this.loadingIndicatorStrokeWidth,
      separatorColor: separatorColor ?? this.separatorColor,
      separatorDarkColor: separatorDarkColor ?? this.separatorDarkColor,
      separatorHeight: separatorHeight ?? this.separatorHeight,
    );
  }
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  DEBOUNCER (private)
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

class _Debouncer {
  _Debouncer({required this.milliseconds});
  final int milliseconds;
  Timer? _timer;

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  void cancel() => _timer?.cancel();
  void dispose() => cancel();
}

// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
//  WIDGET
// ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

/// A mobile-first search dropdown.
///
/// See [AdaptiveDropdownStyle] for colour / styling, and the builder callbacks
/// ([itemBuilder], [selectedFieldBuilder], [emptyBuilder], [loadingBuilder])
/// for full UI replacement of individual pieces.
class AdaptiveSearchDropdown<T> extends StatefulWidget {
  const AdaptiveSearchDropdown({
    super.key,
    required this.items,
    required this.label,
    required this.itemAsString,
    this.style,
    this.itemId,
    this.initialItem,
    this.isRequired = false,
    this.readOnly = false,
    this.hintText,
    this.onChanged,
    this.onTap,
    this.onSearch,
    this.itemSubtitle,
    this.isApiLoading = false,
    this.validator,
    this.searchable,
    this.clearable,
    this.onLoadMore,
    this.totalPages,
    this.multiSelect = false,
    this.initialItems,
    this.onSelectionChanged,
    this.isLocked,
    this.canOpen,
    this.canCreate = false,
    this.createLabel,
    this.onCreate,
    this.maxPanelHeight = 260.0,
    this.itemBuilder,
    this.selectedFieldBuilder,
    this.emptyBuilder,
    this.loadingBuilder,
  });

  /// Visual style. `null` → sensible Material defaults.
  final AdaptiveDropdownStyle? style;

  final List<T> items;
  final String label;
  final String Function(T item) itemAsString;
  final Object? Function(T item)? itemId;
  final String? Function(T item)? itemSubtitle;
  final T? initialItem;
  final bool isRequired;
  final bool multiSelect;
  final List<T>? initialItems;
  final void Function(List<T> values)? onSelectionChanged;
  final bool Function(T item)? isLocked;
  final bool Function()? canOpen;
  final bool readOnly;
  final String? hintText;
  final void Function(T? value)? onChanged;
  final Future<List<T>> Function()? onTap;
  final Future<List<T>> Function(String query)? onSearch;
  final bool isApiLoading;
  final String? Function(T? value)? validator;
  final bool? searchable;
  final bool? clearable;
  final Future<List<T>> Function(int page, String query)? onLoadMore;
  final int? totalPages;
  final bool canCreate;
  final String? createLabel;
  final VoidCallback? onCreate;
  final double maxPanelHeight;

  // ─── builder callbacks for full UI replacement ───

  /// Build each row in the dropdown panel yourself. When null the default
  /// row is used. Receives the item, whether it is selected, and whether
  /// the dropdown is in multi-select mode.
  final Widget Function(T item, bool isSelected, bool isMultiSelect)? itemBuilder;

  /// Build the closed-field display yourself. Receives the selected text
  /// and whether the panel is currently open.
  final Widget Function(String text, bool isOpen)? selectedFieldBuilder;

  /// Replaces the "No items to show" / "Nothing matches" widget.
  final Widget Function(String query)? emptyBuilder;

  /// Replaces the centre spinner shown while the first page loads.
  final Widget Function()? loadingBuilder;

  @override
  State<AdaptiveSearchDropdown<T>> createState() =>
      _AdaptiveSearchDropdownState<T>();
}

class _AdaptiveSearchDropdownState<T>
    extends State<AdaptiveSearchDropdown<T>> {
  final _link = LayerLink();
  final _fieldKey = GlobalKey();
  final _formFieldKey = GlobalKey<FormFieldState<T>>();
  final _panel = OverlayPortalController();
  final _searchController = TextEditingController();
  final _searchDebounce = _Debouncer(milliseconds: 400);
  final _scrollController = ScrollController();

  T? _value;
  List<T> _values = <T>[];
  List<T>? _fetched;
  bool _loading = false;

  static const double _minRoom = 160.0;
  static const double _panelGap = 0.0;
  int _page = 1;
  bool _exhausted = false;
  bool _loadingMore = false;

  // ── resolved style helpers ──

  AdaptiveDropdownStyle get _s =>
      widget.style ?? const AdaptiveDropdownStyle();

  Color get _accent => _s.accentColor ?? Colors.green;
  Color get _errorColor => _s.errorBorderColor ?? Colors.red;

  BorderRadius get _fieldRadius =>
      _s.fieldBorderRadius ?? BorderRadius.circular(10.0);

  EdgeInsets get _fieldPadding =>
      _s.fieldContentPadding ??
      const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0);

  BorderRadius get _panelRadius =>
      _s.panelBorderRadius ?? BorderRadius.circular(10.0);

  EdgeInsets get _rowPad =>
      _s.rowPadding ??
      const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0);

  // ────────────────────────────────────────────────────────────────── state ──

  bool get _hasMore {
    if (widget.onLoadMore == null || _exhausted) return false;
    final total = widget.totalPages;
    if (total == null || total <= 0) return true;
    return _page < total;
  }

  @override
  void initState() {
    super.initState();
    _value = widget.initialItem;
    _values = List<T>.from(widget.initialItems ?? const []);
    _scrollController.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(covariant AdaptiveSearchDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(widget.items, oldWidget.items)) {
      _fetched = null;
      if (_searchController.text.trim().isEmpty) {
        _baseCount = widget.items.length;
      }
    }
    if (widget.initialItem != oldWidget.initialItem &&
        widget.initialItem != _value) {
      _value = widget.initialItem;
      if (_formFieldKey.currentState?.hasError ?? false) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _formFieldKey.currentState?.validate();
        });
      }
    }
    if (widget.multiSelect &&
        !listEquals(widget.initialItems, oldWidget.initialItems) &&
        !listEquals(widget.initialItems, _values)) {
      _values = List<T>.from(widget.initialItems ?? const []);
      if (_formFieldKey.currentState?.hasError ?? false) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _formFieldKey.currentState?.validate();
        });
      }
    }
    if (widget.readOnly && !oldWidget.readOnly && _panel.isShowing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _close();
      });
    }
  }

  @override
  void dispose() {
    _searchDebounce.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ────────────────────────────────────────────────────────────────── list ──

  static const int _searchThreshold = 8;
  int _baseCount = 0;
  bool get _showSearch => widget.searchable ?? _baseCount >= _searchThreshold;
  bool get _busy => _loading || widget.isApiLoading;

  List<T> get _visibleItems {
    final base = _fetched ?? widget.items;
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty || widget.onSearch != null) return base;
    return base
        .where(
            (item) => widget.itemAsString(item).toLowerCase().contains(query))
        .toList();
  }

  // ─────────────────────────────────────────────────────────────── actions ──

  Future<void> _open() async {
    if (widget.readOnly) return;
    if (widget.canOpen != null && !widget.canOpen!()) return;

    FocusScope.of(context).unfocus();
    _searchController.clear();
    _fetched = null;
    _baseCount = widget.items.length;
    _page = 1;
    _exhausted = false;
    _panel.show();
    setState(() {});

    final fieldContext = _fieldKey.currentContext;
    if (fieldContext != null && Scrollable.maybeOf(fieldContext) != null) {
      unawaited(
        Scrollable.ensureVisible(
          fieldContext,
          alignment: 0.1,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        ).then((_) {
          if (mounted && _panel.isShowing) setState(() {});
        }),
      );
    }

    if (widget.onTap != null) await _load(() => widget.onTap!());
  }

  void _close() {
    if (!_panel.isShowing) return;
    _searchDebounce.cancel();
    _panel.hide();
    setState(() {});
  }

  Future<void> _load(Future<List<T>> Function() request) async {
    setState(() => _loading = true);
    try {
      final result = await request();
      if (!mounted) return;
      setState(() {
        _fetched = result;
        _loading = false;
        if (_searchController.text.trim().isEmpty) _baseCount = result.length;
        _page = 1;
        _exhausted = result.isEmpty;
      });
      if (_scrollController.hasClients) _scrollController.jumpTo(0);
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  static const double _loadMoreThreshold = 120.0;

  void _onScroll() {
    if (!_panel.isShowing || !_scrollController.hasClients) return;
    if (widget.onLoadMore == null || !_hasMore || _loadingMore || _busy) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - _loadMoreThreshold) {
      unawaited(_loadMore());
    }
  }

  Future<void> _loadMore() async {
    final onLoadMore = widget.onLoadMore;
    if (onLoadMore == null) return;
    final query = _searchController.text.trim();
    final before = (_fetched ?? widget.items).length;
    setState(() => _loadingMore = true);
    try {
      final result = await onLoadMore(_page + 1, query);
      if (!mounted) return;
      setState(() {
        _loadingMore = false;
        if (result.length > before) {
          _fetched = result;
          _page++;
          if (query.isEmpty) _baseCount = result.length;
        } else {
          _exhausted = true;
        }
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadingMore = false;
        _exhausted = true;
      });
    }
  }

  void _onSearchChanged(String value) {
    setState(() {});
    final onSearch = widget.onSearch;
    if (onSearch == null) return;
    _searchDebounce.run(() {
      if (!mounted) return;
      _load(() => onSearch(value.trim()));
    });
  }

  void _select(T? item) {
    setState(() => _value = item);
    final field = _formFieldKey.currentState;
    field?.didChange(item);
    field?.validate();
    widget.onChanged?.call(item);
    _close();
  }

  bool _sameItem(T a, T b) {
    final itemId = widget.itemId;
    if (itemId != null) {
      final left = itemId(a);
      final right = itemId(b);
      if (left != null && right != null) return left == right;
    }
    return a == b || widget.itemAsString(a) == widget.itemAsString(b);
  }

  bool _isSelected(T item) {
    if (!widget.multiSelect) {
      final value = _value;
      return value != null && _sameItem(item, value);
    }
    return _values.any((v) => _sameItem(item, v));
  }

  void _toggle(T item) {
    final at = _values.indexWhere((v) => _sameItem(v, item));
    if (at >= 0 && (widget.isLocked?.call(item) ?? false)) return;
    setState(() {
      _values = at >= 0
          ? (List<T>.from(_values)..removeAt(at))
          : [..._values, item];
    });
    _formFieldKey.currentState?.validate();
    widget.onSelectionChanged?.call(List<T>.unmodifiable(_values));
  }

  void _clear() {
    if (!widget.multiSelect) {
      _select(null);
      return;
    }
    final isLocked = widget.isLocked;
    final keep = isLocked == null ? <T>[] : _values.where(isLocked).toList();
    setState(() => _values = keep);
    _formFieldKey.currentState?.validate();
    widget.onSelectionChanged?.call(List<T>.unmodifiable(keep));
  }

  String get _fieldText {
    if (!widget.multiSelect) {
      final value = _value;
      return value == null ? "" : widget.itemAsString(value);
    }
    if (_values.isEmpty) return "";
    if (_values.length == 1) return widget.itemAsString(_values.first);
    return "${_values.length} selected";
  }

  void _create() {
    _close();
    widget.onCreate?.call();
  }

  // ────────────────────────────────────────────────────────────── geometry ──

  ({double width, double maxHeight, bool openUp}) _geometry(BuildContext ctx) {
    final media = MediaQuery.of(ctx);
    final render = _fieldKey.currentContext?.findRenderObject();
    final box = render is RenderBox && render.hasSize ? render : null;
    final width = box?.size.width ?? media.size.width;
    final top = box == null ? 0.0 : box.localToGlobal(Offset.zero).dy;
    final bottom = top + (box?.size.height ?? 0);
    final wanted = widget.maxPanelHeight;
    final below =
        media.size.height - media.viewInsets.bottom - bottom - _panelGap - 8.0;
    final above = top - media.padding.top - _panelGap - 8.0;
    final openUp = below < math.min(wanted, _minRoom) && above > below;
    final room = openUp ? above : below;
    final floor = math.min(120.0, wanted);
    return (
      width: width,
      maxHeight: room.clamp(floor, wanted),
      openUp: openUp,
    );
  }

  // ─────────────────────────────────────────────────────────────── build ──

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FormField<T>(
      key: _formFieldKey,
      initialValue: widget.initialItem,
      autovalidateMode: AutovalidateMode.disabled,
      validator: (_) {
        if (widget.multiSelect) {
          if (widget.isRequired && _values.isEmpty) {
            return "Please select ${widget.label}";
          }
          return null;
        }
        final selected = _value;
        if (widget.validator != null) return widget.validator!(selected);
        final chosen =
            selected == null ? "" : widget.itemAsString(selected).trim();
        if (widget.isRequired && chosen.isEmpty) {
          return "Please select ${widget.label}";
        }
        return null;
      },
      builder: (field) => OverlayPortal(
        controller: _panel,
        overlayChildBuilder: (ctx) => _buildPanel(ctx, isDark),
        child: _buildField(context, isDark, field),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────── field ──

  Widget _buildField(
      BuildContext context, bool isDark, FormFieldState<T> field) {
    final text = _fieldText;
    final isOpen = _panel.isShowing;
    final canClear = (widget.clearable ?? true) && !widget.readOnly;
    final error = field.errorText;

    final errorBorder = OutlineInputBorder(
      borderRadius: _fieldRadius,
      borderSide: BorderSide(color: _errorColor),
    );

    // If the caller wants to build the whole closed field themselves
    if (widget.selectedFieldBuilder != null) {
      final custom = widget.selectedFieldBuilder!(text, isOpen);
      final wrapped = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.readOnly ? null : (isOpen ? _close : _open),
        child: KeyedSubtree(key: _fieldKey, child: custom),
      );
      return CompositedTransformTarget(link: _link, child: wrapped);
    }

    // Default field decoration — fully replaceable via style.fieldDecoration
    final baseDecoration = _s.fieldDecoration ??
        InputDecoration(
          isDense: true,
          contentPadding: _fieldPadding,
          border: OutlineInputBorder(
            borderRadius: _fieldRadius,
            borderSide: const BorderSide(color: Colors.grey),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: _fieldRadius,
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: _fieldRadius,
            borderSide: const BorderSide(color: Colors.grey),
          ),
        );

    final decoration = baseDecoration.copyWith(
      enabledBorder: error == null ? null : errorBorder,
      focusedBorder: error == null ? null : errorBorder,
      hintText: widget.hintText,
      filled: widget.readOnly ? true : null,
      fillColor:
          widget.readOnly ? (_s.readOnlyFillColor ?? Colors.grey.shade200) : null,
      suffixIconConstraints:
          const BoxConstraints(maxWidth: 80.0, maxHeight: 44.0),
      suffixIcon: widget.readOnly
          ? null
          : _suffix(context, isDark,
              isOpen: isOpen, canClear: canClear && text.isNotEmpty),
      label: RichText(
        text: TextSpan(
          text: widget.label,
          style: _s.labelStyle ?? const TextStyle(color: Colors.grey),
          children: [
            if (widget.isRequired)
              TextSpan(
                text: ' *',
                style: _s.requiredAsteriskStyle ??
                    const TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );

    final fieldTextStyle = widget.readOnly
        ? (_s.readOnlyTextStyle ?? const TextStyle(color: Colors.grey))
        : (_s.fieldTextStyle ?? const TextStyle());

    final anchored = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.readOnly ? null : (isOpen ? _close : _open),
      child: KeyedSubtree(
        key: _fieldKey,
        child: InputDecorator(
          isEmpty: text.isEmpty,
          isFocused: isOpen,
          decoration: decoration,
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: fieldTextStyle,
          ),
        ),
      ),
    );

    if (error == null) {
      return CompositedTransformTarget(link: _link, child: anchored);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CompositedTransformTarget(link: _link, child: anchored),
        Padding(
          padding: _s.errorPadding ??
              const EdgeInsets.only(left: 14.0, top: 4.0),
          child: Text(
            error,
            style: _s.errorTextStyle ??
                const TextStyle(color: Colors.red, fontSize: 12.0),
          ),
        ),
      ],
    );
  }

  // ────────────────────────────────────────────────────────────── suffix ──

  Widget _suffix(BuildContext context, bool isDark,
      {required bool isOpen, required bool canClear}) {
    final arrow = AnimatedRotation(
      turns: isOpen ? 0.5 : 0,
      duration: const Duration(milliseconds: 150),
      child: _s.arrowIcon ??
          const Icon(Icons.keyboard_arrow_down, size: 20.0),
    );

    if (!canClear) {
      return Padding(
        padding:
            _s.suffixPadding ?? const EdgeInsets.symmetric(horizontal: 14.0),
        child: arrow,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _clear,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 6.0, vertical: 10.0),
            child: _s.clearIcon ??
                Icon(Icons.close_rounded,
                    size: 18.0, color: Colors.grey.shade600),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 4.0, right: 14.0),
          child: arrow,
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────── panel ──

  Widget _buildPanel(BuildContext overlayContext, bool isDark) {
    final geometry = _geometry(overlayContext);

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _close,
            child: const SizedBox.expand(),
          ),
        ),
        Positioned(
          left: 0,
          top: 0,
          child: CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            targetAnchor:
                geometry.openUp ? Alignment.topLeft : Alignment.bottomLeft,
            followerAnchor:
                geometry.openUp ? Alignment.bottomLeft : Alignment.topLeft,
            offset: Offset(0, geometry.openUp ? -_panelGap : _panelGap),
            child: SizedBox(
              width: geometry.width,
              child: _panelBody(overlayContext, isDark, geometry.maxHeight),
            ),
          ),
        ),
      ],
    );
  }

  Widget _panelBody(BuildContext context, bool isDark, double maxHeight) {
    final border = isDark
        ? (_s.panelDarkBorderColor ?? Colors.grey.shade800)
        : (_s.panelBorderColor ?? Colors.grey.shade300);

    final bgColor = isDark
        ? (_s.panelDarkBackgroundColor ?? Colors.grey.shade900)
        : (_s.panelBackgroundColor ?? Colors.white);

    return Material(
      color: Colors.transparent,
      child: Container(
        constraints: BoxConstraints(maxHeight: maxHeight),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: _panelRadius,
          border: Border.all(color: border),
          boxShadow: _s.panelBoxShadow ??
              [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.10),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
        ),
        child: ClipRRect(
          borderRadius: _panelRadius,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_showSearch) _searchBar(context, isDark, border),
              if (widget.canCreate) _addRow(context, isDark, border),
              Flexible(child: _list(context, isDark, border)),
            ],
          ),
        ),
      ),
    );
  }

  // ────────────────────────────────────────────────────────── search bar ──

  Widget _searchBar(BuildContext context, bool isDark, Color border) {
    return Container(
      padding: _s.searchBarPadding ??
          const EdgeInsets.fromLTRB(12.0, 2.0, 6.0, 2.0),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: border)),
      ),
      child: Row(
        children: [
          _s.searchIcon ??
              Icon(Icons.search_rounded,
                  size: 18.0, color: Colors.grey.shade600),
          const SizedBox(width: 8.0),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              style: _s.searchTextStyle ?? const TextStyle(),
              cursorColor:
                  _s.searchCursorColor ?? Theme.of(context).primaryColor,
              cursorHeight: 20,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                hintText: "Search ${widget.label.toLowerCase()}",
                hintStyle:
                    _s.searchHintStyle ?? const TextStyle(color: Colors.grey),
              ),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            InkWell(
              onTap: () {
                _searchController.clear();
                _onSearchChanged("");
              },
              customBorder: const CircleBorder(),
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: _s.searchClearIcon ??
                    Icon(Icons.close_rounded,
                        size: 16.0, color: Colors.grey.shade600),
              ),
            ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────── add row ──

  Widget _addRow(BuildContext context, bool isDark, Color border) {
    final bgColor = isDark
        ? (_s.createRowDarkBackgroundColor ??
            _accent.withValues(alpha: 0.15))
        : (_s.createRowBackgroundColor ?? Colors.grey.shade100);

    return InkWell(
      onTap: _create,
      child: Container(
        padding: _s.createRowPadding ?? _rowPad,
        decoration: BoxDecoration(
          color: bgColor,
          border: Border(bottom: BorderSide(color: border)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                widget.createLabel ?? "Add ${widget.label}",
                style: _s.createRowTextStyle ??
                    TextStyle(
                        fontWeight: FontWeight.w600, color: _accent),
              ),
            ),
            const SizedBox(width: 8.0),
            _s.createRowIcon ??
                Container(
                  height: 22.0,
                  width: 22.0,
                  decoration: BoxDecoration(
                    color: _accent,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(Icons.add_rounded,
                        size: 15.0, color: _s.tickBoxCheckColor ?? Colors.white),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────────────── list / rows ──

  Widget _list(BuildContext context, bool isDark, Color border) {
    if (_busy && !_loadingMore) {
      if (widget.loadingBuilder != null) return widget.loadingBuilder!();
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        child: Center(
          child: SizedBox(
            height: 22.0,
            width: 22.0,
            child: CircularProgressIndicator(
              strokeWidth: _s.loadingIndicatorStrokeWidth ?? 2,
              color: _s.loadingIndicatorColor,
            ),
          ),
        ),
      );
    }

    final items = _visibleItems;

    if (items.isEmpty) {
      if (widget.emptyBuilder != null) {
        return widget.emptyBuilder!(_searchController.text.trim());
      }
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12.0),
        child: Center(
          child: Text(
            _searchController.text.trim().isEmpty
                ? "No ${widget.label.toLowerCase()} to show"
                : "Nothing matches that",
            style: _s.emptyTextStyle ?? const TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

    final sepHeight = _s.separatorHeight ?? 1.0;
    final sepColor = isDark
        ? (_s.separatorDarkColor ?? border)
        : (_s.separatorColor ?? border);

    return ListView.separated(
      controller: _scrollController,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: items.length + (_loadingMore ? 1 : 0),
      separatorBuilder: (_, _) =>
          Divider(height: sepHeight, thickness: sepHeight, color: sepColor),
      itemBuilder: (context, index) => index >= items.length
          ? _loadingMoreRow()
          : _row(context, isDark, items[index]),
    );
  }

  Widget _loadingMoreRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Center(
        child: SizedBox(
          height: 16.0,
          width: 16.0,
          child: CircularProgressIndicator(
            strokeWidth: _s.loadingIndicatorStrokeWidth ?? 2,
            color: _s.loadingIndicatorColor,
          ),
        ),
      ),
    );
  }

  Widget _tickBox(bool isSelected, {bool isLocked = false}) {
    final fill =
        isLocked ? (_s.tickBoxLockedColor ?? Colors.grey.shade600) : _accent;
    final size = _s.tickBoxSize ?? 18.0;
    final radius =
        _s.tickBoxBorderRadius ?? BorderRadius.circular(4.0);

    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: isSelected ? fill : Colors.transparent,
        borderRadius: radius,
        border: Border.all(
          color: isSelected
              ? fill
              : (_s.tickBoxBorderColor ?? Colors.grey.shade600),
          width: 1.5,
        ),
      ),
      child: isSelected
          ? Icon(Icons.check_rounded,
              size: size * 0.72,
              color: _s.tickBoxCheckColor ?? Colors.white)
          : null,
    );
  }

  Widget _row(BuildContext context, bool isDark, T item) {
    final isSelected = _isSelected(item);

    // Full custom row via builder
    if (widget.itemBuilder != null) {
      return InkWell(
        onTap: () => widget.multiSelect ? _toggle(item) : _select(item),
        child: widget.itemBuilder!(item, isSelected, widget.multiSelect),
      );
    }

    final subtitle = widget.itemSubtitle?.call(item);

    final selectedBg = isDark
        ? (_s.selectedRowDarkColor ?? _accent.withValues(alpha: 0.12))
        : (_s.selectedRowColor ?? Colors.grey.shade100);

    final titleStyle = isSelected
        ? (_s.selectedRowTextStyle ??
            TextStyle(
                fontSize: 13.0, fontWeight: FontWeight.w600, color: _accent))
        : (_s.rowTextStyle ?? const TextStyle(fontSize: 13.0));

    return InkWell(
      onTap: () => widget.multiSelect ? _toggle(item) : _select(item),
      child: Container(
        padding: _rowPad,
        color: isSelected ? selectedBg : Colors.transparent,
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.itemAsString(item),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: titleStyle,
                  ),
                  if (subtitle != null && subtitle.trim().isNotEmpty) ...[
                    const SizedBox(height: 2.0),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _s.subtitleTextStyle ??
                          const TextStyle(fontSize: 11.0),
                    ),
                  ],
                ],
              ),
            ),
            if (widget.multiSelect) ...[
              const SizedBox(width: 8.0),
              _tickBox(
                isSelected,
                isLocked:
                    isSelected && (widget.isLocked?.call(item) ?? false),
              ),
            ] else if (isSelected) ...[
              const SizedBox(width: 8.0),
              _s.selectedCheckIcon ??
                  Icon(Icons.check_rounded, size: 18.0, color: _accent),
            ],
          ],
        ),
      ),
    );
  }
}
