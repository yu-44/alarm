# Shift Alarm Calendar

Flutterで作成した、シフト勤務向けの日別カレンダーアラームアプリです。

## 主な機能

- 日付ごとのアラーム設定
- 曜日別の一括アラーム設定
- 祝日を日曜日扱いにする設定
- 早番・遅番・休日などのシフトパターン管理
- ローカル通知によるアラーム予約
- iPhone / Android 両対応を想定

## 実行方法

```bash
flutter pub get
flutter run
```

## 注意

このZIPはFlutterプロジェクトのソースコード一式です。
Android StudioまたはVS Codeで開いてください。

iOSで通知を使う場合は、実機で通知権限を許可してください。
Android 13以上では通知権限が必要です。
