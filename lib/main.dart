import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.purple, width: 2),
          ),
          hintStyle: const TextStyle(color: Colors.grey),
        ),
      ),
      home: const CompleteForm(),
    );
  }
}

class CompleteForm extends StatefulWidget {
  const CompleteForm({super.key});

  @override
  State<CompleteForm> createState() => _CompleteFormState();
}

class _CompleteFormState extends State<CompleteForm> {
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController age = TextEditingController();
  final TextEditingController birthDate = TextEditingController();
  final TextEditingController time = TextEditingController();

  String? gender;
  String? country;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7efff),
      appBar: AppBar(
        title: const Text("Complete Form Example"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildField("Full Name", Icons.person, name),
            const SizedBox(height: 12),
            buildField("Email Address", Icons.email, email),
            const SizedBox(height: 12),
            buildField("Password", Icons.lock, password, isPassword: true),
            const SizedBox(height: 12),
            buildField("Phone Number", Icons.phone, phone, keyboard: TextInputType.phone),
            const SizedBox(height: 12),
            buildField("Age", Icons.cake, age, keyboard: TextInputType.number),
            const SizedBox(height: 12),

            // GENDER
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: "Select Gender",
              ),
              items: const [
                DropdownMenuItem(value: "Male", child: Text("Male")),
                DropdownMenuItem(value: "Female", child: Text("Female")),
              ],
              onChanged: (v) {
                setState(() {
                  gender = v.toString();
                });
              },
            ),
            const SizedBox(height: 12),

            // COUNTRY
            DropdownButtonFormField(
              decoration: const InputDecoration(
                labelText: "Select Country",
              ),
              items: const [
                DropdownMenuItem(value: "Yemen", child: Text("Yemen")),
                DropdownMenuItem(value: "Saudi Arabia", child: Text("Saudi Arabia")),
                DropdownMenuItem(value: "Egypt", child: Text("Egypt")),
              ],
              onChanged: (v) {
                setState(() {
                  country = v.toString();
                });
              },
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: birthDate,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: "Birth Date",
                      prefixIcon: const Icon(Icons.calendar_month),
                    ),
                    onTap: () async {
                      DateTime? d = await showDatePicker(
                        context: context,
                        firstDate: DateTime(1900),
                        lastDate: DateTime.now(),
                        initialDate: DateTime.now(),
                      );
                      if (d != null) {
                        birthDate.text = "${d.year}-${d.month}-${d.day}";
                      }
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: time,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "Time",
                      prefixIcon: Icon(Icons.access_time),
                    ),
                    onTap: () async {
                      TimeOfDay? t =
                          await showTimePicker(context: context, initialTime: TimeOfDay.now());
                      if (t != null) {
                        time.text = t.format(context);
                      }
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                debugPrint("=== Form Data ===");
                debugPrint("Name: ${name.text}");
                debugPrint("Email: ${email.text}");
                debugPrint("Password: ${password.text}");
                debugPrint("Phone: ${phone.text}");
                debugPrint("Age: ${age.text}");
                debugPrint("Gender: $gender");
                debugPrint("Country: $country");
                debugPrint("Birth Date: ${birthDate.text}");
                debugPrint("Time: ${time.text}");
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.purple,
              ),
              child: const Text("Submit Form", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildField(String label, IconData icon, TextEditingController c,
      {bool isPassword = false, TextInputType keyboard = TextInputType.text}) {
    return TextField(
      controller: c,
      obscureText: isPassword,
      keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
      style: const TextStyle(fontSize: 18, color: Colors.black), // يضمن ظهور الكتابة
    );
  }
}
