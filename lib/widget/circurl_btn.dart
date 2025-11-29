import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kenz_cake/core/color.dart';

class CircleButton extends StatelessWidget {
  final Function() onTap;
  final String image;
  final Color? bgColor;
  final Color? iconColor;
  final double? size;
  const CircleButton({
    super.key,
    required this.onTap,
    required this.image,
    this.bgColor,
    this.size,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size ?? 50.0,
        width: size ?? 50.0,
        padding: EdgeInsets.all(size ?? 8.0),
        decoration: BoxDecoration(
          color: bgColor ?? white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: blackShadow,
              blurRadius: 10.0,
              offset: Offset(0, 5),
            )
          ],
        ),
        child: SvgPicture.asset(
          'assets/icons/$image',
          colorFilter: ColorFilter.mode(
            iconColor ?? grayColor,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
