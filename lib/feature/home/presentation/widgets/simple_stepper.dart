// import 'package:flutter/material.dart';
// import 'package:khizmat_e_hukumat/feature/category/data/models/category_detail_model.dart';

// class ServiceStepper extends StatefulWidget {

//   const ServiceStepper({super.key, });

//   @override
//   State<ServiceStepper> createState() => _ServiceStepperState();
// }

// class _ServiceStepperState extends State<ServiceStepper> {
//   int currentStep = 0;

//   @override
//   Widget build(BuildContext context) {
//     // final steps = widget.subCategory.steps;

//     return Padding(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // 🔹 Индикатор шагов сверху
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: List.generate(steps.length, (index) {
//               final isActive = index == currentStep;
//               return Column(
//                 children: [
//                   CircleAvatar(
//                     radius: 18,
//                     backgroundColor: isActive ? Colors.blue : Colors.grey[300],
//                     child: Text(
//                       "${index + 1}",
//                       style: TextStyle(
//                         color: isActive ? Colors.white : Colors.black,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     steps[index].title,
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: isActive ? Colors.blue : Colors.black,
//                     ),
//                   ),
//                 ],
//               );
//             }),
//           ),
//           const Divider(height: 24),

//           // 🔹 Содержимое шага
//           Expanded(
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   if (steps[currentStep].description != null)
//                     Text(steps[currentStep].description!),

//                   ...steps[currentStep].fields.map((f) {
//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 12.0),
//                       child: TextField(
//                         decoration: InputDecoration(
//                           labelText: f.label,
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         keyboardType: f.type == "number"
//                             ? TextInputType.number
//                             : TextInputType.text,
//                       ),
//                     );
//                   }),
//                 ],
//               ),
//             ),
//           ),

//           // 🔹 Кнопки "Назад/Дальше"
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               if (currentStep > 0)
//                 ElevatedButton(
//                   onPressed: () {
//                     setState(() => currentStep--);
//                   },
//                   child: const Text("Назад"),
//                 ),
//               ElevatedButton(
//                 onPressed: () {
//                   if (currentStep < steps.length - 1) {
//                     setState(() => currentStep++);
//                   } else {
//                     Navigator.pop(context); // закрыть, когда шаги пройдены
//                   }
//                 },
//                 child: Text(
//                   currentStep < steps.length - 1 ? "Дальше" : "Завершить",
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
