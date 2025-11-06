import 'package:flutter/material.dart';

class TelaRegistro extends StatelessWidget {
  const TelaRegistro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Center(
                child: Text(
                  "raieira",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Cursive',
                    fontSize: 32,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(child: _buildInput("nome")),
                  const SizedBox(width: 10),
                  Expanded(child: _buildInput("sobrenome")),
                ],
              ),
              const SizedBox(height: 12),
              _buildInput("email", icon: Icons.email),
              const SizedBox(height: 12),
              _buildInput("senha", icon: Icons.lock, obscure: true),
              const SizedBox(height: 12),
              _buildInput("confirme a senha", icon: Icons.lock, obscure: true),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {},
                  child: const Text("Registrar",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  "quer continuar de outra forma? siga aqui",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.facebook, color: Colors.white),
                  SizedBox(width: 16),
                  Icon(Icons.camera_alt, color: Colors.white),
                  SizedBox(width: 16),
                  Icon(Icons.apple, color: Colors.white),
                  SizedBox(width: 16),
                  Icon(Icons.alternate_email, color: Colors.white),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String hint,
      {IconData? icon, bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: icon != null ? Icon(icon, color: Colors.white70) : null,
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: const Color(0xFF1C1C1E),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
