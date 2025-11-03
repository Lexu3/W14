import 'package:flutter/material.dart';
import 'package:flutter_project/models/user.dart';
import '../../widgets/student_registration_widget.dart';

class StudentRegistrationScreen extends StatefulWidget {
  const StudentRegistrationScreen({super.key, required UserProfile existingProfile});

  @override
  StudentRegistrationScreenState createState() => StudentRegistrationScreenState();
}

class TextInputField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String? Function(String?)? validator; // Добавляем параметр validator

  const TextInputField({
    super.key,
    required this.controller,
    required this.labelText,
    this.validator, // Инициализируем его
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField( // Заменяем TextField на TextFormField
      controller: controller,
      decoration: InputDecoration(labelText: labelText),
      validator: validator, // Передаём валидатор
    );
  }
}


class StudentRegistrationScreenState extends State<StudentRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _surnameController = TextEditingController();
  final _cityController = TextEditingController();
  bool _hasWorkExperience = false;
  final _workExperienceDurationController = TextEditingController();
  final _aboutMeController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _surnameController.dispose();
    _cityController.dispose();
    _workExperienceDurationController.dispose();
    _aboutMeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text('Student Registration'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            
            children: <Widget>[
              TextInputField(controller: _nameController, labelText: 'Name',
              validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'the field cannot be empty';
                    }
                    return null;
                  },),
              TextInputField(controller: _surnameController, labelText: 'Surname',
              validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'the field cannot be empty';
                    }
                    return null;
                  },),
              TextInputField(controller: _cityController, labelText: 'City',
              validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'the field cannot be empty';
                    }
                    return null;
                  },),
              CheckboxTile(
                title: 'Do you have work experience?',
                value: _hasWorkExperience,
                onChanged: (bool? value) {
                  setState(() {
                    _hasWorkExperience = value ?? false;
                  });
                },
              ),
              if (_hasWorkExperience)
                TextInputField(
                  controller: _workExperienceDurationController,
                  labelText: 'Work Experience Duration',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your work experience duration';
                    }
                    return null;
                  },
                ),
              TextInputField(controller: _aboutMeController, labelText: 'About Me'),
                
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      // ignore: avoid_print
                      print({
                        'name': _nameController.text,
                        'surname': _surnameController.text,
                        'city': _cityController.text,
                        'hasWorkExperience': _hasWorkExperience,
                        'workExperienceDuration': _workExperienceDurationController.text,
                        'aboutMe': _aboutMeController.text,
                      });
                      Navigator.pushNamed(context, '/home_screenT');
                    }
                  },
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
