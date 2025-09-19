import 'dart:io';
import 'package:e_commerce/features/profile/domain/entities/user_entity.dart';
import 'package:e_commerce/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:e_commerce/features/profile/presentation/blocs/profile_event.dart';
import 'package:e_commerce/features/profile/presentation/blocs/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  final String uid; // pass current user uid when navigating
  const ProfilePage({super.key, required this.uid});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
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

  void _saveProfile() {
    final fields = <String, dynamic>{};
    if (_nameCtrl.text.isNotEmpty) fields['name'] = _nameCtrl.text;
    if (_emailCtrl.text.isNotEmpty) fields['email'] = _emailCtrl.text;
    if (_phoneCtrl.text.isNotEmpty) fields['phone'] = _phoneCtrl.text;
    if (fields.isEmpty) return;
    context.read<ProfileBloc>().add(UpdateProfileFields(widget.uid, fields));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton( 
            onPressed: () {
    context.read<ProfileBloc>().add(
                LogoutEvent(),
              );
              
            },
           icon: Icon(Icons.logout))
        ],
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Error: ${state.error}')));
          } else if (state is ProfileSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProfileLoaded) {
            final user = state.user;
            _nameCtrl.text = user.name;
            _emailCtrl.text = user.email;
            _phoneCtrl.text = user.phone ?? '';

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 56,
                        backgroundImage: _pickedImage != null
                            ? FileImage(_pickedImage!)
                            : (user.photoUrl != null
                                      ? NetworkImage(user.photoUrl!)
                                      : null)
                                  as ImageProvider<Object>?,
                        child: (user.photoUrl == null && _pickedImage == null)
                            ? const Icon(Icons.person, size: 56)
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: InkWell(
                          onTap: _pickAndUpload,
                          child: const CircleAvatar(
                            radius: 18,
                            child: Icon(Icons.camera_alt, size: 18),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(labelText: 'Name'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _emailCtrl,
                    decoration: const InputDecoration(labelText: 'Email'),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _phoneCtrl,
                    decoration: const InputDecoration(labelText: 'Phone'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _saveProfile,
                    child: const Text('Save'),
                  ),
                  const SizedBox(height: 30),

                  // show addresses
                  _buildAddressesSection(user),
                  const SizedBox(height: 20),
                  _buildOrdersSection(user),
                ],
              ),
            );
          } else if (state is ProfileImageUploading ||
              state is ProfileUpdating) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProfileFailure) {
            return Center(child: Text('Error: ${state.error}'));
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildAddressesSection(UserEntity user) {
    if (user.addresses.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Addresses', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...user.addresses.map(
          (a) => ListTile(
            title: Text(a.label),
            subtitle: Text('${a.street}, ${a.city}, ${a.zip}'),
            trailing: a.isDefault ? const Text('Default') : null,
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersSection(UserEntity user) {
    if (user.orders.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Orders', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...user.orders.map(
          (o) => Card(
            child: ListTile(
              title: Text('Order ${o.id}'),
              subtitle: Text('${o.items.length} items • ${o.status}'),
              trailing: Text('${o.totalPrice}'),
            ),
          ),
        ),
      ],
    );
  }
}
