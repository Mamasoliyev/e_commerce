// import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
// import 'package:e_commerce/core/style/app_color.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../core/bloc/theme_bloc/app_theme_state.dart';
//
// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});
//
//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }
//
// class _ProfilePageState extends State<ProfilePage> {
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//
//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,
//       body: Column(
//         children: [
//           // HEADER
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               Container(
//                 width: double.infinity,
//                 height: 190.h,
//                 color: theme.primaryColor,
//                 child: Column(
//                   children: [
//                     SizedBox(height: 50.h),
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 16.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           IconButton(
//                             onPressed: () {},
//                             icon: Icon(
//                               Icons.arrow_back_ios,
//                               size: 20.sp,
//                               color: AppColors.textPrimary,
//                             ),
//                           ),
//                           Text(
//                             "Profile",
//                             style: TextStyle(
//                               fontSize: 20.sp,
//                               fontWeight: FontWeight.bold,
//                               color: AppColors.textPrimary,
//                             ),
//                           ),
//                           SizedBox(width: 40.w),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // AVATAR & NAME & EMAIL
//               Positioned(
//                 top: 110.h,
//                 left: 0,
//                 right: 0,
//                 child: Column(
//                   children: [
//                     CircleAvatar(
//                       radius: 75.r,
//                       backgroundImage: const AssetImage(
//                         "assets/images/earbuds.png",
//                       ),
//                     ),
//                     SizedBox(height: 22.h),
//                     Text(
//                       "Noah Flynn",
//                       style: theme.textTheme.titleLarge?.copyWith(
//                         fontSize: 22.sp,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: 22.h),
//                     Container(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 16.w,
//                         vertical: 6.h,
//                       ),
//                       decoration: BoxDecoration(
//                         color: theme.primaryColor,
//                         borderRadius: BorderRadius.circular(6.r),
//                       ),
//                       child: Text(
//                         "noahflynnn@gmail.com",
//                         style: TextStyle(
//                           fontSize: 20.sp,
//                           color: AppColors.textPrimary,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 220.h),
//           // MENU LIST
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.zero,
//               children: [
//                 Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: theme.cardColor,
//                     border: Border.all(
//                       color: AppColors.border,
//                       width: 1,
//                     ),
//                     borderRadius: BorderRadius.circular(22.r),
//                     boxShadow: [
//                       BoxShadow(
//                         color: AppColors.border,
//                         blurRadius: 6,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       _buildMenuItem(
//                           context, "Edit Profile", "assets/icons/promo.svg"),
//                       _buildMenuItem(
//                           context, "Apply Voucher", "assets/icons/promo.svg"),
//                       _buildMenuItem(
//                           context, "Support", "assets/icons/promo.svg"),
//                       _buildMenuItem(context, "Profile Settings", "assets/icons/promo.svg"),
//                       _buildMenuItem(context, "Notifications",
//                           "assets/icons/no_notification.svg"),
//                       _buildMenuItem(
//                           context, "Language", "assets/icons/no_notification.svg"),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 16.w),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               "Theme mode",
//                               style: TextStyle(
//                                 fontSize: 17.sp,
//                                 fontWeight: FontWeight.w500,
//                                 color: theme.textTheme.bodyLarge?.color,
//                               ),
//                             ),
//                             Row(
//                               children: [
//                                 Icon(Icons.wb_sunny, color: Colors.yellow,
//                                     size: 22.sp),
//                                 SizedBox(width: 4.w),
//                                 BlocBuilder<ThemeCubit, ThemeState>(
//                                   builder: (context, state) {
//                                     return Switch(
//                                       value: state.themeMode == ThemeMode.dark,
//                                       onChanged: (value) {
//                                         context
//                                             .read<ThemeCubit>()
//                                             .toggleTheme();
//                                       },
//                                     );
//                                   },
//                                 ),
//                                 SizedBox(width: 4.w),
//                                 Icon(Icons.nights_stay, color: Colors.blueGrey,
//                                     size: 22.sp),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       _buildMenuItem(
//                         context,
//                         "Log Out",
//                         "assets/icons/logout.svg",
//                         isLogout: true,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // MENU ITEM BUILDER
//   Widget _buildMenuItem(
//       BuildContext context,
//       String title,
//       String assetPath, {
//         bool isLogout = false,
//       }) {
//     final theme = Theme.of(context);
//
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: () {},
//         borderRadius: BorderRadius.circular(6.r),
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//           child: Row(
//             children: [
//               // Chap taraf icon faqat oddiy itemlar uchun
//               if (!isLogout) ...[
//                 SvgPicture.asset(
//                   assetPath,
//                   width: 22.w,
//                   height: 22.w,
//                   fit: BoxFit.contain,
//                 ),
//                 SizedBox(width: 15.w),
//               ],
//               Expanded(
//                 child: Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w500,
//                     color: isLogout
//                         ? theme.colorScheme.error
//                         : theme.textTheme.bodyLarge?.color,
//                   ),
//                 ),
//               ),
//
//               // O‘ng tarafdagi strelka
//               SvgPicture.asset(
//                 isLogout
//                     ? "assets/icons/logout.svg"
//                     : "assets/icons/arrow.svg",
//                 width: 18.w,
//                 height: 18.w,
//                 color: isLogout
//                     ? theme.colorScheme.error
//                     : theme.iconTheme.color,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }






//
// import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
// import 'package:e_commerce/core/style/app_color.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../core/bloc/theme_bloc/app_theme_state.dart';
//
// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});
//
//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }
//
// class _ProfilePageState extends State<ProfilePage> {
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//
//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,
//       body: Column(
//         children: [
//           // HEADER
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               Container(
//                 width: double.infinity,
//                 height: 190.h,
//                 color: theme.primaryColor,
//                 child: Column(
//                   children: [
//                     SizedBox(height: 50.h),
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 16.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           IconButton(
//                             onPressed: () {},
//                             icon: Icon(
//                               Icons.arrow_back_ios,
//                               size: 20.sp,
//                               color: AppColors.textPrimary,
//                             ),
//                           ),
//                           Text(
//                             "Profile",
//                             style: TextStyle(
//                               fontSize: 20.sp,
//                               fontWeight: FontWeight.bold,
//                               color: AppColors.textPrimary,
//                             ),
//                           ),
//                           SizedBox(width: 40.w),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // AVATAR & NAME & EMAIL
//               Positioned(
//                 top: 110.h,
//                 left: 0,
//                 right: 0,
//                 child: Column(
//                   children: [
//                     CircleAvatar(
//                       radius: 75.r,
//                       backgroundImage: const AssetImage(
//                         "assets/images/earbuds.png",
//                       ),
//                     ),
//                     SizedBox(height: 22.h),
//                     Text(
//                       "Noah Flynn",
//                       style: theme.textTheme.titleLarge?.copyWith(
//                         fontSize: 22.sp,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: 22.h),
//                     Container(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 16.w,
//                         vertical: 6.h,
//                       ),
//                       decoration: BoxDecoration(
//                         color: theme.primaryColor,
//                         borderRadius: BorderRadius.circular(6.r),
//                       ),
//                       child: Text(
//                         "noahflynnn@gmail.com",
//                         style: TextStyle(
//                           fontSize: 20.sp,
//                           color: AppColors.textPrimary,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 220.h),
//           // MENU LIST
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.zero,
//               children: [
//                 Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: theme.cardColor,
//                     border: Border.all(
//                       color: AppColors.border,
//                       width: 1,
//                     ),
//                     borderRadius: BorderRadius.circular(22.r),
//                     boxShadow: [
//                       BoxShadow(
//                         color: AppColors.border,
//                         blurRadius: 6,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       _buildMenuItem(
//                         context,
//                         "Edit Profile",
//                         "assets/icons/promo.svg",
//                         onTap: () {},
//                       ),
//                       _buildMenuItem(
//                         context,
//                         "Apply Voucher",
//                         "assets/icons/promo.svg",
//                         onTap: () {},
//                       ),
//                       _buildMenuItem(
//                         context,
//                         "Support",
//                         "assets/icons/promo.svg",
//                         onTap: () {},
//                       ),
//                       _buildMenuItem(
//                         context,
//                         "Profile Settings",
//                         "assets/icons/promo.svg",
//                         onTap: () {},
//                       ),
//                       _buildMenuItem(
//                         context,
//                         "Notifications",
//                         "assets/icons/no_notification.svg",
//                         onTap: () {},
//                       ),
//                       _buildMenuItem(
//                         context,
//                         "Language",
//                         "assets/icons/no_notification.svg",
//                         onTap: () {},
//                       ),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 16.w),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               "Theme mode",
//                               style: TextStyle(
//                                 fontSize: 17.sp,
//                                 fontWeight: FontWeight.w500,
//                                 color: theme.textTheme.bodyLarge?.color,
//                               ),
//                             ),
//                             Row(
//                               children: [
//                                 Icon(Icons.wb_sunny,
//                                     color: Colors.yellow, size: 22.sp),
//                                 SizedBox(width: 4.w),
//                                 BlocBuilder<ThemeCubit, ThemeState>(
//                                   builder: (context, state) {
//                                     return Switch(
//                                       value: state.themeMode == ThemeMode.dark,
//                                       onChanged: (value) {
//                                         context
//                                             .read<ThemeCubit>()
//                                             .toggleTheme();
//                                       },
//                                     );
//                                   },
//                                 ),
//                                 SizedBox(width: 4.w),
//                                 Icon(Icons.nights_stay,
//                                     color: Colors.blueGrey, size: 22.sp),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       _buildMenuItem(
//                         context,
//                         "Log Out",
//                         "assets/icons/logout.svg",
//                         isLogout: true,
//                         onTap: () {
//                           _showLogoutDialog(context, theme);
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget _buildMenuItem(
//       BuildContext context,
//       String title,
//       String assetPath, {
//         bool isLogout = false,
//         VoidCallback? onTap,
//       }) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap ?? () {},
//         borderRadius: BorderRadius.circular(6.r),
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//           child: Row(
//             children: [
//               if (!isLogout) ...[
//                 assetPath.endsWith(".svg")
//                     ? SvgPicture.asset(
//                   assetPath,
//                   width: 22.w,
//                   height: 22.w,
//                   fit: BoxFit.contain,
//                 )
//                     : Image.asset(
//                   assetPath,
//                   width: 22.w,
//                   height: 22.w,
//                   fit: BoxFit.contain,
//                 ),
//                 SizedBox(width: 15.w),
//               ],
//               Expanded(
//                 child: Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w500,
//                     color: isLogout
//                         ? Theme.of(context).colorScheme.error
//                         : Theme.of(context).textTheme.bodyLarge?.color,
//                   ),
//                 ),
//               ),
//               SvgPicture.asset(
//                 isLogout
//                     ? "assets/icons/logout.svg"
//                     : "assets/icons/arrow.svg",
//                 width: 18.w,
//                 height: 18.w,
//                 color: isLogout
//                     ? Theme.of(context).colorScheme.error
//                     : Theme.of(context).iconTheme.color,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _showLogoutDialog(BuildContext context, ThemeData theme) {
//     showDialog(
//       context: context,
//       builder: (ctx) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16.r),
//           ),
//           title: Text(
//             "Rostan ham chiqib ketmoqchimisiz?",
//             style: TextStyle(fontSize: 16.sp),
//           ),
//           actionsPadding:
//           EdgeInsets.symmetric(horizontal: 12.w, vertical: 22.h),
//           actions: [
//             SizedBox(
//               width: 70.w,
//               height: 36.h,
//               child: ElevatedButton(
//                 onPressed: () => Navigator.of(ctx).pop(),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.grey.shade300,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(6.r),
//                   ),
//                   padding: EdgeInsets.zero,
//                 ),
//                 child: Text(
//                   "No",
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(width: 80.w),
//             SizedBox(
//               width: 70.w,
//               height: 36.h,
//               child: ElevatedButton(
//                 onPressed: () {
//                   Navigator.of(ctx).pop();
//                   // Shu yerga logout funksiyasini qo‘shing
//                   // example: context.read<AuthCubit>().logout();
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: theme.colorScheme.error,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(6.r),
//                   ),
//                   padding: EdgeInsets.zero,
//                 ),
//                 child: Text(
//                   "Yes",
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(width: 12.w,)
//           ],
//         );
//       },
//     );
//   }
// }



//
//
// import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
// import 'package:e_commerce/core/style/app_color.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
//
// import '../../../../core/bloc/theme_bloc/app_theme_state.dart';
//
// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});
//
//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }
//
// class _ProfilePageState extends State<ProfilePage> {
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//
//     return Scaffold(
//       backgroundColor: theme.scaffoldBackgroundColor,
//       body: Column(
//         children: [
//           // HEADER
//           Stack(
//             clipBehavior: Clip.none,
//             children: [
//               Container(
//                 width: double.infinity,
//                 height: 190.h,
//                 color: theme.primaryColor,
//                 child: Column(
//                   children: [
//                     SizedBox(height: 50.h),
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 16.w),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           IconButton(
//                             onPressed: () {},
//                             icon: Icon(
//                               Icons.arrow_back_ios,
//                               size: 20.sp,
//                               color: AppColors.textPrimary,
//                             ),
//                           ),
//                           Text(
//                             "Profile",
//                             style: TextStyle(
//                               fontSize: 20.sp,
//                               fontWeight: FontWeight.bold,
//                               color: AppColors.textPrimary,
//                             ),
//                           ),
//                           SizedBox(width: 40.w),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // AVATAR & NAME & EMAIL
//               Positioned(
//                 top: 110.h,
//                 left: 0,
//                 right: 0,
//                 child: Column(
//                   children: [
//                     CircleAvatar(
//                       radius: 75.r,
//                       backgroundImage: const AssetImage(
//                         "assets/images/earbuds.png",
//                       ),
//                     ),
//                     SizedBox(height: 22.h),
//                     Text(
//                       "Noah Flynn",
//                       style: theme.textTheme.titleLarge?.copyWith(
//                         fontSize: 22.sp,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: 22.h),
//                     Container(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 16.w,
//                         vertical: 6.h,
//                       ),
//                       decoration: BoxDecoration(
//                         color: theme.primaryColor,
//                         borderRadius: BorderRadius.circular(6.r),
//                       ),
//                       child: Text(
//                         "noahflynnn@gmail.com",
//                         style: TextStyle(
//                           fontSize: 20.sp,
//                           color: AppColors.textPrimary,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 220.h),
//           // MENU LIST
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.zero,
//               children: [
//                 Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: theme.cardColor,
//                     border: Border.all(
//                       color: AppColors.border,
//                       width: 1,
//                     ),
//                     borderRadius: BorderRadius.circular(22.r),
//                     boxShadow: [
//                       BoxShadow(
//                         color: AppColors.border,
//                         blurRadius: 6,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       // EDIT PROFILE
//                       _buildMenuItem(
//                         context,
//                         "Edit Profile",
//                         "assets/icons/promo.svg",
//                         onTap: () {
//                           _showEditProfileDialog(context);
//                         },
//                       ),
//                       _buildMenuItem(
//                           context, "Apply Voucher", "assets/icons/promo.svg"),
//                       _buildMenuItem(
//                           context, "Support", "assets/icons/promo.svg"),
//                       _buildMenuItem(
//                           context, "Profile Settings", "assets/icons/setting.svg"),
//                       _buildMenuItem(
//                           context, "Notifications", "assets/icons/no_notification.svg"),
//                       _buildMenuItem(
//                           context, "Language", "assets/icons/no_notification.svg"),
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 16.w),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               "Theme mode",
//                               style: TextStyle(
//                                 fontSize: 17.sp,
//                                 fontWeight: FontWeight.w500,
//                                 color: theme.textTheme.bodyLarge?.color,
//                               ),
//                             ),
//                             Row(
//                               children: [
//                                 Icon(Icons.wb_sunny, color: Colors.yellow,
//                                     size: 22.sp),
//                                 SizedBox(width: 4.w),
//                                 BlocBuilder<ThemeCubit, ThemeState>(
//                                   builder: (context, state) {
//                                     return Switch(
//                                       value: state.themeMode == ThemeMode.dark,
//                                       onChanged: (value) {
//                                         context
//                                             .read<ThemeCubit>()
//                                             .toggleTheme();
//                                       },
//                                     );
//                                   },
//                                 ),
//                                 SizedBox(width: 4.w),
//                                 Icon(Icons.nights_stay, color: Colors.blueGrey,
//                                     size: 22.sp),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       _buildMenuItem(
//                         context,
//                         "Log Out",
//                         "assets/icons/logout.svg",
//                         isLogout: true,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // MENU ITEM BUILDER
//   Widget _buildMenuItem(
//       BuildContext context,
//       String title,
//       String assetPath, {
//         bool isLogout = false,
//         VoidCallback? onTap,
//       }) {
//     final theme = Theme.of(context);
//
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap ?? () {},
//         borderRadius: BorderRadius.circular(6.r),
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//           child: Row(
//             children: [
//               if (!isLogout) ...[
//                 SvgPicture.asset(
//                   assetPath,
//                   width: 22.w,
//                   height: 22.w,
//                   fit: BoxFit.contain,
//                 ),
//                 SizedBox(width: 15.w),
//               ],
//               Expanded(
//                 child: Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w500,
//                     color: isLogout
//                         ? theme.colorScheme.error
//                         : theme.textTheme.bodyLarge?.color,
//                   ),
//                 ),
//               ),
//               SvgPicture.asset(
//                 isLogout
//                     ? "assets/icons/logout.svg"
//                     : "assets/icons/arrow.svg",
//                 width: 18.w,
//                 height: 18.w,
//                 color: isLogout
//                     ? theme.colorScheme.error
//                     : theme.iconTheme.color,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _showEditProfileDialog(BuildContext context) {
//     final nameController = TextEditingController();
//     final emailController = TextEditingController();
//
//     showDialog(
//       context: context,
//       builder: (ctx) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16.r),
//           ),
//           title: Text(
//             "Edit Profile",
//             style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                 controller: nameController,
//                 decoration: InputDecoration(
//                   labelText: "Ism",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(6.r),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 12.h),
//               TextField(
//                 controller: emailController,
//                 decoration: InputDecoration(
//                   labelText: "Email",
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(6.r),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           actionsPadding:
//           EdgeInsets.symmetric(horizontal: 33.w, vertical: 8.h),
//           actions: [
//             SizedBox(
//               width: 70.w,
//               height: 36.h,
//               child: ElevatedButton(
//                 onPressed: () => Navigator.of(ctx).pop(),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.grey.shade300,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(6.r),
//                   ),
//                   padding: EdgeInsets.zero,
//                 ),
//                 child: Text(
//                   "Cancel",
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(width: 55.w),
//             SizedBox(
//               width: 70.w,
//               height: 36.h,
//               child: ElevatedButton(
//                 onPressed: () {
//                   String newName = nameController.text.trim();
//                   String newEmail = emailController.text.trim();
//                   Navigator.of(ctx).pop();
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Theme.of(context).primaryColor,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(6.r),
//                   ),
//                   padding: EdgeInsets.zero,
//                 ),
//                 child: Text(
//                   "Save",
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(width: 2.w,)
//           ],
//         );
//       },
//     );
//   }
// }
//






import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
import 'package:e_commerce/core/style/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/bloc/theme_bloc/app_theme_state.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        children: [
          // HEADER
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                height: 190.h,
                color: theme.primaryColor,
                child: Column(
                  children: [
                    SizedBox(height: 50.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(
                              Icons.arrow_back_ios,
                              size: 20.sp,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            "Profile",
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(width: 40.w),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // AVATAR & NAME & EMAIL
              Positioned(
                top: 110.h,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 75.r,
                      backgroundImage: const AssetImage(
                        "assets/images/earbuds.png",
                      ),
                    ),
                    SizedBox(height: 22.h),
                    Text(
                      "Noah Flynn",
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
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        "noahflynnn@gmail.com",
                        style: TextStyle(
                          fontSize: 20.sp,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 220.h),
          // MENU LIST
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Container(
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
                        "Edit Profile",
                        "assets/icons/promo.svg",
                        onTap: () => _showEditProfileDialog(context),
                      ),
                      _buildMenuItem(
                        context,
                        "Apply Voucher",
                        "assets/icons/promo.svg",
                      ),
                      _buildMenuItem(
                        context,
                        "Support",
                        "assets/icons/promo.svg",
                      ),
                      _buildMenuItem(
                        context,
                        "Profile Settings",
                        "assets/icons/setting.svg",
                      ),
                      _buildMenuItem(
                        context,
                        "Notifications",
                        "assets/icons/no_notification.svg",
                      ),
                      _buildMenuItem(
                        context,
                        "Language",
                        "assets/icons/no_notification.svg",
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Theme mode",
                              style: TextStyle(
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w500,
                                color: theme.textTheme.bodyLarge?.color,
                              ),
                            ),
                            Row(
                              children: [
                                Icon(Icons.wb_sunny,
                                    color: Colors.yellow, size: 22.sp),
                                SizedBox(width: 4.w),
                                BlocBuilder<ThemeCubit, ThemeState>(
                                  builder: (context, state) {
                                    return Switch(
                                      value: state.themeMode == ThemeMode.dark,
                                      onChanged: (_) {
                                        context.read<ThemeCubit>().toggleTheme();
                                      },
                                    );
                                  },
                                ),
                                SizedBox(width: 4.w),
                                Icon(Icons.nights_stay,
                                    color: Colors.blueGrey, size: 22.sp),
                              ],
                            ),
                          ],
                        ),
                      ),
                      _buildMenuItem(
                        context,
                        "Log Out",
                        "assets/icons/logout.svg",
                        isLogout: true,
                        onTap: () => _showLogoutDialog(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context,
      String title,
      String assetPath, {
        bool isLogout = false,
        VoidCallback? onTap,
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
              if (!isLogout) ...[
                SvgPicture.asset(
                  assetPath,
                  width: 22.w,
                  height: 22.w,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: 15.w),
              ],
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: isLogout
                        ? theme.colorScheme.error
                        : theme.textTheme.bodyLarge?.color,
                  ),
                ),
              ),
              SvgPicture.asset(
                isLogout
                    ? "assets/icons/logout.svg"
                    : "assets/icons/arrow.svg",
                width: 18.w,
                height: 18.w,
                color: isLogout ? theme.colorScheme.error : theme.iconTheme.color,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();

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
                  "Edit Profile",
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "+9989998877",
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
                          backgroundColor: Colors.grey.shade300,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          "Cancel",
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
                          String newName = nameController.text.trim();
                          String newEmail = emailController.text.trim();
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
                          "Save",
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
                  "Are you sure you want to log out?",
                  style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height:  17.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 70.w,
                      height: 36.h,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade300,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          "No",
                          style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    SizedBox(
                      width: 70.w,
                      height: 36.h,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          "Yes",
                          style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
