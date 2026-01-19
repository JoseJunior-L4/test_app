import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/property_image.dart';
import '../../viewmodels/property_image_viewmodel.dart';
import '../../widgets/form_fields/text_input_field.dart';
import '../../widgets/form_fields/checkbox_field.dart';
import '../../widgets/form_fields/dropdown_field.dart';
import '../../viewmodels/property_viewmodel.dart';
import '../../drawer_navigation.dart';

class PropertyimageFormPage extends StatefulWidget {
  final int? itemId;
  const PropertyimageFormPage({super.key, this.itemId});

  @override
  State<PropertyimageFormPage> createState() => _PropertyimageFormPageState();
}

class _PropertyimageFormPageState extends State<PropertyimageFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _imageUrlController = TextEditingController();
  bool _isPrimaryValue = false;
  int? _propertyIdValue;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PropertyViewModel>().loadItems();
      if (widget.itemId != null) {
        _loadItem();
      }
    });
  }

  Future<void> _loadItem() async {
    final viewModel = context.read<PropertyimageViewModel>();
    final item = await viewModel.getItemById(widget.itemId!);
    if (item != null && mounted) {
      setState(() {
        _imageUrlController.text = item.imageUrl.toString();
        _isPrimaryValue = item.isPrimary!;
        _propertyIdValue = item.propertyId;
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final viewModel = context.read<PropertyimageViewModel>();
    final item = Propertyimage(
      id: widget.itemId ?? 0,
      imageUrl: _imageUrlController.text,
      isPrimary: _isPrimaryValue,
      propertyId: _propertyIdValue,
    );

    bool success;
    Propertyimage? savedItem;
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
        context.go('/property_image');
      }
    }
  }

  @override
  void dispose() {
    _imageUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PropertyimageViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          drawer: AppDrawer(),
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.inventory_2, size: 20),
            const SizedBox(width: 8),
            Text(widget.itemId == null ? 'Add Property Image' : 'Edit Property Image'),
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
                          widget.itemId == null ? 'Create New Property Image' : 'Update Property Image',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.itemId == null 
                              ? 'Fill in the information below to create a new property image.'
                              : 'Update the information below to modify this property image.',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 32),
                        TextInputField(
                          label: 'Image_url',
                          controller: _imageUrlController,
                          isRequired: false,
                        ),                        const SizedBox(height: 16),
                        CheckboxField(
                          label: 'Is_primary',
                          value: _isPrimaryValue,
                          onChanged: (value) => setState(() => _isPrimaryValue = value ?? false),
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
                                onPressed: () => context.go('/property_image'),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                onPressed: _submitForm,
                                child: Text(widget.itemId == null ? 'Create Property Image' : 'Update Property Image'),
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
