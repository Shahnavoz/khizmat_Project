import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class ProfileInfoPage extends ConsumerStatefulWidget {
  const ProfileInfoPage({super.key});

  @override
  ConsumerState<ProfileInfoPage> createState() => _ProfileInfoPageState();
}

class _ProfileInfoPageState extends ConsumerState<ProfileInfoPage> {
  List<Map<String, dynamic>> profileElements = [
    {
      'icon': Icons.account_box_outlined,
      'header': S().fio,
      'text': 'data,data,data',
    },
    {'icon': Icons.edit_document, 'header': S().inn, 'text': 'data,data,data'},
    {
      'icon': Icons.calendar_month_outlined,
      'header': S().birthDay,
      'text': 'data,data,data',
    },
    {
      'icon': Icons.edit_document,
      'header': S().nomerIseriyaPassporta,
      'text': 'data,data,data,data,data,data',
    },
    {
      'icon': Icons.person_3_outlined,
      'header': S().kemVidan,
      'text': 'data,data,data',
    },
    {
      'icon': Icons.phone_outlined,
      'header': S().phoneNumber,
      'text': 'data,data,data,data,data,data',
    },
    {
      'icon': Icons.email_outlined,
      'header': S().emailAddresss,
      'text': 'data,data,data',
    },
  ];
  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            top_title_texts(
              text1: S().mainText,
              slesh1: '/',
              slesh2: '',
        
              text4: S.of(context).profile,
              slesh3: '',
              color: primaryColor,
              color1: Colors.grey,
            ),
            SizedBox(height: size.height35),
            bolshoy_zagolovok(title: S().profile, fontSize: size.fontSize34),
            SizedBox(height: size.height15),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size.borderRadiusSize25),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    offset: Offset(1, 1),
                    color: Colors.grey[200]!,
                    spreadRadius: 15,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width50,
                  vertical: size.height25,
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  profileElements[index]['icon'],
                                  size: size.iconSize40,
                                  color: primaryColor,
                                ),
                                SizedBox(width: size.width30),
                                SizedBox(
                                  width: size.screenWidth*0.5,
                                  child: Text(
                                    profileElements[index]['header'],
                                    style: TextStyle(fontSize: size.fontSize20),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              width: size.screenWidth*0.2,
                              child: Text(
                                profileElements[index]['text'],
                                maxLines: 3,
                                style: TextStyle(
                                  fontSize: size.fontSize20,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: size.height20),
                        DottedLine(dashColor: primaryColor),
                        SizedBox(height: size.height20),
                      ],
                    );
                  },
                  itemCount: profileElements.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
