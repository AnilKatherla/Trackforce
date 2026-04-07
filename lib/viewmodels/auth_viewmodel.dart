// import 'package:flutter/material.dart';
// import 'package:saas/views/login_screen.dart';
// import 'package:saas/views/otp_screen.dart';
// import '../models/auth_model.dart';


// class AuthViewModel extends ChangeNotifier {

//   bool isLoading = false;

//   /// Static Login Credentials
//   final String validEmail = "admin@test.com";
//   final String validPassword = "123456";

//   /// Static OTP
//   final String staticOTP = "1234";


//   /// LOGIN
//   Future<void> login(BuildContext context, LoginModel model) async {

//     isLoading = true;
//     notifyListeners();

//     await Future.delayed(const Duration(seconds: 1));

//     if (model.email == validEmail && model.password == validPassword) {

//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => OTPScreen(email: model.email),
//         ),
//       );

//     } else {

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Invalid Email or Password")),
//       );

//     }

//     isLoading = false;
//     notifyListeners();
//   }


//   /// VERIFY OTP
//   Future<void> verifyOTP(BuildContext context, OTPModel model) async {

//     isLoading = true;
//     notifyListeners();

//     await Future.delayed(const Duration(seconds: 1));

//     if (model.otp == staticOTP) {

//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => const LoginScreen(),
//         ),
//       );

//     } else {

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Invalid OTP")),
//       );

//     }

//     isLoading = false;
//     notifyListeners();
//   }


//   /// RESET PASSWORD
//   Future<void> resetPassword(ResetPasswordModel model) async {

//     isLoading = true;
//     notifyListeners();

//     await Future.delayed(const Duration(seconds: 1));

//     print("New Password: ${model.newPassword}");

//     isLoading = false;
//     notifyListeners();
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:saas/views/otp_screen.dart';
// import 'package:saas/views/dashboard_screen.dart';
// import '../models/auth_model.dart';

// class AuthViewModel extends ChangeNotifier {

//   bool isLoading = false;

//   /// Static Login Credentials
//   final String validEmail = "admin@test.com";
//   final String validPassword = "123456";

//   /// Static OTP
//   final String staticOTP = "1234";

//   /// Stored role — set on login, used after OTP
//   String _selectedRole = '';


//   /// LOGIN — now accepts role from LoginScreen
//   Future<void> login(BuildContext context, LoginModel model, {required String role}) async {

//     isLoading = true;
//     notifyListeners();

//     await Future.delayed(const Duration(seconds: 1));

//     if (model.email == validEmail && model.password == validPassword) {

//       /// Store role for use after OTP
//       _selectedRole = role;

//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => OTPScreen(
//             email: model.email,
//             role: role, // ← pass role to OTP screen
//           ),
//         ),
//       );

//     } else {

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text("Invalid Email or Password"),
//           backgroundColor: const Color(0xFFEF4444).withOpacity(0.9),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8)),
//         ),
//       );

//     }

//     isLoading = false;
//     notifyListeners();
//   }


//   /// VERIFY OTP — navigates to role-based Dashboard
//   Future<void> verifyOTP(BuildContext context, OTPModel model, {required String role}) async {

//     isLoading = true;
//     notifyListeners();

//     await Future.delayed(const Duration(seconds: 1));

//     if (model.otp == staticOTP) {

//       /// Navigate to Dashboard with role — clears entire back stack
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(
//           builder: (_) => DashboardScreen(
//             role: role.isNotEmpty ? role : _selectedRole,
//           ),
//         ),
//         (route) => false,
//       );

//     } else {

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text("Invalid OTP"),
//           backgroundColor: const Color(0xFFEF4444).withOpacity(0.9),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8)),
//         ),
//       );

//     }

//     isLoading = false;
//     notifyListeners();
//   }


//   /// RESET PASSWORD
//   Future<void> resetPassword(ResetPasswordModel model) async {

//     isLoading = true;
//     notifyListeners();

//     await Future.delayed(const Duration(seconds: 1));

//     // TODO: Replace with real API call
//     print("New Password: ${model.newPassword}");

//     isLoading = false;
//     notifyListeners();
//   }
// }
import 'package:flutter/material.dart';
import 'package:saas/models/auth_model.dart';
import 'package:saas/views/Employee%20dashboard%20screen.dart';
import 'package:saas/views/Manager%20dashboard%20screen.dart';
import 'package:saas/views/otp_screen.dart';
import 'package:saas/views/super_admin_dashboard.dart';
import 'package:saas/views/tanent_dashboard.dart';


class AuthViewModel extends ChangeNotifier {

  bool isLoading = false;

  /// Static Login Credentials
  final String validEmail = "admin@test.com";
  final String validPassword = "123456";

  /// Static OTP
  final String staticOTP = "1234";

  /// Stored role
  String _selectedRole = '';


  /// LOGIN
  Future<void> login(BuildContext context, LoginModel model, {required String role}) async {

    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    if (model.email == validEmail && model.password == validPassword) {

      _selectedRole = role;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OTPScreen(
            email: model.email,
            role: role,
          ),
        ),
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Invalid Email or Password"),
          backgroundColor: const Color(0xFFEF4444).withOpacity(0.9),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );

    }

    isLoading = false;
    notifyListeners();
  }


  /// VERIFY OTP — routes to role-specific dashboard
  Future<void> verifyOTP(BuildContext context, OTPModel model, {required String role}) async {

    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    if (model.otp == staticOTP) {

      final String resolvedRole = role.isNotEmpty ? role : _selectedRole;

      /// ── ROLE-BASED NAVIGATION ─────────────────────────────
      Widget screen;
      switch (resolvedRole) {
        case 'superadmin':
        screen=const SuperAdminDashboard(id: 'superadmin',);
        break;
        case 'Manager':
          screen = const ManagerDashboardScreen(id:'manager');
          break;
        case 'Tanent':
          screen = const TenantDashboardScreen(id:'tanent');
          break;
        default:
          screen = const EmployeeDashboardScreen(id:'');
      }

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => screen),
        (route) => false,
      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Invalid OTP"),
          backgroundColor: const Color(0xFFEF4444).withOpacity(0.9),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );

    }

    isLoading = false;
    notifyListeners();
  }


  /// RESET PASSWORD
  Future<void> resetPassword(ResetPasswordModel model) async {

    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    print("New Password: ${model.newPassword}");

    isLoading = false;
    notifyListeners();
  }
}