# 色あそび

円をタップすると色が変わり、数字が1ずつ増えるSwiftUIアプリです。iOS 16以降のiPhoneで試せます。

**[IroAsobi.ipa をダウンロード（v1.0.2）](https://github.com/yuta-Bio/iro-asobi/releases/download/v1.0.2/IroAsobi.ipa)**

[GitHub Actions](https://github.com/yuta-Bio/iro-asobi/actions/runs/52703872734) でiPhone向けのARM64ビルドを作成しました。IPAはSideStoreで署名して使います。

## ノートPCのCodexで続ける

新しいローカルチャットに次の文を貼り付けてください。

> 「色あそび」を手元のノートPCとiPhoneでSideStoreからインストールし、実機で操作できるところまで進めてください。ビルド済みのIPAは https://github.com/yuta-Bio/iro-asobi/releases/download/v1.0.2/IroAsobi.ipa です。OS、iPhoneのUSB接続、iLoaderとSideStoreの準備状況を確認して、必要な作業だけ進めてください。Appleアカウントの認証やiPhoneの操作は私が行います。最後に円をタップして「あか・0」から「オレンジ・1」に変わり、リセットで「あか・0」に戻ることを確認してください。

## iPhoneで試す

SideStoreの初期設定が済んでいれば、手順4から始められます。

1. [公式の準備手順](https://docs.sidestore.io/docs/installation/prerequisites) に沿って、ノートPCにiLoaderを用意します。WindowsではiTunesも確認します。
2. データ通信対応のUSBケーブルでiPhoneを接続します。ロックを解除し、表示されたら「このコンピュータを信頼」を選びます。iLoaderでAppleアカウントにサインインし、iPhoneを選んで「Install SideStore (Stable)」を実行します。
3. [iOSのバージョン別の手順](https://docs.sidestore.io/docs/installation/install.html) に沿って、開発者の信頼設定、デベロッパモード、SideStore用VPNを設定します。同じAppleアカウントでSideStoreにサインインし、My AppsでSideStore自身を更新します。
4. iPhoneのSafariで上のIPAをダウンロードし、「ファイル」に保存します。SideStore用VPNを有効にして、My Appsの「＋」から `IroAsobi.ipa` を選びます。
5. ホーム画面から「色あそび」を開き、円のタップとリセットを試します。無料のAppleアカウントでは7日以内に署名の更新が必要です。

## ファイルの確認

v1.0.2のIPAのSHA-256

`4bf2e8e7186ac2a7b791d75d8d8bf6666b261956ae5d86bb9ebca0e2390f912b`
