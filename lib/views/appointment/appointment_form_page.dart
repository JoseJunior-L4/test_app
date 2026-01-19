import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/appointment.dart';
import '../../viewmodels/appointment_viewmodel.dart';
import '../../widgets/form_fields/dropdown_field.dart';
import '../../widgets/form_fields/textarea_field.dart';
import '../../widgets/form_fields/date_picker_field.dart';
import '../../viewmodels/user_viewmodel.dart';
import '../../viewmodels/agent_viewmodel.dart';
import '../../viewmodels/property_viewmodel.dart';
import '../../drawer_navigation.dart';

class AppointmentFormPage extends StatefulWidget {
  final int? itemId;
  const AppointmentFormPage({super.key, this.itemId});

  @override
  State<AppointmentFormPage> createState() => _AppointmentFormPageState();
}

class _AppointmentFormPageState extends State<AppointmentFormPage> {
  final _formKey = GlobalKey<FormState>();

  int? _userIdValue;
  int? _agentIdValue;
  int? _propertyIdValue;
  final TextEditingController _messageController = TextEditingController();
  AppointmentStatus? _statusValue;
  DateTime? _scheduledDateValue;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().loadItems();
      context.read<AgentViewModel>().loadItems();
      context.read<PropertyViewModel>().loadItems();
      if (widget.itemId != null) {
        _loadItem();
      }
    });
  }

  Future<void> _loadItem() async {
    final viewModel = context.read<AppointmentViewModel>();
    final item = await viewModel.getItemById(widget.itemId!);
    if (item != null && mounted) {
      setState(() {
        _userIdValue = item.userId;
        _agentIdValue = item.agentId;
        _propertyIdValue = item.propertyId;
        _messageController.text = item.message.toString();
        _statusValue = item.status!;
        _scheduledDateValue = item.scheduledDate!;
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final viewModel = context.read<AppointmentViewModel>();
    final item = Appointment(
      id: widget.itemId ?? 0,
      userId: _userIdValue,
      agentId: _agentIdValue,
      propertyId: _propertyIdValue,
      message: _messageController.text,
      status: _statusValue,
      scheduledDate: _scheduledDateValue,
    );

    bool success;
    Appointment? savedItem;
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
        context.go('/appointment');
      }
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppointmentViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          drawer: AppDrawer(),
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.inventory_2, size: 20),
            const SizedBox(width: 8),
            Text(widget.itemId == null ? 'Add Appointment' : 'Edit Appointment'),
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
                          widget.itemId == null ? 'Create New Appointment' : 'Update Appointment',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.itemId == null 
                              ? 'Fill in the information below to create a new appointment.'
                              : 'Update the information below to modify this appointment.',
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
                        ),                        const SizedBox(height: 16),
                        TextAreaField(
                          label: 'Message',
                          controller: _messageController,
                          isRequired: false,
                          maxLines: 4,
                        ),                        const SizedBox(height: 16),
                        DropdownField<AppointmentStatus>(
                          label: 'Status',
                          value: _statusValue,
                          items: AppointmentStatus.values.map((value) {
                            return DropdownMenuItem(
                              value: value,
                              child: Text(value.toString().split('.').last),
                            );
                          }).toList(),
                          onChanged: (value) => setState(() => _statusValue = value),
                          isRequired: false,
                          hint: 'Select Status',
                        ),                        const SizedBox(height: 16),
                        DatePickerField(
                          label: 'Scheduled_date',
                          value: _scheduledDateValue,
                          onChanged: (date) => setState(() => _scheduledDateValue = date),
                          isRequired: false,
                        ),
                        const SizedBox(height: 32),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => context.go('/appointment'),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                onPressed: _submitForm,
                                child: Text(widget.itemId == null ? 'Create Appointment' : 'Update Appointment'),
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
