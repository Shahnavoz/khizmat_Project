// import 'package:flutter/material.dart';
// import 'package:dropdown_button2/dropdown_button2.dart';

// class ProfileDropdown extends StatefulWidget {
//   const ProfileDropdown({super.key});

//   @override
//   State<ProfileDropdown> createState() => _ProfileDropdownState();
// }

// class _ProfileDropdownState extends State<ProfileDropdown> {
//   final List<Map<String, dynamic>> menuItems = [
//     {'value': 'profile', 'text': 'Профиль', 'icon': Icons.person_outline},
//     {'value': 'profile', 'text': 'Мои заявки', 'icon': Icons.edit_document},
//     {'value': 'profile', 'text': 'Мои документи', 'icon': Icons.edit_document},
//     {
//       'value': 'logout',
//       'text': 'Выйти из аккаунта',
//       'icon': Icons.logout,
//       'color': Colors.red,
//     },
//   ];

//   void onSelected(String value) {
//     if (value == 'logout') {
//       // Обработка выхода
//       print('Logout tapped');
//     } else if (value == 'profile') {
//       print('Profile tapped');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return DropdownButtonHideUnderline(
//       child: DropdownButton2<String>(
//         customButton: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//           decoration: BoxDecoration(
//             color: Colors.grey[200],
//             borderRadius: BorderRadius.circular(30),
//           ),
//           child: Row(
//             children: [
//               const Icon(Icons.person_outline, color: Colors.green),
//               const SizedBox(width: 6),
//               const Text('T. Test', style: TextStyle(color: Colors.green)),
//               const Icon(
//                 Icons.keyboard_arrow_down_rounded,
//                 color: Colors.green,
//               ),
//             ],
//           ),
//         ),
//         items:
//             menuItems
//                 .map(
//                   (item) => DropdownMenuItem<String>(
//                     value: item['value'],
//                     child: Row(
//                       children: [
//                         Icon(
//                           item['icon'],
//                           color: item['color'] ?? Colors.green,
//                         ),

//                         const SizedBox(width: 10),
//                         Text(
//                           item['text'],
//                           style: TextStyle(
//                             color: item['color'] ?? Colors.black,
//                           ),
//                         ),
//                         Divider(color: Colors.grey,thickness: 1,),
//                       ],
//                     ),
//                   ),
//                 )
//                 .toList(),
//         onChanged: (value) {
//           if (value != null) onSelected(value);
//         },
//         dropdownStyleData: DropdownStyleData(
//           width: 260,
//           padding: const EdgeInsets.symmetric(vertical: 8),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16), // овальная форма
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black26,
//                 blurRadius: 6,
//                 offset: Offset(0, 2),
//               ),
//             ],
//           ),
//           elevation: 4,
//         ),
//         menuItemStyleData: const MenuItemStyleData(
//           height: 48,
//           padding: EdgeInsets.symmetric(horizontal: 16),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/leave_account_page.dart';
import 'package:khizmat_e_hukumat/feature/profile/presentation/pages/profile_page.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class CustomDropdownExample extends StatefulWidget {
  const CustomDropdownExample({super.key});

  @override
  State<CustomDropdownExample> createState() => _CustomDropdownExampleState();
}

class _CustomDropdownExampleState extends State<CustomDropdownExample> {
  // void toggle() {
  //   setState(() {
  //     isShown = !isShown;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    return Scaffold(
      backgroundColor: Colors.teal[800],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CustomDropdownButton(),
          ),
        ],
      ),
      body: const Center(child: Text('Главная страница')),
    );
  }
}

class CustomDropdownButton extends StatefulWidget {
  @override
  State<CustomDropdownButton> createState() => _CustomDropdownButtonState();
}

class _CustomDropdownButtonState extends State<CustomDropdownButton> {
  final GlobalKey _key = GlobalKey();
  OverlayEntry? _overlayEntry;
  bool isShown = false;
  List<Map<String, dynamic>> elements = [
    {'icon': Icons.person, 'text': S().profile},
    {'icon': Icons.assignment, 'text': S().moyi_zayavki},
    {'icon': Icons.folder_copy_outlined, 'text': S().moyi_documenti},
    {'icon': Icons.logout, 'text': S().viytiIzAccaunta},
  ];

  void showMenu() {
    setState(() {
      isShown = true;
    });
    RenderBox renderBox = _key.currentContext!.findRenderObject() as RenderBox;
    final position = renderBox.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder:
          (context) => Positioned(
            top: position.dy + renderBox.size.height + 10,
            left: position.dx,
            child: Material(
              color: Colors.transparent,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Arrow
                  Padding(
                    padding: const EdgeInsets.only(left: 15),
                    child: CustomPaint(
                      painter: TrianglePainter(),
                      child: const SizedBox(width: 20, height: 8),
                    ),
                  ),
                  // Menu
                  Container(
                    width: 180,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 6,
                          color: Colors.black.withOpacity(0.2),
                        ),
                      ],
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return menuItem(
                          elements[index]['icon'],
                          index,
                          elements[index]['text'],
                        );
                      },
                      itemCount: elements.length,
                    ),
                  ),
                ],
              ),
            ),
          ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void hideMenu() {
    setState(() {
      isShown = false;
    });
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  Widget menuItem(
    IconData icon,
    int index,
    String title, {
    Color iconColor = Colors.green,
    Color textColor = Colors.black,
  }) {
    return InkWell(
      onTap: () {
        if (!mounted) return;
        if (index <= 2) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) =>
                      ProfilePage(elements: elements, pageIndex: index),
            ),
          );
        } else if (index == 3) {
          showDialog(
            context: context,
            builder: (context) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SizedBox(
                  width: AdaptiveSize(context).screenWidth * 0.8,
                  child: LeaveAccountPage(),
                ),
              );
            },
          );
        }

        hideMenu();

        // Обработка перехода
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: iconColor,size: 20,),
            const SizedBox(width: 10),
            Text(title, style: TextStyle(fontSize: 10, color: textColor)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: _key,
      onTap: () {
        if (_overlayEntry == null) {
          showMenu();
        } else {
          hideMenu();
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: isShown ? Colors.white : Colors.transparent,
          // borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.white, width: 2),
          shape: BoxShape.circle,
        ),
        child: Row(
          children: [
            Center(
              child: Icon(
                Icons.person,
                color: isShown ? Colors.green : Colors.white,
              ),
            ),
            // SizedBox(width: 6),
            // Text(
            //   "T. Test",
            //   style: TextStyle(
            //     color: isShown ? Colors.green : Colors.white,
            //     fontSize: 12,
            //   ),
            // ),
            // SizedBox(width: 5),
            // Icon(
            //   Icons.keyboard_arrow_down,
            //   color: isShown ? Colors.green : Colors.white,
            // ),
          ],
        ),
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.grey[200]!;
    final path =
        Path()
          ..moveTo(10, 0)
          ..lineTo(20, 10)
          ..lineTo(0, 10)
          ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(TrianglePainter oldDelegate) => false;
}
