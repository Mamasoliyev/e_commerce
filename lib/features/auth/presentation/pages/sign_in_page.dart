// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import '../bloc/auth_bloc.dart';

// class SignInPage extends StatefulWidget {
//   const SignInPage({super.key});

//   @override
//   State<SignInPage> createState() => _SignInPageState();
// }

// class _SignInPageState extends State<SignInPage> {
//   final emailCtrl = TextEditingController();
//   final passCtrl = TextEditingController();
//   final phoneCtrl = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Sign In')),
//       body: BlocListener<AuthBloc, AuthState>(
//         listener: (context, state) {
//           if (state is Authenticated) {
//             // ✅ faqat muvaffaqiyatli bo‘lsa HomePage ga o'tadi
//             context.pushReplacement("/");

//           } else if (state is AuthFailure) {
//             ScaffoldMessenger.of(
//               context,
//             ).showSnackBar(SnackBar(content: Text(state.message)));
//           } else if (state is PhoneVerificationSentState) {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) =>
//                     PhoneVerifyPage(verificationId: state.verificationId),
//               ),
//             );
//           }
//         },
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               TextField(
//                 controller: emailCtrl,
//                 decoration: const InputDecoration(labelText: 'Email'),
//               ),
//               TextField(
//                 controller: passCtrl,
//                 decoration: const InputDecoration(labelText: 'Password'),
//                 obscureText: true,
//               ),
//               const SizedBox(height: 12),
//               ElevatedButton(
//                 onPressed: () {
//                   // ✅ faqat event yuboriladi
//                   context.read<AuthBloc>().add(
//                     EmailSignInRequested(
//                       emailCtrl.text.trim(),
//                       passCtrl.text.trim(),
//                     ),
//                   );
//                 },
//                 child: const Text('Sign in with Email'),
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   context.read<AuthBloc>().add(
//                     EmailSignUpRequested(
//                       emailCtrl.text.trim(),
//                       passCtrl.text.trim(),
//                     ),
//                   );
//                 },
//                 child: const Text('Sign up with Email'),
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   context.read<AuthBloc>().add(GoogleSignInRequested());
//                 },
//                 child: const Text('Sign in with Google'),
//               ),
//               const Divider(),
//               TextField(
//                 controller: phoneCtrl,
//                 decoration: const InputDecoration(labelText: 'Phone (+998...)'),
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   context.read<AuthBloc>().add(
//                     PhoneSignInRequested(phoneCtrl.text.trim()),
//                   );
//                 },
//                 child: const Text('Sign in with Phone'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class PhoneVerifyPage extends StatefulWidget {
//   final String verificationId;
//   const PhoneVerifyPage({required this.verificationId, super.key});

//   @override
//   State<PhoneVerifyPage> createState() => _PhoneVerifyPageState();
// }

// class _PhoneVerifyPageState extends State<PhoneVerifyPage> {
//   final codeCtrl = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Phone Verify')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             TextField(
//               controller: codeCtrl,
//               decoration: const InputDecoration(labelText: 'SMS Code'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 context.read<AuthBloc>().add(
//                   VerifyPhoneCodeRequested(
//                     widget.verificationId,
//                     codeCtrl.text.trim(),
//                   ),
//                 );
//               },
//               child: const Text('Verify'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/auth_bloc.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.pushReplacement("/");
          } else if (state is AuthFailure ||
              state is PhoneVerificationFailedState) {
            final msg = state is AuthFailure
                ? state.message
                : (state as PhoneVerificationFailedState).message;
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(msg)));
          } else if (state is PhoneVerificationSentState) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    PhoneVerifyPage(verificationId: state.verificationId),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: passCtrl,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  context.read<AuthBloc>().add(
                    EmailSignInRequested(
                      emailCtrl.text.trim(),
                      passCtrl.text.trim(),
                    ),
                  );
                },
                child: const Text('Sign in with Email'),
              ),
              ElevatedButton(
                onPressed: () {
                  context.read<AuthBloc>().add(
                    EmailSignUpRequested(
                      emailCtrl.text.trim(),
                      passCtrl.text.trim(),
                    ),
                  );
                },
                child: const Text('Sign up with Email'),
              ),
              ElevatedButton(
                onPressed: () {
                  context.read<AuthBloc>().add(GoogleSignInRequested());
                },
                child: const Text('Sign in with Google'),
              ),
              const Divider(),
              TextField(
                controller: phoneCtrl,
                decoration: const InputDecoration(labelText: 'Phone (+998...)'),
              ),
              ElevatedButton(
                onPressed: () {
                  context.read<AuthBloc>().add(
                    PhoneSignInRequested(phoneCtrl.text.trim()),
                  );
                },
                child: const Text('Sign in with Phone'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PhoneVerifyPage extends StatefulWidget {
  final String verificationId;
  const PhoneVerifyPage({required this.verificationId, super.key});

  @override
  State<PhoneVerifyPage> createState() => _PhoneVerifyPageState();
}

class _PhoneVerifyPageState extends State<PhoneVerifyPage> {
  final codeCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Phone Verify')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: codeCtrl,
              decoration: const InputDecoration(labelText: 'SMS Code'),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<AuthBloc>().add(
                  VerifyPhoneCodeRequested(
                    widget.verificationId,
                    codeCtrl.text.trim(),
                  ),
                );
              },
              child: const Text('Verify'),
            ),
          ],
        ),
      ),
    );
  }
}
