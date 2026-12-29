import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:praktikum9/calc_model.dart';

class CalculatorController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  final RxList<CalculatorModel> historyList = <CalculatorModel>[].obs;

  void calculate(String operation) {
    // print('Form key state: ${formKey.currentState}');
    if (!formKey.currentState!.validate()) return;
    final double? num1 = double.tryParse(num1Controller.text);
    final double? num2 = double.tryParse(num2Controller.text);
    double result = 0.0;

    print('Calculating: $num1 $operation $num2');
    if (num1 == null || num2 == null) {
      Get.snackbar(
        'input tidak valid',
        'masukkan angka yang valid',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.pinkAccent,
        colorText: Colors.white,
      );
      return;
    }

    switch (operation) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      case '/':
        result = num1 / num2;
        break;
      default:
        // result = 0.0;
        throw Exception('Tidak ada operasi yang valid');
    }

    final newCalculation = CalculatorModel(
      num1: num1,
      num2: num2,
      operation: operation,
      result: result,
    );

    historyList.insert(0, newCalculation);

    print('New calculation added: ${result}');
    Get.snackbar(
      'Perhitungan berhasil',
      newCalculation.summaryText,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.pink,
      colorText: Colors.white,
    );
  }

  void clearAllHistory() {
    if (historyList.isEmpty) {
      Get.snackbar(
        'Informasi',
        'Riwayat perhitungan kosong',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.pinkAccent,
        colorText: Colors.white,
      );
      return;
    }
    historyList.clear();
    Get.snackbar(
      'Riwayat diberikan',
      'Semua riwayat perhitungan telah dihapus',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.pinkAccent,
      colorText: Colors.white,
    );
  }

  void deleteHistory(int index) {
    final removed = historyList.removeAt(index);
    Get.snackbar(
      'Riwayat dihapus',
      'Riwayat perhitungan telah dihapus: ${removed.summaryText}',
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.pinkAccent,
      colorText: Colors.white,
    );
  }

  @override
  void onClose() {
    num1Controller.dispose();
    num2Controller.dispose();
    super.onClose();
  }
}
