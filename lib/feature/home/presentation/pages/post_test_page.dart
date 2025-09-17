import 'package:flutter/material.dart';
import 'package:khizmat_e_hukumat/feature/home/data/repos/post_test_page.dart';

class PostTestPage extends StatefulWidget {
  const PostTestPage({super.key});

  @override
  State<PostTestPage> createState() => _PostTestPageState();
}

class _PostTestPageState extends State<PostTestPage> {
  @override
  void initState() {
    super.initState();
    getRegions();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(onPressed: ()async {
          await getRegions();
        }, child: Text('Post')),
      ),
    );
  }
}
