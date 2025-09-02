import 'package:employee_attendance/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set setIsLoaing(bool valus) {
    _isLoading = valus;
    notifyListeners();
  }

  Future registerEmpployee(
    String email, String password, BuildContext context) async {
      try {
        setIsLoaing = true;
        if (email == "" || password == "") {
          throw ("All Fields are required");
        }
        final AuthResponse response =
          await _supabase.auth.signUp(email: email, password: password);
        Utils.showSnackBar("Success ! you can now login", context,
          color: Colors.green);
        Navigator.pop(context);
        setIsLoaing = false;  
      } catch (e) {
        setIsLoaing = false;
        Utils.showSnackBar(e.toString(), context, color: Colors.red);
      }
    }

    Future loginEmpployee(
    String email, String password, BuildContext context) async {
      try {
        setIsLoaing = true;
        if (email == "" || password == "") {
          throw ("All Fields are required");
        }
        final AuthResponse response =
          await _supabase.auth.signInWithPassword(email: email, password: password);
        Utils.showSnackBar("Success ! you can now login", context,
          color: Colors.green);
        Navigator.pop(context);
        setIsLoaing = false;  
      } catch (e) {
        setIsLoaing = false;
        Utils.showSnackBar(e.toString(), context, color: Colors.red);
      }
    }

    Future singnOut() async {
      await _supabase.auth.signOut();
      notifyListeners();
    }

    User? get currentUser => _supabase.auth.currentUser;
}