import 'package:flutter/material.dart';
import '../models/event_item.dart';
import '../models/registration_ticket.dart';

class EventRegistrationScreen extends StatefulWidget {
  final EventItem event;

  const EventRegistrationScreen({super.key, required this.event});

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState extends State<EventRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _nimController = TextEditingController();
  final _emailController = TextEditingController();
  final _whatsappController = TextEditingController();
  final _donationController = TextEditingController(text: '0');

  String _participantType = 'Mahasiswa';
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 7));
  String _kitPackage = 'Standard Kit';
  bool _agreedToRules = false;
  bool _isSubmitting = false;

  final List<String> _participantTypes = const [
    'Mahasiswa',
    'Dosen / Umum',
    'Komunitas',
  ];

  final List<String> _kitPackages = const [
    'Standard Kit',
    'Pro Kit + Merch',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _whatsappController.dispose();
    _donationController.dispose();
    super.dispose();
  }

  int get _kitExtraCost => _kitPackage == 'Pro Kit + Merch' ? 25000 : 0;

  int get _parsedDonation {
    final raw = int.tryParse(_donationController.text.trim()) ?? 0;
    return raw < 0 ? 0 : raw;
  }

  int get _totalFee => widget.event.baseFee + _kitExtraCost + _parsedDonation;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate.isBefore(now) ? now : _selectedDate,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}';
  }

  Future<void> _submitForm() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    if (!_agreedToRules) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap setujui tata tertib acara terlebih dahulu.'),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;
    final ticket = RegistrationTicket(
      ticketCode: 'TKT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      eventId: widget.event.id,
      eventTitle: widget.event.title,
      category: widget.event.category,
      fullName: _nameController.text.trim(),
      nim: _nimController.text.trim(),
      email: _emailController.text.trim(),
      whatsapp: _whatsappController.text.trim(),
      participantType: _participantType,
      attendanceDate: _selectedDate,
      kitPackage: _kitPackage,
      donationAmount: _parsedDonation,
      totalFee: _totalFee,
      agreedToRules: _agreedToRules,
    );

    setState(() => _isSubmitting = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Pendaftaran berhasil! Tiket ${ticket.ticketCode} terbit.'),
      ),
    );
    Navigator.pop(context, ticket);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pendaftaran Tiket'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.event.category.toUpperCase(),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.event.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('Biaya dasar: Rp ${widget.event.baseFee}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Lengkap',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama lengkap wajib diisi';
                }
                if (value.trim().length < 3) {
                  return 'Nama minimal 3 karakter';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nimController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'NIM / Nomor Identitas',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.badge_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'NIM wajib diisi';
                }
                if (value.trim().length < 5) {
                  return 'NIM minimal 5 digit';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email Aktif',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: (value) {
                final text = value?.trim() ?? '';
                if (text.isEmpty) {
                  return 'Email wajib diisi';
                }
                if (!text.contains('@') || !text.contains('.')) {
                  return 'Format email tidak valid';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _whatsappController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Nomor WhatsApp',
                hintText: '08xxxxxxxxxx',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: (value) {
                final digits = (value ?? '').replaceAll(RegExp(r'[^0-9]'), '');
                if (digits.isEmpty) {
                  return 'Nomor WhatsApp wajib diisi';
                }
                if (digits.length < 9 || digits.length > 15) {
                  return 'Nomor WhatsApp harus 9-15 digit';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _participantType,
              decoration: const InputDecoration(
                labelText: 'Tipe Peserta',
                border: OutlineInputBorder(),
              ),
              items: _participantTypes
                  .map((type) => DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      ))
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _participantType = val);
              },
            ),
            const SizedBox(height: 12),
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: theme.colorScheme.outline),
              ),
              leading: const Icon(Icons.calendar_today_outlined),
              title: const Text('Tanggal Kehadiran'),
              subtitle: Text(_formatDate(_selectedDate)),
              trailing: const Text('Pilih'),
              onTap: _pickDate,
            ),
            const SizedBox(height: 16),
            Text(
              'Paket Seminar Kit',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            RadioGroup<String>(
              groupValue: _kitPackage,
              onChanged: (val) {
                if (val != null) setState(() => _kitPackage = val);
              },
              child: Column(
                children: _kitPackages.map((kit) {
                  return RadioListTile<String>(
                    value: kit,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      kit == 'Pro Kit + Merch'
                          ? '$kit (+Rp 25.000)'
                          : '$kit (Termasuk)',
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _donationController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Donasi Sukarela (Rp)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.volunteer_activism_outlined),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 10),
            CheckboxListTile(
              value: _agreedToRules,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text(
                'Saya menyetujui tata tertib peserta NusaEvent Hub.',
              ),
              onChanged: (val) {
                setState(() => _agreedToRules = val ?? false);
              },
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Pembayaran',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Rp $_totalFee',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 48,
              child: FilledButton(
                onPressed: _isSubmitting ? null : _submitForm,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : const Text('Konfirmasi Pendaftaran'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}