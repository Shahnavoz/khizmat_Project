import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/policy/data/models/private_policy_model.dart';
import 'package:khizmat_e_hukumat/feature/policy/data/repos/private_policy_service.dart';

final policyProvider=FutureProvider<PrivatePolicyModel?>((ref) async{
  final repo=PrivatePolicyService();
  return repo.getPolicyDocument();
});