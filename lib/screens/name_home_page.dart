import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../widgets/error_banner.dart';
import '../widgets/home_header.dart';
import '../widgets/name_form_card.dart';
import '../widgets/welcome_card.dart';

class NameHomePage extends StatefulWidget {
  const NameHomePage({super.key});

  @override
  State<NameHomePage> createState() => _NameHomePageState();
}

class _NameHomePageState extends State<NameHomePage> {
  static const _nameKey = 'user_name';

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  String? _savedName;
  String? _errorMessage;
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isEditing = true;

  @override
  void initState() {
    super.initState();
    loadName();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> loadName() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final preferences = await SharedPreferences.getInstance();
      final name = preferences.getString(_nameKey);
      if (!mounted) return;

      setState(() {
        _savedName = name;
        _nameController.text = name ?? '';
        _isEditing = name == null;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Nama gagal dimuat. Silakan coba lagi.';
      });
    }
  }

  Future<void> saveName() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _nameController.text.trim();
    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      final preferences = await SharedPreferences.getInstance();
      final saved = await preferences.setString(_nameKey, name);
      if (!saved) {
        throw StateError('SharedPreferences tidak berhasil menyimpan nama.');
      }
      if (!mounted) return;

      setState(() {
        _savedName = name;
        _nameController.text = name;
        _isEditing = false;
        _isSaving = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _errorMessage = 'Nama gagal disimpan. Silakan coba lagi.';
      });
    }
  }

  Future<void> deleteName() async {
    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      final preferences = await SharedPreferences.getInstance();
      final removed = await preferences.remove(_nameKey);
      if (!removed) {
        throw StateError('SharedPreferences tidak berhasil menghapus nama.');
      }
      if (!mounted) return;

      setState(() {
        _savedName = null;
        _nameController.clear();
        _isEditing = true;
        _isSaving = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _errorMessage = 'Nama gagal dihapus. Silakan coba lagi.';
      });
    }
  }

  void _startEditing() {
    setState(() {
      _nameController.text = _savedName ?? '';
      _isEditing = true;
      _errorMessage = null;
    });
  }

  void _cancelEditing() {
    setState(() {
      _nameController.text = _savedName ?? '';
      _isEditing = false;
      _errorMessage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasSavedName = _savedName != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tugas 8',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: false,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: _isLoading
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(48),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const HomeHeader(),
                        const SizedBox(height: 28),
                        if (_errorMessage != null) ...[
                          ErrorBanner(
                            message: _errorMessage!,
                            onRetry: loadName,
                          ),
                          const SizedBox(height: 16),
                        ],
                        if (_isEditing)
                          NameFormCard(
                            formKey: _formKey,
                            controller: _nameController,
                            hasSavedName: hasSavedName,
                            isSaving: _isSaving,
                            onSave: saveName,
                            onCancel: _cancelEditing,
                          )
                        else
                          WelcomeCard(
                            name: _savedName!,
                            isSaving: _isSaving,
                            onEdit: _startEditing,
                            onDelete: deleteName,
                          ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
