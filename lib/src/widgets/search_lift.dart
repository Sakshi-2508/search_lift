import 'package:flutter/material.dart';
import 'package:search_lift/controllers/search_lift_controller.dart';


class SearchLift<T> extends StatefulWidget {
  final List<T> items;
  final List<SearchField<T>> searchableFields;
  final Widget Function(BuildContext context, T item, String query) itemBuilder;
  final String hintText;
  final List<String> animatedHints;
  final Widget? emptyState;

  const SearchLift({
    super.key,
    required this.items,
    required this.searchableFields,
    required this.itemBuilder,
    this.hintText = 'Search...',
    this.animatedHints = const [],
    this.emptyState,
  });

  @override
  State<SearchLift<T>> createState() => _SearchLiftState<T>();
}

class _SearchLiftState<T> extends State<SearchLift<T>> {
  late SearchLiftController<T> _controller;
  late List<T> _results;
  String _query = '';
  int _hintIndex = 0;

  @override
  void initState() {
    super.initState();

    _controller = SearchLiftController<T>(
      items: widget.items,
      searchableFields: widget.searchableFields,
    );

    _results = widget.items;

    if (widget.animatedHints.isNotEmpty) {
      Future.delayed(const Duration(seconds: 2), _changeHint);
    }
  }

  void _changeHint() {
    if (!mounted || widget.animatedHints.isEmpty) return;

    setState(() {
      _hintIndex = (_hintIndex + 1) % widget.animatedHints.length;
    });

    Future.delayed(const Duration(seconds: 2), _changeHint);
  }

  void _onSearchChanged(String value) {
    setState(() {
      _query = value;
      _results = _controller.search(value);
    });
  }

  String get _currentHint {
    if (widget.animatedHints.isEmpty) return widget.hintText;
    return widget.animatedHints[_hintIndex];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          onChanged: _onSearchChanged,
          decoration: InputDecoration(
            hintText: _currentHint,
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 12),
        if (_results.isEmpty)
          widget.emptyState ?? const Text('No results found')
        else
          ..._results.map((item) => widget.itemBuilder(context, item, _query)),
      ],
    );
  }
}
