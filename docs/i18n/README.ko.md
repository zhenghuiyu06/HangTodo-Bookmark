# HangTodo · Bookmark Edition (책갈피 빨랫줄 할 일 관리)

> 🌐 **언어 / Languages**: [简体中文](../../README.md) | [English](./README.en.md) | [日本語](./README.ja.md) | **한국어**

가볍고 감각적인 macOS 네이티브 **책갈피 걸이형 할 일(To-Do)** 앱입니다 (Apple Silicon · SwiftUI + AppKit · 100% 로컬 저장).  
매일의 할 일을 금속 아일렛 링, 왼쪽 사분면 리본 컬러 바, 하단 제비꼬리(V자) 홈이 있는 수제 종이 책갈피 형태로 만들어 화면 상단의 땋은 마끈에 걸어 둘 수 있습니다. **메뉴 막대에 마우스를 0.3초 동안 올리거나 `Option + T`를 눌러 펼치고, 빈 공간을 클릭하면 자동으로 접힙니다.**

> 본 프로젝트는 MIT 라이선스 오픈소스 프로젝트인 [HangTodo](https://github.com/miles-zha0/HangTodo)([Tendedero](https://github.com/alejandrobujan/tendedero)에서 파생)를 기반으로 커스터마이징 개발되었으며, 업스트림 MIT 라이선스 및 저작권 고지를 그대로 유지합니다. 자세한 내용은 [LICENSE](../../LICENSE) 및 [NOTICE](../../NOTICE)를 참고하세요.

---

## 핵심 특징 및 새로운 기능

### 1. 수제 책갈피 비주얼과 땋은 마끈
- **제비꼬리 책갈피 카드 (`BookmarkShape`)**: 따뜻한 종이 질감의 프로스티드 배경, 왼쪽 4사분면 리본 컬러 바, 섬세한 점선 스티치 테두리, 하단 클래식 V자형 제비꼬리 홈을 갖추었으며 macOS 라이트/다크 모드에 자동 대응합니다.
- **금속 아일렛 링 & 컬러 매듭 (`BookmarkHanger`)**: 각 책갈피는 금속 아일렛 링과 실크 매듭을 통해 자연스러운 포물선 처짐을 가진 따뜻한 색감의 마끈에 매달립니다.

### 2. 계절·기념일 다이내믹 앰비언스 엔진 (`Ambience.swift`)
GPU 가속 기반의 가벼운 파티클 및 조명 효과 캔버스를 내장하고 있으며, **마끈이 접혀 있을 때는 렌더링을 자동으로 일시 중지(백그라운드 리소스 점유율 0%)**하고 macOS의 '동작 줄이기' 손쉬운 사용 설정을 자동으로 존중합니다. 상단 바에서 클릭 한 번으로 전환하거나 설정에서 원하는 테마를 고정할 수 있습니다:

| 앰비언스 모드 | 시각 효과 | 계절 자동 전환 |
| :--- | :--- | :---: |
| **자동 계절 / 기념일 (기본값)** | 현재 월/일에 맞춰 사계절 및 명절 테마 효과를 자동으로 전환 | 기본 활성화 |
| **❄️ 크리스마스 첫눈** | 다층 심도 눈 내림(전경 육각 눈꽃 결정 포함) + 마끈 곡선을 따라 숨쉬듯 반짝이는 크리스마스 꼬마전구 + 각 책갈피 상단에 쌓인 귀여운 눈 모자 | 12월 |
| **🏮 새해 불꽃 등불** | 마끈 위에서 살랑이는 미니 홍등 + 천천히 피어오르며 반짝이는 따뜻한 금빛 별무리 | 1월 – 2월 20일 |
| **🌸 봄바람 벚꽃비** | 봄바람을 타고 흩날리는 벚꽃잎 + 마끈 위에 맺힌 연분홍 꽃봉오리 | 3월 – 5월 |
| **✨ 여름밤 반딧불이** | 책갈피 주변을 부드럽게 유영하며 깜빡이는 따뜻한 노란빛·연초록 반딧불이 + 마끈 위의 은은한 이슬 반짝임 | 6월 – 8월 |
| **🍁 가을 낙엽** | 단풍빛 붉은 잎과 호박빛 금색 낙엽이 빙그르르 돌며 떨어지는 연출 | 9월 – 11월 |
| **🌌 오로라 스타더스트** | 화면 상단에 흐르는 오로라 커튼 + 잔잔한 별빛 반짝임 (심야 공부·집중 작업 전용) | 수동 전환 |
| **○ 순수 무효과** | 이펙트를 모두 끈 미니멀 모드 | 수동 전환 |

### 3. 생동감 있는 마이크로 인터랙션 물리 효과
- **산들바람 책갈피 흔들림**: 나란히 걸린 책갈피 위로 마우스 커서를 가로로 스치면 이동 방향과 속도에 따라 풍경을 건드리듯 자연스러운 스프링 물리 흔들림이 발생하며, 내리는 눈송이와 꽃잎도 마우스 바람을 따라 부드럽게 휘어집니다.
- **완료 축하 별빛 색종이 폭죽**: 책갈피 왼쪽 상단 원을 클릭해 완료 체크하면 계절 테마에 맞는 축하 파티클(크리스마스에는 금·은·적·녹 별빛, 벚꽃 모드에서는 분홍·하양 꽃잎 샤워 등)이 터지며, 8초 이내에 실행 취소(Undo)할 수 있습니다.

### 4. 외부 JSON 핫 리로드 (AI 에이전트 / 스크립트 완벽 연동)
- 모든 할 일 데이터는 로컬 `~/Library/Application Support/HangTodo/tasks.json` 파일에 표준 JSON 형식으로 저장됩니다.
- 책갈피 줄을 펼칠 때마다 또는 분산 알림 `app.hangtodo.reload`(`DistributedNotificationCenter`)를 수신할 때 파일 수정 시각을 자동으로 감지하여 **앱 재시작 없이 즉시 핫 리로드**합니다. AI 학습/일정 관리 에이전트나 로컬 자동화 스크립트와 연동하여 일일 할 일을 동기화하기에 최적입니다.

---

## 빌드 및 실행

Apple Silicon Mac, macOS 14.0 이상, 그리고 Swift 5.9 이상 툴체인(Command Line Tools 또는 Xcode)이 필요합니다:

```bash
git clone https://github.com/zhenghuiyu06/HangTodo-Bookmark.git
cd HangTodo-Bookmark
bash scripts/build-app.sh release
cp -R build/HangTodo.app /Applications/HangTodo.app
open /Applications/HangTodo.app
```

Swift Package Manager로 단위 테스트를 실행하려면:

```bash
swift test
```

---

## 자주 쓰는 조작법

| 조작 | 동작 효과 |
| :--- | :--- |
| 화면 상단 메뉴 막대에 마우스를 0.3초 머무르기 | 책갈피 마끈 펼치기 (설정에서 켜기/끄기 가능) |
| `Option + T` | 언제든 펼치기 / 접기 전환 (설정에서 단축키 변경 가능) |
| 상단 바 맨 오른쪽 앰비언스 아이콘(예: `❄️`) 클릭 | 다이내믹 앰비언스 테마 / 자동 계절 / 순수 모드 실시간 전환 |
| 나란히 걸린 책갈피 위로 마우스 훑기 | 산들바람 물결 흔들림 물리 효과 트리거 |
| 책갈피 왼쪽 상단 동그라미 클릭 | 완료 체크 및 계절 색종이 폭죽 터뜨리기 (8초 내 취소 가능) |
| 책갈피 카드 드래그 | 같은 사분면 내 순서 변경, 또는 상단 사분면/완료됨·하단 카테고리로 드롭하여 분류 변경 |
| 패널 위에서 가로/세로 스크롤 | 마끈에 걸린 책갈피 목록 부드럽게 스크롤 |
| 메뉴 막대 아이콘 → 설정… | 책갈피 크기, 앰비언스 효과, 바람 흔들림, 중국어/영어 인터페이스, 전체 화면 위 표시 및 로그인 시 자동 실행 설정 |

---

## 프로젝트 구조

```text
HangTodo-Bookmark/
├── Package.swift                 # SwiftPM 패키지 매니페스트 (macOS 14+, HangTodo & HangTodoTests)
├── Sources/Tendedero/
│   ├── main.swift                # 앱 진입점 및 단일 인스턴스 부트스트랩
│   ├── AppDelegate.swift         # 패널 수명 주기, 메뉴 막대 핫존 감지, 외부 리로드 알림 처리
│   ├── Ambience.swift            # 계절/명절 GPU 파티클 및 마끈 조명 엔진
│   ├── LineView.swift            # 마끈 레이아웃, 상단 컨트롤 바 및 완료 폭죽 오버레이
│   ├── PeggedView.swift          # 제비꼬리 BookmarkShape, BookmarkHanger 및 카드 렌더링
│   ├── LinePanel.swift           # 포커스를 빼앗지 않는 상단 플로팅 AppKit 패널
│   ├── Line.swift                # 스크롤 상태, 가시 인덱스 및 바람 속도 모델
│   ├── CardMetrics.swift         # 텍스트 높이 측정 및 카드별 고유 스프링 모션 프로필
│   ├── TaskStore.swift           # 로컬 JSON 저장소(tasks.json) 및 수정 시간 기반 핫 리로드
│   ├── TaskEditor.swift          # 할 일 추가 및 편집 모달
│   ├── TaskDrag.swift            # 드래그 앤 드롭 정렬 및 사분면/카테고리 이동 처리
│   ├── CategoryManager.swift     # 사용자 지정 카테고리 관리 창
│   ├── AppPreferences.swift      # UserDefaults 기반 앱 환경설정 모델
│   ├── SettingsWindow.swift      # 네이티브 설정 창
│   ├── HotKey.swift              # 전역 단축키 등록 관리
│   ├── Localization.swift        # 중국어(간체) 및 영어 내장 로컬라이제이션
│   ├── FullScreen.swift          # 전체 화면 공간 감지 정책
│   ├── SingleInstance.swift      # 중복 실행 방지 및 기존 인스턴스 호출 알림
│   └── WindowTracking.swift      # 전면 활성 창 전환 추적
├── Tests/HangTodoTests/          # 인터랙션, 드래그 앤 드롭, 단축키, 상태 메뉴, 저장소 단위 테스트
├── scripts/
│   ├── build-app.sh              # Apple Silicon 네이티브 HangTodo.app 번들 빌드 스크립트
│   ├── make-dmg.sh               # 배포용 DMG 디스크 이미지 패키징 스크립트
│   ├── make-dmg-background.swift # DMG 설치 배경 그래픽 생성 스크립트
│   └── make-todo-icon.swift      # 앱 아이콘 에셋 생성 스크립트
└── docs/
    └── HangTodo-validation.md    # 기능 검증 문서 및 체크리스트
```

---

## 감사의 말 및 라이선스

- 본 프로젝트는 [MIT License](../../LICENSE)에 따라 오픈소스로 배포됩니다.
- [miles-zha0/HangTodo](https://github.com/miles-zha0/HangTodo)(MIT) 및 Alejandro Buján의 [Tendedero](https://github.com/alejandrobujan/tendedero)(MIT)에서 파생되었으며, 전체 업스트림 저작권 고지는 [NOTICE](../../NOTICE)에서 확인할 수 있습니다.
