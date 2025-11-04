import 'package:emmet/utils/app_strings.dart';
import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:map_location_picker/map_location_picker.dart';
// import 'package:flutter_google_places_hoc081098/flutter_google_places_hoc081098.dart';
// import 'package:google_maps_webservice/places.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class AppConstant {
  // WEBVIEW URL
  static const String WEB_VIEW_URL = "https://www.lipsum.com/";

  //Date Formats
  static const String MM_DD_YYYY_FORMAT = 'MM/dd/yyyy';
  static bool is_phone = false;
  static bool is_agent = false;

  static String? selectedCard = "**** **** **** 4582";

  static List Title = [
    "**** **** **** 4582",
    "**** **** **** 4583",
    "**** **** **** 4584",
  ];

  static List icons = [
    AssetPaths.VISA_ICON,
    AssetPaths.VISA_ICON,
    AssetPaths.VISA_ICON,
  ];

  static final GlobalKey<FormState> addCardFormKey = GlobalKey<FormState>();

  static final TextEditingController account_holder_controller =
      TextEditingController();

  static final TextEditingController account_number_controller =
      TextEditingController();

  static final TextEditingController expiry_controller =
      TextEditingController();

  static final TextEditingController cvc_controller = TextEditingController();

  static MaskTextInputFormatter MASK_TEXT_FORMATTER_PHONE_NO =
      MaskTextInputFormatter(
        mask: '+1(###) ###-####',
        filter: {"#": RegExp(r'[0-9]')},
        type: MaskAutoCompletionType.lazy,
      );

  static MaskTextInputFormatter MASK_TEXT_FORMATTER_CARD_NO =
      MaskTextInputFormatter(
        mask: '#### #### #### ####',
        filter: {"#": RegExp(r'[0-9]')},
        type: MaskAutoCompletionType.lazy,
      );

  static MaskTextInputFormatter MASK_TEXT_FORMATTER_EXPIRY =
      MaskTextInputFormatter(
        mask: '##/##',
        filter: {"#": RegExp(r'[0-9]')},
        type: MaskAutoCompletionType.lazy,
      );

  // static const googleApiKey = "AIzaSyBmaS0B0qwokES4a_CiFNVkVJGkimXkNsk";
  static const googleApiKey = "AIzaSyC-Kk1TxBU_u-B690QLRidA2z0nwBUbL_E";
  static Future<Map<String, dynamic>> findStreetAreaMethod({
    required BuildContext context,
    String? prediction,
  }) async {
    Map<String, dynamic>? addressDetail = {
      "address": null,
      "city": null,
      "state": null,
    };
    try {
      List? addressInArray = prediction?.split(",");
      print("Address in array:${addressInArray}");
      String address = "";
      if (addressInArray != null) {
        if (addressInArray.length == 1) {
          addressDetail["address"] = addressInArray[0];
        } else {
          for (int i = 0; i < addressInArray.length - 2; i++) {
            address = address + addressInArray[i];
          }
          addressDetail["address"] = prediction;
          addressDetail["state"] =
              (addressInArray[addressInArray.length - 2] ?? "");
          addressDetail["city"] =
              (addressInArray[addressInArray.length - 3] ?? "");
        }
      }
    } catch (e) {
      print("error:${e}");
    }
    return addressDetail;
  }

  // static Future<Prediction?> addressPicker(BuildContext context) {
  //   return PlacesAutocomplete.show(
  //     offset: 0,
  //     mounted: true,
  //     logo:  const Text(""),
  //     types: [],
  //     strictbounds: false,
  //     context: context,
  //     apiKey: googleApiKey,
  //     mode: Mode.overlay,
  //     language: "en",
  //   );
  // }

  static Future<Prediction?> addressPicker(BuildContext context) async {
    Prediction? selectedPrediction;

    await showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Select Address'),
            content: SizedBox(
              height: 400.h,
              width: 300.w,
              child: PlacesAutocomplete(
                apiKey: googleApiKey,
                searchHintText: "Search for a place",
                mounted: true,
                hideBackButton: true,
                debounceDuration: const Duration(milliseconds: 500),
                onSelected: (Prediction value) {
                  selectedPrediction = value;
                },
                onGetDetailsByPlaceId: (PlacesDetailsResponse? details) {
                  // optional: use details.result.formattedAddress
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Done'),
              ),
            ],
          ),
    );

    return selectedPrediction;
  }

  static List client_names = [
    AppStrings.JOHN_SMITH,
    AppStrings.SARA_SMITH,
    AppStrings.JAMES,
    AppStrings.MICHEAL,
    AppStrings.JASON_SMITH,
    AppStrings.ADAM,
  ];
  static List client_images = [
    AssetPaths.USER_IMAGE,
    AssetPaths.USER_IMAGE1,
    AssetPaths.USER_IMAGE2,
    AssetPaths.USER_IMAGE,
    AssetPaths.USER_IMAGE1,
    AssetPaths.USER_IMAGE2,
  ];
}
