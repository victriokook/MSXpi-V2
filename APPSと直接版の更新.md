# v1.2.0 — APPSと直接版の互換性更新

2026年11月27日。これは公開資料・起動補助の更新版です。専用openMSX本体・統合コード・UF2の配布ではありません。

## 変更内容

- メイン画面を保ち、ROM1・ROM2・DISKの選択画面にAPPSフォルダを追加。
- USBのMSXPI/APPSにROMとDSKを置く。ROM選択ではROM、DISK選択ではDSKだけを表示。
- Windows直接版のMAPPER RAMを128KBに拡張。SCC+併用時はRAMを別サブスロットへ自動配置し、SCC-Blaffer NTの編集画面を確認。
- FS-SR021の既知ROMを識別し、openMSXのPanasonicマッパーとミラー付き16KB SRAMを設定。専用ROMと付属ディスクで標準ワープロ画面を確認。
- ファイル版SCC-Musixx 1.0向けに、SCC+サブスロットと主スロット指定の互換処理を追加。元ディスクを改変せず、付属曲の発音を録音確認。

## 条件と範囲

本体RAM64KB・VRAM128KBのSanyo PHC-23Jを基本構成として確認。MAPPER RAM128kは本体RAM設定とは別の追加機能です。
SCC-Blaffer NTはFloppy Disk・MAPPER RAM128k・SCC+をONにします。RAMの通常配置は1-2、SCC+併用時はRAMが1-1、SCC+が1-2です。他機能との任意の同時ONを保証するものではありません。

この128KB化・FS-SR021対応・APPS追加・SCC-Musixx互換処理はWindows直接版の変更です。日本語対応2 MiB統合UF2に今回の更新を取り込んだとの意味ではありません。実機への書き込み・実機での新機能確認は行っていません。

## ソフト別の起動

- FS-SR021：ROM1に専用ROM、DISKに付属DSK、Kanji ROMとFloppy DiskをON。DOSでBASIC、続いてCALL MENU、Panasonicメニューで1を選択。MSX-JEとマッパーRAM128kを追加ONにした構成も確認。
- MSX-Write II：Kanji ROM ON、BASICでCALL WRITE。
- エディー2：BASICでCALL EDDY2。
- 文書作左衛門：Kanji ROM・MSX-JE・Floppy Disk ON。
- MSX-PLAN：ROM選択後、BASICでCALL MSXPLAN。今回使用したROMはBadDump扱いのため、起動確認と全機能の正しさは区別しています。
- SCC-Musixx：SCC+・Floppy Disk ON。互換スクリプトは通常の直接版起動スクリプトから読み込みます。F3で曲を読み込み、F2で再生。対象は特定のファイル版1.0で、すべての版・プリセットエディタに対応するものではありません。

各商用ソフトのROM・DSKは利用者が別途用意するもので、公開ZIPには含みません。

## SCC-Musixx互換スクリプト

同梱のscc-musixx-compat.tclは、今回の専用直接版を用意済みの方向けです。通常版openMSXだけに追加してV2を動かすパッチではありません。
start-direct.ps1と同じ場所へ配置し、openmsx-direct.tclの最後のset power onより前へ次の行を追加します。

    source [file join [file dirname [info script]] scc-musixx-compat.tcl]

メモリ上の起動コードを照合し、SCC+の波形RAMが実際に有効な場合だけ処理します。元DSKへの書き込みやROMの再配布は行いません。
通常版openMSXのSCC+拡張を自動で設定する汎用スクリプトでもありません。

## 残る確認

- シンセサウルス2.0、SCC-Blaffer 1.0はタイトルから編集画面への移行が未確認。
- HiBrid、MSX Paint IV、グラフサウルス1.0はタイトル・モード選択または初期画面までの確認。
- YRM-55の単独起動は確認済み。今回のAPPSサンプルDSKとの併用は要調査。
- アプリ全件の保存・完全再起動後のロード、印刷、音質の網羅試験は未実施。

## 参考

- FS-SR021のマッパーとSRAMに関する公開調査：https://www.msx.org/forum/msx-talk/openmsx/emulating-fs-sr021?page=1
- SCC-Musixxの検出問題と主スロット指定：https://www.msx.org/downloads/music/trackers/scc-musixx
- 専用マッパーの元実装：openMSX。クレジットと配布方針はCREDITS.md、DISTRIBUTION.mdを参照。
