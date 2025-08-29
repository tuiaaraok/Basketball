import 'dart:math';

import 'package:basketball/hive/hive_boxes.dart';
import 'package:basketball/hive/model/basketball_court_model.dart';
import 'package:basketball/hive/model/book_model.dart';
import 'package:basketball/widgets/btn_widget.dart';
import 'package:basketball/widgets/widget.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

// ignore: must_be_immutable
class BasketballCourDetailsPage extends StatefulWidget {
  BasketballCourDetailsPage({super.key, required this.basketballCourtModel});
  BasketballCourtModel basketballCourtModel;
  @override
  State<BasketballCourDetailsPage> createState() =>
      _BasketballCourDetailsPageState();
}

class _BasketballCourDetailsPageState extends State<BasketballCourDetailsPage> {
  DateTime? _selectedDate = DateTime.now();
  bool isBookTable = false;
  int currentIndex = 0;
  void _selectDate(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  bool get isValid {
    return _selectedDate != null &&
        selectEndTime.isNotEmpty &&
        selectStartTime.isNotEmpty &&
        individualOrCompanyDetailsConfig.controller.text.isNotEmpty &&
        contactDetailsDetailsConfig.controller.text.isNotEmpty;
  }

  @override
  void initState() {
    super.initState();
    individualOrCompanyDetailsConfig = FormFieldConfig(
      title: "Individual or Company Details",
      controller: TextEditingController(),
    );
    contactDetailsDetailsConfig = FormFieldConfig(
      title: "Contact details",
      controller: TextEditingController(),
    );
    individualOrCompanyDetailsConfig.controller.addListener(() {
      setState(() {});
    });
    contactDetailsDetailsConfig.controller.addListener(() {
      setState(() {});
    });
  }

  late FormFieldConfig individualOrCompanyDetailsConfig;
  late FormFieldConfig contactDetailsDetailsConfig;

  String selectStartTime = "";
  String selectEndTime = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Stack(
          children: [
            SafeArea(
              child: Column(
                children: [
                  MainAppBar(title: "Basketball court details"),
                  SizedBox(height: 14.h),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          child: Container(
                            width: 359.w,
                            margin: EdgeInsets.only(bottom: 79.h),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(
                                Radius.circular(5.r),
                              ),
                              color: Color(0xFFFFE5D6),
                            ),
                            padding: EdgeInsets.symmetric(
                              horizontal: 21.83.w,
                              vertical: 21.83.h,
                            ),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 238.31.h,

                                  width: double.infinity,
                                  child: Stack(
                                    children: [
                                      PageView.builder(
                                        itemCount:
                                            widget
                                                .basketballCourtModel
                                                .images
                                                .length,
                                        onPageChanged: (value) {
                                          currentIndex = value;

                                          setState(() {});
                                        },
                                        itemBuilder: (context, index) {
                                          return Container(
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
                                              image: DecorationImage(
                                                image: MemoryImage(
                                                  widget
                                                      .basketballCourtModel
                                                      .images[index],
                                                ),
                                                fit: BoxFit.fill,
                                              ),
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
                                            color: Colors.grey.withValues(
                                              alpha: 0.6,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children:
                                                List<int>.generate(
                                                  widget
                                                      .basketballCourtModel
                                                      .images
                                                      .length,
                                                  (int index) => index,
                                                  growable: true,
                                                ).map((toElement) {
                                                  return CircleAvatar(
                                                    radius: 3.r,
                                                    backgroundColor:
                                                        toElement ==
                                                                currentIndex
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
                                SizedBox(height: 27.28.h),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Basketball court "${widget.basketballCourtModel.basketballCourtCovering}"',
                                      style: GoogleFonts.openSans(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 16.6.h),
                                    Text(
                                      widget
                                          .basketballCourtModel
                                          .locationOfTheBasketballCourt,
                                      style: GoogleFonts.openSans(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(height: 16.6.h),
                                    Text(
                                      'Size: ${widget.basketballCourtModel.sizeOfBasketballCourt}',
                                      style: GoogleFonts.openSans(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(height: 16.6.h),
                                    Text(
                                      'Coating: ${widget.basketballCourtModel.basketballCourtCovering}',
                                      style: GoogleFonts.openSans(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(height: 16.6.h),
                                    Text(
                                      'Lighting: ${widget.basketballCourtModel.lighting}',
                                      style: GoogleFonts.openSans(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    SizedBox(height: 16.6.h),
                                    Text(
                                      '${widget.basketballCourtModel.pricePerHour}\$/hour',
                                      style: GoogleFonts.openSans(
                                        fontSize: 18.sp,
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
                      },
                    ),
                  ),

                  MainBtnWiget(
                    title: "Book now",
                    onTap: () {
                      setState(() {
                        isBookTable = !isBookTable;
                      });
                    },
                  ),
                ],
              ),
            ),
            if (isBookTable) ...[
              Container(
                margin: EdgeInsets.only(top: 14.h),
                height: double.infinity,

                decoration: BoxDecoration(
                  color: Color(0xFFFFE5D6),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15.46.r),
                    topRight: Radius.circular(15.46.r),
                  ),
                ),
                child: SafeArea(
                  child: SingleChildScrollView(
                    child: Center(
                      child: SizedBox(
                        width: 342.22.w,
                        child: Column(
                          children: [
                            Column(
                              children: [
                                Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          isBookTable = !isBookTable;
                                        });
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
                                SizedBox(height: 10.h),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4.w,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(
                                        0xFFF36616,
                                      ).withValues(alpha: 0.4),
                                      width: 1.w,
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(6.r),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Select Start Time",
                                        style: GoogleFonts.lato(
                                          fontSize: 16.49.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 17.14.h),
                                      SizedBox(
                                        height: 90.h,

                                        child: TimeIntervalsPage(
                                          callBack: (String t0) {
                                            selectStartTime = t0;
                                            setState(() {});
                                          },
                                          currentItem: selectStartTime,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 13.h),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4.w,
                                  ),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(
                                        0xFFF36616,
                                      ).withValues(alpha: 0.4),
                                      width: 1.w,
                                    ),
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(6.r),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Select End Time",
                                        style: GoogleFonts.lato(
                                          fontSize: 16.49.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 17.14.h),
                                      SizedBox(
                                        height: 90.h,

                                        child: TimeIntervalsPage(
                                          callBack: (String t0) {
                                            selectEndTime = t0;
                                            setState(() {});
                                          },
                                          currentItem: selectEndTime,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 13.h),
                                DynamicCalendar(
                                  onDateSelected: (date) {
                                    _selectDate(date);
                                  },
                                ),
                                SizedBox(height: 13.h),
                              ],
                            ),
                            FormWidget.textFieldBookForm(
                              individualOrCompanyDetailsConfig,
                            ),
                            SizedBox(height: 13.h),
                            FormWidget.textFieldBookForm(
                              contactDetailsDetailsConfig,
                            ),
                            SizedBox(height: 47.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedDate = DateTime.now();
                                      selectEndTime = "";
                                      selectStartTime = "";
                                      isBookTable = !isBookTable;
                                    });
                                  },
                                  child: Container(
                                    width: 134.w,
                                    height: 49.48.h,

                                    decoration: BoxDecoration(
                                      color: Color(0xFFFAF9FF),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(15.r),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Cancel",
                                          style: GoogleFonts.lato(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 16.49.sp,
                                          ),
                                        ),
                                        SizedBox(width: 8.w),
                                        Icon(Icons.close, size: 20.w),
                                      ],
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    if (isValid) {
                                      Hive.box<BookModel>(
                                        HiveBoxes.bookModel,
                                      ).add(
                                        BookModel(
                                          basketballCourtModel:
                                              widget.basketballCourtModel,
                                          dateTime: _selectedDate!,
                                          startTime: selectStartTime,
                                          endTime: selectEndTime,
                                          contactDetails:
                                              contactDetailsDetailsConfig
                                                  .controller
                                                  .text,
                                          individualOrCompanyDetails:
                                              individualOrCompanyDetailsConfig
                                                  .controller
                                                  .text,
                                          total:
                                              calculateTimeDifference(
                                                selectStartTime,
                                                selectEndTime,
                                              ) *
                                              (int.tryParse(
                                                    widget
                                                        .basketballCourtModel
                                                        .pricePerHour,
                                                  ) ??
                                                  0),
                                        ),
                                      );
                                      Navigator.pop(context);
                                    }
                                  },
                                  child: Container(
                                    width: 134.w,
                                    height: 49.48.h,

                                    decoration: BoxDecoration(
                                      color:
                                          isValid
                                              ? Color(0xFFF36616)
                                              : Color(
                                                0xFFF36616,
                                              ).withValues(alpha: 0.4),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(15.r),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Confirm",
                                          style: GoogleFonts.lato(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 16.49.sp,
                                          ),
                                        ),
                                        SizedBox(width: 8.w),
                                        SvgPicture.asset(
                                          "assets/icons/create.svg",
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  double calculateTimeDifference(String startTime, String endTime) {
    // Разбиваем строки на часы и минуты
    List<String> startParts = startTime.split(':');
    List<String> endParts = endTime.split(':');

    // Получаем часы и минуты
    int startHour = int.parse(startParts[0]);
    int startMinute = int.parse(startParts[1]);
    int endHour = int.parse(endParts[0]);
    int endMinute = int.parse(endParts[1]);

    // Переводим всё в минуты
    int startTotalMinutes = startHour * 60 + startMinute;
    int endTotalMinutes = endHour * 60 + endMinute;

    // Вычисляем разницу в минутах
    int differenceInMinutes = endTotalMinutes - startTotalMinutes;

    // Конвертируем в часы (например, 270 минут = 4.5 часа)
    double differenceInHours = differenceInMinutes / 60;

    return differenceInHours;
  }
}

class DynamicCalendar extends StatefulWidget {
  final Function(DateTime) onDateSelected;

  const DynamicCalendar({super.key, required this.onDateSelected});

  @override
  _DynamicCalendarState createState() => _DynamicCalendarState();
}

class _DynamicCalendarState extends State<DynamicCalendar> {
  List<DateTime> dates = [];
  DateTime currentDate = DateTime.now();
  late DateTime _displayedMonth; // Changed to be mutable
  late ScrollController _controller;
  DateTime _selectedDate = DateTime.now();
  MenuElem menuElem = MenuElem(
    isOpen: false,
    selectedElem: DateFormat("MMM").format(DateTime.now()),
    listElements: [],
  );

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();
    _displayedMonth = DateTime(DateTime.now().year, DateTime.now().month, 1);

    // Initialize menu elements
    menuElem.listElements = List.generate(
      12,
      (i) => DateFormat("MMM").format(DateTime(DateTime.now().year, i + 1)),
    );

    _loadInitialDates();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<DateTime> _generateDatesForMonth(DateTime date) {
    DateTime lastDayOfMonth = DateTime(date.year, date.month + 1, 0);
    int daysInMonth = lastDayOfMonth.day;
    return List.generate(
      daysInMonth,
      (index) => DateTime(date.year, date.month, index + 1),
    );
  }

  void _loadInitialDates() {
    setState(() {
      dates = _generateDatesForMonth(_displayedMonth);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_controller.hasClients) {
        final itemWidth = 43.52.w + 10.w;
        final shiftAmount = (currentDate.day - 1) * itemWidth;
        final maxScrollExtent = _controller.position.maxScrollExtent;
        final safeJump = shiftAmount.clamp(0, maxScrollExtent);
        _controller.jumpTo(safeJump.toDouble());
      }
    });
  }

  void _changeMonth(String monthAbbreviation) {
    try {
      final newDate = DateFormat("MMM").parse(monthAbbreviation);
      setState(() {
        _displayedMonth = DateTime(_displayedMonth.year, newDate.month, 1);
        _loadInitialDates();
      });
    } catch (e) {
      debugPrint("Error parsing month: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Color(0xFFF36616).withValues(alpha: 0.4),
          width: 1.w,
        ),
        borderRadius: BorderRadius.all(Radius.circular(6.r)),
      ),
      padding: EdgeInsets.symmetric(horizontal: 14.43.w, vertical: 10.12.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Date",
                style: TextStyle(
                  fontSize: 16.49.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              DropMenuWidget(
                title: "",
                menu: menuElem,
                hint: "",
                onChanged: (value) {
                  setState(() {
                    menuElem.selectedElem = value;
                  });
                  _changeMonth(value);
                },
              ),
            ],
          ),
          SizedBox(height: 10.3.h),
          SizedBox(
            height: 65.97.h,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: dates.length,
              scrollDirection: Axis.horizontal,
              controller: _controller,
              itemBuilder: (context, index) {
                final date = dates[index];
                final isSelected =
                    DateFormat('yMd').format(date) ==
                    DateFormat('yMd').format(_selectedDate);

                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: Center(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedDate = date;
                        });
                        widget.onDateSelected(date);
                      },
                      child: Container(
                        height: 66.74.h,
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        decoration: BoxDecoration(
                          color: isSelected ? Color(0xFFF36616) : null,
                          borderRadius: BorderRadius.all(
                            Radius.circular(12.37.r),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              DateFormat('EEE').format(date),
                              style: TextStyle(
                                fontSize: 16.49.sp,
                                fontWeight: FontWeight.bold,
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                            Text(
                              DateFormat('d').format(date),
                              style: GoogleFonts.lato(
                                fontSize: 16.49.sp,
                                fontWeight: FontWeight.bold,
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TimeIntervalsPage extends StatefulWidget {
  TimeIntervalsPage({
    super.key,
    required this.currentItem,
    required this.callBack,
  });
  Function(String) callBack;
  String currentItem;
  @override
  _TimeIntervalsPageState createState() => _TimeIntervalsPageState();
}

class _TimeIntervalsPageState extends State<TimeIntervalsPage> {
  final PageController _pageController = PageController();
  final List<String> timeIntervals = [];
  final int itemsPerPage = 8; // 4 columns x 2 rows

  @override
  void initState() {
    super.initState();
    // Генерация временных интервалов
    for (int hour = 0; hour < 24; hour++) {
      for (int minute = 0; minute < 60; minute += 30) {
        timeIntervals.add(
          '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}',
        );
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      controller: _pageController,
      itemCount: (timeIntervals.length / itemsPerPage).ceil(),
      itemBuilder: (context, pageIndex) {
        return GridView.builder(
          physics: NeverScrollableScrollPhysics(), // Отключаем скролл GridView

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 75.98 / 37.49,
          ),
          itemCount: min(
            itemsPerPage,
            timeIntervals.length - pageIndex * itemsPerPage,
          ),
          itemBuilder: (context, index) {
            final itemIndex = pageIndex * itemsPerPage + index;
            return GestureDetector(
              onTap: () {
                widget.callBack(timeIntervals[itemIndex]);
              },
              child: Container(
                decoration: BoxDecoration(
                  color:
                      widget.currentItem == timeIntervals[itemIndex]
                          ? Color(0xFFF36616)
                          : null,
                  borderRadius: BorderRadius.all(Radius.circular(5.r)),
                  border: Border.all(color: Color(0xFFF36616), width: 1.w),
                ),
                child: Center(
                  child: Text(
                    timeIntervals[itemIndex],
                    style: GoogleFonts.lato(
                      fontSize: 16.49.sp,
                      fontWeight: FontWeight.w700,
                      color:
                          widget.currentItem == timeIntervals[itemIndex]
                              ? Colors.white
                              : Color(0xFFF36616),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
