import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/models/my_documents_model.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/repos/my_documents_service.dart';

final myDocumentsProvider = FutureProvider<MyDocumentsModel>((ref) async {
  final repo = MyDocumentsService();
  return repo.getDocuments();
});
