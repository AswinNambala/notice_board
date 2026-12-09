// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_domain_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

final class NoticeRepositoryProvider extends $FunctionalProvider<NoticeRepository, NoticeRepository, NoticeRepository> with $Provider<NoticeRepository> {
  NoticeRepositoryProvider._()
    : super(from: null, argument: null, retry: null, name: r'noticeRepositoryProvider', isAutoDispose: false, dependencies: null, $allTransitiveDependencies: null);

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<NoticeRepository>(value));
  }
}

String _$noticeRepositoryHash() => r'93e9bcec9d8b9dc726d8c34c642d006358bf2f8e';

@ProviderFor(noticeDebugControls)
final noticeDebugControlsProvider = NoticeDebugControlsProvider._();

final class NoticeDebugControlsProvider extends $FunctionalProvider<NoticeDebugControls, NoticeDebugControls, NoticeDebugControls> with $Provider<NoticeDebugControls> {
  NoticeDebugControlsProvider._()
    : super(from: null, argument: null, retry: null, name: r'noticeDebugControlsProvider', isAutoDispose: false, dependencies: null, $allTransitiveDependencies: null);

  @override
  String debugGetCreateSourceHash() => _$noticeDebugControlsHash();

  @$internal
  @override
  $ProviderElement<NoticeDebugControls> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  NoticeDebugControls create(Ref ref) {
    return noticeDebugControls(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeDebugControls value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<NoticeDebugControls>(value));
  }
}

String _$noticeDebugControlsHash() => r'c8d39198d2c43ceab181b620f3367f51349d13fe';
