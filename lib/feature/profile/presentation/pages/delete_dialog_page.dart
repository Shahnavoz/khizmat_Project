import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/close_icon_positioned.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class DeleteDialogPage extends ConsumerStatefulWidget {
  const DeleteDialogPage({super.key});

  @override
  ConsumerState<DeleteDialogPage> createState() => _DeleteDialogPageState();
}

class _DeleteDialogPageState extends ConsumerState<DeleteDialogPage> {
  @override
  Widget build(BuildContext context) {
    final currentLocale = ref.watch(localeProvider);
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          child: Container(
            width: double.infinity,
            height: media.height / 1.88,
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(
                        Icons.error,
                        size: size.iconSize100,
                        color: Colors.red,
                      ),
                      SizedBox(height: size.height20),
                      Text(
                        S.of(context).otmenaZayavki,
                        style: TextStyle(
                          fontSize: size.fontSize25,
                          fontWeight: FontWeight.w600,
                          color: Colors.red,
                        ),
                      ),
                      SizedBox(height: size.height20),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            S.of(context).decsForOtmena,
                            style: deleteTextStyle(size),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            S.of(context).secondDesc,
                            style: deleteTextStyle(size),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            S.of(context).thirdDesc,
                            style: deleteTextStyle(size),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: size.height25),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      MyButton(
                        text: S().to_close,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        size: 0.3,
                        backColor: Colors.white,
                        textColor: Colors.red,
                        borderColor: Colors.red,
                      ),
                      MyButton(
                        text: S.of(context).potverdit,
                        onPressed: () {},
                        size: 0.3,
                        textColor: Colors.white,
                        borderColor: Colors.red,
                        backColor: Colors.redAccent,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        close_icon_positioned(context: context),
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
