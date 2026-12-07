import 'package:material_ui/material_ui.dart';

/// Provides a search field with optional change and submit callbacks.
class SearchWidgets extends StatefulWidget {
  const SearchWidgets({
    super.key,
    this.controller,
    this.hintText = 'Search coffee',
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<SearchWidgets> createState() => _SearchWidgetsState();
}

class _SearchWidgetsState extends State<SearchWidgets> {
  // Use the provided controller, or own one for this widget.
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      textInputAction: TextInputAction.search,
      style: const TextStyle(color: Color(0xff2A2A2A), fontSize: 14),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xff313131),
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Color(0xffA2A2A2), fontSize: 14),
        prefixIcon: const Icon(Icons.search, color: Color(0xffA2A2A2)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xffC67C4E), width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
}
