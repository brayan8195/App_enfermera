import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PatientHistoryScreen extends StatelessWidget {
  final String patientId;
  final String nombre;

  const PatientHistoryScreen(
      {super.key, required this.patientId, required this.nombre});

  // Función para determinar el color según la presión
  Color obtenerColorPresion(String sis, String dia) {
    int s = int.tryParse(sis) ?? 0;
    int d = int.tryParse(dia) ?? 0;
    if (s >= 140 || d >= 90) return Colors.red.shade200; // Peligro
    if (s >= 120 || d >= 80) return Colors.amber.shade200; // Atención
    return Colors.green.shade200; // Normal
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Historial de $nombre")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('pacientes')
            .doc(patientId)
            .collection('consultas')
            .orderBy('fecha', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var data =
                  snapshot.data!.docs[index].data() as Map<String, dynamic>;
              return Card(
                color: obtenerColorPresion(
                    data['sistolica'] ?? '0', data['diastolica'] ?? '0'),
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  title: Text(
                      "Presión: ${data['sistolica']}/${data['diastolica']}"),
                  subtitle: Text(
                      "FC: ${data['frecuenciaCardiaca']} | Fecha: ${data['fecha'].substring(0, 10)}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
