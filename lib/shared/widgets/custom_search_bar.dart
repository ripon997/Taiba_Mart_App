import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

class CustomSearchBar extends StatefulWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final VoidCallback? onFilterPressed;
  final bool readOnly;
  final bool showFilter;
  final bool autofocus;

  const CustomSearchBar({
    super.key,
    this.controller,
    this.onChanged,
    this.onTap,
    this.onFilterPressed,
    this.readOnly = false,
    this.showFilter = true,
    this.autofocus = false,
  });

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode.addListener(_onFocusChange);
    _controller.addListener(_onTextChange);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    _focusNode.removeListener(_onFocusChange);
    _controller.removeListener(_onTextChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  void _onTextChange() {
    setState(() {
      _hasText = _controller.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44, // ✅ Fixed height with SizedBox
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.searchBarBackground,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _isFocused ? AppColors.primary : AppColors.searchBarBorder,
            width: _isFocused ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            // Search Icon
            const Padding(
              padding: EdgeInsets.only(left: 12),
              child: Icon(
                Icons.search_rounded,
                color: AppColors.searchBarIcon,
                size: 20,
              ),
            ),

            // Search Input
            Expanded(
              child: Center( // ✅ Center the TextField vertically
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  readOnly: widget.readOnly,
                  autofocus: widget.autofocus,
                  onTap: widget.onTap,
                  onChanged: (value) {
                    widget.onChanged?.call(value);
                  },
                  textAlignVertical: TextAlignVertical.center, // ✅ Center text
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textPrimary,
                    height: 1.2, // ✅ Line height
                  ),
                  decoration: const InputDecoration(
                    hintText: AppStrings.searchHint,
                    hintStyle: TextStyle(
                      color: AppColors.searchBarHint,
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8),
                    isDense: true, // ✅ Compact mode
                  ),
                ),
              ),
            ),

            // Clear Button
            if (_hasText)
              GestureDetector(
                onTap: () {
                  _controller.clear();
                  widget.onChanged?.call('');
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(
                    Icons.close_rounded,
                    color: AppColors.textTertiary,
                    size: 18,
                  ),
                ),
              ),

            // Filter
            if (widget.showFilter) ...[
              Container(
                height: 22,
                width: 1,
                color: AppColors.border,
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.onFilterPressed,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(22),
                    bottomRight: Radius.circular(22),
                  ),
                  child: const SizedBox(
                    width: 44,
                    height: 44,
                    child: Icon(
                      Icons.tune_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ] else
              const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }
}