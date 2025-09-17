import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/reestr/data/models/reestr_info_model.dart';
import 'package:khizmat_e_hukumat/feature/reestr/data/repos/reestr_info_service.dart';

final reestrInfoProvider = FutureProvider<List<Certificate>>((ref) {
  final repo = ReestrInfoService();
  return repo.getFromReestrCertificates();
});
