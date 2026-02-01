import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../models/property.dart';

class ReservationPage extends StatefulWidget {
  final Property property;

  const ReservationPage({Key? key, required this.property}) : super(key: key);

  @override
  State<ReservationPage> createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _guestsController = TextEditingController(text: '1');
  DateTimeRange? _selectedRange;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _guestsController.dispose();
    super.dispose();
  }

  Future<void> _pickDateRange() async {
    final now = DateTime.now();
    final result = await showDateRangePicker(
      context: context,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: UrbinoColors.darkBlue),
          ),
          child: child!,
        );
      },
    );

    if (result != null) {
      setState(() => _selectedRange = result);
    }
  }

  void _submitReservation() {
    if (_formKey.currentState?.validate() ?? false) {
      // Here you would normally call your backend API
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Réservation confirmée'),
          content: Text('Merci ${_nameController.text}! Votre demande pour "${widget.property.title}" a été prise en compte.'),
          actions: [
            TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('OK')),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UrbinoColors.white,
      appBar: AppBar(
        backgroundColor: UrbinoColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: UrbinoColors.darkBlue),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Réservation', style: UrbinoTextStyles.heading2.copyWith(fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Property Summary
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: UrbinoColors.offWhite,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(widget.property.images.first, height: 70, width: 100, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.property.title, style: UrbinoTextStyles.bodyTextBold),
                        const SizedBox(height: 6),
                        Text(widget.property.location, style: UrbinoTextStyles.smallText),
                        const SizedBox(height: 6),
                        Text('€${widget.property.price}', style: UrbinoTextStyles.heading2.copyWith(color: UrbinoColors.darkBlue)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Form
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Vos informations', style: UrbinoTextStyles.heading2.copyWith(fontSize: 16)),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Nom complet'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Entrez votre nom' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(labelText: 'Email'),
                    validator: (v) => (v == null || !v.contains('@')) ? 'Entrez un email valide' : null,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _guestsController,
                          decoration: const InputDecoration(labelText: 'Nombre de personnes'),
                          keyboardType: TextInputType.number,
                          validator: (v) => (v == null || int.tryParse(v) == null || int.parse(v) < 1) ? 'Entrez un nombre valide' : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InkWell(
                          onTap: _pickDateRange,
                          child: InputDecorator(
                            decoration: const InputDecoration(labelText: 'Dates'),
                            child: Text(
                              _selectedRange == null
                                  ? 'Sélectionner'
                                  : '${_selectedRange!.start.day}/${_selectedRange!.start.month}/${_selectedRange!.start.year} - ${_selectedRange!.end.day}/${_selectedRange!.end.month}/${_selectedRange!.end.year}',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  TextFormField(
                    decoration: const InputDecoration(labelText: 'Demandes spéciales (optionnel)'),
                    maxLines: 3,
                  ),

                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Annuler'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _submitReservation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: UrbinoColors.darkBlue,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Confirmer la réservation'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
