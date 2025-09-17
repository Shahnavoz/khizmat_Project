import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/instruction/data/models/instruction_model.dart';
import 'package:khizmat_e_hukumat/feature/instruction/data/repos/instruction_service.dart';

final instructionProvider = FutureProvider<InstructionModel?>((ref) async {
  final repo = InstructionService();
  return repo.getInstructionInfo();
});
