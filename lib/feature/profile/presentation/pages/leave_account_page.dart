import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/close_icon_positioned.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_button.dart';

class LeaveAccountPage extends ConsumerWidget {
  const LeaveAccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                        size: size.iconSize130,
                        color: Colors.red,
                      ),
                      SizedBox(height: size.height20),
                      Text(
                        'Выйти из аккаунта',
                        style: TextStyle(
                          fontSize: size.fontSize25,
                          fontWeight: FontWeight.w600,
                          color: Colors.red,
                        ),
                      ),
                      SizedBox(height: size.height20),
                      Text(
                        'Вы действительно хотите выйти из аккаунта?',
                        style: deleteTextStyle(size),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: size.height25),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      MyButton(
                        text: 'Закрыть',
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        size: 0.3,
                        backColor: Colors.white,
                        textColor: Colors.red,
                        borderColor: Colors.red,
                      ),
                      MyButton(
                        text: 'Подтвердить',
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
      fontSize: size.fontSize25,
      fontWeight: FontWeight.w500,
      color: Colors.grey[500],
    );
  }
}
