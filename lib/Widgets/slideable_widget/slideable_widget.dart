import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class CustomSlidableWidget extends StatelessWidget {
  final Widget child;
  final Function()? onTap;
  final bool? isenable;

  const CustomSlidableWidget(
      {super.key, required this.child, this.onTap, this.isenable});

  @override
  Widget build(BuildContext context) {
    return Slidable(
      // endActionPane:  ActionPane(motion: const ScrollMotion(),),
      // actionExtentRatio: 0.25,
      enabled: isenable ?? true,
      // secondaryActions: [
      //   IconSlideAction(
      //     color: Colors.transparent,
      //     iconWidget: _deleteIcon(),
      //     onTap: onTap,
      //   ),
      // ],
      child: child,
    );
  }

  Widget _deleteIcon() {
    return Image.asset(
      AssetPaths.DELETE_ICON,
      scale: 3,
    );
  }
}
