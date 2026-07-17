import 'package:flutter/material.dart';
import 'patient_list_screen.dart';
import 'add_patient_screen.dart'; // Asegúrate de tener esta pantalla
import 'all_history_screen.dart'; // Nueva pantalla que crearemos

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Inicio")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const PatientListScreen())),
                child: const Text("Ver Pacientes")),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AddPatientScreen())),
                child: const Text("Agregar Paciente")),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AllHistoryScreen())),
                child: const Text("Ver Historial de Registros")),
          ],
        ),
      ),
    );
  }
}
