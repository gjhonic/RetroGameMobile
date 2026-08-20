import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/config/app_config.dart';
import '../../auth/domain/public_user.dart';
import '../data/profile_repository.dart';

/// Настройки профиля: аватар и смена пароля — GET/PATCH/POST
/// `/api/cabinet/profile...` (JWT, ROLE_USER).
class ProfileSettingsScreen extends ConsumerStatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  ConsumerState<ProfileSettingsScreen> createState() =>
      _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends ConsumerState<ProfileSettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isSubmittingPassword = false;
  bool _isUploadingAvatar = false;
  Map<String, String> _passwordFieldErrors = {};

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _clearPasswordFieldError(String field) {
    if (_passwordFieldErrors.containsKey(field)) {
      setState(
        () => _passwordFieldErrors = {..._passwordFieldErrors}..remove(field),
      );
    }
  }

  Future<void> _pickAndUploadAvatar() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) {
      return;
    }

    // Бэкенд требует JPG/PNG не больше 400×400px и 2 МБ — обрезаем сразу под
    // это ограничение, круглая рамка соответствует тому, как аватар потом
    // отображается (CircleAvatar).
    final cropped = await ImageCropper().cropImage(
      sourcePath: picked.path,
      maxWidth: 400,
      maxHeight: 400,
      compressFormat: ImageCompressFormat.jpg,
      compressQuality: 90,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Обрезка аватара',
          cropStyle: CropStyle.circle,
          lockAspectRatio: true,
        ),
        IOSUiSettings(
          title: 'Обрезка аватара',
          cropStyle: CropStyle.circle,
          aspectRatioLockEnabled: true,
          resetAspectRatioEnabled: false,
        ),
      ],
    );
    if (cropped == null) {
      return;
    }

    setState(() => _isUploadingAvatar = true);
    try {
      final updated = await ref
          .read(profileApiProvider)
          .uploadAvatar(cropped.path);
      // Имя файла аватара на бэкенде не меняется (id.jpg), поэтому URL тот
      // же — без сброса кэша `cached_network_image` продолжит показывать
      // старую картинку по этому URL.
      final avatarUrl = AppConfig.resolveMediaUrl(updated.avatarUrl);
      if (avatarUrl != null) {
        await CachedNetworkImage.evictFromCache(avatarUrl);
      }
      ref.invalidate(profileProvider);
    } on DioException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(_avatarErrorMessage(error))));
      }
    } finally {
      if (mounted) {
        setState(() => _isUploadingAvatar = false);
      }
    }
  }

  String _avatarErrorMessage(DioException error) {
    final errors = (error.response?.data as Map?)?['errors'] as Map?;
    final fileErrors = errors?['file'] as List?;
    if (fileErrors != null && fileErrors.isNotEmpty) {
      return fileErrors.first as String;
    }
    return 'Не удалось загрузить аватар.';
  }

  Future<void> _submitPasswordChange() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSubmittingPassword = true;
      _passwordFieldErrors = {};
    });

    try {
      await ref
          .read(profileApiProvider)
          .changePassword(
            currentPassword: _currentPasswordController.text,
            newPassword: _newPasswordController.text,
          );
      _currentPasswordController.clear();
      _newPasswordController.clear();
      _confirmPasswordController.clear();
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Пароль изменён.')));
      }
    } on DioException catch (error) {
      if (error.response?.statusCode == 422) {
        final errors = (error.response?.data as Map?)?['errors'] as Map?;
        setState(() {
          _passwordFieldErrors = {
            if (errors != null)
              for (final entry in errors.entries)
                entry.key as String: (entry.value as List).first as String,
          };
        });
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Не удалось сменить пароль. Проверьте соединение.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmittingPassword = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Настройки профиля')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: _AvatarPicker(
              avatarUrl: AppConfig.resolveMediaUrl(profile.value?.avatarUrl),
              isUploading: _isUploadingAvatar,
              onTap: _pickAndUploadAvatar,
            ),
          ),
          if (profile.hasValue) ...[
            const SizedBox(height: 12),
            Center(
              child: Column(
                children: [
                  Text(
                    profile.value!.displayName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    profile.value!.email,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
          if (profile.hasError) ...[
            const SizedBox(height: 12),
            Center(child: Text(profile.error.toString())),
          ],
          const SizedBox(height: 28),
          Text('Смена пароля', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 12),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _currentPasswordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Текущий пароль',
                    errorText: _passwordFieldErrors['currentPassword'],
                  ),
                  onChanged: (_) => _clearPasswordFieldError('currentPassword'),
                  validator: (value) => (value == null || value.isEmpty)
                      ? 'Введите текущий пароль'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _newPasswordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Новый пароль',
                    errorText: _passwordFieldErrors['newPassword'],
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                  onChanged: (_) => _clearPasswordFieldError('newPassword'),
                  validator: (value) => (value == null || value.length < 8)
                      ? 'Не короче 8 символов'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: _obscurePassword,
                  decoration: const InputDecoration(
                    labelText: 'Повторите новый пароль',
                  ),
                  validator: (value) => value != _newPasswordController.text
                      ? 'Пароли не совпадают'
                      : null,
                  onFieldSubmitted: (_) => _submitPasswordChange(),
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _isSubmittingPassword
                      ? null
                      : _submitPasswordChange,
                  child: _isSubmittingPassword
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Сменить пароль'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarPicker extends StatelessWidget {
  const _AvatarPicker({
    required this.avatarUrl,
    required this.isUploading,
    required this.onTap,
  });

  final String? avatarUrl;
  final bool isUploading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: isUploading ? null : onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircleAvatar(
            radius: 48,
            backgroundColor: colorScheme.surfaceContainerHighest,
            backgroundImage: avatarUrl != null
                ? CachedNetworkImageProvider(avatarUrl!)
                : null,
            child: avatarUrl == null
                ? Icon(
                    Icons.person_rounded,
                    size: 48,
                    color: colorScheme.onSurfaceVariant,
                  )
                : null,
          ),
          if (isUploading)
            const CircularProgressIndicator()
          else
            Positioned(
              right: 0,
              bottom: 0,
              child: CircleAvatar(
                radius: 16,
                backgroundColor: colorScheme.primary,
                child: Icon(
                  Icons.camera_alt_rounded,
                  size: 16,
                  color: colorScheme.onPrimary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
