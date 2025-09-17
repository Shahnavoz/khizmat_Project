import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/home_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/close_icon_positioned.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_text_field.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';

class LoginDialogPage extends ConsumerStatefulWidget {
  const LoginDialogPage({super.key});

  @override
  ConsumerState<LoginDialogPage> createState() => _LoginDialogPageState();
}

class _LoginDialogPageState extends ConsumerState<LoginDialogPage> {
  final emailController = TextEditingController(text: 'test1234@test.test');
  final passwordController = TextEditingController(text: 'test1234@test.test');

  final _formKey = GlobalKey<FormState>();

  // bool _obsecureText = false;
  final obsecureProvider = StateProvider<bool>((ref) => true);

  // void togglePasswordVisibility() {
  //   setState(() {
  //     _obsecureText = !_obsecureText;
  //   });
  // }

  FlutterSecureStorage storage = FlutterSecureStorage();
  Future<void> login(String email, String password) async {
    try {
      var response = await http.post(
        Uri.parse('https://apikhizmat.ehukumat.tj/v1/oauth/email/login'),
        headers: <String, String>{
          'Content-Type': 'application/json; Charset=UTF-8',
          'Accept': 'application/json',
        },
        body: jsonEncode({'email': email, 'password': password}),
      );

      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        if (json['data'] != null &&
            json['data']['token'] != null &&
            json['data']['token']['access_token'] != null) {
          final token = json['data']['token']['access_token'];
          await storage.write(key: 'token', value: token);
          print('Login successful! Token: $token');
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        }
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Success:')));
      } else {
        // If email login fails, try with username
        // print('Email login failed, trying with username...');
        // var usernameResponse = await http.post(
        //   Uri.parse('http://147.45.145.240:8001/auth/login/'),
        //   headers: {
        //     'Content-Type': 'application/json; Charset=UTF-8',
        //     'Accept': 'application/json',
        //   },
        //   body: jsonEncode({'username': email, 'password': password}),
        // );
        // dynamic body;
        // try {
        //   body = jsonDecode(response.body); //
        // } catch (e) {
        //   if (mounted) {
        //     showError('No such user! Please check your credentials.');
        //   }
        //   return;
        // }

        // if (body is Map && body.containsKey('detail')) {
        //   showError(body['detail'].toString());
        //   print(body['detail']);
        // } else if (body is Map && body.values.first is List) {
        //   final errorMessages = body.entries
        //       .map((e) => '${e.key}: ${(e.value as List).join(', ')}')
        //       .join('\n');
        //   showError(errorMessages);
        // } else {
        //   showError(body.toString());
        // }

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Neverniy email ili parol')));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(' ${e.toString()}')),
        );
      }
      print('Login error: $e');
    }
  }

  void showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
        backgroundColor: Colors.blue,
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final currentLocale = ref.watch(localeProvider);
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    final obsecureText = ref.watch(obsecureProvider);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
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
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).avtorizatsiya,
                    style: TextStyle(
                      fontSize: size.fontSize20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 35),
                  MyTextField(
                    labelText: S.of(context).email,
                    controller: emailController,
                    obscureText: false,
                    validator: (value) {
                      // if (value == null || value.isEmpty) {
                      //   return S.of(context).required_pole;
                      // } else if (value.length < 6) {
                      //   return S.of(context).minimum_6_ramz;
                      // }
                      // return null;

                      if (value == null || value.isEmpty)
                        return 'Pole obyazatelnoe';

                      final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]');
                      if (!emailRegex.hasMatch(value)) {
                        return 'Neverniy format';
                      }
                      return null;
                    },
                  ),
                  MyTextField(
                    labelText: S.of(context).parol,
                    suffixIcon: GestureDetector(
                      onTap: () {
                        ref.read(obsecureProvider.notifier).state =
                            !ref.read(obsecureProvider.notifier).state;
                      },
                      // togglePasswordVisibility,
                      child: Icon(
                        obsecureText == true
                            ? Icons.remove_red_eye
                            : Icons.remove_red_eye_outlined,
                      ),
                    ),
                    controller: passwordController,
                    obscureText: obsecureText,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return S.of(context).required_pole;
                      } else if (value.length < 6) {
                        return S.of(context).minimum_6_ramz;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 35),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyButton(
                        text: S.of(context).to_close,
                        onPressed: () {
                          FocusScope.of(context).unfocus();
                          Navigator.pop(context);
                        },
                        size: 0.3,
                      ),
                      SizedBox(width: 15),
                      MyButton(
                        text: S.of(context).enter,
                        size: 0.3,
                        onPressed: () {
                          final form = _formKey.currentState;
                          if (form != null && form.validate()) {
                            login(
                              emailController.text,
                              passwordController.text,
                            );
                          }
                        },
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
}
