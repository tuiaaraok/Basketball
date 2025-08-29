import 'package:basketball/hive/hive_boxes.dart';
import 'package:basketball/hive/model/book_model.dart';
import 'package:basketball/them/them.dart';
import 'package:basketball/widgets/app_bar_widget.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class ListOfBookingsPage extends StatefulWidget {
  const ListOfBookingsPage({super.key});

  @override
  State<ListOfBookingsPage> createState() => _ListOfBookingsPageState();
}

class _ListOfBookingsPageState extends State<ListOfBookingsPage> {
  BookModel? elementBook;
  int indexKey = 0;
  String currentPay = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Center(
                child: ValueListenableBuilder(
                  valueListenable:
                      Hive.box<BookModel>(HiveBoxes.bookModel).listenable(),
                  builder: (context, Box<BookModel> box, _) {
                    return Column(
                      children: [
                        SizedBox(
                          width: 360.8.w,
                          child: MainAppBar(title: "List of bookings"),
                        ),
                        SizedBox(height: 14.h),
                        ...box.values.toList().asMap().entries.map((toelement) {
                          final element = toelement.value;
                          return GestureDetector(
                            onTap: () {
                              elementBook = element;
                              indexKey = toelement.key;
                              setState(() {});
                            },
                            child: Container(
                              width: 360.8.w,

                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 25.h,
                              ),
                              margin: EdgeInsets.only(bottom: 18.h),
                              decoration: BoxDecoration(
                                color: Color(0xFFFFE5D6),
                                border:
                                    elementBook != null
                                        ? Border.all(
                                          color: Color(0xFFF36616),
                                          width: 2.w,
                                        )
                                        : null,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(5.r),
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: 176.77.w,
                                      constraints: BoxConstraints(
                                        minHeight: 119.h,
                                      ),
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: MemoryImage(
                                            element
                                                .basketballCourtModel
                                                .images
                                                .first,
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(5.r),
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Flexible(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          element
                                              .basketballCourtModel
                                              .basketballCourtCovering,
                                          style: GoogleFonts.lato(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          "Date: ${DateFormat("MMM ddth").format(element.dateTime)}",
                                          style: GoogleFonts.lato(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        Text(
                                          "Time: ${element.startTime} - ${element.endTime}",
                                          style: GoogleFonts.lato(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        Text(
                                          "Client: ${element.individualOrCompanyDetails}",
                                          style: GoogleFonts.lato(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),

                                        Text(
                                          "${element.basketballCourtModel.pricePerHour}\$/hour",
                                          style: GoogleFonts.lato(
                                            fontSize: 16.sp,
                                            color: Color(0xFFF36616),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ],
                    );
                  },
                ),
              ),
            ),
            if (elementBook != null)
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.only(
                    top: 53.h,
                    bottom: MediaQuery.paddingOf(context).bottom,
                    right: 27.w,
                    left: 27.w,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFE5D6),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15.46.r),
                      topRight: Radius.circular(15.46.r),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              elementBook = null;
                              setState(() {});
                            },
                            child: Icon(
                              Icons.close,
                              color: Color(0xFF3E1F64),
                              size: 20.w,
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: 30.w),
                              child: Text(
                                textAlign: TextAlign.center,
                                "Book a Table",
                                style: StyleUtil.appBar.copyWith(
                                  fontSize: 16.49.sp,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30.h),
                      Container(
                        height: 51.h,
                        padding: EdgeInsets.symmetric(horizontal: 21.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(6.r)),
                          border: Border.all(
                            width: 1.w,
                            color: Color(0xFFF36616).withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "To be paid",
                                style: GoogleFonts.lato(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Text(
                              "${elementBook?.total}\$",
                              style: GoogleFonts.lato(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 25.h),
                      Text(
                        "Payment methods",
                        style: GoogleFonts.lato(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 21.h),
                      SizedBox(
                        width: 196.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children:
                              ["Cach", "Card"].map((toElement) {
                                return GestureDetector(
                                  onTap: () {
                                    currentPay = toElement;
                                    setState(() {});
                                  },

                                  child:
                                      toElement == currentPay
                                          ? Container(
                                            width: 90.w,
                                            height: 45.h,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(15.r),
                                              ),
                                              color: Color(0xFFF36616),
                                            ),
                                            child: Center(
                                              child: Text(
                                                toElement,
                                                style: GoogleFonts.openSans(
                                                  fontSize: 18.sp,
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          )
                                          : Container(
                                            width: 90.w,
                                            height: 45.h,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(
                                                Radius.circular(15.r),
                                              ),
                                              border: Border.all(
                                                width: 1.w,
                                                color: Color(
                                                  0xFFF36616,
                                                ).withValues(alpha: 0.4),
                                              ),
                                            ),
                                            child: Center(
                                              child: Text(
                                                toElement,
                                                style: GoogleFonts.openSans(
                                                  fontSize: 18.sp,
                                                  color: Color(0xFFF36616),
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ),
                                );
                              }).toList(),
                        ),
                      ),
                      SizedBox(height: 50.h),
                      GestureDetector(
                        onTap: () {
                          currentPay = "";
                          elementBook = null;
                          Hive.box<BookModel>(
                            HiveBoxes.bookModel,
                          ).deleteAt(indexKey);
                          setState(() {});
                        },
                        child: Container(
                          width: 327.w,
                          height: 42.h,
                          decoration: BoxDecoration(
                            color:
                                currentPay.isEmpty
                                    ? Color(0xFFF36616).withValues(alpha: 0.4)
                                    : Color(0xFFF36616),
                            borderRadius: BorderRadius.all(
                              Radius.circular(15.r),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "PAY",
                              style: GoogleFonts.openSans(
                                color: Colors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class ListOfBookingsModel {
  String image;
  String place;
  String date;
  String time;
  String client;
  String price;
  bool isOpenPayment;
  double totalPrice;
  ListOfBookingsModel({
    required this.image,
    required this.place,
    required this.date,
    required this.time,
    required this.client,
    required this.price,
    this.isOpenPayment = false,
    required this.totalPrice,
  });
}

class BookTable {
  double totalPrice;
  String paymentMethods;

  BookTable({required this.totalPrice, this.paymentMethods = ""});
}
