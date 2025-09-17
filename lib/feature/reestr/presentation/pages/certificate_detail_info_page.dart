import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/poluchit_uslugu_page.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/circle_container_with_number.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/drop_down_list.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_info_document.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/feature/reestr/data/models/reestr_info_model.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/close_button_not_positioned.dart';
import 'package:url_launcher/url_launcher.dart';

myShowModalBottomSheetForCertificates(
  BuildContext context,
  Certificate certificate,
) {
  final media = MediaQuery.of(context).size;
  final size = AdaptiveSize(context);
  return showModalBottomSheet(
    barrierColor: Colors.green,
    useSafeArea: true,
    isDismissible: false,
    isScrollControlled: true,
    context: context,
    builder: (context) {
      return FractionallySizedBox(
        heightFactor: 0.99,
        child: Container(
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: size.width20,
                    vertical: size.height20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.network(
                                certificate.category.iconId,
                                width: size.imageSize100,
                                // height: 60,
                              ),
                              SizedBox(width: 15),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    certificate.category.title.ru,
                                    style: TextStyle(
                                      fontSize: size.fontSize20,
                                      color: primaryColor,
                                    ),
                                  ),
                                  SizedBox(
                                    width: size.screenWidth * 0.5,
                                    child: Text(
                                      maxLines: 3,
                                      certificate.document.ru,
                                      style: TextStyle(
                                        fontSize: size.fontSize16,
                                        overflow: TextOverflow.ellipsis,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          close_button_not_positioned(),
                        ],
                      ),
                      SizedBox(height: size.height20),

                      // SizedBox(height: size.fontSize18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          my_info_document(
                            width: size.screenWidth * 0.35,
                            upText: 'Тип документа',
                            downText: certificate.typeTitle.ru,
                          ),
                          my_info_document(
                            width: size.screenWidth * 0.35,
                            upText: 'Статус',
                            downText: certificate.status.status.name,
                          ),
                        ],
                      ),
                      SizedBox(height: size.fontSize18),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          my_info_document(
                            width: size.screenWidth * 0.35,
                            upText: 'Номер документа',
                            downText: certificate.number,
                          ),
                          my_info_document(
                            width: size.screenWidth * 0.35,
                            upText: 'Дата выдачи',
                            downText: certificate.registerNumber,
                          ),
                        ],
                      ),
                      // SizedBox(height: size.fontSize18),
                      SizedBox(height: size.fontSize18),

                      DetailInfoTile(
                        dropDTitle: "Детальная информация",
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildColumn(
                                "Статус",
                                certificate.status.title.ru,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: DottedLine(
                                  lineThickness: 1,
                                  dashColor: primaryColor,
                                ),
                              ),
                              _buildColumn(
                                "Наименование лицензиата",
                                certificate.name.name,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: DottedLine(
                                  lineThickness: 0.6,
                                  dashColor: primaryColor,
                                ),
                              ),
                              _buildColumn("Адресс", certificate.address.name),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: DottedLine(
                                  lineThickness: 1,
                                  dashColor: primaryColor,
                                ),
                              ),
                              _buildColumn("ИНН лицензиата", "Не имеется"),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: DottedLine(
                                  lineThickness: 0.8,
                                  dashColor: primaryColor,
                                ),
                              ),
                              _buildColumn("Номер документа", "1 (год)"),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: DottedLine(
                                  lineThickness: 0.8,
                                  dashColor: primaryColor,
                                ),
                              ),
                              _buildColumn("Номер в реестре", "Не применяется"),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: DottedLine(
                                  lineThickness: 0.8,
                                  dashColor: primaryColor,
                                ),
                              ),
                              _buildColumn("Дата выдачи", "(29.05.2025)"),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: DottedLine(
                                  lineThickness: 0.8,
                                  dashColor: primaryColor,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  openUrl(
                                    "https://egov.tj/site/innovation/documents/details/92?lang=tg",
                                  );
                                },
                                child: _buildColumn(
                                  "Действует до",
                                  "https://egov.tj/site/innovation/documents/details/92?lang=tg",
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: size.height20),

                      DetailInfoTile(
                        dropDTitle: 'Специализации',
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: size.width20,
                                ),
                                child: circle_container_with_number(
                                  color: primaryColor,
                                  number: '1',
                                  textColor: Colors.white,
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: Text(
                                  maxLines: 3,
                                  'Я даю согласие на обработку персональных данных в целях оформления электронной цифровой подписи',
                                  style: TextStyle(fontSize: size.fontSize18),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: size.height18),
                      DetailInfoTile(
                        dropDTitle: 'Требования',
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: size.width50),
                            child: RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: size.fontSize20,
                                  letterSpacing: 0.6,
                                  height: 1.5,
                                ),
                                children: <TextSpan>[
                                  TextSpan(
                                    text: 'Электронная цифровая подпись',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        ' — это криптографический механизм, который обеспечивает подтверждение подлинности и целостности электронных документов. Она служит цифровым аналогом собственноручной подписи и позволяет:\n\n',
                                  ),

                                  TextSpan(
                                    text:
                                        '1. Подтвердить личность подписанта;\n\n',
                                  ),
                                  TextSpan(
                                    text:
                                        '2. Защитить документ от подделки и изменений после подписания;\n\n',
                                  ),
                                  TextSpan(
                                    text:
                                        '3. Придать электронному документу юридическую силу.\n\n\n',
                                  ),

                                  TextSpan(
                                    text: 'Методы хранения ЭЦП:\n\n',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        '1. Аппаратные носители: USB-токены — обеспечивают высокий уровень безопасности ключа.\n\n',
                                  ),
                                  TextSpan(
                                    text:
                                        '2. Программные средства: специализированное ПО, позволяет использовать ЭЦП на компьютере или мобильном устройстве.\n\n',
                                  ),
                                  TextSpan(
                                    text:
                                        '3. Облачные подписи: ключи хранятся на сервере, а подпись создаётся удалённо через интернет.',
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: size.height18),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              circle_container_with_number(
                                color: primaryColor,
                                number: '1',
                                textColor: Colors.white,
                              ),
                              SizedBox(width: 18),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Как получить ЭЦП?',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: size.fontSize20,
                                    ),
                                  ),
                                  SizedBox(height: size.height15),
                                  Container(
                                    width: media.width / 1.5,
                                    child: RichText(
                                      text: TextSpan(
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: size.fontSize20,
                                          height: 1.5,
                                        ),
                                        children: [
                                          TextSpan(
                                            text:
                                                'Регистрация и подача заявки:\n',
                                            style: TextStyle(
                                              fontSize: size.fontSize18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),

                                          TextSpan(
                                            text:
                                                '— Заявитель регистрируется на сайте Удостоверяющего Центра Государственных органов РТ (',
                                          ),
                                          TextSpan(
                                            style: TextStyle(
                                              color: Colors.blue,
                                            ),
                                            text: ' сайт УЦ РТ ',
                                          ),
                                          TextSpan(
                                            text:
                                                '), получает доступ в личный кабинет\n\n',
                                          ),
                                          TextSpan(
                                            text:
                                                '— Заявитель заполняет заявку на получение сертификата, используя портал ',
                                          ),
                                          TextSpan(
                                            text:
                                                'Единый Портал Государственных услуг\n\n',
                                            style: TextStyle(
                                              color: Color(0xFF551A8B),
                                            ),
                                          ),
                                          TextSpan(
                                            text:
                                                'Генерация сертификата ЭЦП:\n\n',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          TextSpan(
                                            text:
                                                'Удостоверяющий центр формирует цифровой сертификат, который подтверждает принадлежность ключа конкретному владельцу. Этот сертификат подписывается УЦ и передается заявителю.\n\n',
                                          ),
                                          TextSpan(
                                            text:
                                                'Получение сертификата ЭЦП:\n\n',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          TextSpan(
                                            text:
                                                'После выпуска, сертификат передаётся заявителю через портал Госуслуг, а также доступен в личном кабинете пользователя на сайте',
                                            style: TextStyle(),
                                          ),
                                          TextSpan(
                                            text: ' УЦ РТ',
                                            style: TextStyle(
                                              color: Colors.blue,
                                            ),
                                          ),
                                          TextSpan(
                                            text: '.\n\n',
                                            style: TextStyle(
                                              color: Colors.blue,
                                            ),
                                          ),
                                          TextSpan(
                                            text:
                                                'В случае, если заявитель запросил выпуск ЭЦП на защищённом носителе (USB - токен) - заявителю, после оповещения об успешном рассмотрении заявки, необходимо будет обратиться в офис УЦ РТ и получить физический носитель ЭЦП.',
                                            style: TextStyle(),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

// Widget _buildRow(String title, String value, {Color? color}) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//     child: Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(
//           flex: 4,
//           child: Text(
//             title,
//             style: TextStyle(fontSize: 22, color: Colors.grey[600]!),
//           ),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           flex: 6,
//           child: Text(
//             value,
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//               color: color,
//             ),
//             textAlign: TextAlign.end,
//           ),
//         ),
//       ],
//     ),
//   );
// }
Widget _buildColumn(String title, String value, {Color? color}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      Text(title, style: TextStyle(fontSize: 22, color: Colors.grey[600]!)),
      const SizedBox(width: 13),
      Text(
        value,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    ],
  );
}

Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (e) {
    print('Could not launch $url: $e');
  }
}
