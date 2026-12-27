# HangTodo · Bookmark Edition（ブックマーク吊り紐 ToDo）

> 🌐 **言語 / Languages**: [简体中文](../../README.md) | [English](./README.en.md) | **日本語** | [한국어](./README.ko.md)

軽量で美しい macOS ネイティブの**ブックマーク吊り紐 ToDo ツール**です（Apple Silicon · SwiftUI + AppKit · 完全ローカル保存）。  
日々のタスクを、金属ハトメリング・左側の4象限リボン・底部の燕尾（V字）カットを備えたクラフト紙風ブックマークに仕立て、画面上端の編み麻縄に吊るして管理できます。**メニューバーにマウスを 0.3 秒乗せるか `Option + T` で呼び出し、余白をクリックすると自動で収納されます。**

> 本プロジェクトは MIT ライセンスのオープンソースプロジェクト [HangTodo](https://github.com/miles-zha0/HangTodo)（[Tendedero](https://github.com/alejandrobujan/tendedero) 派生）をベースにカスタマイズ開発したもので、上流の MIT ライセンスおよび著作権表示を保持しています。詳細は [LICENSE](../../LICENSE) および [NOTICE](../../NOTICE) をご覧ください。

---

## 主な特徴と追加機能

### 1. 手作り風ブックマークデザインと編み麻縄
- **燕尾ブックマークカード（`BookmarkShape`）**：温かみのある紙質すりガラス調の背景、左側の4象限カラーリボン、繊細なステッチ風破線、底部のクラシックなV字燕尾カットを採用し、macOS のライト／ダークモードに自動対応します。
- **金属ハトメ＆カラー紐結び（`BookmarkHanger`）**：各ブックマークは金属ハトメリングと飾り結びによって、自然な放物線を描く暖色系の編み麻縄に吊り下げられます。

### 2. 季節と祝祭の動的アンビエンスエンジン（`Ambience.swift`）
GPU アクセラレーションによる軽量なパーティクル＆ライティング描画キャンバスを内蔵。**吊り紐を閉じている間は描画を自動停止（バックグラウンド負荷 0%）**し、macOS の「視差効果を減らす」設定にも自動で従います。上部バーからワンクリックで切り替えられるほか、設定画面でテーマを固定することも可能です。

| アンビエンスモード | ビジュアル効果 | 季節の自動切り替え |
| :--- | :--- | :---: |
| **自動（季節・祝祭／デフォルト）** | 現在の月日に合わせて四季やイベントのエフェクトへ自動切り替え | デフォルト有効 |
| **❄️ クリスマスの初雪** | 多層被写界深度の降雪（前景の六角雪結晶つき）＋ 麻縄に沿って呼吸するように瞬くクリスマスイルミネーション ＋ 各ブックマーク上端の小さな雪帽子 | 12月 |
| **🏮 新春の星火** | 麻縄で優しく揺れるミニ赤提灯 ＋ ゆっくりと舞い上がり瞬く暖金色の星明かり | 1月 – 2月20日 |
| **🌸 春風の桜吹雪** | 春風に舞い散る桜の花びら ＋ 麻縄に咲く淡いピンクの蕾 | 3月 – 5月 |
| **✨ 夏夜の蛍火** | ブックマークの周囲を柔らかく漂い明滅する暖黄・淡翠の蛍 ＋ 麻縄の微かな露の輝き | 6月 – 8月 |
| **🍁 秋の落ち葉** | 紅葉色と琥珀色の落ち葉がくるくると舞い落ちる演出 | 9月 – 11月 |
| **🌌 オーロラと星屑** | 画面上端にたなびくオーロラのカーテン ＋ 穏やかな星の瞬き（深夜の学習・作業向け） | 手動切り替え |
| **○ エフェクトなし（ピュア）** | ミニマルな無演出モード | 手動切り替え |

### 3. 心地よいマイクロインタラクション物理演算
- **そよ風によるブックマークの揺れ**：一列に並んだブックマークの上をマウスで横に撫でると、移動方向と速度に応じて風鈴を鳴らすようなリアルなバネ物理の揺れが発生し、舞い落ちる雪や花びらも風向きに合わせて優しく流れます。
- **完了時の紙吹雪・スターバースト演出**：ブックマーク左上の丸印をクリックして完了にすると、季節に応じた祝福パーティクル（クリスマスは金・銀・赤・緑の星芒、桜モードは薄紅と白の花びらシャワーなど）が弾け、8秒以内であれば取り消し（Undo）も可能です。

### 4. 外部 JSON ホットリロード（AI エージェント／スクリプト連携）
- タスクデータはローカルの `~/Library/Application Support/HangTodo/tasks.json` にプレーンな JSON として保存されます。
- 吊り紐を展開するたび、または分散通知 `app.hangtodo.reload`（`DistributedNotificationCenter`）を受信した際にファイルの更新日時を自動検知し、**アプリ再起動なしでシームレスにホットリロード**します。AI 学習・スケジュール管理エージェントや自動化スクリプトからの日次タスク同期に最適です。

---

## ビルドと実行

Apple Silicon 搭載 Mac、macOS 14.0 以降、および Swift 5.9 以降のツールチェーン（Command Line Tools または Xcode）が必要です。

```bash
git clone https://github.com/zhenghuiyu06/HangTodo-Bookmark.git
cd HangTodo-Bookmark
bash scripts/build-app.sh release
cp -R build/HangTodo.app /Applications/HangTodo.app
open /Applications/HangTodo.app
```

Swift Package Manager でユニットテストを実行する場合：

```bash
swift test
```

---

## 基本操作一覧

| 操作 | 動作 |
| :--- | :--- |
| 画面上端のメニューバーにマウスを 0.3 秒乗せる | ブックマーク吊り紐を展開（設定でオン／オフ変更可） |
| `Option + T` | いつでも展開／収納をトグル（設定でショートカット変更可） |
| 上部バー右端のアンビエンスアイコン（例：`❄️`）をクリック | 動的アンビエンス／季節自動／エフェクトなしをリアルタイム切り替え |
| 並んだブックマークの上をマウスで横切る | そよ風の波紋のような揺れを発生 |
| ブックマーク左上の丸印をクリック | タスクを完了し祝福パーティクルを表示（8秒以内に取り消し可能） |
| ブックマークカードをドラッグ | 同じ象限内での並び替え、または上部の象限／完了済み・下部のカテゴリへドロップして分類変更 |
| パネル上で横／縦スクロール | 吊り紐上のブックマークをスムーズにスクロール |
| メニューバーアイコン → 設定… | ブックマークサイズ、アンビエンス演出、そよ風の揺れ、中国語／英語表示、フルスクリーン上での表示、ログイン時起動を設定 |

---

## ディレクトリ構成

```text
HangTodo-Bookmark/
├── Package.swift                 # SwiftPM マニフェスト（macOS 14+、HangTodo / HangTodoTests）
├── Sources/Tendedero/
│   ├── main.swift                # アプリ起動エントリポイント＆単一インスタンス制御
│   ├── AppDelegate.swift         # パネル管理、メニューバー検知、外部リロード通知監視
│   ├── Ambience.swift            # 四季・祝祭の GPU パーティクル＆麻縄ライティングエンジン
│   ├── LineView.swift            # 吊り紐全体レイアウト、上部ツールバー、完了エフェクト描画
│   ├── PeggedView.swift          # 燕尾ブックマーク形状（BookmarkShape）とハトメ留め具描画
│   ├── LinePanel.swift           # フォーカスを奪わない画面上端フローティング AppKit パネル
│   ├── Line.swift                # スクロール位置、表示インデックス、風速ベクトル管理
│   ├── CardMetrics.swift         # テキスト高さ計測とカードごとの固有バネ振動プロファイル
│   ├── TaskStore.swift           # ローカル JSON 永続化（tasks.json）および更新検知ホットリロード
│   ├── TaskEditor.swift          # タスク新規作成・編集モーダル
│   ├── TaskDrag.swift            # ドラッグ＆ドロップ並び替え・象限／カテゴリ移動処理
│   ├── CategoryManager.swift     # カテゴリ管理ウィンドウ
│   ├── AppPreferences.swift      # UserDefaults ベースの環境設定モデル
│   ├── SettingsWindow.swift      # ネイティブ設定ウィンドウ
│   ├── HotKey.swift              # グローバルショートカットキー登録
│   ├── Localization.swift        # 簡体字中国語／英語ローカライズ辞書
│   ├── FullScreen.swift          # フルスクリーン画面検知ロジック
│   ├── SingleInstance.swift      # 多重起動防止と既存インスタンス呼び出し通知
│   └── WindowTracking.swift      # フォアグラウンドウィンドウ切り替え検知
├── Tests/HangTodoTests/          # 操作・ドラッグ＆ドロップ・ショートカット・メニュー・ストアの単体テスト
├── scripts/
│   ├── build-app.sh              # Apple Silicon ネイティブ HangTodo.app ビルドスクリプト
│   ├── make-dmg.sh               # 配布用 DMG パッケージ生成スクリプト
│   ├── make-dmg-background.swift # DMG 背景画像生成スクリプト
│   └── make-todo-icon.swift      # アプリアイコン生成スクリプト
└── docs/
    └── HangTodo-validation.md    # 動作検証ドキュメント
```

---

## 謝辞とライセンス

- 本プロジェクトは [MIT License](../../LICENSE) のもとで公開されています。
- [miles-zha0/HangTodo](https://github.com/miles-zha0/HangTodo)（MIT）および Alejandro Buján 氏の [Tendedero](https://github.com/alejandrobujan/tendedero)（MIT）から派生しており、上流プロジェクトの完全な著作権表示は [NOTICE](../../NOTICE) に記載されています。
