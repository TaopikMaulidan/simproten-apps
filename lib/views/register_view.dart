import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/register_controller.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final RegisterController controller = Get.find<RegisterController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Register Page')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Halaman Register',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Input Nama
              TextField(
                controller: controller.nameController,
                decoration: const InputDecoration(labelText: 'Nama Lengkap'),
              ),
              const SizedBox(height: 10),

              // Input Email
              TextField(
                controller: controller.emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 10),

              // Input Password
              TextField(
                controller: controller.passwordController,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              const SizedBox(height: 20),

              // Tombol Register
              ElevatedButton(
                onPressed: () => controller.register(),
                child: const Text('Register'),
              ),
              const SizedBox(height: 20),

              // Tombol Kembali ke Login
              TextButton(
                onPressed: () => Get.offNamed('/login'),
                child: const Text('Kembali ke Halaman Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
