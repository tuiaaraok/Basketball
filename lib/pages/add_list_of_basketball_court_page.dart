import 'package:basketball/hive/hive_boxes.dart';
import 'package:basketball/hive/model/basketball_court_model.dart';
import 'package:basketball/widgets/btn_widget.dart';
import 'package:basketball/widgets/form_widget.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:keyboard_actions/keyboard_actions.dart';

import '../them/them.dart';
import '../widgets/app_bar_widget.dart';

class AddListOfBasketballCourtPage extends StatefulWidget {
  const AddListOfBasketballCourtPage({super.key});

  @override
  State<AddListOfBasketballCourtPage> createState() =>
      _AddListOfBasketballCourtPageState();
}

class _AddListOfBasketballCourtPageState
    extends State<AddListOfBasketballCourtPage> {
  late FormFieldConfig nameOfTheBasketballCourtConfig;
  late FormFieldConfig locationOfTheBasketballCourtConfig;
  late FormFieldConfig sizeOfTheBasketballCourtConfig;
  late FormFieldConfig basketCourtCoveringConfig;
  late FormFieldConfig pricePerHourConfig;
  final List<Uint8List> _image = [];
  int currentIndex = 0;
  Future getLostData() async {
    XFile? picker = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picker == null) return;
    List<int> imageBytes = await picker.readAsBytes();
    _image.add(Uint8List.fromList(imageBytes));
    setState(() {});
  }

  bool get isValid {
    return nameOfTheBasketballCourtConfig.controller.text.isNotEmpty &&
        locationOfTheBasketballCourtConfig.controller.text.isNotEmpty &&
        sizeOfTheBasketballCourtConfig.controller.text.isNotEmpty &&
        basketCourtCoveringConfig.controller.text.isNotEmpty &&
        pricePerHourConfig.controller.text.isNotEmpty &&
        currentLighting.isNotEmpty &&
        _image.isNotEmpty;
  }

  String currentLighting = "";
  @override
  void initState() {
    nameOfTheBasketballCourtConfig = FormFieldConfig(
      title: "Name of the basketball court",
      controller: TextEditingController(),
    );
    locationOfTheBasketballCourtConfig = FormFieldConfig(
      title: "Location of the basketball court",
      controller: TextEditingController(),
    );
    sizeOfTheBasketballCourtConfig = FormFieldConfig(
      title: "Size of a basketball court",
      controller: TextEditingController(),
      keyboardType: TextInputType.datetime,
    );
    basketCourtCoveringConfig = FormFieldConfig(
      title: "Basketball court covering",
      controller: TextEditingController(),
    );
    pricePerHourConfig = FormFieldConfig(
      title: "Price per hour",
      controller: TextEditingController(),
      keyboardType: TextInputType.number,
      focusNode: FocusNode(),
    );
    nameOfTheBasketballCourtConfig.controller.addListener(
      () => setState(() {}),
    );
    locationOfTheBasketballCourtConfig.controller.addListener(
      () => setState(() {}),
    );
    sizeOfTheBasketballCourtConfig.controller.addListener(
      () => setState(() {}),
    );

    basketCourtCoveringConfig.controller.addListener(() => setState(() {}));
    nameOfTheBasketballCourtConfig.controller.addListener(
      () => setState(() {}),
    );
    pricePerHourConfig.controller.addListener(() => setState(() {}));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return KeyboardActions(
            config: KeyboardActionsConfig(
              keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
              nextFocus: false,
              actions: [
                KeyboardActionsItem(
                  focusNode: (pricePerHourConfig.focusNode) as FocusNode,
                ),
              ],
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Center(
                  child: SizedBox(
                    width: 360.w,

                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          MainAppBar(title: 'Add a new basketball court'),
                          SizedBox(height: 43.h),
                          FormWidget.textFieldForm(
                            nameOfTheBasketballCourtConfig,
                          ),
                          SizedBox(height: 16.h),
                          FormWidget.textFieldForm(
                            locationOfTheBasketballCourtConfig,
                          ),
                          SizedBox(height: 16.h),
                          FormWidget.textFieldForm(
                            sizeOfTheBasketballCourtConfig,
                          ),
                          SizedBox(height: 16.h),
                          FormWidget.textFieldForm(basketCourtCoveringConfig),
                          SizedBox(height: 16.h),
                          FormWidget.textFieldForm(pricePerHourConfig),
                          SizedBox(height: 18.h),
                          Column(
                            children: [
                              Text(
                                "Lighting",
                                style: GoogleFonts.openSans(
                                  fontSize: 18.sp,
                                  color: Color(0xFF3E1F64),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 18.h),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children:
                                    ["Yes", "No"].map((toElement) {
                                      return GestureDetector(
                                        onTap: () {
                                          if (toElement == currentLighting) {
                                            currentLighting = "";
                                          } else {
                                            currentLighting = toElement;
                                          }
                                          setState(() {});
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            vertical: 10.h,
                                            horizontal: 30.w,
                                          ),
                                          margin: EdgeInsets.only(
                                            right:
                                                toElement == "Yes" ? 16.w : 0,
                                          ),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(5.r),
                                            ),
                                            border: Border.all(
                                              color:
                                                  containerTextFielBorderColor,
                                              width: 1.w,
                                            ),
                                            color:
                                                currentLighting == toElement
                                                    ? Color(0xFFF36616)
                                                    : null,
                                          ),
                                          child: Center(
                                            child: Text(
                                              toElement,
                                              style: GoogleFonts.openSans(
                                                fontSize: 18.sp,
                                                color:
                                                    currentLighting == toElement
                                                        ? Colors.white
                                                        : Color(0xFFF36616),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                              ),
                            ],
                          ),
                          SizedBox(height: 18.h),
                          SizedBox(
                            height: 238.31.h,
                            width: double.infinity,
                            child: Stack(
                              children: [
                                PageView.builder(
                                  itemCount: _image.length + 1,
                                  onPageChanged: (value) {
                                    currentIndex = value;

                                    setState(() {});
                                  },
                                  itemBuilder: (context, index) {
                                    return GestureDetector(
                                      onTap: () => getLostData(),
                                      child: Container(
                                        height: 238.31.h,
                                        width: double.infinity,

                                        decoration: BoxDecoration(
                                          color: Color(0xFFFFE5D6),
                                          border: Border.all(
                                            width: 2.31.w,
                                            color: Color(0xFF3E1F64),
                                          ),
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(12.r),
                                          ),
                                          image:
                                              index == 0
                                                  ? null
                                                  : DecorationImage(
                                                    image: MemoryImage(
                                                      _image[index - 1],
                                                    ),
                                                    fit: BoxFit.fill,
                                                  ),
                                        ),
                                        child:
                                            index == 0
                                                ? Center(
                                                  child: SvgPicture.asset(
                                                    "assets/icons/default_image.svg",
                                                  ),
                                                )
                                                : null,
                                      ),
                                    );
                                  },
                                ),
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Container(
                                    margin: EdgeInsets.only(bottom: 10.h),
                                    padding: EdgeInsets.symmetric(
                                      vertical: 3.h,
                                      horizontal: 5.w,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(20.r),
                                      ),
                                      color: Colors.grey.withValues(alpha: 0.6),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children:
                                          List<int>.generate(
                                            _image.length + 1,
                                            (int index) => index,
                                            growable: true,
                                          ).map((toElement) {
                                            return CircleAvatar(
                                              radius: 3.r,
                                              backgroundColor:
                                                  toElement == currentIndex
                                                      ? Colors.black
                                                      : Colors.white,
                                            );
                                          }).toList(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 107.h),
                          CreateBtnWidget(
                            isValid: isValid,
                            onTap: () {
                              if (isValid) {
                                Hive.box<BasketballCourtModel>(
                                  HiveBoxes.basketballCourtModel,
                                ).add(
                                  BasketballCourtModel(
                                    basketballCourtCovering:
                                        basketCourtCoveringConfig
                                            .controller
                                            .text,
                                    nameOfTheBasketballCourt:
                                        nameOfTheBasketballCourtConfig
                                            .controller
                                            .text,
                                    locationOfTheBasketballCourt:
                                        locationOfTheBasketballCourtConfig
                                            .controller
                                            .text,
                                    sizeOfBasketballCourt:
                                        sizeOfTheBasketballCourtConfig
                                            .controller
                                            .text,
                                    pricePerHour:
                                        pricePerHourConfig.controller.text,
                                    lighting: currentLighting,
                                    images: _image,
                                  ),
                                );
                                Navigator.pop(context);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
