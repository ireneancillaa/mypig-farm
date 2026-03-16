import 'dart:async';

import 'package:get/get.dart';

class HomeController extends GetxController {
  final nowText = ''.obs;
  final activeTabIndex = 0.obs;

  Timer? _clockTimer;

  @override
  void onInit() {
    super.onInit();
    _updateNowText();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateNowText();
    });
  }

  @override
  void onClose() {
    _clockTimer?.cancel();
    super.onClose();
  }

  void _updateNowText() {
    nowText.value = _formatNow(DateTime.now());
  }

  void setActiveTab(int index) {
    if (index < 0 || index > 4) return;
    activeTabIndex.value = index;
  }

  String _formatNow(DateTime now) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    final dd = now.day.toString().padLeft(2, '0');
    final mm = months[now.month - 1];
    final yyyy = now.year;
    final hh = now.hour.toString().padLeft(2, '0');
    final min = now.minute.toString().padLeft(2, '0');
    final ss = now.second.toString().padLeft(2, '0');
    return '$dd $mm $yyyy - $hh:$min:$ss';
  }
}
