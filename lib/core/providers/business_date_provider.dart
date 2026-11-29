import 'dart:async';

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../constants/constants_keys.dart';
import '../helpers/business_day.dart';
import 'shared_preferences_provider.dart';

part 'business_date_provider.g.dart';

@Riverpod(keepAlive: true)
class BusinessDayStart extends _$BusinessDayStart {
  @override
  TimeOfDay build() => parseDayStart(
    ref
        .read(sharedPreferencesProvider)
        .getString(ConstantsKeys.businessDateKey),
  );

  Future<void> set(TimeOfDay time) async {
    state = time; // businessDate watches this and recomputes
    await ref
        .read(sharedPreferencesProvider)
        .setString(ConstantsKeys.businessDateKey, formatDayStart(time));
  }
}

@Riverpod(keepAlive: true)
DateTime businessDate(Ref ref) {
  final start = ref.watch(businessDayStartProvider);
  final now = DateTime.now();

  // Case 2: app stays open across the boundary.
  final timer = Timer(
    nextBoundary(now, start).difference(now),
    ref.invalidateSelf,
  );
  ref.onDispose(timer.cancel);

  // Timers don't fire reliably in the background: recheck on resume.
  final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
  ref.onDispose(lifecycle.dispose);

  return businessDateFor(now, start);
}
