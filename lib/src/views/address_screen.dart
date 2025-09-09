import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/user_viewmodel.dart';
import '../models/address.dart';
import 'summary_screen.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _countryCtrl = TextEditingController();
  final _departmentCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();

  void _addAddress() {
    if (_countryCtrl.text.isNotEmpty &&
        _departmentCtrl.text.isNotEmpty &&
        _cityCtrl.text.isNotEmpty) {
      final address = Address(
        country: _countryCtrl.text,
        department: _departmentCtrl.text,
        city: _cityCtrl.text,
      );
      context.read<UserViewModel>().addAddress(address);

      _countryCtrl.clear();
      _departmentCtrl.clear();
      _cityCtrl.clear();
    }
  }

  void _goToSummary() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SummaryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final addresses = context.watch<UserViewModel>().user?.addresses ?? [];

    return Scaffold(
      appBar: AppBar(title: const Text("Direcciones")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _countryCtrl, decoration: const InputDecoration(labelText: "País")),
            TextField(controller: _departmentCtrl, decoration: const InputDecoration(labelText: "Departamento")),
            TextField(controller: _cityCtrl, decoration: const InputDecoration(labelText: "Ciudad")),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _addAddress, child: const Text("Agregar Dirección")),
            Expanded(
              child: ListView.builder(
                itemCount: addresses.length,
                itemBuilder: (_, i) {
                  final addr = addresses[i];
                  return ListTile(
                    title: Text("${addr.city}, ${addr.department}, ${addr.country}"),
                  );
                },
              ),
            ),
            ElevatedButton(onPressed: _goToSummary, child: const Text("Ir al Resumen")),
          ],
        ),
      ),
    );
  }
}
