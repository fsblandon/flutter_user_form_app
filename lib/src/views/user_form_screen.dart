import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/user_viewmodel.dart'; // Ensure this path is correct and the file exports UserViewModel
import 'address_screen.dart';
import '../widgets/custom_text_field.dart';

class UserFormScreen extends StatefulWidget {
  const UserFormScreen({super.key});

  @override
  State<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  DateTime? _birthDate;

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _birthDate = picked);
  }

  void _save() {
    if (_formKey.currentState!.validate() && _birthDate != null) {
      context.read<UserViewModel>().createUser(
            _firstNameCtrl.text,
            _lastNameCtrl.text,
            _birthDate!,
          );
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AddressScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Crear Usuario")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(controller: _firstNameCtrl, label: "Nombre"),
              CustomTextField(controller: _lastNameCtrl, label: "Apellido"),
              TextButton(
                onPressed: _pickDate,
                child: Text(
                  _birthDate == null
                      ? "Seleccionar fecha de nacimiento"
                      : _birthDate.toString().split(" ")[0],
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _save, child: const Text("Siguiente")),
            ],
          ),
        ),
      ),
    );
  }
}
