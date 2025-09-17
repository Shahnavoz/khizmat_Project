import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/category/data/models/new_category_model.dart';
import 'package:khizmat_e_hukumat/feature/category/data/providers/category_provider.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/page_for_each_category.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_text_field.dart';

final searchResultsProvider = StateProvider<List<NewCategoryElement>>(
  (ref) => [],
);

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  var searchController = TextEditingController();

  String query = '';

  @override
  void initState() {
    super.initState();

    // Ждём, пока виджет будет смонтирован
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   ref.listen<AsyncValue<NewCategoryModel>>(categoriesWithNewModelProvider, (
    //     previous,
    //     next,
    //   ) {
    //     next.whenData((model) {
    //       ref.read(searchResultsProvider.notifier).state =
    //           model.data.categories;
    //     });
    //   });
    // });
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);

    // Получаем категории с бэкенда
    final asyncCategories = ref.watch(categoriesWithNewModelProvider);

    // Если searchResults пустой, сразу заполняем его всеми категориями
    asyncCategories.whenData((model) {
      final current = ref.read(searchResultsProvider);
      if (current.isEmpty) {
        ref.read(searchResultsProvider.notifier).state = model.data.categories;
      }
    });

    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: SingleChildScrollView(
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
                      MaterialPageRoute(
                        builder: (context) => NavigationPage(),
                      ),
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
                        'Единый портал государственных услуг ',
                        style: TextStyle(
                          fontSize: size.fontSize34,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00505a),
                        ),
                      ),
                      SizedBox(height: size.height25),
                      MyButton1(
                        text: 'Войти или создать аккаунт',
                        onPressed: () {},
                      ),
                      SizedBox(height: size.height35),
                      Text(
                        textAlign: TextAlign.center,
                        'Категории государственных услуг',
                        style: TextStyle(
                          fontSize: size.fontSize22,
                          color: Color(0xFF00505a),
                        ),
                      ),
                      SizedBox(height: size.height15),
                      MyTextField(
                        onChanged: (val) {
                          query = val;
                          searchCategories(val);
                        },
        
                        hintText: 'Поиск услуг',
                        controller: searchController,
                        prefixIcon: Icon(
                          Icons.search,
                          size: size.iconSize40,
                          color: primaryColor,
                        ),
                        borderRadius: size.borderRadiusSize55,
                        borderColor: primaryColor,
                      ),
                      SizedBox(height: size.height20),
                      SizedBox(child: MyGridContainer()),
                    ],
                  ),
                ),
                SizedBox(height: size.height100),
                my_bottom_bar_widget(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Фильтрация категорий
  void searchCategories(String query) {
    final categories =
        ref.read(categoriesWithNewModelProvider).value?.data.categories ?? [];
    final filtered =
        query.isEmpty
            ? categories
            : categories.where((cat) {
              final titleRu = cat.title.ru?.toLowerCase() ?? '';
              final titleEn = cat.title.en?.toLowerCase() ?? '';
              return titleRu.contains(query.toLowerCase()) ||
                  titleEn.contains(query.toLowerCase());
            }).toList();

    ref.read(searchResultsProvider.notifier).state = filtered;
  }
}

class MyGridContainer extends ConsumerWidget {
  const MyGridContainer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = AdaptiveSize(context);
    final asynccatsWithNewModel = ref.watch(categoriesWithNewModelProvider);
    return asynccatsWithNewModel.when(
      data: (model) {
        final categories = ref.watch(searchResultsProvider);
        // final categories = model.data.categories;
        return GridView.builder(
          itemCount: categories.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: size.mainCrossAxisSpasing,
            crossAxisSpacing: size.mainCrossAxisSpasing,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {
            //document_id
            final document_id = categories[index].id;
            // final document_id = model.data.documents[index].id;
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => PageForEachCategory(
                          category: categories[index],
                          document_id: document_id,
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
                    Image.network(
                      categories[index].iconId!,
                      width: size.imageSize100,
                    ),
                    SizedBox(height: size.height15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        textAlign: TextAlign.center,
                        categories[index].title.ru!,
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
      loading: () => Center(child: CircularProgressIndicator()),
    );
  }
}

