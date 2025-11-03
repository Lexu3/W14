import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/user.dart';

class ProfileScreen extends StatefulWidget {
  final UserProfile userProfile;

  const ProfileScreen({super.key, required this.userProfile});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late UserProfile _userProfile;
  final ImagePicker _picker = ImagePicker();
  bool _isEditing = false;
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _surnameController;
  late TextEditingController _cityController;
  late TextEditingController _aboutMeController;

  @override
  void initState() {
    super.initState();
    _userProfile = widget.userProfile;
    _nameController = TextEditingController(text: _userProfile.name);
    _surnameController = TextEditingController(text: _userProfile.surname);
    _cityController = TextEditingController(text: _userProfile.city);
    _aboutMeController = TextEditingController(text: _userProfile.aboutMe);
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _userProfile = _userProfile.copyWith(photoPath: pickedFile.path);
      });
    }

  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _userProfile = _userProfile.copyWith(
          name: _nameController.text,
          surname: _surnameController.text,
          city: _cityController.text,
          aboutMe: _aboutMeController.text,
        );
        _isEditing = false;
      });
      Navigator.pop(context, _userProfile); // Return updated profile
    }
  }

  Widget _buildReadOnlyInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
          Text(value.isNotEmpty ? value : 'Not provided', style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildEditTextField(String label, TextEditingController controller, {int? maxLines, String? Function(String?)? validator, void Function(String?)? onSaved}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: '$label*',
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(12)),
        ),
        validator: validator,
        onSaved: onSaved,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFDBB0), // Light orange-brown
        title: const Text(
          'My profile',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {
            Navigator.pop(context, widget.userProfile); // Return original if no changes
          },
        ),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.save : Icons.edit),
            onPressed: _isEditing ? _saveProfile : _toggleEdit,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFDBB0), // Light orange-brown
              Color(0xFFE8F5E9), // Very light green
            ],
          ),
        ),
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: _userProfile.photoPath != null
                        ? FileImage(File(_userProfile.photoPath!))
                        : const AssetImage('assets/default_profile.png'),
                  ),
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: const Icon(Icons.edit, size: 16, color: Colors.grey),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_isEditing)
                      _buildEditTextField('Name', _nameController, validator: (value) => value == null || value.isEmpty ? 'Please enter your name' : null, onSaved: (value) => _userProfile = _userProfile.copyWith(name: value!)),
                    if (!_isEditing)
                      _buildReadOnlyInfo('Name', _userProfile.name),
                    if (_isEditing)
                      _buildEditTextField('Surname', _surnameController, validator: (value) => value == null || value.isEmpty ? 'Please enter your surname' : null, onSaved: (value) => _userProfile = _userProfile.copyWith(surname: value!)),
                    if (!_isEditing)
                      _buildReadOnlyInfo('Surname', _userProfile.surname),
                    if (_isEditing)
                      _buildEditTextField('City', _cityController, validator: (value) => value == null || value.isEmpty ? 'Please enter your city' : null, onSaved: (value) => _userProfile = _userProfile.copyWith(city: value!)),
                    if (!_isEditing)
                      _buildReadOnlyInfo('City', _userProfile.city),
                    if (_isEditing)
                      _buildEditTextField('About you', _aboutMeController, maxLines: 3, onSaved: (value) => _userProfile = _userProfile.copyWith(aboutMe: value!)),
                    if (!_isEditing)
                      _buildReadOnlyInfo('About you', _userProfile.aboutMe),
                    // You can add more fields here as needed
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}