import 'package:flutter/material.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
    required this.titleStyle,
    this.backgroundColor,
    this.leading,
    this.trailing = const <Widget>[],
    this.horizontalPadding = 20,
    this.height = 64,
  });

  final String title;
  final TextStyle titleStyle;
  final Color? backgroundColor;
  final Widget? leading;
  final List<Widget> trailing;
  final double horizontalPadding;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: backgroundColor,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: titleStyle,
            ),
          ),
          ..._withSpacing(trailing),
        ],
      ),
    );
  }

  List<Widget> _withSpacing(List<Widget> items) {
    if (items.isEmpty) {
      return const <Widget>[];
    }

    final List<Widget> result = <Widget>[];
    for (int i = 0; i < items.length; i++) {
      result.add(items[i]);
      if (i != items.length - 1) {
        result.add(const SizedBox(width: 12));
      }
    }
    return result;
  }
}
