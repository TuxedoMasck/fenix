import 'package:fenix/Back_interfas_Principal.dart';
import 'package:fenix/Back_interfazRegistro.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RegistroLogic.validateUamEmail', () {
    test('acepta correos institucionales válidos de UAM Cuajimalpa', () {
      expect(RegistroLogic.validateUamEmail('alumno@alumnos.cua.uam.mx'), isNull);
      expect(RegistroLogic.validateUamEmail('profesor@cua.uam.mx'), isNull);
      expect(RegistroLogic.validateUamEmail('usuario@correo.cua.uam.mx'), isNull);
    });

    test('rechaza correos vacíos o de dominios externos', () {
      expect(RegistroLogic.validateUamEmail(''), isNotNull);
      expect(RegistroLogic.validateUamEmail('usuario@gmail.com'), isNotNull);
    });
  });

  group('Usuario.inicialAvatar', () {
    test('devuelve la inicial en mayúscula o ? si está vacío', () {
      final user = Usuario(nombre: 'caleb', email: 'c@cua.uam.mx');
      final emptyUser = Usuario(nombre: '', email: 'c@cua.uam.mx');

      expect(user.inicialAvatar, 'C');
      expect(emptyUser.inicialAvatar, '?');
    });
  });
}
