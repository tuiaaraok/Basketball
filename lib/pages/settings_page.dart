import 'package:basketball/widgets/app_bar_widget.dart';
import 'package:basketball/widgets/btn_widget.dart';

import '../them/them.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 21.w),
              child: MainAppBar(title: "Settings"),
            ),
            SizedBox(
              height: 235.h,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:
                    ["Contact Us", "Rate Us", "Privacy Policy"].map((
                      toElement,
                    ) {
                      return MainBtnWiget(title: toElement, onTap: () {});
                    }).toList(),
              ),
            ),
            Image.asset(
              "assets/preview_image.png",
              width: 402.w,
              height: 402.h,
            ),
          ],
        ),
      ),
    );
  }
}
