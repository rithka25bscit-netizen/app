import 'package:flutter/material.dart';

import '../models/user_profile.dart';
import '../services/auth_service.dart';

/// Profile management page allowing users to view and update personal info.
class ProfilePage extends StatefulWidget {
  const ProfilePage({
    super.key,
    required this.authService,
    required this.user,
  });

  final AuthService authService;
  final UserProfile user;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const _roles = ['Community Member', 'Food Donor', 'Food Receiver'];
  static const _dietOptions = ['Veg', 'Vegan', 'Halal', 'Gluten-Free', 'High-Protein'];
  static const _allergenOptions = ['Nuts', 'Dairy', 'Gluten', 'Soy'];
  static const _themeModes = ['system', 'light', 'dark'];

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _areaController;

  late String _selectedRole;
  late String _selectedThemeMode;
  late Set<String> _selectedDiets;
  late Set<String> _selectedAllergens;
  bool _saving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.fullName);
    _areaController = TextEditingController(text: widget.user.areaLabel);
    _selectedRole = widget.user.primaryRole;
    _selectedThemeMode = widget.user.themeMode;
    _selectedDiets = widget.user.dietaryPreferences.toSet();
    _selectedAllergens = widget.user.allergenExclusions.toSet();
  }

  @override
  void didUpdateWidget(covariant ProfilePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.user.id != widget.user.id) {
      _nameController.text = widget.user.fullName;
      _areaController.text = widget.user.areaLabel;
      _selectedRole = widget.user.primaryRole;
      _selectedThemeMode = widget.user.themeMode;
      _selectedDiets = widget.user.dietaryPreferences.toSet();
      _selectedAllergens = widget.user.allergenExclusions.toSet();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _areaController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _errorMessage = null;
    });

    try {
      await widget.authService.updateProfile(
        fullName: _nameController.text,
        areaLabel: _areaController.text,
        primaryRole: _selectedRole,
        dietaryPreferences: _selectedDiets.toList(),
        allergenExclusions: _selectedAllergens.toList(),
        themeMode: _selectedThemeMode,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully.')),
      );
    } on AuthException catch (err) {
      if (!mounted) return;
      setState(() => _errorMessage = err.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Settings'),
        actions: [
          TextButton.icon(
            onPressed: widget.authService.signOut,
            icon: const Icon(Icons.logout),
            label: const Text('Sign Out'),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: theme.colorScheme.outlineVariant),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 26,
                            backgroundColor: theme.colorScheme.primaryContainer,
                            child: Text(
                              widget.user.fullName.isNotEmpty
                                  ? widget.user.fullName[0].toUpperCase()
                                  : 'M',
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.user.fullName,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  widget.user.email,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => v == null || v.trim().length < 2
                        ? 'Enter at least 2 characters.'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _areaController,
                    decoration: const InputDecoration(
                      labelText: 'Neighborhood / Campus Area',
                      prefixIcon: Icon(Icons.location_on_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Area label is required.'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Text('Primary Role', style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _roles.map((role) {
                      return ChoiceChip(
                        label: Text(role),
                        selected: _selectedRole == role,
                        onSelected: (_) => setState(() => _selectedRole = role),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Dietary Preferences', style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _dietOptions.map((diet) {
                      return FilterChip(
                        label: Text(diet),
                        selected: _selectedDiets.contains(diet),
                        onSelected: (val) => setState(() {
                          val
                              ? _selectedDiets.add(diet)
                              : _selectedDiets.remove(diet);
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Allergens to Avoid', style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _allergenOptions.map((allergen) {
                      return FilterChip(
                        label: Text(allergen),
                        selected: _selectedAllergens.contains(allergen),
                        onSelected: (val) => setState(() {
                          val
                              ? _selectedAllergens.add(allergen)
                              : _selectedAllergens.remove(allergen);
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text('Appearance Theme', style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  SegmentedButton<String>(
                    segments: _themeModes
                        .map((m) => ButtonSegment(
                              value: m,
                              label: Text(m[0].toUpperCase() + m.substring(1)),
                            ))
                        .toList(),
                    selected: {_selectedThemeMode},
                    onSelectionChanged: (val) =>
                        setState(() => _selectedThemeMode = val.first),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _errorMessage!,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _saving ? null : _save,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: _saving
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Save Changes'),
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
