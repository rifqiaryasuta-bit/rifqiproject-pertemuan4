import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 4"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// ===== SUBMIT =====
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  buttonsColor: Colors.green,
                  title: AlertTitleText("Apakah kamu yakin?"), // ❌ hapus const
                  content: AlertContentText(
                      "Apakah kamu ingin menambahkan data"), // ❌ hapus const
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      title: const Text("Berhasil menambahkan data!"),
                    ).show(context);
                    Navigator.pop(context);
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Submit",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// ===== DELETE =====
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  buttonsColor: Colors.red,
                  title: AlertTitleText("Apakah kamu yakin?"), // ❌ hapus const
                  content: AlertContentText(
                      "Apakah kamu ingin menghapus data"), // ❌ hapus const
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      title: const Text("Berhasil menghapus data!"),
                    ).show(context);
                    Navigator.pop(context);
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Delete",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// ===== ALERT DIALOG =====
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("AlertDialog"),
                    content: const Text("Ini Alert Dialog"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Show Dialog",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}