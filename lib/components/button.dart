import 'package:arobix/utils/layout.dart';
import 'package:arobix/utils/styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppButton extends StatefulWidget {
  final IconData? leftIcon;
  final String buttonText;
  final Color textColor;
  const AppButton({
    super.key,
    this.leftIcon,
    required this.buttonText,
    required this.textColor,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: Layout.getHeight(context, 10)),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(
          Layout.getWidth(context, 40),
        ),
      ),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: Layout.getWidth(context, 10)),
            child: Container(
              padding: EdgeInsets.only(
                  top: Layout.getHeight(context, 4),
                  bottom: Layout.getHeight(context, 4),
                  left: Layout.getWidth(context, 10),
                  right: Layout.getWidth(context, 25)),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(Layout.getHeight(context, 80))),
              child: const Stack(
                clipBehavior:
                    Clip.none, // if you want icons to overflow slightly
                children: [
                  Positioned(
                    child: Icon(
                      CupertinoIcons.forward,
                      size: 24,
                    ),
                  ),
                  Positioned(
                    left: 16, // precise spacing
                    child: Icon(CupertinoIcons.forward, size: 24),
                  ),
                  Positioned(
                    left: 8,
                    child: Icon(
                      CupertinoIcons.forward,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Icon(
            widget.leftIcon,
          ),
          SizedBox(width: Layout.getWidth(context, 40)),
          Text(
            widget.buttonText,
            style: Styles.mediumText.copyWith(color: widget.textColor),
          )
        ],
      ),
    );
  }
}
