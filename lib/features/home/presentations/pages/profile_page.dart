import 'dart:io';

import 'package:e_commerce/core/bloc/theme_bloc/app_theme_cubit.dart';
import 'package:e_commerce/core/style/app_color.dart';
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
    final xfile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (xfile == null) return;
    final file = File(xfile.path);
    setState(() {
      _pickedImage = file;
    });
    context.read<ProfileBloc>().add(UploadProfileImageEvent(widget.uid, file));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileFailure) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.error)));
          }
          if (state is ProfileSuccess) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
          if (state is ProfileLoggedOut) {
            Navigator.of(context).pushReplacementNamed("/signin");
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading || state is ProfileUpdating) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProfileLoaded) {
            final UserEntity user = state.user;
            _nameCtrl.text = user.name;
            _emailCtrl.text = user.email;
            _phoneCtrl.text = user.phone ?? '';

            return _buildProfileUI(context, theme, user);
          }

          return const Center(child: Text("No profile data"));
        },
      ),
    );
  }

  Widget _buildProfileUI(BuildContext context, ThemeData theme, UserEntity user) {
    return LayoutBuilder(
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
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    onPressed: () => Navigator.pop(context),
                                    icon: Icon(
                                      Icons.arrow_back_ios,
                                      size: 20.sp,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  Text(
                                    "Profile",
                                    style: TextStyle(
                                      fontSize: 25.sp,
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
                      Positioned(
                        top: 110.h,
                        left: 0,
                        right: 0,
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                CircleAvatar(
                                  radius: 80.r,
                                  backgroundImage: _pickedImage != null
                                      ? FileImage(_pickedImage!)
                                      : (user.photoUrl != null
                                      ? NetworkImage(user.photoUrl!)
                                      : const AssetImage("assets/images/earbuds.png"))
                                  as ImageProvider,
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 6,
                                  child: InkWell(
                                    onTap: _pickAndUpload,
                                    child: CircleAvatar(
                                      radius: 20.r,
                                      backgroundColor: theme.primaryColor,
                                      child: Icon(Icons.camera_alt, size: 20.sp),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 22.h),
                            Text(
                              user.name,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 22.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16.w, vertical: 6.h),
                              decoration: BoxDecoration(
                                color: theme.primaryColor,
                                borderRadius: BorderRadius.circular(7.r),
                              ),
                              child: Text(
                                user.email,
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
                  SizedBox(height: 222.h),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                Icons.edit,
                                onTap: () =>
                                    _showEditProfileDialog(context, user.uid),
                              ),
                              _buildMenuItem(
                                  context, "Apply Voucher", Icons.card_giftcard),
                              _buildMenuItem(
                                  context, "Support", Icons.headset_mic),
                              _buildMenuItem(
                                  context, "Profile Settings", Icons.settings),
                              _buildMenuItem(context, "Notifications",
                                  Icons.notifications_none),
                              _buildMenuItem(
                                  context, "Language", Icons.language),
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
                                        Icon(Icons.brightness_6,
                                            color: theme.iconTheme.color,
                                            size: 22.sp),
                                        SizedBox(width: 12.w),
                                        Text(
                                          "Theme mode",
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w500,
                                            color:
                                            theme.textTheme.bodyLarge?.color,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.wb_sunny,
                                            color: Colors.yellow, size: 22.sp),
                                        SizedBox(width: 7.w),
                                        BlocBuilder<ThemeCubit, ThemeState>(
                                          builder: (context, state) {
                                            return Switch(
                                              value: state.themeMode ==
                                                  ThemeMode.dark,
                                              onChanged: (_) {
                                                context
                                                    .read<ThemeCubit>()
                                                    .toggleTheme();
                                              },
                                            );
                                          },
                                        ),
                                        SizedBox(width: 7.w),
                                        Icon(Icons.nights_stay,
                                            color: Colors.blueGrey, size: 22.sp),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Spacer(),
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
                                    "Log Out",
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
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData iconData,
      {VoidCallback? onTap}) {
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
              Icon(Icons.arrow_forward_ios,
                  size: 18.sp, color: theme.iconTheme.color),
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
                  "Edit Profile",
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: _nameCtrl,
                  decoration: InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),
                TextField(
                  controller: _emailCtrl,
                  decoration: InputDecoration(
                    labelText: "Email",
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
                          "No",
                          style: TextStyle(
                              fontSize: 14.sp, color: AppColors.textPrimary),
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
                          context.go('sign-in');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: Text(
                          "Yes",
                          style: TextStyle(
                              fontSize: 14.sp, color: AppColors.textPrimary),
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
