import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/category/data/repos/category_service.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/drop_down_options_model.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/field_values_model.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/shagi_polucheniye_uslugi_model.dart';
import 'package:khizmat_e_hukumat/feature/home/data/models/step_requirement_model.dart';
import 'package:khizmat_e_hukumat/feature/home/data/providers/controllers_provider.dart';
import 'package:khizmat_e_hukumat/feature/home/data/repos/shagi_polucheniye_uslugi_service.dart';
import 'package:khizmat_e_hukumat/feature/registration/data/providers/locale_provider.dart';

final shagiProvider = FutureProvider.family<StepsInfoAndRequirement, int>((
  ref,
  documentId,
) async {
  final repo = CategoryService();
  final repo1 = ShagiPolucheniyeUslugiService();
  final currentLocale = ref.watch(localeProvider);

  final categories = await repo.getCategoriesWithNewModel();
  final documents = categories.data.documents;
  final application = await repo1.startPostForm(documentId);
  final applicationId = application.data.applicationId;
  final formFamilyWatch = ref.watch(formProviderFamily(documentId));

  // создаём список Future
  final futures =
      documents.map((doc) {
        return repo1.getStepsWithInfo(doc.id, applicationId);
      }).toList();

  // ждём все сразу
  final allSteps = await Future.wait(futures);

  //req-s
  final stepRequirement = await repo1.getStepRequirement(documentId);

  // allSteps = List<ShagiPolucheniyeUslugiModel>
  final allActionKeys =
      allSteps
          .expand((step) => step.data.fieldGroups)
          .expand((group) => group.fields)
          .map((field) => field.actionKey)
          .where(
            (type) =>type == 'DROP_DOWN',
          )
          .toSet() // уникальные
          .toList();
  print('//////////////////////////////////////');
  print('All ACTION KEYS: $allActionKeys');
  print('//////////////////////////////////////');

  // Получаем все поля из allSteps
  final allFields =
      allSteps
          .expand((step) => step.data.fieldGroups)
          .expand((group) => group.fields)
          .toList();

  // Преобразуем в FieldValueModel
  final List<FieldValueModel> fieldValues =
      allFields.map((field) {
        final value = formFamilyWatch.getValue(
          field.key,
        ); // текущее выбранное значение
        return FieldValueModel(
          key:
              field.actionId ??
              '', // или field.key, если API ожидает именно ключ поля
          value: value ?? '',
        );
      }).toList();

  //DROPDOWNOPTIONS
  final dropDownOptionsMap = <String, List<DropDownChoiceOption>>{};
  for (var actionKey in allActionKeys) {
    final dropDownOptions = await repo1.getDropDownInfo(
      applicationId,
      currentLocale,
      actionKey!,
      // fieldValues,
    );
    //FIELDEVENTKEY
    for (var fieldEvent in dropDownOptions.data.fieldEvents) {
      dropDownOptionsMap[fieldEvent.key] = fieldEvent.choiceOptions;
    }
  }

  return StepsInfoAndRequirement(
    applicationId: applicationId,
    stepsInfo: allSteps,
    stepRequirement: stepRequirement,
    dropDownOptions: dropDownOptionsMap,
  );
});

class StepsInfoAndRequirement {
  int applicationId;
  List<ShagiPolucheniyeUslugiModel> stepsInfo;
  StepRequirementModel stepRequirement;
  Map<String, List<DropDownChoiceOption>> dropDownOptions;

  StepsInfoAndRequirement({
    required this.applicationId,
    required this.stepsInfo,
    required this.stepRequirement,
    required this.dropDownOptions,
  });
}


/*
// allSteps = List<ShagiPolucheniyeUslugiModel>
  final allActionKeys =
      allSteps
          .expand((step) => step.data.fieldGroups)
          .expand((group) => group.fields)
          .map((field) => field.actionKey)
          .where((key) => key != null && key.isNotEmpty)
          .toSet()
          .toList();

  print(allActionKeys);
  // Получаем все поля из allSteps
  final allFields =
      allSteps
          .expand((step) => step.data.fieldGroups)
          .expand((group) => group.fields)
          .toList();

  // Преобразуем в FieldValueModel
  final List<FieldValueModel> fieldValues =
      allFields.map((field) {
        final value = formFamilyWatch.getValue(
          field.key,
        ); // текущее выбранное значение
        return FieldValueModel(
          key:
              field
                  .actionId!, // или field.key, если API ожидает именно ключ поля
          value: value ?? '',
        );
      }).toList();

  //DROPDOWNOPTIONS
  final dropDownOptionsMap = <String, List<DropDownChoiceOption>>{};
  for (var actionKey in allActionKeys) {
    if (actionKey == null || actionKey.isEmpty)
      continue; // пропускаем null или пустой
    final dropDownOptions = await repo1.getDropDownInfo(
      applicationId,
      currentLocale,
      actionKey,
      fieldValues, // если требуется
    );

    // if (dropDownOptions.data.fieldEvents == null) continue;

    for (var fieldEvent in dropDownOptions.data.fieldEvents) {
      dropDownOptionsMap[fieldEvent.key] = fieldEvent.choiceOptions;
    }
  }*/