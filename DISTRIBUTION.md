# 配布条件の確認記録

2026年11月25日再確認。公開対象と配布条件の確認記録です。

| 対象 | 確認した条件 | 公開準備での扱い |
|---|---|---|
| 作者のMSXπ V2・Type A | READMEにpersonal use onlyの記載。改変物・派生UF2の一般再配布を認める明文は今回確認できず | 原作者へ再配布条件を確認。現時点の紹介用パッケージにコード・UF2を含めない |
| 作者の個別機能を含む統合コード・UF2 | 原作者のファームウェアを含むため、統合部分だけのライセンス指定で全体を許諾できない | 一括でMIT等を付けず、再配布条件を確定してから提供物を決める |
| 改変openMSX | GNU GPL。バイナリ配布時は適用版と同梱物の条件、対応するソース提供等を満たす必要あり | 使用した正確なソースとビルド手順を整理してから配布 |
| Bramble | 手元のLICENSEはMIT、Copyright 2025 Night-Traders-Dev | 配布時に著作権表示とライセンスを保持 |
| iFFT MIDI | 手元のLICENSEはMIT、Copyright 2026 ghostinkoma | 音色データの由来はコードと別に確認。統合版original_bank.cppは独自合成倍音、CC0表記 |
| emu8950 | 手元のLICENSEはMIT、Copyright 2014 Mitsutaka Okazaki | 著作権表示とライセンスを保持 |
| FreePatsの使用ドラム | Synthesizer Percussion 2022-07-18、Roberto、CC0 | 使用したバンク名と作者をクレジットに記載 |
| メニューフォント | 東雲は同梱文書のPublic Domain相当の条件。Tamzen/Tamsynは同梱ライセンス | 原文の条件・作者表示を配布物へ同梱 |
| BIOS・ゲームROM・DSK・SF2 | 個別に権利者・利用条件が異なる | ファイルを紹介用リポジトリに含めない。映像・音声の公開条件も作品ごとに確認 |

原作者から返答がないことを配布許可として扱っていません。公開紹介用の文章、操作説明、メニュー画像と、原作者のコード・UF2の再配布は個別に判断します。

## 出典

- V2 README https://github.com/piigaa-densetu-two-dai/MSXpi_plus_v2
- Type A README https://github.com/piigaa-densetu-two-dai/MSXpi_typeA
- GitHubのライセンス案内 https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository
- ローカルのupstream-lock.jsonに取得元とコミットを保存済み

最終的なコード配布には、個別FM処理を含む全ファイルの監査、改変openMSXのGPL対応、添付ライセンス原文、ビルド入力の確認が残っています。
