import 'package:flutter_test/flutter_test.dart';
import 'package:user_addresses_app/src/models/address.dart';
import 'package:user_addresses_app/src/viewmodels/user_viewmodel.dart';

void main() {
  late UserViewModel vm;

  setUp(() {
    vm = UserViewModel();
  });

  test('Inicialmente no debe haber usuario', () {
    expect(vm.user, isNull);
  });

  test('createUser asigna correctamente los datos', () {
    final birth = DateTime(1990, 1, 1);
    vm.createUser('Juan', 'Pérez', birth);

    final user = vm.user;
    expect(user, isNotNull);
    expect(user!.firstName, 'Juan');
    expect(user.lastName, 'Pérez');
    expect(user.birthDate, birth);
    expect(user.addresses, isEmpty);
  });

  test('addAddress agrega una dirección cuando existe usuario', () {
    vm.createUser('Ana', 'Gómez', DateTime(1995, 5, 5));

    final address = Address(
      country: 'Colombia',
      department: 'Antioquia',
      city: 'Medellín',
    );

    vm.addAddress(address);

    expect(vm.user, isNotNull);
    expect(vm.user!.addresses.length, 1);
    expect(vm.user!.addresses.first.city, 'Medellín');

    // Al agregar otra dirección la lista debe actualizarse y no debe ser la misma instancia
    final previousList = vm.user!.addresses;
    vm.addAddress(Address(country: 'Colombia', department: 'Cundinamarca', city: 'Bogotá'));
    expect(vm.user!.addresses.length, 2);
    expect(identical(previousList, vm.user!.addresses), isFalse);
  });

  test('addAddress sin usuario no crea usuario ni lanza excepción', () {
    final address = Address(
      country: 'Colombia',
      department: 'Antioquia',
      city: 'Envigado',
    );

    // No hay usuario creado todavía
    vm.addAddress(address);

    expect(vm.user, isNull);
  });

  test('UserViewModel notifica a los listeners cuando cambia el estado', () {
    var notified = 0;
    void listener() => notified++;

    vm.addListener(listener);
    vm.createUser('Pablo', 'Ruiz', DateTime(1988, 3, 3));
    expect(notified, greaterThanOrEqualTo(1)); // al menos 1 notificación

    vm.addAddress(Address(country: 'X', department: 'Y', city: 'Z'));
    expect(notified, greaterThanOrEqualTo(2)); // otra notificación al agregar dirección

    vm.removeListener(listener);
  });
}
