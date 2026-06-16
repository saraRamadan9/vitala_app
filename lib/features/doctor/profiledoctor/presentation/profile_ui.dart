// ============================================================
//  PROFILE — UI / Design Layer
//  File: profile_ui.dart
//  Pure widgets — zero logic
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vitala_app/features/doctor/profiledoctor/controller/profile_logic.dart';

// ─── Colours (نفس الـ AppColors بتاعت المشروع) ───────────────
class AppColors {
  static const primary    = Color(0xFF1A3C8F);
  static const background = Color(0xFFF4F6FB);
  static const cardBg     = Color(0xFFFFFFFF);
  static const textDark   = Color(0xFF1C1C3A);
  static const textLight  = Color(0xFF8A8FA8);
  static const divider    = Color(0xFFE8EAF0);
  static const inputBg    = Color(0xFFF4F6FB);
  static const logoutBg   = Color(0xFFFFECEC);
  static const logoutText = Color(0xFFD0021B);
}

// ─── Text Styles ─────────────────────────────────────────────
class AppTextStyles {
  static const fieldLabel = TextStyle(
    fontSize: 11, fontWeight: FontWeight.w700,
    color: AppColors.textLight, letterSpacing: 0.8,
  );
  static const fieldText = TextStyle(
    fontSize: 14, color: AppColors.textDark,
  );
  static const hintText = TextStyle(
    fontSize: 14, color: AppColors.textLight,
  );
}

// ─── Root Screen ─────────────────────────────────────────────
class ProfiledoctorScreen extends StatefulWidget {
  const ProfiledoctorScreen({super.key});

  @override
  State<ProfiledoctorScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfiledoctorScreen> {
  late final ProfileController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = ProfileController(
      onStateChanged: () => setState(() {}),
      getContext: () => context,
    );
    _ctrl.loadProfile();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: _ctrl.isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary))
          : _ctrl.errorMessage != null
              ? _ErrorView(
                  message: _ctrl.errorMessage!,
                  onRetry: _ctrl.loadProfile,
                )
              : _buildBody(),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.cardBg,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded,
            color: AppColors.primary, size: 20),
        onPressed: () => Navigator.maybePop(context),
      ),
      title: const Text(
        'Profile',
        style: TextStyle(
          fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary,
        ),
      ),
      centerTitle: false,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 0.5, color: AppColors.divider),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _AvatarSection(
            avatarUrl: _ctrl.profileImage?.path,
            onTap:     _ctrl.onPickAvatar,
          ),
          const SizedBox(height: 28),
          _FieldLabel('FULL NAME'),
          const SizedBox(height: 6),
          _TextInput(
            controller:  _ctrl.nameController,
            hint:        'Dr. Jane Doe',
            icon:        Icons.person_outline,
            inputAction: TextInputAction.next,
          ),
          const SizedBox(height: 18),
          _FieldLabel('SPECIALTY'),
          const SizedBox(height: 6),
          _SpecialtyDropdown(
            value:    _ctrl.selectedSpecialty,
            items:    _ctrl.specialties,
            onChange: _ctrl.onSpecialtyChanged,
          ),
          const SizedBox(height: 18),
          _FieldLabel('YEARS OF EXPERIENCE'),
          const SizedBox(height: 6),
          _TextInput(
            controller:   _ctrl.experienceController,
            hint:         '10',
            icon:         Icons.workspace_premium_outlined,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            inputAction:  TextInputAction.next,
          ),
          const SizedBox(height: 18),
          _FieldLabel('BIO / PROFESSIONAL SUMMARY'),
          const SizedBox(height: 6),
          _BioInput(controller: _ctrl.bioController),
          const SizedBox(height: 32),
          _SaveButton(
            isSaving: _ctrl.isSaving,
            onTap:    _ctrl.onSave,
          ),
          const SizedBox(height: 12),
          _LogoutButton(onTap: _ctrl.onLogout),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ─── Avatar Section ───────────────────────────────────────────
class _AvatarSection extends StatelessWidget {
  final String? avatarUrl;
  final VoidCallback onTap;
  const _AvatarSection({required this.avatarUrl, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          CircleAvatar(
            radius: 52,
            backgroundColor: AppColors.divider,
            backgroundImage:
                avatarUrl != null ? NetworkImage(avatarUrl!) : null,
            child: avatarUrl == null
                ? const Icon(Icons.person, size: 52, color: AppColors.primary)
                : null,
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                width: 30, height: 30,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Field Label ─────────────────────────────────────────────
class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppTextStyles.fieldLabel);
  }
}

// ─── Text Input ───────────────────────────────────────────────
class _TextInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final TextInputAction inputAction;
  final List<TextInputFormatter>? inputFormatters;

  const _TextInput({
    required this.controller,
    required this.hint,
    required this.icon,
    this.keyboardType    = TextInputType.text,
    this.inputAction     = TextInputAction.done,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller:       controller,
      keyboardType:     keyboardType,
      textInputAction:  inputAction,
      inputFormatters:  inputFormatters,
      style:            AppTextStyles.fieldText,
      decoration: InputDecoration(
        hintText:        hint,
        hintStyle:       AppTextStyles.hintText,
        prefixIcon:      Icon(icon, size: 18, color: AppColors.textLight),
        filled:          true,
        fillColor:       AppColors.inputBg,
        contentPadding:  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border:          _border(),
        enabledBorder:   _border(),
        focusedBorder:   _border(focused: true),
      ),
    );
  }

  OutlineInputBorder _border({bool focused = false}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: focused ? AppColors.primary : AppColors.divider,
        width: focused ? 1.5 : 1,
      ),
    );
  }
}

// ─── Specialty Dropdown ───────────────────────────────────────
class _SpecialtyDropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final void Function(String?) onChange;

  const _SpecialtyDropdown({
    required this.value,
    required this.items,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.inputBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value:       value,
          isExpanded:  true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded,
              color: AppColors.textLight),
          style: AppTextStyles.fieldText,
          dropdownColor: AppColors.cardBg,
          borderRadius: BorderRadius.circular(12),
          items: items
              .map((s) => DropdownMenuItem(value: s, child: Text(s)))
              .toList(),
          onChanged: onChange,
        ),
      ),
    );
  }
}

// ─── Bio Input ────────────────────────────────────────────────
class _BioInput extends StatelessWidget {
  final TextEditingController controller;
  const _BioInput({required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller:  controller,
      maxLines:    4,
      style:       AppTextStyles.fieldText,
      decoration: InputDecoration(
        hintText: 'Briefly describe your medical expertise\nand approach to patient care...',
        hintStyle:      AppTextStyles.hintText,
        filled:         true,
        fillColor:      AppColors.inputBg,
        contentPadding: const EdgeInsets.all(16),
        border:         _border(),
        enabledBorder:  _border(),
        focusedBorder:  _border(focused: true),
      ),
    );
  }

  OutlineInputBorder _border({bool focused = false}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: focused ? AppColors.primary : AppColors.divider,
        width: focused ? 1.5 : 1,
      ),
    );
  }
}

// ─── Save Button ──────────────────────────────────────────────
class _SaveButton extends StatelessWidget {
  final bool isSaving;
  final VoidCallback onTap;
  const _SaveButton({required this.isSaving, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: isSaving ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.6),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
        child: isSaving
            ? const SizedBox(
                width: 22, height: 22,
                child: CircularProgressIndicator(
                  color: Colors.white, strokeWidth: 2.5))
            : const Text(
                'Complete Profile',
                style: TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }
}

// ─── Logout Button ────────────────────────────────────────────
class _LogoutButton extends StatelessWidget {
  final VoidCallback onTap;
  const _LogoutButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: const Icon(Icons.logout_rounded,
            color: AppColors.logoutText, size: 20),
        label: const Text(
          'Log Out',
          style: TextStyle(
            fontSize: 15, fontWeight: FontWeight.w700,
            color: AppColors.logoutText,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.logoutBg,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
      ),
    );
  }
}

// ─── Error View ───────────────────────────────────────────────
class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded,
                size: 48, color: AppColors.textLight),
            const SizedBox(height: 16),
            Text(message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: AppColors.textLight, fontSize: 14)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary),
              child: const Text('Retry',
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
