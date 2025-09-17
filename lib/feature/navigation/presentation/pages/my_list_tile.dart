import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/presentation/pages/my_category_page.dart';
import 'package:khizmat_e_hukumat/feature/contacts/presentation/pages/contact_page.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/home_page.dart';
import 'package:khizmat_e_hukumat/feature/instruction/presentation/pages/instruction_page.dart';
import 'package:khizmat_e_hukumat/feature/license_info/presentation/pages/licence_info.dart';
import 'package:khizmat_e_hukumat/feature/news/presentation/pages/news_page.dart';
import 'package:khizmat_e_hukumat/feature/policy/presentation/pages/policy_page.dart';
import 'package:khizmat_e_hukumat/feature/services/presentation/pages/popular_services_page.dart';
import 'package:khizmat_e_hukumat/feature/statistics/presentation/pages/statistic_page.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class my_list_tile extends StatelessWidget {
  final double height;
  final List<String> navigationItems;
  const my_list_tile({
    super.key,
    required this.items,
    required this.height,
    required this.navigationItems,
  });
  void navigateToPage(BuildContext context, String item) {
    Widget page;

    if (item == S.of(context).mainText) {
      page = HomePage();
    } else if (item == S.of(context).news) {
      page = NewsPage();
    } else if (item == S.of(context).licenceInfo) {
      page = LicenceInfo();
    } else if (item == S.of(context).statistics) {
      page = StatisticPage();
    } else if (item == S.of(context).popularServices) {
      page = PopularServicesPage();
    } else if (item == S.of(context).categorii) {
      page = MyCategoryPage();
    } else if (item == S.of(context).instruction) {
      page = InstructionPage();
    } else if (item == S.of(context).privatePolicy) {
      page = PolicyPage();
    } else if (item == S.of(context).contacts) {
      page = ContactPage();
    } else {
      page = HomePage();
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => page));

    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  final List<Map<String, dynamic>> items;

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return SizedBox(
      height: height,
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Column(
            children: [
              GestureDetector(
                onTap: () {
                  navigateToPage(context, navigationItems[index]);
                },
                child: ListTile(
                  leading: Icon(
                    item['icon'],
                    size: size.iconSize70,
                    color: bottomBarColor,
                  ),
                  title: Text(
                    item['text'],
                    style: TextStyle(
                      fontSize: size.fontSize20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
