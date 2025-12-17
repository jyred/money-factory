# 앱 아이콘 설정 가이드

## 필요한 아이콘 파일

### 1. Google Play Store용
- **고해상도 아이콘**: 512x512 PNG (32비트, 최대 1MB)
- **기능 그래픽** (선택): 1024x500 JPG/PNG

### 2. 앱 런처 아이콘
현재 기본 Flutter 아이콘을 사용 중입니다. 커스텀 아이콘으로 변경하려면:

#### 방법 1: flutter_launcher_icons 패키지 사용 (권장)

1. `pubspec.yaml`에 패키지 추가:
```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/app_icon.png"  # 1024x1024 PNG 파일
  adaptive_icon_background: "#1a1a2e"  # 배경색
  adaptive_icon_foreground: "assets/icon/app_icon_foreground.png"
```

2. 아이콘 이미지 준비:
   - `assets/icon/app_icon.png` (1024x1024)
   - `assets/icon/app_icon_foreground.png` (1024x1024, 투명 배경)

3. 명령어 실행:
```cmd
flutter pub get
flutter pub run flutter_launcher_icons
```

#### 방법 2: 수동 교체

**Android:**
다음 경로에 아이콘 파일 교체:
- `android/app/src/main/res/mipmap-mdpi/ic_launcher.png` (48x48)
- `android/app/src/main/res/mipmap-hdpi/ic_launcher.png` (72x72)
- `android/app/src/main/res/mipmap-xhdpi/ic_launcher.png` (96x96)
- `android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png` (144x144)
- `android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png` (192x192)

**iOS:**
`ios/Runner/Assets.xcassets/AppIcon.appiconset/` 폴더에 다양한 크기의 아이콘 추가

## 아이콘 디자인 가이드

### Money Factory 테마 아이디어:
- 💵 돈 다발 아이콘
- 🏭 공장 + 돈 조합
- 💰 금고/돈 자루
- 📈 상승하는 그래프 + 달러 기호

### 디자인 도구:
- **무료**: Canva, GIMP, Figma
- **온라인**: https://icon.kitchen/ (아이콘 자동 생성)
- **유료**: Adobe Illustrator, Photoshop

### 디자인 팁:
1. 단순하고 인식하기 쉬운 디자인
2. 밝은 색상 사용 (녹색, 금색 추천)
3. 작은 크기에서도 선명하게 보이도록
4. 앱 테마 색상과 일치 (현재: #1a1a2e 배경, 녹색/금색 강조)

## 다음 단계

1. **아이콘 디자인 또는 선택**
2. **`flutter_launcher_icons` 패키지 설정** (위 방법 1)
3. **명령어 실행하여 자동 생성**
4. **재빌드 후 확인**

아이콘 파일을 준비하셨다면 알려주세요. 설정을 도와드리겠습니다!
