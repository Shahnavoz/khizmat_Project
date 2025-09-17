import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';

class InfoContentDialog extends StatefulWidget {
  final String data;
  const InfoContentDialog({super.key, required this.data});

  @override
  State<InfoContentDialog> createState() => _InfoContentDialogState();
}

class _InfoContentDialogState extends State<InfoContentDialog> {
  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: size.screenHeight / 1.3,
          decoration: BoxDecoration(
            border: Border.all(),
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width20,
              vertical: size.height18,
            ),
            child: Html(
              data: widget.data,
              style: {
                "p": Style(
                  fontSize: FontSize(size.fontSize22),
                  color: Colors.black,
                ),
                "strong": Style(fontWeight: FontWeight.bold),
                "li": Style(fontSize: FontSize(size.fontSize20)),
              },
            ),
          ),
        ),
      ],
    );
  }

  TextStyle deleteTextStyle(AdaptiveSize size) {
    return TextStyle(
      fontSize: size.fontSize18,
      fontWeight: FontWeight.w500,
      color: Colors.grey[500],
    );
  }
}
