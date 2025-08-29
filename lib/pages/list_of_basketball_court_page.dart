import 'package:basketball/hive/hive_boxes.dart';
import 'package:basketball/hive/model/basketball_court_model.dart';
import 'package:basketball/pages/add_list_of_basketball_court_page.dart';
import 'package:basketball/pages/basketball_cour_details_page.dart';
import 'package:basketball/widgets/app_bar_widget.dart';

import 'package:hive_flutter/hive_flutter.dart';

import '../them/them.dart';

class ListOfBasketballCourtPage extends StatefulWidget {
  const ListOfBasketballCourtPage({super.key});

  @override
  State<ListOfBasketballCourtPage> createState() =>
      _ListOfBasketballCourtPageState();
}

class _ListOfBasketballCourtPageState extends State<ListOfBasketballCourtPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        child: ValueListenableBuilder(
          valueListenable:
              Hive.box<BasketballCourtModel>(
                HiveBoxes.basketballCourtModel,
              ).listenable(),
          builder: (context, Box<BasketballCourtModel> box, _) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  SingleChildScrollView(
                    child: Center(
                      child: Column(
                        children: [
                          SizedBox(
                            width: 360.8.w,
                            child: MainAppBar(
                              title: "List of basketball court",
                            ),
                          ),
                          SizedBox(height: 14.h),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder:
                                      (BuildContext context) =>
                                          const AddListOfBasketballCourtPage(),
                                ),
                              );
                            },
                            child: Container(
                              width: 327.w,
                              height: 42.h,
                              margin: EdgeInsets.symmetric(vertical: 24.h),
                              decoration: BoxDecoration(
                                color: Color(0xFF3E1F64),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(60.r),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "+Add a new basketball court",
                                  style: GoogleFonts.openSans(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFF36616),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          ...box.values.map((element) {
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute<void>(
                                    builder:
                                        (BuildContext context) =>
                                            BasketballCourDetailsPage(
                                              basketballCourtModel: element,
                                            ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 360.8.w,

                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 20.h,
                                ),
                                margin: EdgeInsets.only(bottom: 18.h),
                                decoration: BoxDecoration(
                                  color: Color(0xFFFFE5D6),

                                  borderRadius: BorderRadius.all(
                                    Radius.circular(5.r),
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 115.86.w,
                                      constraints: BoxConstraints(
                                        minHeight: 77.92.h,
                                      ),
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: MemoryImage(
                                            element.images.first,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(5.r),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 204.w,
                                          child: Text(
                                            element
                                                .locationOfTheBasketballCourt,
                                            style: GoogleFonts.lato(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 12.h),
                                        Text(
                                          "${element.pricePerHour}\$/hour",
                                          style: GoogleFonts.lato(
                                            fontSize: 16.sp,
                                            color: Color(0xFFF36616),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class ListOfBasketballCourtModel {
  String image;
  String location;
  String price;
  ListOfBasketballCourtModel({
    required this.image,
    required this.location,
    required this.price,
  });
}
