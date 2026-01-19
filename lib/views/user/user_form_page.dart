import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/user.dart';
import '../../viewmodels/user_viewmodel.dart';
import '../../widgets/form_fields/text_input_field.dart';
import '../../widgets/form_fields/datetime_picker_field.dart';
import '../../widgets/form_fields/password_input_field.dart';
import '../../drawer_navigation.dart';

class UserFormPage extends StatefulWidget {
  final int? itemId;
  const UserFormPage({super.key, this.itemId});

  @override
  State<UserFormPage> createState() => _UserFormPageState();
}

class _UserFormPageState extends State<UserFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  DateTime? _emailVerifiedAtValue;
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _rememberTokenController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.itemId != null) {
        _loadItem();
      }
    });
  }

  Future<void> _loadItem() async {
    final viewModel = context.read<UserViewModel>();
    final item = await viewModel.getItemById(widget.itemId!);
    if (item != null && mounted) {
      setState(() {
        _nameController.text = item.name.toString();
        _emailController.text = item.email.toString();
        _emailVerifiedAtValue = item.emailVerifiedAt!;
        _passwordController.text = item.password.toString();
        _rememberTokenController.text = item.rememberToken.toString();
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final viewModel = context.read<UserViewModel>();
    final item = User(
      id: widget.itemId ?? 0,
      name: _nameController.text,
      email: _emailController.text,
      emailVerifiedAt: _emailVerifiedAtValue,
      password: _passwordController.text,
      rememberToken: _rememberTokenController.text,
    );

    bool success;
    User? savedItem;
    if (widget.itemId == null) {
      savedItem = await viewModel.createItem(item);
      success = savedItem != null;
    } else {
      success = await viewModel.updateItem(item);
      savedItem = item;
    }

    if (success) {
      final parentId = savedItem?.id ?? widget.itemId;
      if (parentId != null) {
      }
      if (mounted) {
        context.go('/user');
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _rememberTokenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          drawer: AppDrawer(),
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.person, size: 20),
            const SizedBox(width: 8),
            Text(widget.itemId == null ? 'Add User' : 'Edit User'),
          ],
        ),
      ),
      body: viewModel.isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF000000)))
          : Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          widget.itemId == null ? 'Create New User' : 'Update User',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.itemId == null 
                              ? 'Fill in the information below to create a new user.'
                              : 'Update the information below to modify this user.',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 32),
                        TextInputField(
                          label: 'Name',
                          controller: _nameController,
                          isRequired: true,
                        ),                        const SizedBox(height: 16),
                        TextInputField(
                          label: 'Email',
                          controller: _emailController,
                          isRequired: true,
                        ),
                        const SizedBox(height: 32),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => context.go('/user'),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                onPressed: _submitForm,
                                child: Text(widget.itemId == null ? 'Create User' : 'Update User'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),        );
      },
    );
  }
}
