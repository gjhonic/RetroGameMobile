import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_client.dart';
import '../../auth/domain/public_user.dart';
import 'profile_api.dart';

final profileApiProvider = Provider<ProfileApi>((ref) {
  return ProfileApi(ref.watch(apiClientProvider));
});

/// Данные текущего пользователя — GET /api/cabinet/profile.
final profileProvider = FutureProvider<PublicUser>((ref) {
  return ref.watch(profileApiProvider).fetchProfile();
});
