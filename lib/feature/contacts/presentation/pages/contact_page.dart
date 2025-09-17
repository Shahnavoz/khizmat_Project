import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/license_info/presentation/widgets/licence_info_container.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/statistics/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            my_appbar_widget_main(
              media: media,
              onTap:
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NavigationPage()),
                  ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width25,
                vertical: size.height25,
              ),
              child: Column(
                children: [
                  top_title_texts(
                    text1: S().mainText,
                    slesh1: '/',
                    slesh2: '',
                    slesh3: '',
                    text4: S.of(context).contacts,
                    color: primaryColor,
                    color1: Colors.grey[500],
                  ),
                  SizedBox(height: size.height20),
                  bolshoy_zagolovok(title: S().contacts),

                  licence_info_container(
                    size: size,
                    icon: Icons.phone_outlined,
                    personLevel: S.of(context).phoneNumber,
                    personName: '+992 37 221-02-59',
                    backgroundColor: Colors.transparent,
                  ),
                  SizedBox(height: size.height18),
                  licence_info_container(
                    size: size,
                    icon: Icons.email_outlined,
                    personLevel: S.of(context).emailAddresss,
                    personName: 'info@govservice.tj',
                    backgroundColor: Colors.transparent,
                  ),
                  SizedBox(height: size.height18),
                  licence_info_container(
                    size: size,
                    icon: Icons.telegram_outlined,
                    personLevel: S.of(context).telegramm,
                    personName: '@telegram',
                    backgroundColor: Colors.transparent,
                  ),
                  SizedBox(height: size.height18),
                  licence_info_container(
                    size: size,
                    icon: Icons.location_on_outlined,
                    personLevel: S().address,
                    personName: S.of(context).exactAddress,
                    backgroundColor: Colors.transparent,
                  ),
                  SizedBox(height: size.height18),
                ],
              ),
            ),
            my_bottom_bar_widget(),
          ],
        ),
      ),
    );
  }
}
