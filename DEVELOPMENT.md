# 개발 가이드

## 빠른 시작

### 1. 의존성 설치
```cmd
flutter pub get
```

### 2. 앱 실행
```cmd
flutter run
```

### 3. 빌드
```cmd
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS (macOS 필요)
flutter build ios --release
```

## 주요 파일 설명

### models/game_state.dart
게임의 모든 데이터와 비즈니스 로직이 들어있습니다:
- 돈, 터치 파워, 초당 수익 등 게임 데이터
- 업그레이드, 시설 구매, 환생 로직
- 저장/불러오기 기능

### screens/game_screen.dart
메인 게임 화면:
- 게임 루프 (Timer로 초당 수익 증가)
- 광고 로드 및 표시
- 탭 전환 (생산/강화/시설/상점)

### widgets/
UI 컴포넌트들:
- `money_button.dart`: 터치 버튼 + 애니메이션
- `upgrade_tab.dart`: 업그레이드 UI
- `facility_tab.dart`: 시설 구매 UI
- `shop_tab.dart`: 광고 및 아이템 UI

## 밸런스 조정

### 터치 파워 업그레이드
`models/game_state.dart`:
```dart
moneyPerTap = 1 + (tapUpgradeLevel * 0.5); // 레벨당 0.5 증가
tapUpgradeCost = (10 * (1.15 * tapUpgradeLevel)).toDouble(); // 15% 증가
```

### 시설 비용 및 수익
`models/game_state.dart`:
```dart
Map<String, Facility> facilities = {
  'intern': Facility(baseCost: 50, baseIncome: 0.5, ...),
  // baseCost: 초기 비용
  // baseIncome: 초당 수익
};

// 비용은 구매할 때마다 15% 증가
double getCurrentCost() {
  return baseCost * (1.15 * (count + 1));
}
```

### 환생 보너스
```dart
prestigeMultiplier = 1.0 + (prestigePoints * 0.1);
// 환생 1회당 10% 보너스
```

## 광고 설정

### 테스트 광고 ID (현재 사용 중)
`utils/ad_helper.dart`에 테스트 ID가 설정되어 있습니다.

### 실제 광고 ID로 변경
1. [AdMob 콘솔](https://apps.admob.com/)에서 앱 등록
2. 광고 단위 생성 (배너, 전면, 보상형)
3. `utils/ad_helper.dart`에서 ID 변경

### AndroidManifest.xml
`android/app/src/main/AndroidManifest.xml`에 AdMob App ID 추가 필요:
```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-xxxxxxxxxxxxxxxx~yyyyyyyyyy"/>
```

## 디버깅 팁

### 게임 진행 속도 조절
테스트를 위해 게임 속도를 빠르게 하려면:

```dart
// game_screen.dart
_gameTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
  setState(() {
    // 10배 빠르게
    _gameState.money += _gameState.moneyPerSecond * 1.0; // 0.1 -> 1.0
  });
});
```

### 저장 데이터 초기화
```dart
// 터미널에서 실행
flutter run
// 앱에서 SharedPreferences 키 삭제하거나
// 앱 재설치
```

### 광고 테스트
- 실제 기기에서 테스트 (에뮬레이터에서는 광고가 안 나올 수 있음)
- 테스트 ID 사용 시 광고가 바로 로드됨
- 실제 ID 사용 시 첫 광고 로드에 시간이 걸릴 수 있음

## 성능 최적화

### 렌더링 최적화
```dart
// const 생성자 사용
const Text('Hello');

// 불필요한 setState 피하기
// 변경이 없는 위젯은 분리
```

### 메모리 관리
```dart
// Timer, AnimationController는 반드시 dispose
@override
void dispose() {
  _gameTimer?.cancel();
  _controller.dispose();
  super.dispose();
}
```

## 배포 체크리스트

### Android
- [ ] `pubspec.yaml` 버전 업데이트
- [ ] `android/app/build.gradle` 버전 코드/이름 확인
- [ ] AdMob 실제 광고 ID 설정
- [ ] 앱 아이콘 교체
- [ ] 프로가드 규칙 확인
- [ ] Release 빌드 테스트
- [ ] Google Play Console에 업로드

### iOS
- [ ] `Info.plist`에 AdMob 설정
- [ ] 앱 아이콘 교체
- [ ] Xcode에서 서명 설정
- [ ] Release 빌드 테스트
- [ ] App Store Connect에 업로드

## 문제 해결

### "Target of URI doesn't exist" 에러
```cmd
flutter clean
flutter pub get
```

### 광고가 표시되지 않음
- 인터넷 연결 확인
- 실제 기기에서 테스트
- AdMob 계정에서 광고 단위가 활성화되었는지 확인
- 앱이 AdMob 정책을 준수하는지 확인

### 저장이 안 됨
- SharedPreferences 권한 확인
- iOS: Info.plist 설정
- Android: 권한 설정

## 추가 기능 구현 예시

### 새로운 시설 추가
```dart
// game_state.dart
facilities = {
  ...facilities,
  'new_facility': Facility(
    id: 'new_facility',
    name: '새 시설',
    baseCost: 5000000,
    baseIncome: 50000,
    count: 0,
  ),
};
```

### 업적 시스템
```dart
class Achievement {
  String id;
  String name;
  String description;
  bool unlocked;
  Function condition; // 달성 조건
}
```

### 사운드 효과
```yaml
# pubspec.yaml
dependencies:
  audioplayers: ^5.0.0
```

```dart
// 터치 사운드
final player = AudioPlayer();
await player.play(AssetSource('sounds/coin.mp3'));
```
