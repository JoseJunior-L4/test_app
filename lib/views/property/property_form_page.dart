import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/property.dart';
import '../../viewmodels/property_viewmodel.dart';
import '../../widgets/form_fields/text_input_field.dart';
import '../../widgets/form_fields/textarea_field.dart';
import '../../widgets/form_fields/number_input_field.dart';
import '../../widgets/form_fields/dropdown_field.dart';
import '../../widgets/form_fields/checkbox_field.dart';
import '../../viewmodels/agent_viewmodel.dart';
import '../../drawer_navigation.dart';

class PropertyFormPage extends StatefulWidget {
  final int? itemId;
  const PropertyFormPage({super.key, this.itemId});

  @override
  State<PropertyFormPage> createState() => _PropertyFormPageState();
}

class _PropertyFormPageState extends State<PropertyFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _bedsController = TextEditingController();
  final TextEditingController _bathController = TextEditingController();
  PropertyListingType? _listingTypeValue;
  bool _featuredValue = false;
  final TextEditingController _areaSqftController = TextEditingController();
  int? _agentIdValue;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AgentViewModel>().loadItems();
      if (widget.itemId != null) {
        _loadItem();
      }
    });
  }

  Future<void> _loadItem() async {
    final viewModel = context.read<PropertyViewModel>();
    final item = await viewModel.getItemById(widget.itemId!);
    if (item != null && mounted) {
      setState(() {
        _titleController.text = item.title.toString();
        _descriptionController.text = item.description.toString();
        _priceController.text = item.price.toString();
        _bedsController.text = item.beds.toString();
        _bathController.text = item.bath.toString();
        _listingTypeValue = item.listingType!;
        _featuredValue = item.featured!;
        _areaSqftController.text = item.areaSqft.toString();
        _agentIdValue = item.agentId;
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final viewModel = context.read<PropertyViewModel>();
    final item = Property(
      id: widget.itemId ?? 0,
      title: _titleController.text,
      description: _descriptionController.text,
      price: double.tryParse(_priceController.text)!,
      beds: int.tryParse(_bedsController.text)!,
      bath: int.tryParse(_bathController.text)!,
      listingType: _listingTypeValue,
      featured: _featuredValue,
      areaSqft: double.tryParse(_areaSqftController.text)!,
      agentId: _agentIdValue,
    );

    bool success;
    Property? savedItem;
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
        context.go('/property');
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _bedsController.dispose();
    _bathController.dispose();
    _areaSqftController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PropertyViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          drawer: AppDrawer(),
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.inventory_2, size: 20),
            const SizedBox(width: 8),
            Text(widget.itemId == null ? 'Add Property' : 'Edit Property'),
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
                          widget.itemId == null ? 'Create New Property' : 'Update Property',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.itemId == null 
                              ? 'Fill in the information below to create a new property.'
                              : 'Update the information below to modify this property.',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 32),
                        TextInputField(
                          label: 'Title',
                          controller: _titleController,
                          isRequired: false,
                        ),                        const SizedBox(height: 16),
                        TextAreaField(
                          label: 'Description',
                          controller: _descriptionController,
                          isRequired: false,
                          maxLines: 4,
                        ),                        const SizedBox(height: 16),
                        NumberInputField(
                          label: 'Price',
                          controller: _priceController,
                          isRequired: false,
                          allowDecimals: true,
                        ),                        const SizedBox(height: 16),
                        NumberInputField(
                          label: 'Beds',
                          controller: _bedsController,
                          isRequired: false,
                          allowDecimals: false,
                        ),                        const SizedBox(height: 16),
                        NumberInputField(
                          label: 'Bath',
                          controller: _bathController,
                          isRequired: false,
                          allowDecimals: false,
                        ),                        const SizedBox(height: 16),
                        DropdownField<PropertyListingType>(
                          label: 'Listing_type',
                          value: _listingTypeValue,
                          items: PropertyListingType.values.map((value) {
                            return DropdownMenuItem(
                              value: value,
                              child: Text(value.toString().split('.').last),
                            );
                          }).toList(),
                          onChanged: (value) => setState(() => _listingTypeValue = value),
                          isRequired: false,
                          hint: 'Select Listing_type',
                        ),                        const SizedBox(height: 16),
                        CheckboxField(
                          label: 'Featured',
                          value: _featuredValue,
                          onChanged: (value) => setState(() => _featuredValue = value ?? false),
                        ),                        const SizedBox(height: 16),
                        NumberInputField(
                          label: 'Area_sqft',
                          controller: _areaSqftController,
                          isRequired: false,
                          allowDecimals: true,
                        ),                        const SizedBox(height: 16),
                        Consumer<AgentViewModel>(
                          builder: (context, viewModel, child) {
                            return DropdownField<int>(
                              label: 'Agent_id',
                              value: _agentIdValue,
                              items: viewModel.items.map((item) {
                                return DropdownMenuItem(
                                  value: item.id,
                                  child: Text(item.firstName.toString()),
                                );
                              }).toList(),
                              onChanged: (value) => setState(() => _agentIdValue = value),
                              isRequired: false,
                              hint: 'Select Agent_id',
                            );
                          },
                        ),
                        const SizedBox(height: 32),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => context.go('/property'),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                onPressed: _submitForm,
                                child: Text(widget.itemId == null ? 'Create Property' : 'Update Property'),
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
