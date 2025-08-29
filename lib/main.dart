import 'package:basketball/hive/hive_boxes.dart';
import 'package:basketball/hive/model/basketball_court_model.dart';
import 'package:basketball/hive/model/book_model.dart';
import 'package:basketball/pages/home_page.dart';
import 'package:basketball/them/them.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized;
  await Hive.initFlutter();
  Hive.registerAdapter(BasketballCourtModelAdapter());
  Hive.openBox<BasketballCourtModel>(HiveBoxes.basketballCourtModel);
  Hive.registerAdapter(BookModelAdapter());
  Hive.openBox<BookModel>(HiveBoxes.bookModel);
  runApp(const MyApp(link: ''));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.link});
  final String link;

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(402, 874),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: backgroundColor,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          colorScheme: Theme.of(
            context,
          ).colorScheme.copyWith(outline: Colors.transparent),
        ),
        home: HomePage(),
      ),
    );
  }
}
