import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:TradeZentrum/src/core/theme/app_colors.dart';
import '../utils/text_styles.dart';
import '../../domain/entities/task.dart';
import '../providers/task_providers.dart';

class CreateTaskPage extends ConsumerStatefulWidget {
  const CreateTaskPage({Key? key}) : super(key: key);

  @override
  ConsumerState<CreateTaskPage> createState() => _CreateTaskPageState();
}

class _CreateTaskPageState extends ConsumerState<CreateTaskPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _pickupLocationController;
  late TextEditingController _deliveryLocationController;
  late TextEditingController _notesController;
  late TextEditingController _pickupLatController;
  late TextEditingController _pickupLngController;
  late TextEditingController _deliveryLatController;
  late TextEditingController _deliveryLngController;

  TaskType _selectedType = TaskType.both;
  bool _isPriority = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _pickupLocationController = TextEditingController();
    _deliveryLocationController = TextEditingController();
    _notesController = TextEditingController();
    _pickupLatController = TextEditingController();
    _pickupLngController = TextEditingController();
    _deliveryLatController = TextEditingController();
    _deliveryLngController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _pickupLocationController.dispose();
    _deliveryLocationController.dispose();
    _notesController.dispose();
    _pickupLatController.dispose();
    _pickupLngController.dispose();
    _deliveryLatController.dispose();
    _deliveryLngController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(taskNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Task'),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Get.back(),
        ),
      ),
      body: state.when(
        idle: () => _buildForm(),
        loading: () => const Center(child: CircularProgressIndicator()),
        taskCreated: (_) => _buildSuccessState(),
        tasksLoaded: (_) => _buildForm(),
        taskLoaded: (_) => _buildForm(),
        taskUpdated: (_) => _buildForm(),
        taskStarted: (_) => _buildForm(),
        taskCompleted: (_) => _buildForm(),
        taskCancelled: (_) => _buildForm(),
        taskDeleted: () => _buildForm(),
        error: (message) => _buildErrorState(message),
        validationError: (message) => _buildValidationErrorState(message),
      ),
    );
  }

  Widget _buildForm() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Task Details',
                style: AppTextStyles.heading3.copyWith(
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                decoration: _buildInputDecoration('Title'),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Title is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                decoration: _buildInputDecoration('Description'),
                maxLines: 4,
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Description is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<TaskType>(
                value: _selectedType,
                decoration: _buildInputDecoration('Task Type'),
                items: TaskType.values
                    .map((type) => DropdownMenuItem(
                          value: type,
                          child: Text(type.name.toUpperCase()),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedType = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                title: const Text('High Priority'),
                value: _isPriority,
                onChanged: (value) {
                  setState(() => _isPriority = value ?? false);
                },
              ),
              const SizedBox(height: 24),
              Text(
                'Pickup Location',
                style: AppTextStyles.heading3.copyWith(
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pickupLocationController,
                decoration: _buildInputDecoration('Pickup Address'),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Pickup address is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _pickupLatController,
                      decoration: _buildInputDecoration('Latitude'),
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Required';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _pickupLngController,
                      decoration: _buildInputDecoration('Longitude'),
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Required';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Delivery Location',
                style: AppTextStyles.heading3.copyWith(
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _deliveryLocationController,
                decoration: _buildInputDecoration('Delivery Address'),
                validator: (value) {
                  if (value?.isEmpty ?? true) {
                    return 'Delivery address is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _deliveryLatController,
                      decoration: _buildInputDecoration('Latitude'),
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Required';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _deliveryLngController,
                      decoration: _buildInputDecoration('Longitude'),
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Required';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                decoration: _buildInputDecoration('Additional Notes'),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleCreateTask,
                  child: const Text('Create Task'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleCreateTask() {
    if (_formKey.currentState?.validate() ?? false) {
      try {
        final pickupLat = double.parse(_pickupLatController.text);
        final pickupLng = double.parse(_pickupLngController.text);
        final deliveryLat = double.parse(_deliveryLatController.text);
        final deliveryLng = double.parse(_deliveryLngController.text);

        ref.read(taskNotifierProvider.notifier).createTask(
              title: _titleController.text,
              description: _descriptionController.text,
              type: _selectedType,
              pickupLocation: _pickupLocationController.text,
              deliveryLocation: _deliveryLocationController.text,
              pickupLatitude: pickupLat,
              pickupLongitude: pickupLng,
              deliveryLatitude: deliveryLat,
              deliveryLongitude: deliveryLng,
              isPriority: _isPriority,
              notes:
                  _notesController.text.isEmpty ? null : _notesController.text,
            );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Invalid coordinates: ${e.toString()}')),
        );
      }
    }
  }

  InputDecoration _buildInputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    );
  }

  Widget _buildSuccessState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 64,
            color: Colors.green[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Task Created Successfully',
            style: AppTextStyles.heading3.copyWith(
              color: Colors.green[700],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Back to Tasks'),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Error',
            style: AppTextStyles.heading3.copyWith(
              color: Colors.red[700],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              setState(() {});
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildValidationErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.warning_outlined,
            size: 64,
            color: Colors.amber[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Validation Error',
            style: AppTextStyles.heading3.copyWith(
              color: Colors.amber[700],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
