import 'package:flutter/material.dart';

class drawerTile extends StatelessWidget {
  final String title;
  final Widget leading;
  final void Function()? onTap;

  const drawerTile({
    super.key,
    required this.title,
    required this.leading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.only(left: 40),
      title: Text(title),
      leading: leading,
      onTap: onTap,
    );
  }
}
