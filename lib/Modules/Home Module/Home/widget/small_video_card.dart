import 'package:emmet/Widgets/toast_dialogs_sheet/custom_dialoge.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class SmallVideoCard extends StatelessWidget {
  String? imageUrl;
   SmallVideoCard({
    Key? key,
    this.imageUrl
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 100,
          decoration: BoxDecoration(
              color: Colors.red,
              image: imageUrl!=null?
              DecorationImage(
                fit: BoxFit.cover,
                image: NetworkImage(
                   imageUrl.toString()
                ),
              )

                  : const DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(
                  AssetPaths.PROEPRTY_IMAGE,
                ),
              ),
              borderRadius: BorderRadius.circular(16)),
        ),
        Positioned(
            // bottom: 15,
            right: 0,
            left: 0,
            bottom: 0,
            top: 0,
            // left: 0,
            child: Center(
              child: Image.asset(
                AssetPaths.PLAY_ICON,
                height: 40,
                fit: BoxFit.cover,
              ),
            )),

             Positioned.fill(                
              right: 0,
              left: 0,
              bottom: 0,
              child: Container(
                 width: 100,
                decoration: BoxDecoration(
                  
                       gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.RED_COLOR.withOpacity(.01),
                          AppColors.RED_COLOR.withOpacity(.7)
                        ]),

                
                    borderRadius: const  BorderRadius.only(

                      // topLeft: Radius.circular(90),
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12)
                    )),
              ),
            ),

        // Positioned(
        //     bottom: 0,
        //     right: 0,
        //     left: 0,
        //     child: ClipRRect(
        //       borderRadius: const BorderRadius.only(
        //           bottomLeft: Radius.circular(15),
        //           bottomRight: Radius.circular(12)),
        //       child: Image.asset(
        //         AssetPaths.BOTTOM_DECORATION,
        //         fit: BoxFit.cover,
        //       ),
        //     )),
   ],
    );
  }
}