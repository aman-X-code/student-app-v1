import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart'; // Import the file picker package
import 'package:dotted_border/dotted_border.dart'; // Import the dotted border package

class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({super.key});

  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  final _formKey = GlobalKey<FormState>();
  final _subjectController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedType;
  // This will now hold the result from the file picker
  PlatformFile? _attachedFile;
  bool _isLoading = false;

  final List<String> _ticketTypes = [
    'Academic Support',
    'Technical Support',
    'Fee-related Query',
    'General Inquiry'
  ];

  @override
  void dispose() {
    _subjectController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // --- UPDATED FILE PICKER LOGIC ---
  void _pickFile() async {
    // This now uses the package to open the device's file picker
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        _attachedFile = result.files.single;
      });
    } else {
      // User canceled the picker
    }
  }

  void _submitTicket() {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulate network request
      Future.delayed(const Duration(seconds: 2), () {
        if (!mounted) return;

        setState(() => _isLoading = false);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Support ticket created successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Support Request'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Ticket Type Dropdown (unchanged)
              _buildLabel('Type*'),
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                hint: const Text('Select Type'),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                items: _ticketTypes.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedType = newValue;
                  });
                },
                validator: (value) =>
                    value == null ? 'Please select a ticket type' : null,
              ),
              const SizedBox(height: 24),

              // Subject Field (unchanged)
              _buildLabel('Subject*'),
              TextFormField(
                controller: _subjectController,
                decoration: const InputDecoration(
                  hintText: 'Enter the subject...',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => (value == null || value.isEmpty)
                    ? 'Please enter a subject'
                    : null,
              ),
              const SizedBox(height: 24),

              // Description Field (unchanged)
              _buildLabel('Description*'),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  hintText: 'Enter the description...',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
                validator: (value) => (value == null || value.isEmpty)
                    ? 'Please enter a description'
                    : null,
              ),
              const SizedBox(height: 24),

              // --- NEW, REDESIGNED ATTACHMENT FIELD ---
              _buildLabel('Attach file (optional)'),
              _buildFilePicker(),
              const SizedBox(height: 40),

              // Submit Button (unchanged)
              ElevatedButton(
                onPressed: _isLoading ? null : _submitTicket,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 3),
                      )
                    : const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('SEND'),
                          SizedBox(width: 8),
                          Icon(Icons.send_rounded, size: 18),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  // --- NEW WIDGET FOR THE FILE PICKER UI ---
  Widget _buildFilePicker() {
    final theme = Theme.of(context);

    // If a file is already chosen, show its name and a remove button
    if (_attachedFile != null) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
              color: theme.colorScheme.outline.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Icon(Icons.attach_file, color: theme.colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _attachedFile!.name,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                setState(() {
                  _attachedFile = null;
                });
              },
            ),
          ],
        ),
      );
    }

    // Otherwise, show the dashed dropzone
    return GestureDetector(
      onTap: _pickFile,
      child: DottedBorder(
        color: theme.colorScheme.outline.withValues(alpha: 0.6),
        strokeWidth: 1.5,
        dashPattern: const [6, 4],
        borderType: BorderType.RRect,
        radius: const Radius.circular(8),
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.cloud_upload_outlined, size: 32, color: Colors.grey),
                SizedBox(height: 8),
                Text(
                  'Tap to choose a file',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
