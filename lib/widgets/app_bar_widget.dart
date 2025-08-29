import 'widget.dart';

// ignore: must_be_immutable
class MainAppBar extends StatelessWidget {
  MainAppBar({super.key, this.iconSize = 30, required this.title});
  String title;
  int iconSize;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      alignment: Alignment.bottomCenter,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(14.r),
          bottomRight: Radius.circular(14.r),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.arrow_back, color: Color(0xFF3E1F64), size: 30.w),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: 30.w),
              child: Text(
                textAlign: TextAlign.center,
                title,
                style: StyleUtil.appBar,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
