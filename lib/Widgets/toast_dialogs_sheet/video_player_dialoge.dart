
import 'package:emmet/Modules/Home%20Module/Home/widget/video_player.dart';

import 'package:emmet/Widgets/toast_dialogs_sheet/custom_dialoge.dart';

import 'package:flutter/material.dart';

class VideoPlayerDialoge extends StatefulWidget {
  String? title, videoPath;
  VideoPlayerDialoge({this.title, this.videoPath, super.key});

  @override
  State<VideoPlayerDialoge> createState() => _VideoPlayerDialogeState();
}

class _VideoPlayerDialogeState extends State<VideoPlayerDialoge> {
  @override
  Widget build(BuildContext context) {
    return CustomDialogs(
        Heading: widget.title,
        child:
             Padding(padding: const EdgeInsets.all(20), child: VideoPlayer(videoPath: widget.videoPath,)));
  }
}
