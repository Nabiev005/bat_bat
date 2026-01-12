import 'package:flutter/material.dart';

class SignAppPage extends StatefulWidget {
  const SignAppPage({super.key});

  @override
  State<SignAppPage> createState() => _SignAppPageState();
}

class _SignAppPageState extends State<SignAppPage> {
  int selectedTabIndex = 0;
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔰 Логотип жана текст
              Row(
                children: [
                  Image.asset('assets/images/batbatlogo.png', height: 40),
                  const SizedBox(width: 8),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'ДОБРО ПОЖАЛОВАТЬ',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Text(
                'приятных покупок!',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 32),

              // 📌 Таб бар: Авторизация | Регистрация
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => selectedTabIndex = 0),
                    child: Column(
                      children: [
                        Text(
                          'Авторизация',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color:
                                selectedTabIndex == 0
                                    ? Colors.red
                                    : Colors.grey,
                          ),
                        ),
                        if (selectedTabIndex == 0)
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            height: 2,
                            width: 100,
                            color: Colors.red,
                          ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => selectedTabIndex = 1),
                    child: Column(
                      children: [
                        Text(
                          'Регистрация',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color:
                                selectedTabIndex == 1
                                    ? Colors.red
                                    : Colors.grey,
                          ),
                        ),
                        if (selectedTabIndex == 1)
                          Container(
                            margin: const EdgeInsets.only(top: 4),
                            height: 2,
                            width: 100,
                            color: Colors.red,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // 📱 Телефон
              const Text("Email"),
              const SizedBox(height: 8),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // 🔒 Пароль жана "Забыл"
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Пароль"),
                  TextButton(
                    onPressed: () {
                      // Забыл пароль
                    },
                    child: const Text(
                      "Забыл",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  hintText: 'Введите пароль',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),

              // 🔘 Войти в учётную запись
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // handleLogin
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    'ВОЙТИ В УЧЁТНУЮ ЗАПИСЬ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 1.1,
                    ),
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
