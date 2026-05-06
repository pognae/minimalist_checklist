/// AdMob **전면(Interstitial)** 유닛 ID — 배포 전 실제 ID로 교체하세요.
///
/// Google 테스트 ID (전면): `ca-app-pub-3940256099942544/1033173712`
class AdUnitIds {
  AdUnitIds._();

  /// Android 전면
  static const String androidInterstitial =
      String.fromEnvironment('ADMOB_INTERSTITIAL_ANDROID',
          defaultValue: 'ca-app-pub-3940256099942544/1033173712');

  /// iOS 전면
  static const String iosInterstitial =
      String.fromEnvironment('ADMOB_INTERSTITIAL_IOS',
          defaultValue: 'ca-app-pub-3940256099942544/1033173712');
}
