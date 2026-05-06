import 'package:flutter/foundation.dart';

/// AdMob(`google_mobile_ads`)는 Android/iOS에서만 사용합니다. macOS·Windows·Linux·Web은 UI만 표시합니다.
bool get mobileAdsSupported =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);
