**"Flutter와 GetX를 사용하여 'Focus5'라는 미니멀 체크리스트 앱을 만들어줘.

1. [디자인]: 배경은 파스텔 톤 그래디언트로 하고, 할 일 카드는 '글래스모피즘' 스타일(BackdropFilter 블러 10.0, 반투명 흰색)로 아주 세련되게 디자인해줘. 모든 인터랙션에는 누를 때 작아지는 스케일 애니메이션을 넣어줘.

이 스타일대로 UI를 짜줘
// 이 코드를 커서에게 주고 "이 스타일 가이드를 전역 테마로 적용해줘"라고 요청하세요.

class AppTheme {
  // 배경 그래디언트 (유리 효과를 돋보이게 함)
  static const backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF74EBD5), Color(0xFF9FACE6)],
  );

  // 글래스모피즘 카드 스타일
  static BoxDecoration glassDecoration = BoxDecoration(
    color: Colors.white.withOpacity(0.2),
    borderRadius: BorderRadius.circular(24),
    border: Border.all(color: Colors.white.withOpacity(0.4), width: 1.5),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static const textStyle = TextStyle(
    color: Color(0xFF2D3436),
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
  );
}

- 배경 애니메이션: 커서에게 "배경에 아주 천천히 움직이는 반투명한 원들을 2~3개 띄워줘"라고 추가 요청해 보세요. 글래스모피즘의 깊이감이 살아나며 앱이 훨씬 비싸 보입니다.

- 마이크로 인터랙션: 할 일을 완료했을 때 confetti 패키지를 써서 "5개를 모두 완료하면 화면에 꽃가루가 터지는 효과를 넣어줘"라고 하면 사용자 경험이 비약적으로 상승합니다.

- 광고 연동: 초기 뼈대가 나오면 "이제 google_mobile_ads 패키지를 연동해서 실제 광고 유닛 ID를 넣을 수 있게 클래스를 분리해줘"라고 요청하여 수익화 단계를 마무리하세요.

2. [기능]: 할 일은 딱 5개까지만 등록할 수 있게 제한해줘. 5개가 차면 입력창이 비활성화되거나 경고 메시지가 떠야 해. 각 항목은 체크박스 대신 탭하면 취소선이 그어지는 방식으로 구현해줘.

3. [수익화]: 화면 하단에 60px 높이의 AdMob 배너 자리를 비워줘. 특히 '전체 초기화' 버튼을 누르면 전면 광고가 실행된다는 가정하에, 광고 로딩 로직(Placeholder)을 넣고 그 다음에 리스트가 비워지도록 설계해줘.

4. [저장]: GetStorage를 써서 앱을 껐다 켜도 할 일 리스트가 유지되게 해줘."**