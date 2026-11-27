# openMSXでの使い方

2026年11月27日・日本語対応版。Windows向けです。

## 標準openMSXでROM・ディスクを単独起動する

1. [openMSX公式サイト](https://openmsx.org/)からWindows版を導入します。
2. 利用する機種のBIOSを各自で用意し、公式の[セットアップガイド](https://openmsx.org/manual/setup.html)に従って配置します。C-BIOSと市販機のBIOSは異なり、すべての作品が同じ条件で動くわけではありません。
3. openMSXのメニューから機種とROMまたはDSKを選択します。コマンドを使う場合、PowerShellでは次のように指定できます。パスは例です。

```powershell
& 'C:/Program Files/openMSX/openmsx.exe' -machine Sanyo_PHC-23J -carta 'C:/MSX/GAME.ROM'
& 'C:/Program Files/openMSX/openmsx.exe' -machine Panasonic_FS-A1WX -diska 'C:/MSX/DISK1.DSK'
```

この起動では標準openMSXの機能を使います。V2メニュー、USB実フォルダの選択画面、D10自動セーブ、RP2040のSF2合成は追加されません。ROMはopenMSX側のマッパー判別を使います。

## V2メニューを使う専用の直接カートリッジ版

V2直接版には、openMSXのカートリッジ・I/O連携部分を変更した専用ビルドが必要です。V2メニューROMを標準openMSXに通常のROMとして挿すだけでは、USBの実フォルダ選択や独立GM音源は動きません。

専用版の実行ファイル、Bramble DLL、GM用ELF、V2メニューROM、USBカタログ生成スクリプト、拡張設定、作者のディスクドライバーが必要です。ファイル一覧と配置は[操作ガイド](操作ガイド.md)の第1〜3節を参照してください。

専用ビルド・統合ファームウェアの一般配布条件は確認中です。今回公開する[起動補助キット](起動補助キット.md)にはそれらを含めていません。キットだけをダウンロードして標準openMSXへV2機能を追加できるという意味ではありません。

### 専用版を用意済みの場合

```powershell
# USBのフォルダを用意（既存ファイルは上書きしません）
.\Initialize-Usb.ps1 -UsbRoot J:/

# 不足ファイルを確認（起動はしません）
.\Launch-V2.ps1 -InstallRoot C:/MSXpi-V2 -UsbRoot J:/ -CheckOnly

# V2メニューを起動
.\Launch-V2.ps1 -InstallRoot C:/MSXpi-V2 -UsbRoot J:/
```

PowerShellの通常のスクリプト実行ポリシーに従ってください。ダウンロードしたスクリプトの内容を確認してから使用してください。

| 操作 | 専用直接版のキー |
|---|---|
| 拡張機能をON/OFF・ファイル確定 | Enter |
| フォルダを開く／戻る | Enter／Esc |
| 長い名前を横送り | Space／Backspace |
| 選択を解除 | 対象欄でDelete |
| 1倍速／最高速 | F9 |
| ディスク交換 | Ctrl+F1〜F9 |
| セーブ用DSKの作成・挿入 | Ctrl+N |
| D10の既存セーブDSKを挿入 | Ctrl+F10 |
| V2メニューへ戻る | Ctrl+Shift+M（リセットされるため作業を保存してから実行） |

これらは専用版のキーです。標準openMSXには同じ役割で割り当てられていません。

## 起動用パッチについて

[Update-V2Launcher.ps1](Update-V2Launcher.ps1)は、旧専用ランチャーで128KBを指定した際、機種定義へ容量指定を二重に書いていた箇所を直します。変更前のランチャーは同じフォルダに保存します。既定の64KB設定は変わりません。

```powershell
.\Update-V2Launcher.ps1 -InstallRoot C:/MSXpi-V2 -CheckOnly
.\Update-V2Launcher.ps1 -InstallRoot C:/MSXpi-V2
.\Launch-V2.ps1 -InstallRoot C:/MSXpi-V2 -UsbRoot J:/ -MainRamKiB 128
```

この補正は起動スクリプト用です。標準openMSX実行ファイルへV2カートリッジ実装を追加するパッチではありません。専用openMSXのコード・バイナリを提供する場合は、GPLに従う対応ソースとビルド手順、MSXπ由来部分の再配布条件を揃えて公開します。

## 動画と同じ構成を使う場合

動画のプリンセスメーカー、魔導物語、スナッチャーには標準FDCを併用しました。プリンセスメーカーはFM BIOSを互換配置、魔導物語にはRAMスロット取得不具合の録画用回避、スナッチャーには本体RAM128KB・非拡張スロットのSCC+64KBを使っています。起動補助キットはこれらの録画用設定を自動追加しません。

MSX-Write IIの編集画面とBASICでの日本語変換、YRM-55のFM演奏とRP2040のGM演奏もそれぞれ別の場面です。[全収録条件](収録条件.md)を確認してください。動画の動作確認を実機UF2での確認済み事項へ置き換えてはいません。

## 困ったとき

- `Required files are missing`：起動補助の`-CheckOnly`で表示される不足ファイルを確認します。専用ビルド自体がない場合、標準版の実行ファイルで代用はできません。
- `Unknown machine`／`Missing ROM`：指定機種のXMLと、そのXMLが要求するBIOSを確認します。
- USBの一覧にファイルが出ない：`-UsbRoot`を実際のドライブ文字へ直し、ZIPを展開して`MSXPI`配下へ置き、再起動します。
- D1から起動しない：Floppy DiskをONにし、対応するDisk BIOSと360/720KiB DSKを確認します。必要に応じて標準openMSXで単独起動を切り分けます。
- 音が出ない：音源とBIOS、ソフト側の音源指定、SF2の選択順、Windows側の音量を確認します。実際の音源検出にはソフトごとの差があります。

標準openMSXの詳細は[公式ユーザーマニュアル](https://openmsx.org/manual/user.html)を参照してください。

## 日本語版のDISK命名規則

本編は `作品名DISK1.DSK`〜`作品名DISK9.DSK`、データは `MSXPI/SAVE/作品名DISKD.DSK` です。末尾DISKと数字・Dは半角です。DISK欄から1枚を選ぶと連番を一括設定し、存在する1〜9とDが赤くなります。

ゲーム中のCtrl＋Nは、初回にNEWDISK.DSKから作成して挿入し、既存の場合はそのまま開きます。セーブ・ロード自体はソフト側で実行します。再起動後も同じ作品を選択し、Ctrl＋Nでデータを挿入できます。詳細と移行手順は[操作ガイド](操作ガイド.md)を参照してください。


## v1.2.0の追加情報

[APPS・マッパー128KB・FS-SR021・SCC-Musixxの更新](APPSと直接版の更新.md)を参照してください。MSXPI/APPS内のROM・DSKを、各選択画面のAPPS項目から選択できます。メイン画面の構成とDISK1〜9／DISKDの命名規則は変わりません。Windows直接版と実機UF2の対応範囲は異なります。
