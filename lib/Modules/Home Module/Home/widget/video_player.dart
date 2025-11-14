import 'package:chewie/chewie.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';

class VideoPlayer extends StatefulWidget {
  final double? aspectRatio;
  final String? videoPath, videoTitle, videoType;

  const VideoPlayer(
      {super.key,
      this.aspectRatio,
      this.videoPath,
      this.videoTitle,
      this.videoType});

  @override
  _VideoPlayerState createState() => _VideoPlayerState();
}

class _VideoPlayerState extends State<VideoPlayer> {
  late VideoPlayerController videoPlayerController;
  ChewieController? chewieController;
  String? videoUrl =
      "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4";

  @override
  void initState() {
    _initPlayer();
    print(widget.videoPath);
    super.initState();
  }

  // @override
  // void dispose() {
  //   if (chewieController?.isFullScreen != true) {
  //     chewieController?.dispose();
  //     videoPlayerController.dispose();
  //     super.dispose();
  //   }
  // }

  @override
  void dispose() {
    videoPlayerController.dispose();
    chewieController?.dispose();
    super.dispose();
  }

  void _initPlayer() async {
    videoPlayerController = VideoPlayerController.networkUrl(
        Uri.parse(widget.videoPath ?? videoUrl!));

    await videoPlayerController.initialize();
    chewieController = ChewieController(
      videoPlayerController: videoPlayerController,
      autoPlay: false,
      looping: false,
      fullScreenByDefault: false,
      showOptions: false,
      allowFullScreen: false,
      materialProgressColors: ChewieProgressColors(
        handleColor: AppColors.RED_COLOR,
        playedColor: AppColors.RED_COLOR,
        bufferedColor: AppColors.TRANSPARENT_COLOR,
      ),
      // deviceOrientationsOnEnterFullScreen: [
      //   // DeviceOrientation.landscapeLeft,
      //   // DeviceOrientation.landscapeRight,
      //   DeviceOrientation.portraitDown,
      //   DeviceOrientation.portraitUp,
      // ],
      // deviceOrientationsAfterFullScreen: [
      //   // DeviceOrientation.landscapeLeft,
      //   // DeviceOrientation.landscapeRight,
      //   DeviceOrientation.portraitDown,
      //   DeviceOrientation.portraitUp,
      // ],
      // additionalOptions: (context) {
      //   return <OptionItem>[
      //     OptionItem(
      //       onTap: () => debugPrint("Option 1 pressed!"),
      //       iconData: Icons.chat,
      //       title: "Option 1",
      //     ),
      //     OptionItem(
      //       onTap: () => debugPrint("Option 2 pressed!"),
      //       iconData: Icons.share,
      //       title: "Option 2",
      //     ),
      //   ];
      // },
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio:
          widget.aspectRatio ?? videoPlayerController.value.aspectRatio,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: <Widget>[
          // chewieController != null
          //     ? Container(
          //         // color: AppColors.THEME_COLOR_WHITE,
          //         height: 180.h,
          //         width: MediaQuery.of(context).size.width,
          //         color: AppColors.WHITE_COLOR,
          //         child: Chewie(
          //           controller: chewieController!,
          //         ),
          //       )
          //     : const Center(
          //         child: CircularProgressIndicator(),
          //       ),
          chewieController != null
              ? Padding(
                  padding: EdgeInsets.zero,
                  //symmetric(vertical: 10, horizontal: 10),
                  child: Chewie(
                    controller: chewieController!,
                  ),
                )
              : const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.RED_COLOR,
                  ),
                ),
        ],
      ),
    );
  }
}
