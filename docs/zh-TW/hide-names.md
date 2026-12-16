> 這是繁體中文翻譯，原文是 [hide-names.md](../hide-names.md)，以原文為準。

<a id="hide-names"></a>

# Hide Names

用於截圖或螢幕分享：Cmd+Shift+H（或 command palette 中的「Hide Names / Show Names」）會為內容周圍的每個 space、資料夾、分頁、分支與機器，換上一個看起來合理的虛構名稱，範圍包括側欄（連同它的機器選單）、agent 清單、分頁列、窗格標頭、狀態列及其最近的工作區選單、Usage 對話框以及通知。同一個真實名稱永遠會得到同一個虛構名稱。再按一次即可顯示名稱；應用程式啟動時也會重新顯示名稱。

![顯示真實名稱的側欄、分頁列與窗格標頭，以及換成虛構名稱的同一個視窗](../images/hide-names.webp)

*同一個視窗，分別是顯示名稱與隱藏名稱的樣子。圖片中的名稱都是虛構的。*

維持原樣的部分：

- 內容：終端機、編輯器、diff，以及右側面板（Files、Git、Search）。
- 這台電腦、`~`、分頁的編號，以及程式的名稱。
- `main`、`master`、`develop`、`dev`、`staging`、`production`、`trunk`、`HEAD`，以及分支的前綴（`feat/`、`fix/`、…）。
- 屬於 Herdr 本身的部分：它的選單與對話框，以及系統顯示視窗標題的地方。

在 [Go To](go-to.md) 中，Hide Names 會偽裝結果並停用訊息預覽。你輸入的搜尋內容會維持可見。

在 [Agent Usage](usage.md#subscriptions) 中，Hide Names 會偽裝儀表板、側欄與設定中的帳號標籤和遠端機器名稱。Claude 與 Pi 的設定指南會隱藏私人資料夾，同時讓檔名維持可見。複製按鈕仍然會把完整的路徑與指令放到剪貼簿。

在 [Database Explorer](database-explorer.md#hide-names) 中，面板與窗格會遮蔽名稱、值與 SQL。你仍可以瀏覽並複製原始資料。SQL 與連線的變更會被停用。

重新命名的對話框裡仍然是真實名稱，而複製機器的登入指令時，複製到的也是真實的指令。

不論名稱是顯示還是隱藏，通知都會顯示在同一種大小的卡片中：標題或文字太長放不下時，會截到只剩第一行，把游標停在卡片上就會顯示全部內容。Herdr 自己的通知卡片會隨文字變大，但 Herdr 只把那種卡片給它自己的通知 mod 使用。

按鍵設定在 `keys.json` 的 `global` 底下：`cmd-shift-h` 會執行 `hide-names.toggle`。Usage 對話框的 Hide names 按鈕及其 `h` 鍵切換的是同一個模式。

---

[回到 README](../../.github/README.md)
