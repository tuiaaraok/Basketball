import 'package:basketball/pages/add_list_of_basketball_court_page.dart';
import 'package:basketball/pages/list_of_basketball_court_page.dart';
import 'package:basketball/pages/list_of_bookings_page.dart';
import 'package:basketball/pages/settings_page.dart';
import 'package:basketball/them/them.dart';
import 'package:basketball/widgets/btn_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset("assets/preview_image.png", width: 402.w, height: 402.h),
          Column(
            children: [
              MainBtnWiget(
                title: "List of basketball court",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder:
                          (BuildContext context) => ListOfBasketballCourtPage(),
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
              MainBtnWiget(
                title: "List of bookings",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => ListOfBookingsPage(),
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
              MainBtnWiget(
                title: "Add a new basketball court",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder:
                          (BuildContext context) =>
                              AddListOfBasketballCourtPage(),
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
              MainBtnWiget(
                title: "Settings",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => const SettingsPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
