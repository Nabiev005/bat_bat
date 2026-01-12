import 'package:bat_bat/app/models/auth/sign_app/view/sign_app_page.dart';
import 'package:flutter/material.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool isKeyboardVisible = false;

  final List<String> keys = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '+',
    '0',
    '⌫',
  ];

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        isKeyboardVisible = _focusNode.hasFocus;
      });
    });
  }

  void _onKeyTap(String value) {
    final currentText = _controller.text;

    if (value == '⌫') {
      if (currentText.isNotEmpty) {
        _controller.text = currentText.substring(0, currentText.length - 1);
      }
    } else {
      _controller.text = currentText + value;
    }

    // Курсорду тексттин аягына жылдыруу
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: _controller.text.length),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onTap: () {
          // Курсорду өчүрүү (сырткы жерге басканда)
          FocusScope.of(context).unfocus();
          setState(() {
            isKeyboardVisible = false;
          });
        },
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                // Logo
                Center(
                  child: Image.asset(
                    'assets/images/batbat_logo.png',
                    height: 48,
                  ),
                ),
                const SizedBox(height: 40),

                const Text(
                  'НОМЕР ТЕЛЕФОНА',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),

                const Text(
                  'На этом этапе нужно ввести свой номер телефона, чтобы вы могли совершать покупки в нашем приложении.',
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
                const SizedBox(height: 20),

                // Phone input
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Text('+996 ', style: TextStyle(fontSize: 16)),
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          focusNode: _focusNode,
                          readOnly: true,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: '(---) --- ---',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignAppPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'У меня нет учётной записи, зарегистрируюсь',
                    style: TextStyle(color: Colors.red, fontSize: 14),
                  ),
                ),

                const Spacer(),

                // Custom keyboard
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child:
                      isKeyboardVisible
                          ? SizedBox(
                            height: 250,
                            child: GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: keys.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    childAspectRatio: 2,
                                    crossAxisSpacing: 10,
                                    mainAxisSpacing: 10,
                                  ),
                              itemBuilder: (context, index) {
                                return ElevatedButton(
                                  onPressed: () => _onKeyTap(keys[index]),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey[200],
                                    foregroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    keys[index],
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                );
                              },
                            ),
                          )
                          : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
