// // presentation/pages/profile_page.dart
// import 'package:e_commerce/features/profile/presentation/blocs/profile_bloc.dart';
// import 'package:e_commerce/features/profile/presentation/blocs/profile_event.dart';
// import 'package:e_commerce/features/profile/presentation/blocs/profile_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../domain/entities/user_entity.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   final nameCtrl = TextEditingController();
//   final emailCtrl = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Profile")),
//       body: BlocConsumer<ProfileBloc, ProfileState>(
//         listener: (context, state) {
//           if (state is ProfileError) {
//             ScaffoldMessenger.of(
//               context,
//             ).showSnackBar(SnackBar(content: Text(state.message)));
//           }
//           if (state is ProfileLoggedOut) {
//             Navigator.of(context).pushReplacementNamed('/signin');
//           }
//         },
//         builder: (context, state) {
//           if (state is ProfileLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           if (state is ProfileLoaded) {
//             nameCtrl.text = state.user.name;
//             emailCtrl.text = state.user.email;

//             return Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   TextField(
//                     controller: nameCtrl,
//                     decoration: const InputDecoration(labelText: "Name"),
//                   ),
//                   TextField(
//                     controller: emailCtrl,
//                     decoration: const InputDecoration(labelText: "Email"),
//                   ),
//                   const SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: () {
//                       final updatedUser = UserEntity(
//                         uid: state.user.uid,
//                         name: nameCtrl.text,
//                         email: emailCtrl.text,
//                         photoUrl: state.user.photoUrl,
//                       );
//                       context.read<ProfileBloc>().add(
//                         UpdateProfile(updatedUser),
//                       );
//                     },
//                     child: const Text("Update"),
//                   ),
//                   ElevatedButton(
//                     onPressed: () {
//                       context.read<ProfileBloc>().add(LogoutEvent());
//                     },
//                     child: const Text("Logout"),
//                   ),
//                 ],
//               ),
//             );
//           }
//           return const Center(child: Text("No data"));
//         },
//       ),
//     );
//   }
// }
