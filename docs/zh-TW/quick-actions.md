> 這是繁體中文翻譯，原文是 [quick-actions.md](../quick-actions.md)，以原文為準。

<a id="quick-actions"></a>

# Quick Actions

按 **Alt+Q** 或點一下狀態列中的終端機圖示，即可開啟你為專案儲存的指令。標頭會標示目前的 checkout 與機器。選取一個動作，然後按 Enter 或點一下 **Run**。前景動作會在你開啟選擇器時所在的 space 與資料夾中，開啟一個已命名的終端機分頁。執行結束後，輸出會留在那裡。

![Quick Actions 中已儲存的專案指令，以及最近的工作區選單和 Back 與 Forward 箭頭](../images/workspace-tools.webp)

<a id="a-ddev-example"></a>

## DDEV 範例

1. 在 DDEV 專案中開啟終端機，然後按 **Alt+Q**。
2. 點一下 **New action**。名稱輸入 **DDEV project details**，指令碼輸入 `ddev describe`。
3. 選擇 **New tab**。若要把這個動作限定在這個專案，請在 **Only in** 中輸入它的 repo 資料夾名稱。儲存之後，選取 **Run**。

在空白的清單中，**Add 2 examples** 會在本機儲存兩個內建的預設項目：`git status --short --branch` 與 `ddev describe`。選擇 **Run** 即可執行其中一個。

現有專案的測試、lint 或建置指令也可以用同樣的方式處理。測試在 DDEV 中執行的專案，可以把它實際使用的指令原樣儲存下來。**Favorite** 會把常用的動作排在最前面。

<a id="commands-and-context"></a>

## 指令與情境

- **Script** 接受直接輸入的文字，或這台電腦上的指令碼檔案。在另一台機器上執行時，Herdr 會為那一次執行把展開後的指令碼複製過去。Auto 會使用指令碼檔案的副檔名；若是直接輸入的文字，在 Unix 上使用 `sh`，在 Windows 上使用 PowerShell。
- **Only in** 接受 repo 資料夾名稱、資料夾路徑與萬用字元樣式。執行時會在目標機器上再次檢查這個篩選條件。
- `{folder}`、`{repo}` 或 `{branch}` 這類變數，會變成指令碼所用語言中一個加上引號的值。請寫成 `cd {repo}`，這樣含有空格的路徑才會維持為單一引數。`{ask:Label=default}` 會在執行前提示你輸入一個值。
- **Background** 會啟動一個獨立的核心終端機，並在選擇器中顯示它的輸出與停止控制項。預設的逾時時間是 30 分鐘。會讀取輸入的指令請使用前景分頁。
- 在編輯表單中，**Key** 會提供這個動作的指令，供自訂的全域快捷鍵使用。狀態列項目會接收這些指令。
- **Write with an agent** 是選用的。它會在本機啟動所選的 agent 來建立或修改指令碼檔案。執行之前，請先在表單中檢查結果。

安裝了該 mod 時，選擇器中的齒輪會開啟 **Power Tools Settings → Quick Actions**。選擇一個資料夾來存放 agent 撰寫的指令碼，或以分鐘為單位輸入背景工作的逾時時間，然後點一下 **Apply**。預設是 30 分鐘。執行中的工作會維持原本的期限。

預設項目是這個 Herdr 家目錄私有的，存放在 `data/quick-actions.json` 中。展開後的指令碼與執行輸出存放在 `data/quick-actions/` 底下。來自上游的既有前景預設項目，在這個設定中會使用新分頁。如果選擇器原本的終端機關閉、移動或切換了目錄，請重新開啟選擇器。

改編自 [PowerMods Quick Actions](https://github.com/dougcunha/herdr-mods/tree/93c58b5a7d0b3ab7564c45e9ecad68cc1e10cc7c/quick-actions-app)。
