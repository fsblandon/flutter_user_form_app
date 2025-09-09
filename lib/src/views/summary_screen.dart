import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/user_viewmodel.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserViewModel>().user;

    return Scaffold(
      appBar: AppBar(title: const Text("Resumen")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: user == null
            ? const Text("No hay usuario creado")
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Nombre: ${user.firstName}"),
                  Text("Apellido: ${user.lastName}"),
                  Text("Fecha de nacimiento: ${user.birthDate.toString().split(" ")[0]}"),
                  const SizedBox(height: 20),
                  const Text("Direcciones:"),
                  ...user.addresses.map((a) =>
                      Text("- ${a.city}, ${a.department}, ${a.country}")),
                ],
              ),
      ),
    );
  }
}
