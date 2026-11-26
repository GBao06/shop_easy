import 'package:flutter/foundation.dart';
import 'package:shop_easy/features/auth/data/model/user.dart';

/// Người dùng đang đăng nhập (null khi chưa đăng nhập).
/// Được gán sau khi login thành công và xóa khi đăng xuất.
final ValueNotifier<User?> currentUserNotifier = ValueNotifier<User?>(null);
