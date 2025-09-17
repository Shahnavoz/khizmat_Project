import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/data/providers/category_provider.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/page_for_each_category.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_text_field.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  var searchController = TextEditingController();
  // String query = '';
  final queryProvider = StateProvider<String>((ref) => '');

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    final query = ref.watch(queryProvider);

    return Scaffold(
      // resizeToAvoidBottomInset: true,
      backgroundColor: Color(0xFFFFFFFF),
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: size.screenHeight),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  my_appbar_widget_main(
                    media: media,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => NavigationPage()),
                      );
                    },
                  ),
                  SizedBox(height: size.height45),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.height45,
                      vertical: size.height25,
                    ),
                    child: Column(
                      children: [
                        Text(
                          textAlign: TextAlign.center,
                          S.of(context).uniquePortal,
                          style: TextStyle(
                            fontSize: size.fontSize34,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF00505a),
                          ),
                        ),
                        SizedBox(height: size.height25),
                        MyButton1(
                          text: S.of(context).voytiOrSozdatAccount,
                          onPressed: () {},
                        ),
                        SizedBox(height: size.height35),
                        Text(
                          textAlign: TextAlign.center,
                          S.of(context).categoriesGosUslug,
                          style: TextStyle(
                            fontSize: size.fontSize22,
                            color: Color(0xFF00505a),
                          ),
                        ),
                        SizedBox(height: size.height15),
                        MyTextField(
                          hintText: S.of(context).PoiskUslug,
                          controller: searchController,
                          prefixIcon: Icon(
                            Icons.search,
                            size: size.iconSize40,
                            color: primaryColor,
                          ),
                          borderRadius: size.borderRadiusSize55,
                          borderColor: primaryColor,
                          onChanged: (value) {
                            ref.read(queryProvider.notifier).state = value;
                            // setState(() {
                            //   query = value.toLowerCase();
                            // });
                          },
                        ),
                        SizedBox(height: size.height20),
                        SizedBox(child: MyGridContainer(query: query)),
                      ],
                    ),
                  ),
                  SizedBox(height: size.height100),
                ],
              ),
              my_bottom_bar_widget(),
            ],
          ),
        ),
      ),
    );
  }
}

class MyGridContainer extends ConsumerStatefulWidget {
  final String query;
  const MyGridContainer({super.key, required this.query});

  @override
  ConsumerState<MyGridContainer> createState() => _MyGridContainerState();
}

class _MyGridContainerState extends ConsumerState<MyGridContainer> {
  @override
  Widget build(BuildContext context) {
    final size = AdaptiveSize(context);
    // final asynccats = ref.watch(categoriesProvider);
    final asynccatsWithNewModel = ref.watch(categoriesWithNewModelProvider);
    final currentLocale = ref.watch(localeProvider);
    return asynccatsWithNewModel.when(
      data: (model) {
        final categories = model.data.categories;
        final sortedCategories = categories.toList()..sort(
          (a, b) => a.position ?? 1.compareTo(b.position ?? 1),
        );

        final filteredCategories =
            sortedCategories.where((cat) {
              final title = cat.title.getText(currentLocale).toLowerCase();
              return title.contains(widget.query); // ищем подстроку
            }).toList();

        return GridView.builder(
          itemCount: filteredCategories.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: size.mainCrossAxisSpasing,
            crossAxisSpacing: size.mainCrossAxisSpasing,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {
            final category = filteredCategories[index];
            //document_id
            final doc = model.data.documents.firstWhere(
              (d) => d.id == category.id,
              orElse: () => model.data.documents[index],
            );
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => PageForEachCategory(
                          category: filteredCategories[index],
                          document_id: doc.id,
                        ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(1, 1),
                      spreadRadius: 1,
                      color: Colors.grey[300]!,
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(category.iconId!, width: size.imageSize100),
                    SizedBox(height: size.height15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        textAlign: TextAlign.center,
                        category.title.getText(currentLocale),
                        style: TextStyle(
                          fontSize: size.fontSize16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      error: (error, st) => Center(child: Text('Error: $error')),
      loading:
          () => Center(
            child: CircularProgressIndicator(
              color: primaryColor,
              padding: EdgeInsets.symmetric(vertical: 15),
            ),
          ),
    );
  }
}
