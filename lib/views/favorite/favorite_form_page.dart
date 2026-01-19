import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/favorite.dart';
import '../../viewmodels/favorite_viewmodel.dart';
import '../../widgets/form_fields/dropdown_field.dart';
import '../../viewmodels/user_viewmodel.dart';
import '../../viewmodels/property_viewmodel.dart';
import '../../drawer_navigation.dart';

class FavoriteFormPage extends StatefulWidget {
  final int? itemId;
  const FavoriteFormPage({super.key, this.itemId});

  @override
  State<FavoriteFormPage> createState() => _FavoriteFormPageState();
}

class _FavoriteFormPageState extends State<FavoriteFormPage> {
  final _formKey = GlobalKey<FormState>();

  int? _userIdValue;
  int? _propertyIdValue;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().loadItems();
      context.read<PropertyViewModel>().loadItems();
      if (widget.itemId != null) {
        _loadItem();
      }
    });
  }

  Future<void> _loadItem() async {
    final viewModel = context.read<FavoriteViewModel>();
    final item = await viewModel.getItemById(widget.itemId!);
    if (item != null && mounted) {
      setState(() {
        _userIdValue = item.userId;
        _propertyIdValue = item.propertyId;
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final viewModel = context.read<FavoriteViewModel>();
    final item = Favorite(
      id: widget.itemId ?? 0,
      userId: _userIdValue,
      propertyId: _propertyIdValue,
    );

    bool success;
    Favorite? savedItem;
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
        context.go('/favorite');
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoriteViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          drawer: AppDrawer(),
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.inventory_2, size: 20),
            const SizedBox(width: 8),
            Text(widget.itemId == null ? 'Add Favorite' : 'Edit Favorite'),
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
                          widget.itemId == null ? 'Create New Favorite' : 'Update Favorite',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.itemId == null 
                              ? 'Fill in the information below to create a new favorite.'
                              : 'Update the information below to modify this favorite.',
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
                        Consumer<PropertyViewModel>(
                          builder: (context, viewModel, child) {
                            return DropdownField<int>(
                              label: 'Property_id',
                              value: _propertyIdValue,
                              items: viewModel.items.map((item) {
                                return DropdownMenuItem(
                                  value: item.id,
                                  child: Text(item.title.toString()),
                                );
                              }).toList(),
                              onChanged: (value) => setState(() => _propertyIdValue = value),
                              isRequired: false,
                              hint: 'Select Property_id',
                            );
                          },
                        ),
                        const SizedBox(height: 32),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => context.go('/favorite'),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                onPressed: _submitForm,
                                child: Text(widget.itemId == null ? 'Create Favorite' : 'Update Favorite'),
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
