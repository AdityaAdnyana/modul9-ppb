import 'package:flutter/material.dart';
import 'package:modul_9/calc_controller.dart';
import 'package:modul_9/detail_page.dart';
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
            icon: const Icon(Icons.numbers),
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
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Pertama',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.numbers),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Masukkan angka pertama';
                      }
                      if (double.tryParse(value.trim()) == null) {
                        return 'Masukkan angka yang valid';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: controller.num2Controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Angka Kedua',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.accessible_forward_rounded),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Masukkan angka kedua';
                      }
                      if (double.tryParse(value.trim()) == null) {
                        return 'Masukkan angka yang valid';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildOpButton(context, controller, '+', 'Tambah'),
                _buildOpButton(context, controller, '-', 'Kurang'),
                _buildOpButton(context, controller, '*', 'Kali'),
                _buildOpButton(context, controller, '/', 'Bagi'),
              ],
            ),
            const SizedBox(height: 16),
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
            const SizedBox(height: 8),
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
                        foregroundColor: Theme.of(context)
                            .colorScheme
                            .onPrimary,
                        child: Text(
                          calculation.operation,
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                      title: Text(calculation.summaryText),
                      subtitle: Text(
                        calculation.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          Get.defaultDialog(
                            title: 'Konfirmasi',
                            middleText: 'Apakah anda yakin ingin menghapus riwayat ini?',
                            textConfirm: 'Ya',
                            textCancel: 'Tidak',
                            confirmTextColor: Colors.white,
                            buttonColor: Colors.pinkAccent,
                            onConfirm: () {
                              Get.back();
                              controller.deleteHistory(index);
                            },
                          );
                        },
                      ),
                      onTap: () =>
                          Get.to(() => DetailPage(calculation: calculation)),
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
        onPressed: () => controller.calculate(symbol),
        child: Text(
          symbol,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
