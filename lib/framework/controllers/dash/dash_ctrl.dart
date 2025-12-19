import 'dart:math';

import 'package:final_kody_test/framework/provider/network/api_response.dart';
import 'package:final_kody_test/framework/repository/dash/contract/dash_repo.dart';
import 'package:final_kody_test/framework/repository/dash/model/add_leave_model.dart';
import 'package:final_kody_test/framework/repository/dash/model/success_leave_request.dart';
import 'package:final_kody_test/framework/utils/extensions/date_time_extension.dart';
import 'package:final_kody_test/framework/utils/ui_state.dart';
import 'package:final_kody_test/ui/dashboard/add_edit_leave_request_dialog.dart';
import 'package:final_kody_test/ui/utils/const/app_constant.dart';
import 'package:final_kody_test/ui/utils/const/app_enums.dart';
import 'package:final_kody_test/ui/utils/widgets/app_snack_bar.dart';
import 'package:final_kody_test/ui/utils/widgets/common_loading_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:injectable/injectable.dart';
import '../../../ui/routing/screen_routes.dart';
import '../../dependency_injection/inject.dart';
import '../../provider/network/network_exceptions.dart'
    show showSnackBarByNetworkException;
import '../../repository/dash/model/edit_leave_model.dart';
import '../../repository/dash/model/success_leave_model.dart';

final ChangeNotifierProvider<DashCtrl> dashCtrl =
    ChangeNotifierProvider<DashCtrl>((_) => getIt<DashCtrl>());

@injectable
class DashCtrl extends ChangeNotifier {
  final DashRepo _dashRepo;

  DashCtrl(this._dashRepo);

  final UIState<SuccessLeaveRequest> leaveRequestUIState =
      UIState<SuccessLeaveRequest>();

  Future<void> fetchLeaveRequest() async {
    leaveRequestUIState.isLoading = true;
    notifyListeners();
    ApiResponse<SuccessLeaveRequest> response = await _dashRepo
        .fetchLeaveRequest();

    response.when(
      success: (data) {
        leaveRequestUIState.success = data;
      },
      failure: (e) {
        leaveRequestUIState.success = null;
        showSnackBarByNetworkException(e);
      },
    );
    leaveRequestUIState.isLoading = false;
    notifyListeners();
  }

  String? selectedLeaveType;

  final List<String> leaveTypeList = const [
    "SICK",
    "CASUAL",
    "EARNED",
    "HALF_DAY",
    "COMPOFF",
    "FLEXIBLE",
    "ABSENT_LEAVE",
  ];

  String? validateLeave(String? data) {
    if (data == null || data.trim().isEmpty) {
      return "Please enter leave";
    }
    return null;
  }

  void onChangeLeaveType(String? leave) {
    if (leave == null) return;
    selectedLeaveType = leave;
    notifyListeners();
  }

  final TextEditingController dateCtrl = TextEditingController();

  final GlobalKey<FormState> addEditKey = GlobalKey<FormState>();

  DateTimeRange<DateTime>? _selectedDateRange;

  Future<void> dateOnTap() async {
    final BuildContext? context = ScreenRoutes.navKey.currentContext;
    if (context == null) {
      return;
    }
    DateTimeRange<DateTime>? dateTimeRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime(2050),
      initialDateRange: _selectedDateRange,
    );
    if (dateTimeRange != null) {
      dateCtrl.text =
          "${dateTimeRange.start.format} ${dateTimeRange.end.format}";
      _selectedDateRange = dateTimeRange;
    }
  }

  String? validateDate(String? data) {
    if (data == null || data.trim().isEmpty) {
      return "Please enter dates";
    }
    return null;
  }

  final TextEditingController reasonCtrl = TextEditingController();

  String? validateReason(String? data) {
    if (data == null || data.trim().isEmpty) {
      return "Please enter reason";
    }
    return null;
  }

  Future<void> cancelLeave({required String? leaveId}) async {
    if (leaveId == null) return;
    CommonLoadingDialog.showLoadingDialog();
    ApiResponse response = await _dashRepo.cancelLeave(leaveId: leaveId);
    response.when(
      success: (data) async {
        AppSnackBar.showMyCustomSnackBar(
          txt: "Leave Canceled successfully",
          snackInfo: SnackInfoEnum.success,
        );
        fetchLeaveRequest();
      },
      failure: showSnackBarByNetworkException,
    );
    CommonLoadingDialog.closeLoaderIfOpen();
  }

  SliderStatus sliderStatus = SliderStatus.up;

  final ScrollController scrollController = ScrollController();

  void _setSlideStatus({required SliderStatus status}) {
    if (sliderStatus == status) return;
    sliderStatus = status;
    notifyListeners();
  }

  void _scrollListener() {
    double half = scrollController.position.maxScrollExtent / 2;
    if (scrollController.offset > half) {
      _setSlideStatus(status: SliderStatus.down);
    } else {
      _setSlideStatus(status: SliderStatus.up);
    }
  }

  void addSliderListener() {
    scrollController.addListener(_scrollListener);
  }

  void removeSliderListener() {
    //scrollController.removeListener(_scrollListener);
    scrollController.removeListener(() {});
  }

  void scroll() {
    if (leaveRequestUIState.success?.data?.isNotEmpty ?? false) {
      if (sliderStatus == SliderStatus.up) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
        );
      } else {
        scrollController.animateTo(
          scrollController.position.minScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  LeaveRequestModel? crtEditLeave;

  void addEditLeaveRequest({LeaveRequestModel? leave}) {
    crtEditLeave = leave;
    if (leave != null) {
      DateTime? startDate = leave.startDate;
      DateTime? endDate = leave.endDate;
      if (startDate != null && endDate != null) {
        _selectedDateRange = DateTimeRange(start: startDate, end: endDate);
      }
      selectedLeaveType = leave.leaveType;
      dateCtrl.text = "${leave.startDate?.format} ${leave.endDate?.format}";
      reasonCtrl.text = leave.leaveReason ?? "";
    } else {
      _selectedDateRange = null;
      selectedLeaveType = null;
      dateCtrl.clear();
      reasonCtrl.clear();
    }
    showAddEditLeaveRequestDialog();
  }

  void submitLeave() {
    if (!(addEditKey.currentState?.validate() ?? false)) {
      return;
    }
    AppConstant.removeFocus;

    if (crtEditLeave == null) {
      _addLeave();
    } else {
      _editLeave();
    }
  }

  bool addEditLoader = false;

  Future<void> _addLeave() async {
    AddLeaveModel addLeaveModel = AddLeaveModel(
      endDate: _selectedDateRange?.end,
      bothDates: BothDates(from: _selectedDateRange?.start),
      leaveReason: reasonCtrl.text.trim(),
      leaveType: selectedLeaveType,
      startDate: _selectedDateRange?.start,
    );
    addEditLoader = true;
    notifyListeners();
    ApiResponse<SuccessLeaveAddModel> response = await _dashRepo.addLeave(
      leave: addLeaveModel,
    );
    response.when(
      success: (data) {
        AppSnackBar.showMyCustomSnackBar(
          txt: data.message ?? "Leave added successfully",
          snackInfo: SnackInfoEnum.success,
        );
        if (dialogKey.currentContext != null) {
          ScreenRoutes.navKey.currentState?.pop();
        }
        fetchLeaveRequest();
      },
      failure: showSnackBarByNetworkException,
    );
    addEditLoader = false;
    notifyListeners();
  }

  Future<void> _editLeave() async {
    EditLeaveModel editLeaveModel = EditLeaveModel(
      uuid: crtEditLeave?.uuid,
      endDate: _selectedDateRange?.end,
      bothDates: EditBothDates(
        from: _selectedDateRange?.start,
        to: _selectedDateRange?.end,
      ),
      leaveReason: reasonCtrl.text.trim(),
      leaveType: selectedLeaveType,
      startDate: _selectedDateRange?.start,
    );
    addEditLoader = true;
    notifyListeners();
    ApiResponse<SuccessLeaveAddModel> response = await _dashRepo.editLeave(
      leave: editLeaveModel,
    );
    response.when(
      success: (data) {
        AppSnackBar.showMyCustomSnackBar(
          txt: data.message ?? "Leave edited successfully",
          snackInfo: SnackInfoEnum.success,
        );
        if (dialogKey.currentContext != null) {
          ScreenRoutes.navKey.currentState?.pop();
        }
        fetchLeaveRequest();
      },
      failure: showSnackBarByNetworkException,
    );
    addEditLoader = false;
    notifyListeners();
  }
}
