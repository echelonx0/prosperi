// lib/features/vouchers/presentation/screens/create_voucher_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../utilities/prosperi_theme.dart';
import '../providers/voucher_notifiers.dart';
import '../../domain/models/voucher_creation_params.dart';

class CreateVoucherScreen extends ConsumerStatefulWidget {
  const CreateVoucherScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CreateVoucherScreen> createState() =>
      _CreateVoucherScreenState();
}

class _CreateVoucherScreenState extends ConsumerState<CreateVoucherScreen> {
  final _formKey = GlobalKey<FormState>();
  final _valueController = TextEditingController();
  final _merchantNameController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _expiryDate = DateTime.now().add(Duration(days: 365));

  @override
  void dispose() {
    _valueController.dispose();
    _merchantNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final createState = ref.watch(createVoucherProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Create Voucher'),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _valueController,
                decoration: AppTheme.inputDecoration('Value (\$)'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a value';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  if (double.parse(value) <= 0) {
                    return 'Value must be greater than 0';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _merchantNameController,
                decoration:
                    AppTheme.inputDecoration('Merchant Name (optional)'),
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: AppTheme.inputDecoration('Description (optional)'),
                maxLines: 3,
              ),
              SizedBox(height: 16),
              InkWell(
                onTap: () => _selectExpiryDate(context),
                child: InputDecorator(
                  decoration: AppTheme.inputDecoration('Expiry Date'),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_expiryDate.day}/${_expiryDate.month}/${_expiryDate.year}',
                      ),
                      Icon(Icons.calendar_today),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 32),
              if (createState.failure != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    'Error: ${createState.failure!.message}',
                    style: TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: AppTheme.primaryColor,
                ),
                onPressed:
                    createState.isLoading ? null : () => _createVoucher(),
                child: createState.isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text('Create Voucher'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectExpiryDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _expiryDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(Duration(days: 3650)),
    );

    if (picked != null && picked != _expiryDate) {
      setState(() {
        _expiryDate = picked;
      });
    }
  }

  void _createVoucher() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final value = double.parse(_valueController.text);
    final merchantName = _merchantNameController.text.isEmpty
        ? null
        : _merchantNameController.text;
    final description = _descriptionController.text.isEmpty
        ? null
        : _descriptionController.text;

    // In a real app, you'd get the issuer address from your auth system
    const issuerAddress = 'YOUR_ISSUER_ADDRESS';

    final params = VoucherCreationParams(
      value: value,
      expiryDate: _expiryDate,
      issuerAddress: issuerAddress,
      merchantName: merchantName,
      description: description,
    );

    ref.read(createVoucherProvider.notifier).createVoucher(params);
  }
}
