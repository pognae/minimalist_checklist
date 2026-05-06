# Focus5

미니멀 글래스모피즘 스타일의 할 일 앱입니다. 하루 **최대 5개**까지만 등록하고, 탭으로 완료(취소선)합니다. **GetX** + **GetStorage**, **전체 초기화** 시에만 **AdMob 전면 광고**, 5개 전체 완료 시 **confetti** 효과가 포함되어 있습니다.

## 실행 방법

연결된 기기 확인:

```bash
flutter devices
```

### 웹(Chrome) — PC에서 바로 확인할 때

Android SDK / Xcode / 실기기 없이도 동작 확인 가능합니다. AdMob은 웹에서 초기화하지 않으며, 전면 광고도 표시되지 않고 초기화 플로우만 짧은 지연 후 진행됩니다.

```bash
flutter run -d chrome
```

### macOS 데스크톱

프로젝트에 `macos/` 타깃이 포함되어 있습니다. **Apple Xcode**(Command Line Tools만으로는 부족할 수 있음)가 설치·설정된 경우:

```bash
flutter run -d macos
```

`xcodebuild`를 찾을 수 없다는 오류가 나오면 [Xcode](https://developer.apple.com/xcode/)를 설치한 뒤:

```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

### Android / iOS

실기기 또는 에뮬레이터/시뮬레이터 연결 후 일반적으로:

```bash
flutter run
```

## 구성 요약

| 항목 | 내용 |
|------|------|
| 상태 관리 | GetX |
| 로컬 저장 | GetStorage (`lib/controllers/todo_controller.dart`) |
| 테마·글래스 UI | `lib/theme/app_theme.dart`, `lib/widgets/glass_card.dart` |
| 광고 유닛 ID | `lib/ad/ad_unit_ids.dart` (빌드 시 `--dart-define`으로 교체 가능) |
| 광고 로직 | `lib/services/ad_service.dart` — **전면 광고만**, **Android/iOS에서만** Mobile Ads 초기화 |
| 배경 오브 | `lib/widgets/ambient_orbs.dart` |

## 작업 기록

아래는 저장소에서 진행한 작업을 **시간순**으로 남긴 것입니다. 이후 변경도 이 섹션에 **날짜와 함께** 추가하는 것을 권장합니다.

### 2026-05-07 — Focus5 초기 구현

- Flutter 프로젝트 생성(`focus5`), **파스텔 그래디언트** 배경 + **BackdropFilter(σ=10)** 글래스 카드.
- 할 일 **최대 5개**, 가득 차면 입력 비활성화 및 스낵바; 항목은 **체크박스 없이 탭**으로 취소선·완료 토글.
- **GetStorage**로 목록 영속화.
- 하단 **60px** 배너 슬롯, **전체 초기화** 시 전면 광고 플로우(로드 → 표시 → 닫힌 뒤 목록 비우기). 미로드 시 짧은 placeholder 후 초기화.
- **confetti**: 5개 모두 완료 시 꽃가루.
- **flutter_animate** 기반 스케일 탭 피드백(`ScaleInteractive`).
- **google_mobile_ads**, 유닛 ID 분리 클래스 **`AdUnitIds`**. Android `INTERNET`·AdMob 앱 ID(테스트)·iOS `GADApplicationIdentifier` 반영.
- 위젯 테스트: path_provider 모킹, `TestAdService`로 광고 초기화 생략.

### 2026-05-07 — 실행 환경 개선 (데스크톱·웹)

- **`flutter create . --platforms=macos,web`** 으로 macOS·Web 타깃 추가. 이전에는 Android/iOS만 있어 `flutter run` 시 “지원하지 않는 기기(macOS/Chrome)”만 보이던 상태였음.
- **`lib/util/ads_platform.dart`**: AdMob은 공식적으로 모바일 중심이므로 **Android/iOS에서만** `MobileAds.instance.initialize()` 및 전면 로드. macOS·Windows·Linux·Web에서는 광고 없이 UI·저장 기능만 동작.
- 이 환경에서 **`flutter build web` 성공** 확인. Xcode 미설치 시 **`flutter build macos`는 실패할 수 있음**(사용자 PC에 `xcodebuild` 없음).
- **권장**: 실기기/에뮬레이터 없을 때 **`flutter run -d chrome`** 로 로컬 실행.

### 2026-05-07 — 작업 추가 입력란 포커스

- `TextField`에 `FocusNode` + **`autofocus: true`**, 첫 프레임 이후 `requestFocus`로 **앱 실행 직후 바로 입력** 가능.
- 항목 **추가 완료 후**·**할 일 탭(완료 토글) 후**·**전체 초기화 완료 후**에도 포커스를 입력란으로 되돌려, 다른 위젯을 눌렀다가도 이어서 입력할 수 있게 함.
- 할 일이 **5개로 가득 찬 동안**(`enabled: false`)에는 포커스를 주지 않음.

### 2026-05-07 — 전체 초기화 버튼이 동작하지 않던 문제

- 원인: `Stack`에서 **`ConfettiWidget`이 상단에 겹쳐 그려지며 히트 테스트를 가로채**, 그 아래의 **전체 초기화** 등 버튼 탭이 전달되지 않음.
- 조치: `ConfettiWidget`을 **`IgnorePointer`**로 감싸 시각 효과는 유지하고 터치는 아래 위젯으로 통과.

### 2026-05-07 — 전체 초기화 버튼 (추가 수정)

- 원인: **`Stack` 맨 위의 하단 배너(`Positioned`)가 화면 아래쪽과 겹쳐**, 그 영역에 걸린 «전체 초기화» 탭이 **배너 슬롯에 먼저 소비**됨.
- 조치: 본문 `Padding`에 **`하단 60px + 시스템 하단 인셋`** 만큼 여백을 두어 버튼이 배너 아래 레이어와 겹치지 않게 함(`_BannerSlot.barrierHeight`와 동기화).
- 보조: **`ScaleInteractive`**에서 `onTapUp` 대신 **`onTap`**으로 콜백 실행(웹 등에서 탭 인식이 더 안정적).

### 2026-05-07 — 하단 배너 제거, 전면 광고만 전체 초기화에 연동

- **하단 AdMob 배너 UI·로드 로직 제거**(`home_page`의 `_BannerSlot`, `AdService.loadBanner` 등).
- 광고는 **«전체 초기화»** 탭 시에만 **전면(Interstitial)** 흐름 유지: 로드 → 표시 → 닫힌 뒤 목록 비우기(비모바일은 기존처럼 placeholder 지연 후 초기화).
- **`AdUnitIds`**에서 배너 유닛 필드 삭제, 전면 ID만 유지.

---

기존 Flutter 템플릿 안내는 [공식 문서](https://docs.flutter.dev/)를 참고하면 됩니다.
