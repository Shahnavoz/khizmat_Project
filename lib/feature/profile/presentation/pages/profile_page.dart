import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/instruction/presentation/widgets/different_inst_container.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/providers/my_application_provider.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/delete_dialog_page.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/leave_account_page.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/my_applications_page.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/my_documents_page.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/profile_detail_info_page.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/profile_info_page.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class ProfilePage extends ConsumerStatefulWidget {
  final List<Map<String, dynamic>> elements;
   int pageIndex;
   ProfilePage({super.key, required this.elements,required this.pageIndex});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  // int pageIndex= 0;
  final List<Widget> _pages = [
    ProfileInfoPage(),
    MyApplicationsPage(),
    MyDocumentsPage(),
    MyDocumentsPage(),
    // DeleteDialogPage()
    // LeaveAccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: size.screenHeight),
          child: Column(
            children: [
              Column(
                children: [
                  my_appbar_widget_main(
                    media: media,
                    onTap:
                        () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NavigationPage(),
                          ),
                        ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width50,
                      vertical: size.height18,
                    ),
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              size.borderRadiusSize25,
                            ),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(1, 1),
                                color: Colors.grey[100]!,
                                spreadRadius: 15,
                                blurRadius: 5,
                              ),
                            ],
                            gradient: LinearGradient(
                              begin: Alignment.topRight,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF00345a), Color(0xFF529b6f)],
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: size.width30,
                              vertical: size.height20,
                            ),
                            child: Column(
                              children: [
                                bolshoy_zagolovok(
                                  title: S.of(context).Glavi,
                                  color: Colors.white,
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: size.height10,
                                  ),
                                  child: Divider(color: primaryColor),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildMenuItem(
                                      Icons.person,
                                      S().profile,
                                      0,
                                      size,
                                    ),
                                    _buildMenuItem(
                                      Icons.list_alt,
                                      S().moyi_zayavki,
                                      1,
                                      size,
                                    ),
                                    _buildMenuItem(
                                      Icons.folder,
                                      S().moyi_documenti,
                                      2,
                                      size,
                                    ),
                                    _buildMenuItem(
                                      Icons.account_box_outlined,
                                      S().viytiIzAccaunta,
                                      3,
                                      size,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        SizedBox(height: size.height20),

                        SizedBox(
                          height: size.screenHeight * 0.8,
                          child: IndexedStack(
                            index: widget.pageIndex,
                            children: _pages,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title,
    int index,
    AdaptiveSize size,
  ) {
    final bool isSelected = widget.pageIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          widget.pageIndex = index;
        });
        if (widget.pageIndex == 3) {
          showDialog(
            context: context,
            builder: (context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SizedBox(
                  width: size.screenWidth * 0.8,
                  child: LeaveAccountPage(),
                ),
              );
            },
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.white70,
              size: size.iconSize40,
            ),
            SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white70,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: size.fontSize20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
