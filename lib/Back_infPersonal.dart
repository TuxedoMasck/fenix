import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class InfPersonalLogic extends ChangeNotifier {
  final _supabase = Supabase.instance.client;
  
  bool _isLoading = true;
  bool get isLoading => _isLoading;

  // Controladores para los campos editables
  late TextEditingController usernameController;
  late TextEditingController departmentController;
  late TextEditingController licenciaturaController;

  // Variables para los campos no editables
  String fullName = '';
  String division = '';
  String email = '';

  InfPersonalLogic() {
    usernameController = TextEditingController();
    departmentController = TextEditingController();
    licenciaturaController = TextEditingController();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    _isLoading = true;
    notifyListeners();

    final user = _supabase.auth.currentUser;
    if (user == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    final userId = user.id;
    final userEmail = user.email ?? '';
      // Asigna los valores a los controladores y variables
      usernameController.text = data['username'] ?? '';
      departmentController.text = data['department'] ?? '';
      licenciaturaController.text = data['licenciatura'] ?? '';
      fullName = data['full_name'] ?? 'Sin nombre completo';
      division = data['division'] ?? 'Sin división';
      email = userEmail;

    } catch (e) {
      debugPrint("Error cargando el perfil: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> saveChanges() async {
   final user = _supabase.auth.currentUser;
      if (user == null) return 'Sesión expirada. Inicia sesión nuevamente.';
      final userId = user.id;
  }

  @override
  void dispose() {
    usernameController.dispose();
    departmentController.dispose();
    licenciaturaController.dispose();
    super.dispose();
  }
}
