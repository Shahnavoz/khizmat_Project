import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/models/full_application_info_model.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/models/my_application_model.dart';
import 'package:khizmat_e_hukumat/feature/profile/data/repos/my_application_service.dart';

final profileFullApplicationProvider =
    FutureProvider<ProfileFullInformationModel>((ref) async {
      final repo = MyApplicationService();
      //zagrughaem applications
      final myApplications = await repo.getMyApplications();
      // final applicationsIds =
      //     myApplications.data.applicationList.map((app) => app.id).toSet();

      //Karti
      final applications = <int, List<ApplicationList>>{};
      final fullApplicationInfo = <int, FullApplicationInfoModel>{};

      //prokhodim po applications

      for (var application in myApplications.data.applicationList) {
        //full info
        final detail = await repo.getFullInfo(application.id);
        applications.putIfAbsent(application.id, () => []);
        applications[application.id]!.add(application);
        fullApplicationInfo[application.id] = detail;
        // if (applicationsIds.contains(detail.data.id)) {
        //   applications.putIfAbsent(detail.data.id, () => []);
        //   // applications[detail.data.id]!.add((detail.data.));
        // }
      }
      return ProfileFullInformationModel(
        myApplication: applications,
        fullInfo: fullApplicationInfo,
      );
    });

class ProfileFullInformationModel {
  final Map<int, List<ApplicationList>> myApplication;
  final Map<int, FullApplicationInfoModel> fullInfo;
  ProfileFullInformationModel({
    required this.myApplication,
    required this.fullInfo,
  });
}
