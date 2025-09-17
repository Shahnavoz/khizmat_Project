import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:khizmat_e_hukumat/consts/adaptive_size.dart';
import 'package:khizmat_e_hukumat/consts/const_colors.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/drop_down_options_model.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/field_values_model.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/shagi_polucheniye_uslugi_model.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/step_requirement_model.dart';
import 'package:khizmat_e_hukumat/feature/home/data/providers/controllers_provider.dart';
import 'package:khizmat_e_hukumat/feature/home/data/providers/shagi_provider.dart';
import 'package:khizmat_e_hukumat/feature/home/data/repos/shagi_polucheniye_uslugi_service.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/pages/requirement_step.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bold_text_with_primary_color.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/bolshoy_zagolovok.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/container_with_line.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/fio_input_field.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/info_content_dialog.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_appbar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/my_bottom_bar_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/radio_button.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/region_drop_down.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/switch_widget.dart';
import 'package:khizmat_e_hukumat/feature/home/presentation/widgets/top_title_texts.dart';
import 'package:khizmat_e_hukumat/feature/navigation/presentation/pages/navigation_page.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';
import 'package:khizmat_e_hukumat/feature/registration/presentation/widgets/my_button.dart';
import 'package:khizmat_e_hukumat/generated/l10n.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:open_file/open_file.dart';

final checkBoxProvider = StateProvider((ref) => false);

class PoluchitUsluguPage extends ConsumerStatefulWidget {
  final int documentId;
  final int index;
  const PoluchitUsluguPage({
    super.key,
    required this.documentId,
    required this.index,
  });

  @override
  ConsumerState<PoluchitUsluguPage> createState() => _PoluchitUsluguPageState();
}

class _PoluchitUsluguPageState extends ConsumerState<PoluchitUsluguPage> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  final List<String> regions = [
    'Согдийская область',
    'Хатлонская область',
    'Горно-Бадахшанская автономная область',
    'Районы республиканского подчинения',
  ];

  final List<String> cities = [
    'Ходжанд',
    'Душанбе',
    'Бохтар',
    'Куляб',
    'Истаравшан',
    'Ходжанд1',
    'Душанбе1',
    'Бохтар1',
    'Куляб1',
    'Истаравшан1',
  ];
  int currentStep = 0;
  final currentStepProvider = StateProvider<int>((ref) => 0);
  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final size = AdaptiveSize(context);
    final asyncStepsInfo = ref.watch(shagiProvider(widget.documentId));
    final currentLocale = ref.watch(localeProvider);
    final formFamilyProviderWatch = ref.watch(
      formProviderFamily(widget.documentId),
    );
    final formFamilyProviderRead = ref.read(
      formProviderFamily(widget.documentId),
    );
    final currentStep = ref.watch(currentStepProvider);
    // final formFamilyProviderRead = ref.read(
    //   formProviderFamily(widget.documentId),
    // );
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        controller: _scrollController,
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
                        MaterialPageRoute(
                          builder: (context) => NavigationPage(),
                        ),
                      );
                    },
                  ),
                  asyncStepsInfo.when(
                    data: (allInfo) {
                      // final steps = allInfo[widget.index].data.steps;
                      final steps = allInfo.stepsInfo[widget.index].data.steps;
                      final stepRequirement =
                          allInfo.stepRequirement.data.requirements;
                      final sortedSteps =
                          steps.toList()..sort(
                            (a, b) => a.position!.compareTo(b.position!),
                          );
                      // final fieldGroups =
                      //     allInfo[widget.index].data.fieldGroups;
                      final fieldGroups =
                          allInfo.stepsInfo[widget.index].data.fieldGroups;

                      for (var group in fieldGroups) {
                        group.fields.sort(
                          (a, b) => a.position.compareTo(b.position),
                        );
                      }

                      final actionKeys =
                          fieldGroups
                              .expand((field) => field.fields)
                              .map((eachField) => eachField.actionKey)
                              .toList();

                      // //STEP ID
                      // final stepId = sortedSteps.map((step) => step.id);

                      // //APPLICATION ID
                      final applicationId = allInfo.applicationId;

                      final currentStepGroups =
                          fieldGroups
                              .where(
                                (fg) =>
                                    fg.stepId == sortedSteps[currentStep].id,
                              )
                              .toList();

                      final currentStepKeys =
                          currentStepGroups
                              .expand((fg) => fg.fields)
                              .where((field) => field.type != 'TEXT_BLOCK')
                              .map((field) => field.key)
                              .toList();

                      return Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: size.width50,
                          vertical: size.height20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            top_title_texts(
                              text1: S().mainText,
                              color: primaryColor,
                              color1: Colors.grey[600],
                              slesh1: '/',
                              slesh3: '',
                              slesh2: '',
                              text4: 'Заявление на получение утверждения',
                            ),
                            SizedBox(height: size.height35),

                            bolshoy_zagolovok(
                              title: 'Заявление на получение утверждения',
                            ),
                            bold_text_with_primary_color(
                              size: size,
                              text: allInfo.stepsInfo.first.data.document.title
                                  .getText(currentLocale),
                            ),
                            SizedBox(height: size.height18),

                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  size.borderRadiusSize25,
                                ),
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: size.width20,
                                  vertical: size.height20,
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      width: size.screenWidth * 0.85,
                                      height: size.screenHeight * 0.15,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          return GestureDetector(
                                            onTap: () {
                                              ref
                                                  .read(
                                                    currentStepProvider
                                                        .notifier,
                                                  )
                                                  .state = index;
                                              // setState(() {
                                              //   currentStep = index;
                                              // });
                                            },
                                            child: container_with_line(
                                              size: size,
                                              title: sortedSteps[index].title
                                                  .getText(currentLocale),
                                              textColor:
                                                  index == currentStep
                                                      ? primaryColor
                                                      : Colors.grey,
                                              borderColor:
                                                  index == currentStep
                                                      ? primaryColor
                                                      : Colors.grey,
                                              line:
                                                  index > 0 &&
                                                          index <
                                                              sortedSteps
                                                                      .length +
                                                                  1
                                                      ? line_for_container(
                                                        lineColor:
                                                            index == currentStep
                                                                ? primaryColor
                                                                : Colors.grey,
                                                        width: size.width20,
                                                      )
                                                      : line_for_container(
                                                        width: size.width0,
                                                      ),
                                              line1:
                                                  index !=
                                                          sortedSteps.length - 1
                                                      ? line_for_container(
                                                        lineColor:
                                                            index == currentStep
                                                                ? primaryColor
                                                                : Colors.grey,
                                                        width: size.width20,
                                                      )
                                                      : line_for_container(
                                                        width: size.width0,
                                                      ),
                                              number: (index + 1).toString(),
                                              fontWeight: FontWeight.bold,
                                            ),
                                          );
                                        },
                                        itemCount:
                                            allInfo
                                                .stepsInfo
                                                .first
                                                .data
                                                .steps
                                                .length,
                                      ),
                                    ),

                                    //Info kaghdogo shaga
                                    buildStepContent(
                                      sortedSteps[currentStep],
                                      fieldGroups
                                          .where(
                                            (fg) =>
                                                fg.stepId ==
                                                sortedSteps[currentStep].id,
                                          )
                                          .toList(),
                                      size,
                                      currentStep,
                                      currentLocale,
                                      ref,
                                      stepRequirement,
                                      widget.documentId,
                                      formFamilyProviderWatch,
                                      formFamilyProviderRead,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        MyButton(
                                          text: S.of(context).previous,
                                          textColor: Colors.grey[600],
                                          backColor: Colors.grey[300],
                                          onPressed: () {
                                            if (currentStep > 0) {
                                              ref
                                                  .read(
                                                    currentStepProvider
                                                        .notifier,
                                                  )
                                                  .state--;
                                            }
                                          },
                                          // setState(() {
                                          //   if (currentStep > 0) {
                                          //     currentStep--;
                                          //   }
                                          // }),
                                          size: 0.3,
                                        ),

                                        MyButton(
                                          size: 0.3,
                                          text:
                                              steps[currentStep].type == 'FORM'
                                                  ? S.of(context).next
                                                  : steps[currentStep].type ==
                                                      'REQUIREMENTS'
                                                  ? 'Принимаю'
                                                  : 'Далее',
                                          onPressed: () async {
                                            if (steps[currentStep].type ==
                                                'FORM') {
                                              if (_formKey.currentState!
                                                  .validate()) {
                                                List<FieldValueModel>
                                                stepFields =
                                                    currentStepKeys.map((key) {
                                                      final value =
                                                          formFamilyProviderWatch
                                                              .getValue(key);

                                                      for (String key
                                                          in currentStepKeys) {
                                                        final value =
                                                            formFamilyProviderWatch
                                                                .getValue(key);
                                                        print(
                                                          'Проверка поля: $key => $value',
                                                        );
                                                      }

                                                      // Пропускаем поля типа TEXT_BLOCK, если они есть
                                                      if (value == null) {
                                                        throw Exception(
                                                          'Поле $key не заполнено',
                                                        );
                                                      }

                                                      dynamic sendValue = value;

                                                      // Если value — ChoiceOption, берём name или id
                                                      if (value
                                                          is ChoiceOption) {
                                                        sendValue = value.name
                                                            .getText(
                                                              currentLocale,
                                                            ); // или value.id
                                                      }

                                                      // Если value — bool, приводим к строке
                                                      if (value is bool) {
                                                        sendValue =
                                                            value.toString();
                                                      }

                                                      // Если value — DateTime, форматируем в строку
                                                      if (value is DateTime) {
                                                        sendValue = DateFormat(
                                                          'yyyy-MM-dd',
                                                        ).format(value);
                                                      }

                                                      // Проверяем пустую строку
                                                      if (sendValue
                                                          .toString()
                                                          .isEmpty) {
                                                        throw Exception(
                                                          'Поле $key не заполнено',
                                                        );
                                                      }

                                                      return FieldValueModel(
                                                        key: key,
                                                        value:
                                                            sendValue
                                                                .toString(),
                                                      );
                                                    }).toList();

                                                int stepId =
                                                    steps[currentStep].id!;
                                                int applicationId =
                                                    allInfo.applicationId;

                                                await ShagiPolucheniyeUslugiService()
                                                    .postFormBySteps(
                                                      stepId,
                                                      applicationId,
                                                      stepFields,
                                                      context,
                                                    );

                                                if (currentStep <
                                                    steps.length - 1) {
                                                  scrollToFirstEmptyField(
                                                    context,
                                                    ref,
                                                    widget.documentId,
                                                  );
                                                  ref
                                                      .read(
                                                        currentStepProvider
                                                            .notifier,
                                                      )
                                                      .state++;
                                                  // setState(() {
                                                  //   currentStep++;
                                                  // });
                                                }

                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      "Форма заполнена правильно",
                                                    ),
                                                  ),
                                                );
                                              }
                                            } else if (steps[currentStep]
                                                    .type ==
                                                'REQUIREMENTS') {
                                              // обработка требований
                                            } else if (steps[currentStep]
                                                    .type ==
                                                'PAYMENT') {
                                              // обработка оплаты
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    error: (error, stackTrace) {
                      print('Error:$error, Stacktrace:$stackTrace');
                      return Center(child: Text('Error: $error,$stackTrace'));
                    },

                    loading:
                        () => Center(
                          child: CircularProgressIndicator(
                            color: primaryColor,
                            padding: EdgeInsets.symmetric(vertical: 15),
                          ),
                        ),
                  ),
                ],
              ),
              my_bottom_bar_widget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildStepContent(
    StepInfo step,
    List<FieldGroup> groups,
    AdaptiveSize size,
    int index,
    Locale currentLocale,
    WidgetRef ref,
    List<Requirement> stepRequirement,
    int documentId,
    final FormProvider formFamilyProviderWatch,
    final FormProvider formFamilyProviderRead,
  ) {
    return step.type == 'FORM'
        ? Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // const SizedBox(height: 12),
              ...groups.map((fg) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SizedBox(height: size.height15),
                    bolshoy_zagolovok(
                      title: fg.title.getText(currentLocale),
                      fontSize: size.fontSize25,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:
                          fg.fields.map((field) {
                            final _controller = formFamilyProviderWatch
                                .getTextController(field.key);
                            switch (field.type) {
                              case 'INPUT':
                                final kalidiShahodatNomaPassword =
                                    formFamilyProviderWatch.getTextController(
                                      'APPLICANT_PASSWORD',
                                    );
                                final kalidiShahodatNomaConfirm =
                                    formFamilyProviderWatch.getTextController(
                                      'APPLICANT_REPEATED_PASSWORD',
                                    );
                                return FioInputField(
                                  onFieldSubmitted: (value) {
                                    formFamilyProviderRead.setValue(
                                      field.key,
                                      value,
                                    );
                                  },
                                  icon:
                                      field.key == 'DS_OWNER_NAME' ||
                                              field.key == 'APPLICANT_PASSWORD'
                                          ? IconButton(
                                            onPressed: () {
                                              showDialog(
                                                context: context,
                                                builder: (context) {
                                                  return Dialog(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            16,
                                                          ),
                                                    ),
                                                    child: SizedBox(
                                                      width:
                                                          size.screenWidth *
                                                          0.8,
                                                      child: InfoContentDialog(
                                                        data: field.infoContent
                                                            .getText(
                                                              currentLocale,
                                                            ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                            icon: Icon(
                                              Icons.question_mark_rounded,
                                              color: primaryColor,
                                              size: size.iconSize35,
                                            ),
                                          )
                                          : IconButton(
                                            onPressed: null,
                                            icon: Icon(Icons.qr_code, size: 0),
                                          ),
                                  key: formFamilyProviderWatch.getFieldKey(
                                    field.key,
                                  ),
                                  maxLength:
                                      field.key == 'APPLICANT_TIN'
                                          ? 9
                                          : field.inputMaxLength,
                                  textSpanText: field.title.getText(
                                    currentLocale,
                                  ),
                                  hinttext: field.placeholder.getText(
                                    currentLocale,
                                  ),
                                  controller: _controller,

                                  validator: (value) {
                                    if (field.key == 'DS_OWNER_NAME') {
                                      validateCertificateOwner(value);
                                    }
                                    if (value == null || value.isEmpty) {
                                      return "Поле обязательно для заполнения";
                                    }
                                    if (field.key == 'APPLICANT_TIN' &&
                                        value.length < 9) {
                                      return "Введите минимальную длину";
                                    }
                                    if (kalidiShahodatNomaPassword.text !=
                                        kalidiShahodatNomaConfirm.text) {
                                      return 'Пароли не совпадают';
                                    }
                                    return null;
                                  },
                                );

                              case 'DATE':
                                final dateMaskFormatter =
                                    MaskTextInputFormatter(
                                      mask: '##.##.####',
                                      filter: {"#": RegExp(r'[0-9]')},
                                    );

                                // final controller = formFamilyProviderWatch
                                //     .getTextController(field.key);
                                return FioInputField(
                                  key: formFamilyProviderWatch.getFieldKey(
                                    field.key,
                                  ),
                                  textSpanText: field.title.getText(
                                    currentLocale,
                                  ),
                                  hinttext:
                                      field.placeholder
                                              .getText(currentLocale)
                                              .isEmpty
                                          ? 'dd.mm.yyyy'
                                          : field.placeholder.getText(
                                            currentLocale,
                                          ),
                                  controller: _controller,
                                  icon: IconButton(
                                    onPressed: () async {
                                      DateTime? datetime = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(1950),
                                        lastDate: DateTime(2100),
                                      );

                                      if (datetime != null) {
                                        final picked = DateFormat(
                                          'dd-MM-yyyy',
                                        ).format(datetime);
                                        formFamilyProviderRead.setValue(
                                          field.key,
                                          picked,
                                        );
                                        _controller.text = picked;
                                      }
                                    },
                                    icon: const Icon(
                                      Icons.calendar_month_outlined,
                                    ),
                                  ),
                                  keyboardType: TextInputType.datetime,
                                  inputFormatters: [dateMaskFormatter],
                                );
                              case 'DROP_DOWN':
                                final stepsInfoAsync = ref.watch(
                                  shagiProvider(documentId),
                                );

                                return stepsInfoAsync.when(
                                  data: (stepsInfo) {
                                    final dropDownList =
                                        stepsInfo.dropDownOptions[field
                                            .actionKey] ??
                                        [];
                                    print('DropDownList: $dropDownList');
                                    final selectedCode = formFamilyProviderWatch
                                        .getValue(field.key);
                                    print('Selected Code: $selectedCode');

                                    return RegionDropdown(
                                      value:
                                          formFamilyProviderWatch.getValue(
                                            field.key,
                                          ) ??
                                          '',
                                      itemList: dropDownList,
                                      textSpanText: dropDownList
                                          .firstWhere(
                                            (opt) => opt.code == selectedCode,

                                            orElse:
                                                () =>
                                                    dropDownList.isNotEmpty
                                                        ? dropDownList.first
                                                        : DropDownChoiceOption(
                                                          code: '',
                                                          name: LocalizedName(
                                                            tj: '',
                                                            ru: '',
                                                            en: '',
                                                          ),
                                                        ),
                                          )
                                          .name
                                          .getText(currentLocale),
                                      placeholder: field.placeholder.getText(
                                        currentLocale,
                                      ),

                                      onChanged: (value) {
                                        formFamilyProviderRead.setValue(
                                          field.key,
                                          value,
                                        );
                                      },
                                    );
                                  },

                                  loading: () => CircularProgressIndicator(),
                                  error: (err, stack) => Text('Ошибка: $err'),
                                );
                              //RADIO BUTTON
                              case 'RADIO_BUTTON':
                                return FormField<ChoiceOption>(
                                  initialValue: formFamilyProviderWatch
                                      .getRadioChoiceValue(
                                        field.key,
                                        field.choiceOptions,
                                      ),
                                  validator: (value) {
                                    if (value == null) {
                                      return 'Поле обязательное для заполнения';
                                    }
                                    return null;
                                  },
                                  builder: (state) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        RadioButton(
                                          size: size,
                                          options: field.choiceOptions,
                                          choice: state.value,
                                          onChanged: (Object? value) {
                                            if (value is ChoiceOption) {
                                              state.didChange(value);
                                              formFamilyProviderRead.setValue(
                                                field.key,
                                                value.code,
                                              );
                                              print(
                                                'Radio value changed: ${value.code}',
                                              );
                                            }
                                          },
                                        ),
                                        if (state.hasError)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 0,
                                              bottom: 15,
                                            ),
                                            child: Text(
                                              state.errorText ?? '',
                                              style: const TextStyle(
                                                color: Colors.red,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                      ],
                                    );
                                  },
                                );

                              case 'SWITCH':
                                return SwitchWidget(
                                  onToggle: (value) {
                                    formFamilyProviderRead.setValue(
                                      field.key,
                                      value,
                                    );
                                  },
                                  size: size,
                                  isOn:
                                      formFamilyProviderWatch.getValue(
                                        field.key,
                                      ) ??
                                      false,
                                  validator: (value) {
                                    if (value != true) {
                                      return "Поле обязательно для заполнения";
                                    }
                                    return null;
                                  },
                                );
                              case 'TEXT_BLOCK':
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color:
                                          field.textBlockColor == 'ORANGE'
                                              ? Color(0xFFffefe3)
                                              : field.textBlockColor == 'BLUE'
                                              ? Color(0xFFeaf5ff)
                                              : Color(0xFFeafff3),
                                    ),
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          field.title.getText(currentLocale),
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                field.textBlockColor == 'ORANGE'
                                                    ? Color(0xFFF79B58)
                                                    : field.textBlockColor ==
                                                        'BLUE'
                                                    ? Color(0xFF4ca2f2)
                                                    : primaryColor,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          field.textBlockContent.getText(
                                            currentLocale,
                                          ),
                                          style: TextStyle(
                                            fontSize: size.fontSize16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );

                              case 'FILE':
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Text(
                                      //   field.title.getText(currentLocale),
                                      //   style: TextStyle(
                                      //     fontSize: 18,
                                      //     fontWeight: FontWeight.bold,
                                      //     color:
                                      //         field.textBlockColor == 'ORANGE'
                                      //             ? Color(0xFFF79B58)
                                      //             : primaryColor,
                                      //   ),
                                      // ),
                                      const SizedBox(height: 8),

                                      FioInputField(
                                        onTap: () async {
                                          final result =
                                              await FilePicker.platform
                                                  .pickFiles();

                                          if (result == null) return;

                                          final file = result.files.first;

                                          setState(() {
                                            _controller.text = file.name ?? '';
                                          });
                                          // openFile(file);
                                        },
                                        readOnly: true,
                                        textSpanText: field.title.getText(
                                          currentLocale,
                                        ),
                                        hinttext:
                                            field.placeholder.ru ??
                                            'Выберите файл',
                                        controller: _controller,
                                        icon:
                                            _controller.text.trim().isEmpty
                                                ? IconButton(
                                                  onPressed: () async {
                                                    final result =
                                                        await FilePicker
                                                            .platform
                                                            .pickFiles();

                                                    if (result == null) return;

                                                    final file =
                                                        result.files.first;

                                                    setState(() {
                                                      _controller.text =
                                                          file.name ?? '';
                                                    });
                                                    // openFile(file);
                                                  },
                                                  icon: Icon(
                                                    Icons
                                                        .file_download_outlined,
                                                    color: primaryColor,
                                                  ),
                                                )
                                                : IconButton(
                                                  onPressed: () {
                                                    // final result =
                                                    //     await FilePicker
                                                    //         .platform
                                                    //         .pickFiles();

                                                    // if (result == null)
                                                    //   return;

                                                    // final file =
                                                    //     result.files.first;

                                                    // setState(() {
                                                    //   _controller.text =
                                                    //       file.name ?? '';
                                                    // });
                                                    // openFile(file);
                                                  },
                                                  icon: Icon(
                                                    Icons.delete_outline,
                                                    color: primaryColor,
                                                  ),
                                                ),

                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "Поле обязательно для заполнения";
                                          }
                                        },
                                      ),
                                      // Text(
                                      //   field.textBlockContent.getText(
                                      //     currentLocale,
                                      //   ),
                                      //   style: TextStyle(
                                      //     fontSize: size.fontSize16,
                                      //     fontWeight: FontWeight.w500,
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                );

                              default:
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Text("Неизвестный тип: ${field.type}"),
                                );
                            }
                          }).toList(),
                    ),
                  ],
                );
              }),
              const SizedBox(height: 30),
            ],
          ),
        )
        : RequirementStep(stepRequirement: stepRequirement);
  }

  void openFile(PlatformFile file) {
    OpenFile.open(file.path);
  }

  void scrollToFirstEmptyField(
    BuildContext context,
    WidgetRef ref,
    int documentId,
  ) {
    final provider = ref.read(formProviderFamily(documentId));

    for (final entry in provider.textControllers.entries) {
      if (entry.value.text.isEmpty) {
        final keyContext = provider.getFieldKey(entry.key).currentContext;
        if (keyContext != null) {
          Scrollable.ensureVisible(
            keyContext,
            alignment: 0.0,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }
        break;
      }
    }
  }

  /// Проверяет, что поле ФИО заполнено полностью
  /// [value] — текст, который пользователь ввёл
  /// [isIndividualEntrepreneur] — true, если сертификат на ИП
  String? validateCertificateOwner(
    String? value, {
    bool isIndividualEntrepreneur = false,
  }) {
    if (value == null || value.trim().isEmpty) {
      return 'Поле обязательно для заполнения';
    }

    // Разделяем текст по пробелам
    final parts = value.trim().split(' ');

    if (!isIndividualEntrepreneur) {
      // Для физического лица должно быть минимум 3 части: Фамилия, Имя, Отчество
      if (parts.length < 3) {
        return 'Введите полное ФИО (Фамилия Имя Отчество)';
      }
    } else {
      // Для ИП допустим минимум 3 части: ФИО + статус ИП
      if (parts.length < 4) {
        return 'Введите ФИО и статус ИП полностью';
      }
    }

    return null; // Всё ок
  }
}
