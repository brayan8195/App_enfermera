import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HistoryScreen extends StatelessWidget {
  final String patientId;
  final String patientName;

  const HistoryScreen(
      {super.key, required this.patientId, required this.patientName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Historial: $patientName")),
      body: StreamBuilder<QuerySnapshot>(
        // Esta línea es clave: lee solo la subcolección de este paciente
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
                child: ListTile(
                  title: Text("Fecha: ${data['fecha'].substring(0, 16)}"),
                  subtitle: Text("Diagnóstico: ${data['diagnostico']}"),
                  onTap: () {
                    // Aquí podrías abrir un detalle completo si quieres
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
