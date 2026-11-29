import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/models/skill.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/utils/auth_guard.dart';
import 'package:provider/provider.dart';

class SkillFormPage extends StatefulWidget {
  const SkillFormPage({super.key});

  @override
  State<SkillFormPage> createState() => _SkillFormPageState();
}

class _SkillFormPageState extends State<SkillFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _category = TextEditingController();
  final _proficiency = TextEditingController();
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _category.dispose();
    _proficiency.dispose();
    super.dispose();
  }

  Future<void> _saveSkill() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    if (!await ensureLoggedIn(context) || !mounted) return;
    final auth = context.read<AuthState>();
    final token = auth.token;
    if (token == null) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final proficiency = int.tryParse(_proficiency.text.trim());
      if (proficiency == null || proficiency < 1 || proficiency > 100) {
        setState(() => _error = 'Proficiency harus berupa angka 1 sampai 100.');
        return;
      }
      await context.read<ApiClient>().createSkill(
        Skill(
          name: _title.text.trim(),
          description: _description.text.trim(),
          category: _category.text.trim(),
          proficiencyLevel: proficiency,
        ),
        token: token,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Skill berhasil ditambahkan')),
      );
      _formKey.currentState!.reset();
    } on ApiException catch (error) {
      if (!mounted) return;
      if (error.statusCode == 401) {
        await auth.logout();
        _error = 'Sesi berakhir. Silakan login kembali.';
      } else {
        _error = 'Gagal menyimpan skill: ${error.message}';
      }
      setState(() {});
    } catch (_) {
      if (mounted) setState(() => _error = 'Tidak dapat terhubung ke server.');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  String? _requiredValidator(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label tidak boleh kosong.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Skill'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom + 16,
          ),
          child: Column(
            children: [
              _buildTextField(
                label: 'Name',
                hint: 'e.g. Flutter Development',
                controller: _title,
                validator: (value) => _requiredValidator(value, 'Name'),
              ),
              _buildTextField(
                label: 'Description',
                hint: 'Describe this skill',
                maxLines: 4,
                controller: _description,
                validator: (value) => _requiredValidator(value, 'Description'),
              ),
              _buildTextField(
                label: 'Category',
                hint: 'frontend, backend, design, or softskill',
                controller: _category,
                validator: (value) => _requiredValidator(value, 'Category'),
              ),
              _buildTextField(
                label: 'Proficiency (1-100)',
                hint: 'e.g. 80',
                controller: _proficiency,
                validator: (value) => _requiredValidator(value, 'Proficiency'),
              ),
              if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: ElevatedButton(
                  onPressed: _submitting ? null : _saveSkill,
                  child: _submitting
                      ? const CircularProgressIndicator()
                      : const Text('Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required FormFieldValidator<String> validator,
    TextEditingController? controller,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
        ),
        validator: validator,
      ),
    );
  }
}
