import 'package:flutter/material.dart';

class FormsPage extends StatefulWidget {
  const FormsPage({Key? key}) : super(key: key);

  @override
  State<FormsPage> createState() => _FormsPageState();
}

class _FormsPageState extends State<FormsPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  
  String _selectedCountry = 'United States';
  String _selectedService = 'Consulting';
  bool _agreeToTerms = false;
  bool _subscribeNewsletter = true;
  double _budget = 5000;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Forms',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          _buildContactForm(context),
        ],
      ),
    );
  }

  Widget _buildContactForm(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Contact Form',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 24),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 600;
                  return isWide
                    ? Row(
                        children: [
                          Expanded(child: _buildNameField()),
                          const SizedBox(width: 16),
                          Expanded(child: _buildEmailField()),
                        ],
                      )
                    : Column(
                        children: [
                          _buildNameField(),
                          const SizedBox(height: 16),
                          _buildEmailField(),
                        ],
                      );
                },
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 600;
                  return isWide
                    ? Row(
                        children: [
                          Expanded(child: _buildPhoneField()),
                          const SizedBox(width: 16),
                          Expanded(child: _buildCountryDropdown()),
                        ],
                      )
                    : Column(
                        children: [
                          _buildPhoneField(),
                          const SizedBox(height: 16),
                          _buildCountryDropdown(),
                        ],
                      );
                },
              ),
              const SizedBox(height: 16),
              _buildServiceDropdown(),
              const SizedBox(height: 16),
              _buildBudgetSlider(),
              const SizedBox(height: 16),
              _buildMessageField(),
              const SizedBox(height: 24),
              _buildCheckboxes(),
              const SizedBox(height: 24),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      decoration: const InputDecoration(
        labelText: 'Full Name *',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.person),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your name';
        }
        return null;
      },
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      decoration: const InputDecoration(
        labelText: 'Email Address *',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.email),
      ),
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email';
        }
        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}').hasMatch(value)) {
          return 'Please enter a valid email';
        }
        return null;
      },
    );
  }

  Widget _buildPhoneField() {
    return TextFormField(
      controller: _phoneController,
      decoration: const InputDecoration(
        labelText: 'Phone Number',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.phone),
      ),
      keyboardType: TextInputType.phone,
    );
  }

  Widget _buildCountryDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedCountry,
      decoration: const InputDecoration(
        labelText: 'Country',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.public),
      ),
      items: ['United States', 'Canada', 'United Kingdom', 'Germany', 'France', 'Australia']
          .map((country) => DropdownMenuItem(
                value: country,
                child: Text(country),
              ))
          .toList(),
      onChanged: (value) => setState(() => _selectedCountry = value!),
    );
  }

  Widget _buildServiceDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedService,
      decoration: const InputDecoration(
        labelText: 'Service Required *',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.work),
      ),
      items: ['Consulting', 'Development', 'Design', 'Marketing', 'Support']
          .map((service) => DropdownMenuItem(
                value: service,
                child: Text(service),
              ))
          .toList(),
      onChanged: (value) => setState(() => _selectedService = value!),
    );
  }

  Widget _buildBudgetSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Budget Range: \${_budget.toStringAsFixed(0)}',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Slider(
          value: _budget,
          min: 1000,
          max: 50000,
          divisions: 49,
          label: '\${_budget.toStringAsFixed(0)}',
          onChanged: (value) => setState(() => _budget = value),
        ),
      ],
    );
  }

  Widget _buildMessageField() {
    return TextFormField(
      controller: _messageController,
      maxLines: 4,
      decoration: const InputDecoration(
        labelText: 'Message *',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.message),
        alignLabelWithHint: true,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your message';
        }
        return null;
      },
    );
  }

  Widget _buildCheckboxes() {
    return Column(
      children: [
        CheckboxListTile(
          title: const Text('I agree to the Terms of Service and Privacy Policy *'),
          value: _agreeToTerms,
          onChanged: (value) => setState(() => _agreeToTerms = value!),
          controlAffinity: ListTileControlAffinity.leading,
        ),
        CheckboxListTile(
          title: const Text('Subscribe to our newsletter for updates'),
          value: _subscribeNewsletter,
          onChanged: (value) => setState(() => _subscribeNewsletter = value!),
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _agreeToTerms ? _submitForm : null,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: const Text('Submit Form'),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Show success dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Success!'),
          content: const Text('Your form has been submitted successfully.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _resetForm();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _messageController.clear();
    setState(() {
      _selectedCountry = 'United States';
      _selectedService = 'Consulting';
      _agreeToTerms = false;
      _subscribeNewsletter = true;
      _budget = 5000;
    });
  }
}