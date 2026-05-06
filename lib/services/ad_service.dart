import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../ad/ad_unit_ids.dart';
import '../util/ads_platform.dart';

/// 전면(Interstitial) 광고만 담당. 유닛 ID는 [AdUnitIds]에서 수정합니다.
class AdService extends GetxService {
  InterstitialAd? _interstitial;

  String get _interstitialUnitId =>
      defaultTargetPlatform == TargetPlatform.iOS
          ? AdUnitIds.iosInterstitial
          : AdUnitIds.androidInterstitial;

  Future<AdService> init() async {
    if (mobileAdsSupported) {
      await MobileAds.instance.initialize();
    }
    return this;
  }

  /// 전면 광고 로드 완료까지 대기 (실패해도 완료 처리).
  Future<void> loadInterstitial() async {
    if (!mobileAdsSupported) return;
    final completer = Completer<void>();
    InterstitialAd.load(
      adUnitId: _interstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitial?.dispose();
          _interstitial = ad;
          if (!completer.isCompleted) completer.complete();
        },
        onAdFailedToLoad: (_) {
          _interstitial?.dispose();
          _interstitial = null;
          if (!completer.isCompleted) completer.complete();
        },
      ),
    );
    return completer.future;
  }

  /// 전면 표시 후 **닫힌 뒤** [onFinished]. 미로드 시 placeholder 딜레이 후 실행.
  Future<void> showInterstitialThen(VoidCallback onFinished) async {
    final ad = _interstitial;
    if (ad != null) {
      _interstitial = null;
      final done = Completer<void>();
      ad.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (a) {
          a.dispose();
          onFinished();
          if (!done.isCompleted) done.complete();
        },
        onAdFailedToShowFullScreenContent: (a, _) {
          a.dispose();
          onFinished();
          if (!done.isCompleted) done.complete();
        },
      );
      await ad.show();
      await done.future;
      return;
    }

    await Future<void>.delayed(const Duration(milliseconds: 600));
    onFinished();
  }

  @override
  void onClose() {
    _interstitial?.dispose();
    super.onClose();
  }
}
