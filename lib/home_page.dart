import 'package:flutter/material.dart';
import 'package:praktikum9/calc_controller.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final CalculatorController controller = Get.put(CalculatorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulatorku'),
        actions: [
          IconButton(
            tooltip: 'Hapus Seluruh Riwayat',
            icon: const Icon(Icons.accessible_forward),
            onPressed: () {
              if (controller.historyList.isNotEmpty) {
                Get.defaultDialog(
                  title: 'Konfirmasi',
                  middleText:
                      'Apakah anda yakin ingin menghapus seluruh riwayat?',
                  textConfirm: 'Ya',
                  textCancel: 'Tidak',
                  confirmTextColor: Colors.white,
                  buttonColor: Colors.pinkAccent,
                  onConfirm: () {
                    Get.back();
                    controller.clearAllHistory();
                  },
                );
              } else {
                controller.clearAllHistory();
                Get.snackbar(
                  'Riwayat Kosong',
                  'Tidak ada riwayat perhitungan untuk dihapus',
                  snackPosition: SnackPosition.TOP,
                  backgroundColor: Colors.pinkAccent,
                  colorText: Colors.white,
                );
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: controller.formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: controller.num1Controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Pertama',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.accessible_forward_rounded),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Masukkan angka pertama';
                      }
                      if (double.tryParse(value.trim()) == null) {
                        return 'Masukkan angka yang valid';
                      }
                    },
                  ),
                  TextFormField(
                    controller: controller.num2Controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Kedua',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.accessible_forward_rounded),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Masukkan angka kedua';
                      }
                      if (double.tryParse(value.trim()) == null) {
                        return 'Masukkan angka yang valid';
                      }
                    },
                  ),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildOpButton(context, controller, '+', 'Tambah'),
                _buildOpButton(context, controller, '-', 'Kurang'),
                _buildOpButton(context, controller,'*', 'Kali'),
                _buildOpButton(context, controller, '/', 'Bagi'),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Text(
                  'Riwayat Perhitungan:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Obx(
                  () => Text(
                    '(${controller.historyList.length})',
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),

            Expanded(
              child: Obx(() {
                if (controller.historyList.isEmpty) {
                  return const Center(
                    child: Text(
                      'Belum ada riwayat perhitungan',
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: controller.historyList.length,
                  itemBuilder: (context, index) {
                    final calculation = controller.historyList[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        child: Text(
                          calculation.operation,
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                      title: Text(calculation.summaryText),
                      subtitle: Text(calculation.description, maxLines: 1, overflow: TextOverflow.ellipsis),
                      trailing: IconButton(
                        icon: const Icon(Icons.accessible_forward_sharp),
                        onPressed: () {
                          Get.defaultDialog(
                            title: 'Konfirmasi',
                            middleText:
                                'Apakah anda yakin ingin menghapus riwayat ini?',
                            textConfirm: 'Ya',
                            textCancel: 'Tidak',
                            confirmTextColor: Colors.white,
                            buttonColor: Colors.pinkAccent,
                            onConfirm: () {
                              Get.back();
                              controller.historyList.removeAt(index);
                              Get.snackbar(
                                'Riwayat Dihapus',
                                'Riwayat perhitungan berhasil dihapus',
                                snackPosition: SnackPosition.TOP,
                                backgroundColor: Colors.pinkAccent,
                                colorText: Colors.white,
                              );
                            },
                          );
                        },
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpButton(
    BuildContext context,
    CalculatorController controller,
    String symbol,
    String tooltip,
  ) {
    return Tooltip(
      message: tooltip,
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(minimumSize: const Size(60, 80)),
        onPressed: () {controller.calculate(symbol); print('Button $symbol pressed');},
        child: Text(
          symbol,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
