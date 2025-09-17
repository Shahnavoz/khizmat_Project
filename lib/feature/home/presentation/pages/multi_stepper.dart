// import 'package:flutter/material.dart';
// import 'package:khizmat_e_hukumat/feature/home/data/models/step_field_model.dart';

// class MultiStepForm extends StatefulWidget {
//   final SubCategory subCategory;

//   const MultiStepForm({Key? key, required this.subCategory}) : super(key: key);

//   @override
//   State<MultiStepForm> createState() => _MultiStepFormState();
// }

// class _MultiStepFormState extends State<MultiStepForm> {
//   int _currentStep = 1;

//   @override
//   Widget build(BuildContext context) {
//     return Stepper(
//       type: StepperType.horizontal, // горизонтальный, как на твоём скрине
//       // currentStep: _currentStep,
//       onStepContinue: () {
//         if (_currentStep < widget.subCategory.steps.length - 1) {
//           setState(() => _currentStep++);
//         } else {
//           // последний шаг -> отправка данных
//           _submit();
//         }
//       },
//       onStepCancel: () {
//         if (_currentStep > 0) setState(() => _currentStep--);
//       },
//       steps: widget.subCategory.steps
//           .map(
//             (step) => Step(
//               title: Text(step.title, style: const TextStyle(fontSize: 12)),
//               content: Column(
//                 children: [
//                   for (var field in step.fields) ...[
//                     _buildField(field),
//                     const SizedBox(height: 12),
//                   ],
//                 ],
//               ),
//               isActive: _currentStep >= widget.subCategory.steps.indexOf(step),
//               state: _currentStep > widget.subCategory.steps.indexOf(step)
//                   ? StepState.complete
//                   : StepState.indexed,
//             ),
//           )
//           .toList(),
//     );
//   }

//   Widget _buildField(StepField field) {
//     switch (field.type) {
//       case FieldType.text:
//         return TextFormField(decoration: InputDecoration(labelText: field.label));
//       case FieldType.number:
//         return TextFormField(
//           decoration: InputDecoration(labelText: field.label),
//           keyboardType: TextInputType.number,
//         );
//       case FieldType.date:
//         return TextFormField(
//           decoration: InputDecoration(labelText: field.label, suffixIcon: const Icon(Icons.calendar_today)),
//           readOnly: true,
//           onTap: () async {
//             final date = await showDatePicker(
//               context: context,
//               firstDate: DateTime(1900),
//               lastDate: DateTime(2100),
//               initialDate: DateTime.now(),
//             );
//           },
//         );
//       case FieldType.dropdown:
//         return DropdownButtonFormField<String>(
//           decoration: InputDecoration(labelText: field.label),
//           items: field.options!
//               .map((opt) => DropdownMenuItem(value: opt, child: Text(opt)))
//               .toList(),
//           onChanged: (_) {},
//         );
//     }
//   }

//   void _submit() {
//     // здесь отправка формы
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text("Форма отправлена!")),
//     );
//   }
// }
