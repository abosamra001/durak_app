// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_date_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BusinessDayStart)
final businessDayStartProvider = BusinessDayStartProvider._();

final class BusinessDayStartProvider
    extends $NotifierProvider<BusinessDayStart, TimeOfDay> {
  BusinessDayStartProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'businessDayStartProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$businessDayStartHash();

  @$internal
  @override
  BusinessDayStart create() => BusinessDayStart();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimeOfDay value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimeOfDay>(value),
    );
  }
}

String _$businessDayStartHash() => r'fc38d20867e1b72f28e54ff94a20914196fb8477';

abstract class _$BusinessDayStart extends $Notifier<TimeOfDay> {
  TimeOfDay build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<TimeOfDay, TimeOfDay>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TimeOfDay, TimeOfDay>,
              TimeOfDay,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(businessDate)
final businessDateProvider = BusinessDateProvider._();

final class BusinessDateProvider
    extends $FunctionalProvider<DateTime, DateTime, DateTime>
    with $Provider<DateTime> {
  BusinessDateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'businessDateProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$businessDateHash();

  @$internal
  @override
  $ProviderElement<DateTime> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DateTime create(Ref ref) {
    return businessDate(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$businessDateHash() => r'355234b33e615a847ce0430dc4cfcb97d5cbbcd8';
