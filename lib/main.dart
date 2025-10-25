import 'package:flutter/material.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfileScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController =
  TextEditingController(text: 'Murtaza Ali');

  final String _email = 'murtaza.s1514@gmail.com';
  final String _description =
      'Hello! I am a beginner Flutter developer. I like building simple apps with widgets.';

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final savedName = _usernameController.text.trim();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Username saved: $savedName')));
    }
  }

  void _clearUsername() {
    setState(() {
      _usernameController.clear();
      _formKey.currentState?.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    final orientationText = isPortrait ? 'Portrait' : 'Landscape';

    return Scaffold(
      appBar: AppBar(title: const Text('Profile Screen')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Profile Image from assets
              Center(
                child: CircleAvatar(
                  radius: 78,
                  backgroundImage: const AssetImage('assets/profile.jpg'),
                ),
              ),

              const SizedBox(height: 12),

              // RichText showing name & email
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: [
                      TextSpan(
                        text: '${_usernameController.text}\n',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      TextSpan(
                        text: _email,
                        style:
                        TextStyle(fontSize: 14, color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: _saveForm, child: const Text('Save')),
                  const SizedBox(width: 12),
                  TextButton(onPressed: _clearUsername, child: const Text('Clear')),
                ],
              ),

              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(_description, style: const TextStyle(fontSize: 14)),
              ),

              const SizedBox(height: 16),
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    hintText: 'Enter username',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Username cannot be empty';
                    }
                    return null;
                  },
                  onChanged: (value) => setState(() {}),
                ),
              ),
              const Spacer(),
              Align(
                alignment: Alignment.center,
                child: Text(
                  'Orientation: $orientationText',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade800,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
