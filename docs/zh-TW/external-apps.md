> 這是繁體中文翻譯，原文是 [external-apps.md](../external-apps.md)，以原文為準。

<a id="external-apps"></a>

# 外部應用程式

File Explorer、Project Search 與 Spaces 側欄使用同一份應用程式偏好設定。它們的外部動作會在執行 Herdr 視窗的那台電腦上開啟項目。

沒有設定檔時，選單會在可用的情況下提供 VS Code 與 Obsidian，在 macOS 上還有 TextEdit。在 Linux 與 Windows 上，VS Code 預設項目使用 Herdr 的 PATH 中的 `code`。在 macOS 上，它也能找到應用程式套件（app bundle）。Obsidian 會開啟已註冊 vault 中的資料夾與檔案。在 macOS 上，它還會提供開啟 vault 以外的 `.md`、`.markdown`、`.canvas` 與 `.base` 檔案。在 Linux 與 Windows 上，Obsidian 預設項目使用桌面環境已註冊的 `obsidian:` 處理常式。

檔案另外還有 **Open with Default App**。macOS 上的 **Reveal in Finder** 與 Windows 上的 **Show in File Explorer** 會選取該項目。Linux 上的 **Show in File Manager** 會請桌面環境選取它，做不到時則改為開啟它所在的資料夾。

<a id="customize-the-menu"></a>

## 自訂選單

從 command palette 開啟 **Power Tools Settings… → External Apps**，或在本機檔案、搜尋結果或 space 的選單中選擇 **Configure external apps…**。使用開關啟用應用程式、用箭頭重新排序，或用 **Add launcher…** 加入自訂應用程式。你也可以在 Herdr 應用程式資料夾中、`keys.json` 的旁邊，建立或編輯 `external-apps.json`。你下次開啟的選單就會讀取它。Herdr 會快取應用程式是否可用的結果，最長 30 秒。請把這個個人檔案放在 mod 資料夾之外，這樣套件更新時才能自由取代那些資料夾。

對話框會把停用的項目保留在選用的 `disabledApps` 陣列中，以便重新啟用。`apps` 陣列設定具名的項目及其順序。預設項目請使用 `"vscode"`、`"obsidian"` 或 `"textedit"`。不寫某個預設項目就會把它隱藏。使用 `{"apps": []}` 則只保留作業系統的預設開啟動作與顯示位置動作。這個範例把 VS Code 預設項目放在第一位，並加入 Zed。[Zed CLI 參考文件](https://zed.dev/docs/reference/cli)

```json
{
  "apps": [
    "vscode",
    {
      "id": "zed",
      "label": "Zed",
      "targets": ["file", "folder"],
      "launch": {
        "macos": { "bundle": "dev.zed.Zed" },
        "linux": {
          "command": "zed",
          "args": ["{path}"],
          "at": ["{path}:{line}:{column}"]
        },
        "windows": {
          "command": "zed.exe",
          "args": ["{path}"],
          "at": ["{path}:{line}:{column}"]
        }
      }
    }
  ]
}
```

- `id` 必須是唯一的，使用字母、數字、底線或連字號。`default` 與 `reveal` 是保留字。`label` 會顯示在 **Open in** 之後。`targets` 列出 `file`、`folder`，或兩者都列。選用的 `extensions` 會依檔名結尾限制檔案，例如 `[".md", ".markdown"]`。
- `launch` 可以有 `macos`、`linux` 與 `windows` 項目。在 macOS 上，`bundle` 會依 bundle identifier 找出已安裝的應用程式。`command` 是 Herdr 的 PATH 中的可執行檔，或可執行檔的絕對路徑。`args` 請寫成由個別引數組成的 JSON 陣列。在 Windows 上，JSON 中的反斜線字元要寫成 `\\`。
- `{path}` 是檔案或資料夾的絕對路徑。`{repo}` 是 repo 中的檔案所屬的 repo 資料夾。單獨存在的 `{repo}` 引數在無法取得時會被省略。`at` 是選用的引數陣列，用於搜尋的相符項目，其中 `{line}` 與 `{column}` 從 1 開始。macOS 的 bundle 啟動方式會開啟檔案。若要跳到搜尋的相符位置，請設定該應用程式的命令列啟動器與 `at` 引數。

無法使用的啟動器會被略過。設定檔無效時會顯示錯誤，並改用內建的預設項目。
