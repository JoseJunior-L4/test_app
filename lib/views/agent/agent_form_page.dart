import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/agent.dart';
import '../../viewmodels/agent_viewmodel.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../widgets/form_fields/dropdown_field.dart';
import '../../widgets/form_fields/text_input_field.dart';
import '../../widgets/form_fields/textarea_field.dart';
import '../../viewmodels/user_viewmodel.dart';
import '../../drawer_navigation.dart';

class AgentFormPage extends StatefulWidget {
  final int? itemId;
  const AgentFormPage({super.key, this.itemId});

  @override
  State<AgentFormPage> createState() => _AgentFormPageState();
}

class _AgentFormPageState extends State<AgentFormPage> {
  final _formKey = GlobalKey<FormState>();

  int? _userIdValue;
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _contact1Controller = TextEditingController();
  final TextEditingController _contact2Controller = TextEditingController();
  final TextEditingController _idImageController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().loadItems();
      if (widget.itemId != null) {
        _loadItem();
      }
    });
  }

  Future<void> _loadItem() async {
    final viewModel = context.read<AgentViewModel>();
    final item = await viewModel.getItemById(widget.itemId!);
    if (item != null && mounted) {
      setState(() {
        _userIdValue = item.userId;
        _firstNameController.text = item.firstName.toString();
        _lastNameController.text = item.lastName.toString();
        _contact1Controller.text = item.contact1.toString();
        _contact2Controller.text = item.contact2.toString();
        _idImageController.text = item.idImage.toString();
        _bioController.text = item.bio.toString();
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final viewModel = context.read<AgentViewModel>();
    final item = Agent(
      id: widget.itemId ?? 0,
      userId: _userIdValue,
      firstName: _firstNameController.text,
      lastName: _lastNameController.text,
      contact1: _contact1Controller.text,
      contact2: _contact2Controller.text,
      idImage: _idImageController.text,
      bio: _bioController.text,
    );

    bool success;
    Agent? savedItem;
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
        context.go('/agent');
      }
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _contact1Controller.dispose();
    _contact2Controller.dispose();
    _idImageController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AgentViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          drawer: AppDrawer(),
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.inventory_2, size: 20),
            const SizedBox(width: 8),
            Text(widget.itemId == null ? 'Add Agent' : 'Edit Agent'),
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
                          widget.itemId == null ? 'Create New Agent' : 'Update Agent',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.itemId == null 
                              ? 'Fill in the information below to create a new agent.'
                              : 'Update the information below to modify this agent.',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Consumer<UserViewModel>(
                          builder: (context, viewModel, child) {
                            return DropdownField<int>(
                              label: 'User_id',
                              value: _userIdValue,
                              items: viewModel.items.map((item) {
                                return DropdownMenuItem(
                                  value: item.id,
                                  child: Text(item.name.toString()),
                                );
                              }).toList(),
                              onChanged: (value) => setState(() => _userIdValue = value),
                              isRequired: false,
                              hint: 'Select User_id',
                            );
                          },
                        ),                        const SizedBox(height: 16),
                        TextInputField(
                          label: 'First_name',
                          controller: _firstNameController,
                          isRequired: false,
                        ),                        const SizedBox(height: 16),
                        TextInputField(
                          label: 'Last_name',
                          controller: _lastNameController,
                          isRequired: false,
                        ),                        const SizedBox(height: 16),
                        TextInputField(
                          label: 'Contact1',
                          controller: _contact1Controller,
                          isRequired: true,
                        ),                        const SizedBox(height: 16),
                        TextInputField(
                          label: 'Contact2',
                          controller: _contact2Controller,
                          isRequired: false,
                        ),                        const SizedBox(height: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Id_image',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF374151),
                              ),
                            ),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () async {
                                final picker = ImagePicker();
                                final result = await picker.pickImage(source: ImageSource.gallery);
                                if (result != null) {
                                  setState(() => _idImageController.text = result.path);
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: Border.all(color: const Color(0xFFE5E7EB)),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  children: [
                                    if (_idImageController.text.isNotEmpty)
                                      Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(8),
                                            child: Image.file(
                                              File(_idImageController.text),
                                              height: 150,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          Positioned(
                                            top: 8,
                                            right: 8,
                                            child: CircleAvatar(
                                              backgroundColor: Colors.white,
                                              child: IconButton(
                                                icon: const Icon(Icons.close, size: 16, color: Colors.black),
                                                onPressed: () => setState(() => _idImageController.clear()),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    else
                                      Row(
                                        children: [
                                          const Icon(Icons.image, size: 20, color: Color(0xFF6B7280)),
                                          const SizedBox(width: 8),
                                          const Text(
                                            'Choose image',
                                            style: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),                        const SizedBox(height: 16),
                        TextAreaField(
                          label: 'Bio',
                          controller: _bioController,
                          isRequired: false,
                          maxLines: 4,
                        ),
                        const SizedBox(height: 32),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => context.go('/agent'),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                onPressed: _submitForm,
                                child: Text(widget.itemId == null ? 'Create Agent' : 'Update Agent'),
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
