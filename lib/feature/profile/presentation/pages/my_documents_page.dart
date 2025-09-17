import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/presentation/pages/my_category_page.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/providers/my_documents_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class MyDocumentsPage extends ConsumerStatefulWidget {
  const MyDocumentsPage({super.key});

  @override
  ConsumerState<MyDocumentsPage> createState() => _MyDocumentsPageState();
}

class _MyDocumentsPageState extends ConsumerState<MyDocumentsPage> {
  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    final asyncDocs = ref.watch(myDocumentsProvider);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          top_title_texts(
            text1: S().mainText,
            slesh1: '/',
            slesh2: '/',

            text4: 'Мои документы',
            slesh3: '',
            text2: S.of(context).profile,
            color: primaryColor,
            color1: Colors.grey,
          ),
          SizedBox(height: size.height35),
          bolshoy_zagolovok(title: 'Мои документы'),
          SizedBox(height: size.height20),
          asyncDocs.when(
            data: (doc) {
              final value = doc.data.registers;
              return value.isEmpty
                  ? Column(
                    children: [
                      Image.network(
                        'https://khizmat.ehukumat.tj/static/media/empty_new.db5fb90a.png',
                      ),
                      SizedBox(height: size.height20),
                      bolshoy_zagolovok(
                        title: 'У вас еще нет лицензии, хотите подать заявку?',fontSize: size.fontSize22,
                      ),
                      SizedBox(height: size.height20),
                      MyButton(
                        text: 'Подать заявку',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MyCategoryPage(),
                            ),
                          );
                        },
                        size: 0.3,
                        backColor: primaryColor,
                      ),
                    ],
                  )
                  : Container();
            },
            error: (error, st) => Center(child: Text('Error:$error')),
            loading: () => Center(child: CircularProgressIndicator()),
          ),
        ],
      ),
    );
  }
}
