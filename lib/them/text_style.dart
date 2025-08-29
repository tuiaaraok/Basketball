import 'them.dart'; // или напрямую my_color.dart, если нужны цвета

class StyleUtil {
  static TextStyle get field => GoogleFonts.commissioner(
    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
    color: textFieldColor,
  );
  static TextStyle get titleField => GoogleFonts.commissioner(
    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
    color: textFieldColor,
  );
  static TextStyle get hintField => GoogleFonts.commissioner(
    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
    color: hintColor,
  );
  static TextStyle get titleInformation => TextStyle(
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    color: textInformationColor,
  );
  static TextStyle get appBar => GoogleFonts.openSans(
    color: Color(0xFF3E1F64),
    fontSize: 22.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle get subTitleInformation => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: textInformationColor,
  );

  static TextStyle get createBtn => GoogleFonts.commissioner(
    color: Color(0xFFF36616),
    fontSize: 22.sp,
    fontWeight: FontWeight.w600,
  );
}
