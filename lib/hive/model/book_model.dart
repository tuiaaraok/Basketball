import 'package:basketball/hive/model/basketball_court_model.dart';
import 'package:hive/hive.dart';
part 'book_model.g.dart';

@HiveType(typeId: 2)
class BookModel {
  @HiveField(0)
  BasketballCourtModel basketballCourtModel;
  @HiveField(1)
  String startTime;
  @HiveField(2)
  String endTime;
  @HiveField(3)
  DateTime dateTime;
  @HiveField(4)
  double total;
  @HiveField(5)
  String individualOrCompanyDetails;
  @HiveField(6)
  String contactDetails;
  BookModel({
    required this.basketballCourtModel,
    required this.dateTime,
    required this.endTime,
    required this.startTime,
    required this.total,
    required this.contactDetails,
    required this.individualOrCompanyDetails,
  });
}
