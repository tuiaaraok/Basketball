import 'them.dart';

BoxDecoration get textFieldDecoration => BoxDecoration(
  borderRadius: BorderRadius.all(Radius.circular(5.r)),
  border: Border.all(color: containerTextFielBorderColor, width: 1.w),
  color: containerTextField,
);
BoxDecoration createBtnDecoration(bool isValid) => BoxDecoration(
  borderRadius: BorderRadius.all(Radius.circular(15.r)),
  color:
      isValid ? containerMainColor : containerMainColor.withValues(alpha: 0.7),
);
BoxDecoration get mainBtnDecoration => BoxDecoration(
  borderRadius: BorderRadius.all(Radius.circular(15.r)),

  color: containerMainColor,
);
BoxDecoration get cardConainerDecoration => BoxDecoration(
  borderRadius: BorderRadius.all(Radius.circular(12.r)),
  border: Border.all(color: containerBorderColor, width: 2.w),
  color: containerTextField,
);
