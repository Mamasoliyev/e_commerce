// import 'dart:io';
//
// import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
// import 'package:e_commerce/core/locale/supported_locales.dart';
// import 'package:e_commerce/core/style/app_color.dart';
// import 'package:e_commerce/generated/locale_keys.g.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:image_picker/image_picker.dart';
//
// import '../../../../core/bloc/theme_bloc/app_theme_state.dart';
// import '../../../profile/domain/entities/user_entity.dart';
// import '../../../profile/presentation/blocs/profile_bloc.dart';
// import '../../../profile/presentation/blocs/profile_event.dart';
// import '../../../profile/presentation/blocs/profile_state.dart';
//
// class ProfilePage2 extends StatefulWidget {
//   final String uid;
//
//   const ProfilePage2({super.key, required this.uid});
//
//   @override
//   State<ProfilePage2> createState() => _ProfilePage2State();
// }
//
// class _ProfilePage2State extends State<ProfilePage2> {
//   final _nameCtrl = TextEditingController();
//   final _emailCtrl = TextEditingController();
//   final _phoneCtrl = TextEditingController();
//   final _picker = ImagePicker();
//   File? _pickedImage;
//
//   UserEntity? _currentUser; // oxirgi yuklangan userni saqlaymiz
//
//   @override
//   void initState() {
//     super.initState();
//     context.read<ProfileBloc>().add(LoadProfile(widget.uid));
//   }
//
//   @override
//   void dispose() {
//     _nameCtrl.dispose();
//     _emailCtrl.dispose();
//     _phoneCtrl.dispose();
//     super.dispose();
//   }
//
//   Future<void> _pickAndUpload() async {
//     try {
//       final xfile = await _picker.pickImage(
//         source: ImageSource.gallery,
//         imageQuality: 80,
//       );
//       if (xfile == null) return;
//       final file = File(xfile.path);
//       setState(() {
//         _pickedImage = file;
//       });
//       // BLoC ga yuboramiz — upload jarayoni boshlanadi
//       mounted
//           ? context.read<ProfileBloc>().add(
//               UploadProfileImageEvent(widget.uid, file),
//             )
//           : null;
//     } catch (e) {
//       // xatolikni foydalanuvchiga ko'rsatamiz
//       ScaffoldMessenger.of(
//         mounted ? context : context,
//       ).showSnackBar(SnackBar(content: Text('Image pick failed: $e')));
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//
//     return Scaffold(
//       body: BlocConsumer<ProfileBloc, ProfileState>(
//         listener: (context, state) {
//           // ProfileLoaded => kontrollerlarni faqat kerak bo'lsa to'ldiramiz
//           if (state is ProfileLoaded) {
//             final user = state.user;
//             _currentUser = user;
//             if (_nameCtrl.text != user.name) _nameCtrl.text = user.name;
//             if (_emailCtrl.text != user.email) _emailCtrl.text = user.email;
//             if (_phoneCtrl.text != user.phone) _phoneCtrl.text = user.phone;
//             _phoneCtrl.text = user.phone;
//           }
//
//           if (state is ProfileFailure) {
//             ScaffoldMessenger.of(
//               context,
//             ).showSnackBar(SnackBar(content: Text(state.error)));
//           }
//           if (state is ProfileSuccess) {
//             ScaffoldMessenger.of(
//               context,
//             ).showSnackBar(SnackBar(content: Text(state.message)));
//             // agar rasm yangilandi desak, local previewni o'chiramiz, shunda network image ko'rinadi
//             if (state.message.toLowerCase().contains('image')) {
//               setState(() {
//                 _pickedImage = null;
//               });
//             }
//           }
//           if (state is ProfileLoggedOut) {
//             context.go("/sign-in");
//           }
//         },
//         builder: (context, state) {
//           // Agar ilk yuklash bo'lsa loading ko'rsat
//           if (state is ProfileLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           // Hech qachon user yo'q bo'lsa xabar
//           if (_currentUser == null) {
//             return Center(child: Text(LocaleKeys.no_profile_data.tr()));
//           }
//
//           // Har doim oxirgi user UI sini ko'rsatamiz; upload bo'lsa ustiga spinner qo'yamiz
//           return Stack(
//             children: [
//               _buildProfileUI(context, theme, _currentUser!),
//               if (state is ProfileImageUploading)
//                 Positioned.fill(
//                   child: Container(
//                     color: Colors.black45,
//                     child: const Center(child: CircularProgressIndicator()),
//                   ),
//                 ),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildProfileUI(
//     BuildContext context,
//     ThemeData theme,
//     UserEntity user,
//   ) {
//     return SafeArea(
//       child: LayoutBuilder(
//         builder: (context, constraints) {
//           return SingleChildScrollView(
//             child: ConstrainedBox(
//               constraints: BoxConstraints(minHeight: constraints.maxHeight),
//               child: IntrinsicHeight(
//                 child: Column(
//                   children: [
//                     Stack(
//                       clipBehavior: Clip.none,
//                       children: [
//                         Container(
//                           width: double.infinity,
//                           height: 190.h,
//                           color: theme.primaryColor,
//                           child: Column(
//                             children: [
//                               SizedBox(height: 40.h),
//                               Padding(
//                                 padding: EdgeInsets.symmetric(horizontal: 16.w),
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Text(
//                                       LocaleKeys.profile.tr(),
//                                       style: TextStyle(
//                                         fontSize: 25.sp,
//                                         fontWeight: FontWeight.bold,
//                                         color: AppColors.textPrimary,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         Positioned(
//                           top: 110.h,
//                           left: 0,
//                           right: 0,
//                           child: Column(
//                             children: [
//                               Stack(
//                                 alignment: AlignmentGeometry.center,
//                                 children: [
//                                   CircleAvatar(
//                                     radius: 80.r,
//                                     backgroundImage: _pickedImage != null
//                                         ? FileImage(_pickedImage!)
//                                         : (user.photoUrl != null
//                                         ? NetworkImage(user.photoUrl)
//                                         : NetworkImage(
//                                       'https://www.phonemart.ng/wp-content/uploads/2024/06/ck4.jpeg',
//                                     ))
//                                     as ImageProvider,
//                                   ),
//                                   SizedBox(height: 55.h),
//                                   Align(
//                                     alignment: Alignment.bottomRight,
//                                     child: GestureDetector(
//                                       onTap: _pickAndUpload,
//                                       child: Padding(
//                                         padding: EdgeInsets.only(
//                                           right: 100.w,
//                                           bottom: 0.h,
//                                         ),
//                                         // Positioned(right:6, bottom:0) ni o‘rnida
//                                         child: CircleAvatar(
//                                           radius: 20.r,
//                                           backgroundColor: theme.primaryColor,
//                                           child: Icon(
//                                             Icons.camera_alt,
//                                             size: 20.sp,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               SizedBox(height: 22.h),
//                               Text(
//                                 user.name,
//                                 style: theme.textTheme.titleLarge?.copyWith(
//                                   fontSize: 22.sp,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               SizedBox(height: 22.h),
//                               Container(
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: 16.w,
//                                   vertical: 6.h,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: theme.primaryColor,
//                                   borderRadius: BorderRadius.circular(7.r),
//                                 ),
//                                 child: Text(
//                                   user.email,
//                                   style: TextStyle(
//                                     fontSize: 20.sp,
//                                     color: AppColors.textPrimary,
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(height: 22.h),
//                               Text(
//                                 user.phone,
//                                 style: theme.textTheme.titleLarge?.copyWith(
//                                   fontSize: 22.sp,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               SizedBox(height: 22.h),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 255.h),
//                     Expanded(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Container(
//                             margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
//                             width: double.infinity,
//                             decoration: BoxDecoration(
//                               color: theme.cardColor,
//                               border: Border.all(
//                                 color: AppColors.border,
//                                 width: 1,
//                               ),
//                               borderRadius: BorderRadius.circular(22.r),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: AppColors.border,
//                                   blurRadius: 6,
//                                   offset: const Offset(0, 2),
//                                 ),
//                               ],
//                             ),
//                             child: Column(
//                               children: [
//                                 _buildMenuItem(
//                                   context,
//                                   LocaleKeys.edit_profile.tr(),
//                                   Icons.edit,
//                                   onTap: () =>
//                                       _showEditProfileDialog(context, user.uid),
//                                   lanWidget: Icon(
//                                     Icons.arrow_forward_ios,
//                                     size: 18.sp,
//                                     color: theme.iconTheme.color,
//                                   ),
//                                 ),
//                                 _buildMenuItem(
//                                   context,
//                                   LocaleKeys.apply_voucher.tr(),
//                                   Icons.card_giftcard,
//                                   lanWidget: Icon(
//                                     Icons.arrow_forward_ios,
//                                     size: 18.sp,
//                                     color: theme.iconTheme.color,
//                                   ),
//                                 ),
//                                 _buildMenuItem(
//                                   context,
//                                   LocaleKeys.support.tr(),
//                                   Icons.headset_mic,
//                                   lanWidget: Icon(
//                                     Icons.arrow_forward_ios,
//                                     size: 18.sp,
//                                     color: theme.iconTheme.color,
//                                   ),
//                                 ),
//                                 _buildMenuItem(
//                                   context,
//                                   LocaleKeys.profile_settings.tr(),
//                                   Icons.settings,
//                                   lanWidget: Icon(
//                                     Icons.arrow_forward_ios,
//                                     size: 18.sp,
//                                     color: theme.iconTheme.color,
//                                   ),
//                                 ),
//                                 _buildMenuItem(
//                                   context,
//                                   LocaleKeys.notifications.tr(),
//                                   Icons.notifications_none,
//                                   lanWidget: Icon(
//                                     Icons.arrow_forward_ios,
//                                     size: 18.sp,
//                                     color: theme.iconTheme.color,
//                                   ),
//                                 ),
//                                 _buildMenuItem(
//                                   context,
//                                   LocaleKeys.language.tr(),
//                                   Icons.language,
//                                   lanWidget: DropdownButton<String>(
//                                     value: context.locale.languageCode,
//                                     items: const [
//                                       DropdownMenuItem(
//                                         value: "uz",
//                                         child: Row(
//                                           children: [
//                                             Text("🇺🇿 "),
//                                             SizedBox(width: 8),
//                                             Text("Uzbek"),
//                                           ],
//                                         ),
//                                       ),
//                                       DropdownMenuItem(
//                                         value: "en",
//                                         child: Row(
//                                           children: [
//                                             Text("🇬🇧 "),
//                                             SizedBox(width: 8),
//                                             Text("English"),
//                                           ],
//                                         ),
//                                       ),
//                                       DropdownMenuItem(
//                                         value: "ru",
//                                         child: Row(
//                                           children: [
//                                             Text("🇷🇺 "),
//                                             SizedBox(width: 8),
//                                             Text("Русский"),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                     onChanged: (value) {
//                                       if (value == "uz") {
//                                         context.setLocale(
//                                           SupportedLocales.uzLocal,
//                                         );
//                                       } else if (value == "en") {
//                                         context.setLocale(
//                                           SupportedLocales.engLocal,
//                                         );
//                                       } else if (value == "ru") {
//                                         context.setLocale(
//                                           SupportedLocales.ruLocal,
//                                         );
//                                       }
//                                     },
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: EdgeInsets.symmetric(
//                                     horizontal: 16.w,
//                                     vertical: 14.h,
//                                   ),
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Row(
//                                         children: [
//                                           Icon(
//                                             Icons.brightness_6,
//                                             color: theme.iconTheme.color,
//                                             size: 22.sp,
//                                           ),
//                                           SizedBox(width: 12.w),
//                                           Text(
//                                             LocaleKeys.theme_mode.tr(),
//                                             style: TextStyle(
//                                               fontSize: 16.sp,
//                                               fontWeight: FontWeight.w500,
//                                               color: theme
//                                                   .textTheme
//                                                   .bodyLarge
//                                                   ?.color,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       Row(
//                                         children: [
//                                           Icon(
//                                             Icons.wb_sunny,
//                                             color: Colors.yellow,
//                                             size: 22.sp,
//                                           ),
//                                           SizedBox(width: 7.w),
//                                           BlocBuilder<ThemeCubit, ThemeState>(
//                                             builder: (context, state) {
//                                               return Switch(
//                                                 value:
//                                                     state.themeMode ==
//                                                     ThemeMode.dark,
//                                                 onChanged: (_) => context
//                                                     .read<ThemeCubit>()
//                                                     .toggleTheme(),
//                                               );
//                                             },
//                                           ),
//                                           SizedBox(width: 7.w),
//                                           Icon(
//                                             Icons.nights_stay,
//                                             color: Colors.blueGrey,
//                                             size: 22.sp,
//                                           ),
//                                         ],
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(height: 20.h),
//                           Spacer(),
//                           Container(
//                             margin: EdgeInsets.symmetric(horizontal: 16.w),
//                             decoration: BoxDecoration(
//                               border: Border.all(
//                                 color: AppColors.border,
//                                 width: 1,
//                               ),
//                               borderRadius: BorderRadius.circular(12.r),
//                               color: AppColors.primary,
//                             ),
//                             child: Material(
//                               color: Colors.transparent,
//                               child: InkWell(
//                                 borderRadius: BorderRadius.circular(12.r),
//                                 onTap: () => _showLogoutDialog(context),
//                                 child: Padding(
//                                   padding: EdgeInsets.symmetric(
//                                     vertical: 11.h,
//                                     horizontal: 11.w,
//                                   ),
//                                   child: Center(
//                                     child: Text(
//                                       LocaleKeys.log_out.tr(),
//                                       style: TextStyle(
//                                         fontSize: 18.sp,
//                                         fontWeight: FontWeight.w600,
//                                         color: AppColors.error,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: 33.h),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildMenuItem(
//     BuildContext context,
//     String title,
//     IconData iconData, {
//     VoidCallback? onTap,
//     Widget? lanWidget,
//   }) {
//     final theme = Theme.of(context);
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap ?? () {},
//         borderRadius: BorderRadius.circular(6.r),
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//           child: Row(
//             children: [
//               Icon(iconData, size: 22.sp, color: theme.iconTheme.color),
//               SizedBox(width: 15.w),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w500,
//                     color: theme.textTheme.bodyLarge?.color,
//                   ),
//                 ),
//               ),
//               if (lanWidget != null) lanWidget,
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _showEditProfileDialog(BuildContext context, String uid) {
//     showDialog(
//       context: context,
//       builder: (ctx) {
//         return Dialog(
//           insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 80.h),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16.r),
//           ),
//           child: Padding(
//             padding: EdgeInsets.all(16.w),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   LocaleKeys.edit_profile.tr(),
//                   style: TextStyle(
//                     fontSize: 18.sp,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(height: 12.h),
//                 TextField(
//                   controller: _nameCtrl,
//                   decoration: InputDecoration(
//                     labelText: LocaleKeys.name.tr(),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(6.r),
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: 12.h),
//                 TextField(
//                   controller: _emailCtrl,
//                   decoration: InputDecoration(
//                     labelText: LocaleKeys.email.tr(),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(6.r),
//                     ),
//                   ),
//                 ),
//
//                 SizedBox(height: 12.h),
//                 TextField(
//                   controller: _phoneCtrl,
//                   decoration: InputDecoration(
//                     labelText: "+998 99 888 77 66",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(6.r),
//                     ),
//                   ),
//                 ),
//
//                 SizedBox(height: 16.h),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     SizedBox(
//                       width: 70.w,
//                       height: 36.h,
//                       child: ElevatedButton(
//                         onPressed: () => Navigator.of(ctx).pop(),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.textLight,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6.r),
//                           ),
//                           padding: EdgeInsets.zero,
//                         ),
//                         child: Text(
//                           LocaleKeys.cancel.tr(),
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 12.w),
//                     SizedBox(
//                       width: 70.w,
//                       height: 36.h,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           context.read<ProfileBloc>().add(
//                             UpdateProfileFields(uid, {
//                               'name': _nameCtrl.text,
//                               'email': _emailCtrl.text,
//                               'phone': _phoneCtrl.text,
//                             }),
//                           );
//                           Navigator.of(ctx).pop();
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Theme.of(context).primaryColor,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6.r),
//                           ),
//                           padding: EdgeInsets.zero,
//                         ),
//                         child: Text(
//                           LocaleKeys.save.tr(),
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   void _showLogoutDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (ctx) {
//         return Dialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16.r),
//           ),
//           child: Padding(
//             padding: EdgeInsets.all(26.w),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   LocaleKeys.are_you_sure_logout.tr(),
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w500,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 SizedBox(height: 17.h),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     SizedBox(
//                       width: 70.w,
//                       height: 36.h,
//                       child: ElevatedButton(
//                         onPressed: () => Navigator.of(ctx).pop(),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.textLight,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6.r),
//                           ),
//                           padding: EdgeInsets.zero,
//                         ),
//                         child: Text(
//                           LocaleKeys.no.tr(),
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 12.w),
//                     SizedBox(
//                       width: 70.w,
//                       height: 36.h,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           context.read<ProfileBloc>().add(LogoutEvent());
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Theme.of(context).primaryColor,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6.r),
//                           ),
//                           padding: EdgeInsets.zero,
//                         ),
//                         child: Text(
//                           LocaleKeys.yes.tr(),
//                           style: TextStyle(
//                             fontSize: 14.sp,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

import 'dart:io';

import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
import 'package:e_commerce/core/locale/supported_locales.dart';
import 'package:e_commerce/core/style/app_color.dart';
import 'package:e_commerce/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/bloc/theme_bloc/app_theme_state.dart';
import '../../../profile/domain/entities/user_entity.dart';
import '../../../profile/presentation/blocs/profile_bloc.dart';
import '../../../profile/presentation/blocs/profile_event.dart';
import '../../../profile/presentation/blocs/profile_state.dart';

class ProfilePage2 extends StatefulWidget {
  final String uid;

  const ProfilePage2({super.key, required this.uid});

  @override
  State<ProfilePage2> createState() => _ProfilePage2State();
}

class _ProfilePage2State extends State<ProfilePage2> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _picker = ImagePicker();
  File? _pickedImage;

  UserEntity? _currentUser;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(LoadProfile(widget.uid));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickAndUpload() async {
    try {
      final xfile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (xfile == null) return;
      final file = File(xfile.path);
      if (!mounted) return;
      setState(() {
        _pickedImage = file;
      });
      context.read<ProfileBloc>().add(
        UploadProfileImageEvent(widget.uid, file),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Image pick failed: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileLoaded) {
            final user = state.user;
            _currentUser = user;
            if (_nameCtrl.text != (user.name ?? ''))
              _nameCtrl.text = user.name ?? '';
            if (_emailCtrl.text != (user.email ?? ''))
              _emailCtrl.text = user.email ?? '';
            final phoneVal = user.phone ?? '';
            if (_phoneCtrl.text != phoneVal) _phoneCtrl.text = phoneVal;
          }
          if (state is ProfileFailure) {
            if (mounted) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.error)));
            }
          }
          if (state is ProfileSuccess) {
            if (mounted) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
            if (state.message.toLowerCase().contains('image')) {
              setState(() {
                _pickedImage = null;
              });
            }
          }
          if (state is ProfileLoggedOut) {
            context.go("/sign-in");
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (_currentUser == null) {
            return Center(child: Text(LocaleKeys.no_profile_data.tr()));
          }
          return Stack(
            children: [
              _buildProfileUI(context, theme, _currentUser!),
              if (state is ProfileImageUploading)
                Positioned.fill(
                  child: Container(
                    color: Colors.black45,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProfileUI(
    BuildContext context,
    ThemeData theme,
    UserEntity user,
  ) {
    final avatarImage = _pickedImage != null
        ? FileImage(_pickedImage!)
        : (user.photoUrl != null && (user.photoUrl ?? '').isNotEmpty
              ? NetworkImage(user.photoUrl!)
              : const NetworkImage(
                  'https://www.phonemart.ng/wp-content/uploads/2024/06/ck4.jpeg',
                ));
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 190.h,
                          color: theme.primaryColor,
                          child: Column(
                            children: [
                              SizedBox(height: 40.h),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      LocaleKeys.profile.tr(),
                                      style: TextStyle(
                                        fontSize: 25.sp,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 110.h,
                          left: 0,
                          right: 0,
                          child: Column(
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 80.r,
                                    backgroundImage: _pickedImage != null
                                        ? FileImage(_pickedImage!)
                                        : (user.photoUrl != null &&
                                                      user.photoUrl!.isNotEmpty
                                                  ? NetworkImage(user.photoUrl!)
                                                  : const NetworkImage(
                                                      'https://www.phonemart.ng/wp-content/uploads/2024/06/ck4.jpeg',
                                                    ))
                                              as ImageProvider,
                                  ),
                                  SizedBox(height: 55.h),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: GestureDetector(
                                      onTap: _pickAndUpload,
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          right: 100.w,
                                          bottom: 0.h,
                                        ),
                                        child: CircleAvatar(
                                          radius: 20.r,
                                          backgroundColor: theme.primaryColor,
                                          child: Icon(
                                            Icons.camera_alt,
                                            size: 20.sp,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 22.h),
                              Text(
                                user.name ?? '',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 22.h),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 6.h,
                                ),
                                decoration: BoxDecoration(
                                  color: theme.primaryColor,
                                  borderRadius: BorderRadius.circular(7.r),
                                ),
                                child: Text(
                                  user.email ?? '',
                                  style: TextStyle(
                                    fontSize: 20.sp,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              SizedBox(height: 22.h),
                              Text(
                                user.phone ?? '',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 22.h),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 255.h),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: theme.cardColor,
                              border: Border.all(
                                color: AppColors.border,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(22.r),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.border,
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                _buildMenuItem(
                                  context,
                                  LocaleKeys.edit_profile.tr(),
                                  Icons.edit,
                                  onTap: () =>
                                      _showEditProfileDialog(context, user.uid),
                                  lanWidget: Icon(
                                    Icons.arrow_forward_ios,
                                    size: 18.sp,
                                    color: theme.iconTheme.color,
                                  ),
                                ),
                                _buildMenuItem(
                                  context,
                                  LocaleKeys.apply_voucher.tr(),
                                  Icons.card_giftcard,
                                  lanWidget: Icon(
                                    Icons.arrow_forward_ios,
                                    size: 18.sp,
                                    color: theme.iconTheme.color,
                                  ),
                                ),
                                _buildMenuItem(
                                  context,
                                  LocaleKeys.support.tr(),
                                  Icons.headset_mic,
                                  lanWidget: Icon(
                                    Icons.arrow_forward_ios,
                                    size: 18.sp,
                                    color: theme.iconTheme.color,
                                  ),
                                ),
                                _buildMenuItem(
                                  context,
                                  LocaleKeys.profile_settings.tr(),
                                  Icons.settings,
                                  lanWidget: Icon(
                                    Icons.arrow_forward_ios,
                                    size: 18.sp,
                                    color: theme.iconTheme.color,
                                  ),
                                ),
                                _buildMenuItem(
                                  context,
                                  LocaleKeys.notifications.tr(),
                                  Icons.notifications_none,
                                  lanWidget: Icon(
                                    Icons.arrow_forward_ios,
                                    size: 18.sp,
                                    color: theme.iconTheme.color,
                                  ),
                                ),
                                _buildMenuItem(
                                  context,
                                  LocaleKeys.language.tr(),
                                  Icons.language,
                                  lanWidget: DropdownButton<String>(
                                    value: context.locale.languageCode,
                                    items: const [
                                      DropdownMenuItem(
                                        value: "uz",
                                        child: Row(
                                          children: [
                                            Text("🇺🇿 "),
                                            SizedBox(width: 8),
                                            Text("Uzbek"),
                                          ],
                                        ),
                                      ),
                                      DropdownMenuItem(
                                        value: "en",
                                        child: Row(
                                          children: [
                                            Text("🇬🇧 "),
                                            SizedBox(width: 8),
                                            Text("English"),
                                          ],
                                        ),
                                      ),
                                      DropdownMenuItem(
                                        value: "ru",
                                        child: Row(
                                          children: [
                                            Text("🇷🇺 "),
                                            SizedBox(width: 8),
                                            Text("Русский"),
                                          ],
                                        ),
                                      ),
                                    ],
                                    onChanged: (value) {
                                      if (value == "uz") {
                                        context.setLocale(
                                          SupportedLocales.uzLocal,
                                        );
                                      } else if (value == "en") {
                                        context.setLocale(
                                          SupportedLocales.engLocal,
                                        );
                                      } else if (value == "ru") {
                                        context.setLocale(
                                          SupportedLocales.ruLocal,
                                        );
                                      }
                                    },
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 14.h,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.brightness_6,
                                            color: theme.iconTheme.color,
                                            size: 22.sp,
                                          ),
                                          SizedBox(width: 12.w),
                                          Text(
                                            LocaleKeys.theme_mode.tr(),
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w500,
                                              color: theme
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.color,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.wb_sunny,
                                            color: Colors.yellow,
                                            size: 22.sp,
                                          ),
                                          SizedBox(width: 7.w),
                                          BlocBuilder<ThemeCubit, ThemeState>(
                                            builder: (context, state) {
                                              return Switch(
                                                value:
                                                    state.themeMode ==
                                                    ThemeMode.dark,
                                                onChanged: (_) => context
                                                    .read<ThemeCubit>()
                                                    .toggleTheme(),
                                              );
                                            },
                                          ),
                                          SizedBox(width: 7.w),
                                          Icon(
                                            Icons.nights_stay,
                                            color: Colors.blueGrey,
                                            size: 22.sp,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20.h),
                          const Spacer(),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 16.w),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.border,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(12.r),
                              color: AppColors.primary,
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12.r),
                                onTap: () => _showLogoutDialog(context),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 11.h,
                                    horizontal: 11.w,
                                  ),
                                  child: Center(
                                    child: Text(
                                      LocaleKeys.log_out.tr(),
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.error,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 33.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData iconData, {
    VoidCallback? onTap,
    Widget? lanWidget,
  }) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: BorderRadius.circular(6.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          child: Row(
            children: [
              Icon(iconData, size: 22.sp, color: theme.iconTheme.color),
              SizedBox(width: 15.w),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: theme.textTheme.bodyLarge?.color,
                  ),
                ),
              ),
              if (lanWidget != null) lanWidget,
            ],
          ),
        ),
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, String uid) {
    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 80.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  LocaleKeys.edit_profile.tr(),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: _nameCtrl,
                  decoration: InputDecoration(
                    labelText: LocaleKeys.name.tr(),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: _emailCtrl,
                  decoration: InputDecoration(
                    labelText: LocaleKeys.email.tr(),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: _phoneCtrl,
                  decoration: InputDecoration(
                    labelText: "+998 99 888 77 66",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
                SizedBox(height: 16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 70.w,
                      height: 36.h,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.textLight,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          LocaleKeys.cancel.tr(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    SizedBox(
                      width: 70.w,
                      height: 36.h,
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<ProfileBloc>().add(
                            UpdateProfileFields(uid, {
                              'name': _nameCtrl.text,
                              'email': _emailCtrl.text,
                              'phone': _phoneCtrl.text,
                            }),
                          );
                          Navigator.of(ctx).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          LocaleKeys.save.tr(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(26.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  LocaleKeys.are_you_sure_logout.tr(),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 17.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 70.w,
                      height: 36.h,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.textLight,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          LocaleKeys.no.tr(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    SizedBox(
                      width: 70.w,
                      height: 36.h,
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<ProfileBloc>().add(LogoutEvent());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          LocaleKeys.yes.tr(),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
