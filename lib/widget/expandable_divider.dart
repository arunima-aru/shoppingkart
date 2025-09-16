import 'package:flutter/material.dart';
import 'package:shopping_cart/constants/style.dart';

class ExpandableDivider extends StatefulWidget {
  final String label;
  final Widget widget;

  const ExpandableDivider({
    super.key,
    required this.label,
    required this.widget,
  });

  @override
  State<ExpandableDivider> createState() => _ExpandableDividerState();
}

class _ExpandableDividerState extends State<ExpandableDivider> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(thickness: 1),
        ListTile(
          title: Text(widget.label,style: AppTextStyles.textStyle_500_14.copyWith(fontSize: 16),),
          trailing: IconButton(
            icon: Icon(
              _isExpanded
                  ? Icons.keyboard_arrow_down
                  : Icons.keyboard_arrow_right,
            ),
            onPressed: () => setState(() {
              _isExpanded = !_isExpanded;
            }),
          ),
        ),
        if (_isExpanded)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: widget.widget,
          ),
      ],
    );
  }
}