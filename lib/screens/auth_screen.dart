import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'courses_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _loginEmailController = TextEditingController();
  final _loginPasswordController = TextEditingController();
  final _regEmailController = TextEditingController();
  final _regNameController = TextEditingController();
  final _regPasswordController = TextEditingController();

  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  Future<void> _handleLogin() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final success = await userProvider.login(
      _loginEmailController.text.trim(),
      _loginPasswordController.text.trim(),
    );
    if (success) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CoursesScreen()));
    } else {
      setState(() => _errorMessage = 'Неверный email или пароль');
    }
  }

  Future<void> _handleRegister() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final success = await userProvider.register(
      _regEmailController.text.trim(),
      _regNameController.text.trim(),
      _regPasswordController.text.trim(),
    );
    if (success) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CoursesScreen()));
    } else {
      setState(() => _errorMessage = 'Email уже используется');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Добро пожаловать')),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Вход'),
              Tab(text: 'Регистрация'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildLoginTab(), _buildRegisterTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginTab() {
    return _buildForm(
      children: [
        TextField(
          controller: _loginEmailController,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        TextField(
          controller: _loginPasswordController,
          decoration: const InputDecoration(labelText: 'Пароль'),
          obscureText: true,
        ),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: _handleLogin, child: const Text('Войти')),
        if (_errorMessage.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(_errorMessage, style: const TextStyle(color: Colors.red)),
        ],
      ],
    );
  }

  Widget _buildRegisterTab() {
    return _buildForm(
      children: [
        TextField(
          controller: _regNameController,
          decoration: const InputDecoration(labelText: 'Имя'),
        ),
        TextField(
          controller: _regEmailController,
          decoration: const InputDecoration(labelText: 'Email'),
        ),
        TextField(
          controller: _regPasswordController,
          decoration: const InputDecoration(labelText: 'Пароль'),
          obscureText: true,
        ),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: _handleRegister, child: const Text('Зарегистрироваться')),
        if (_errorMessage.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(_errorMessage, style: const TextStyle(color: Colors.red)),
        ],
      ],
    );
  }

  Widget _buildForm({required List<Widget> children}) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(children: children),
    );
  }
}
