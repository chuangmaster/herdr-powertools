> 這是繁體中文翻譯，原文是 [usage.md](../usage.md)，以原文為準。

<a id="agent-usage"></a>

# Agent Usage

從 command palette 開啟 **Agent Usage**，點一下 Spaces 上方的小工具，或按 Cmd+Shift+U（使用 Windows 鍵位配置時為 Alt+Shift+U）。預設情況下，儀表板會顯示你的額度大概還能撐多久，以及這台電腦與已連線的機器上有哪些專案用掉了 token。

[依 agent 設定](#what-works-out-of-the-box) · [設定](#settings) · [預測](#will-it-last) · [側欄](#the-sidebar-widget) · [按鍵](#keys) · [資料來源](#where-the-figures-come-from)

![Usage 對話框：每個 agent 各有一則預測與一條尺規，兩張每週圖表與 Copilot 每月圖表，接著是專案、模型、session 與全年行事曆](../images/usage-whole.webp)

*Usage 對話框。圖中的每個專案、session 與數字都是虛構的。*

<a id="what-works-out-of-the-box"></a>

## 不用設定就能用的功能

在每一台想要讀取的機器上安裝 Node.js 18 或更新的版本。開啟儀表板，按 `r` 重新整理。**即使沒有額度讀數，也能追蹤 session。** 服務供應商可以回報 token 與費用，卻不告訴你訂閱還剩多少。

在 Windows 上，如果你為 **This computer** 選了某個 WSL 發行版，請在該發行版內安裝 Node.js。儀表板、側欄與 Simple mode 都會從那裡讀取用量。該發行版必須能存取 Herdr 安裝 Agent Usage 的 Windows 資料夾。

| 應用程式 | Session 用量 | 額度的來源 |
|---|---|---|
| Claude Code | 對話紀錄與回報的費用 | 每週與五小時額度來自 [statusline 快取](#set-up-claude-code)。已內附一個 helper。 |
| Codex | Session 檔案與估算的費用 | 帳號額度來自 session，或透過 Codex CLI 進行選用的[線上檢查](#online-quota-checks)。 |
| GitHub Copilot CLI | Session 檔案，以及 credits 或 premium requests | 快取的每月額度或 Free 方案餘額。[線上檢查](#online-quota-checks)可自行選用。 |
| Antigravity CLI | 本機的 planner 回覆，不含價格 | 每週與五小時額度需要[線上檢查](#online-quota-checks)。 |
| OpenCode | 資料庫紀錄與回報的費用（[需要 SQLite](#where-the-figures-come-from)） | 沒有內建的額度來源。 |
| Pi | 不匯入 session | [選用的擴充功能](#set-up-pi)會儲存回覆中附帶的 Claude 或 Codex 額度。 |

使用其他應用程式嗎？它可以[寫入一個本機額度檔案](#add-a-local-quota-source)，不需要另外的監控服務。Agent Usage 只會在這台電腦上讀取這些檔案。

<a id="settings"></a>

## 設定

若要在所有版面中停止 Agent Usage 的檢查，請在 **[Power Tools Settings](powertools-settings.md) → Features** 關閉 **Agent Usage**。小工具會消失，儀表板也會關閉。快捷鍵與 command palette 都無法重新啟動收集。這包含本機額度檔案、線上檢查與遠端掃描。已經在執行的指令可以跑完。你的歷史紀錄與偏好設定會保留。你另外在 Claude Code 或 Pi 中設定的 helper 仍會在那裡執行。

在 Agent Usage 中點 **Settings**，或從 command palette 開啟 [Power Tools Settings](powertools-settings.md) → **Agent Usage**。如果沒有安裝 Power Tools Settings，或它還沒有這個新面板，Agent Usage 會在獨立的對話框中開啟同樣的四個分頁。以下步驟在兩種對話框中都適用。

**正在升級嗎？** 如果兩個套件都有安裝，請兩個都更新。你的 agent 開關、devcontainer 偏好、模型規則、自訂價格與歷史紀錄都會沿用。原本可用的 Claude statusline 請保留。只要本機有 Antigravity 的對話紀錄，Agent Usage 預設就會納入。Codex、Copilot 與 Antigravity 的線上檢查會維持關閉，除非你個別開啟。較舊的 Copilot 連結若沒有記錄快取與機器，需要先[確認](#online-quota-checks)，讀數才會合併。

| 分頁 | 可以變更的內容 |
|---|---|
| **Subscriptions** | 顯示或隱藏額度、連結帳號、設定 Claude Code 與 Pi，或允許線上額度檢查。 |
| **Collection** | 開啟 [Simple mode](#simple-mode)。選擇要讀取哪些 agent，以及是否要在 devcontainer 中尋找 session。 |
| **Models** | 變更模型分類，並為第三方模型設定價格。 |
| **[Forecast](#forecast)** | 為所有 agent 設定活動時間、休息時間與休假日。 |

<a id="subscriptions"></a>

### Subscriptions

![Power Tools Settings 顯示分開的 Claude 與 Pi 讀數，線上檢查為關閉](../images/providers.webp)

- **Show** 控制側欄以及 Agent Usage 的兩種檢視。被隱藏的讀數仍會更新。如果你把所有可用的額度都隱藏了**，Manage subscriptions** 會帶你回到這裡。在完整的儀表板中，用量總計仍會顯示。
- **Check online** 允許已啟用的 CLI [在這台電腦與已連線的機器上](#online-quota-checks)聯絡它的服務供應商。隱藏某個額度不會改變這項權限。
- **Additional sources** 列出額度檔案，以及儀表板或側欄找到的 Codex CLI 與 Copilot CLI 讀數。如果少了某個來源，請在 Agent Usage 中按 `r`。如果是 Pi，請先送出一則訊息。有些回覆不含額度。

<a id="link-two-readings"></a>

#### 連結兩個讀數

1. 確認兩個應用程式使用的是同一個訂閱。不確定的話，就維持 **Unlinked**。
2. 在額外來源旁邊選擇 **Link…**。確認頁面會列出符合條件的目的地。一個檔案可以連結到同一個服務供應商的另一個獨立檔案，或連結到該服務供應商內建的 Claude 或 Codex 讀數。
3. 在目的地旁邊選擇 **Same account**。如果目的地是隱藏的**，Same account · link and show** 也會讓合併後的讀數顯示出來**。Back to subscriptions** 會取消這次變更。

目的地會列出它的來源。它的 **Show** 開關控制合併後的讀數。如果某個檔案原本的目的地已無法使用，你可以把該檔案選為另一個讀數的目的地。確認後會移除那個無法使用的連結，之後它不會再出現**。Unlink** 會恢復各自獨立的顯示設定，在來源無法使用時也同樣有效。

舉例來說，Claude Code 回報 38%，一分鐘後 Pi 回報 42%。連結之後，儀表板會顯示 42%。它會針對每個額度區間，各自選出最新的有效讀數。如果只有 Claude Code 回報了五小時額度，就保留那個讀數。當某個讀數過期時，同一個區間的另一個有效讀數會取代它。Codex 其他長度的額度（例如一天）會與五小時額度一起顯示。

連結到內建 Claude、Codex 或 Copilot 列的讀數，會加到該列上，而不是取代它：

- **圖表會保留它的歷史。** 連結的讀數會成為內建線條上的另一個點，百分比、尺規與預測都會跟著它。專案占比**、Burning now** 與「1% ≈」都會保留。
- **其他應用程式的用量會顯示在你的專案底下。** 圖表會把每一次上升分攤給當時在這裡活動的專案；如果上升時這裡沒有任何東西在執行，就畫成「other」。尺規會依各專案在該區間用量中的占比，分配整體百分比：Claude 與 Codex 以費用計算（費用不明時以 token 計算），Copilot 則以其呼叫被計入的費用計算。內建讀數原本就是這樣運作的。
- **較低的讀數不會馬上被採信。** 內建讀數會與同一個每週或每月區間中最新的連結讀數比較。比另一個讀數低不到 3 個百分點的讀數視為雜訊，保留較高的那個。較新的讀數如果比較舊的讀數低 3 個百分點以上，會先擱置，直到它至少新了 10 分鐘。之後它就算作額度重置，圖表會在那裡下降。
- **另一個區間會重新開始。** 連結讀數的重置時間如果與內建讀數相差超過 3 小時，就屬於另一個區間。當它是最新的有效讀數時，圖表會從它開始畫那個區間，並納入自該區間開始以來執行過的專案。否則就只保留內建讀數。

沒有連結到內建列的讀數不會有專案占比或 **Burning now**，因為它沒有任何 session 紀錄。下方的專案清單仍會計入 Agent Usage 讀得到的 session。

<a id="set-up-claude-code"></a>

### 設定 Claude Code

**如果 Claude 的額度已經有顯示，請保留目前的設定。** Claude Code 的 session 歷史不需要 statusline 就能運作。內建的額度讀取器需要一份相容的快取。你可以使用內附的 helper，不必自己寫腳本。

開啟 **Subscriptions → Set up Claude**。當儀表板偵測到有 Claude Code 專案但沒有讀數時，也會提供 **Set up Claude**。在選擇下列任一做法之前，請先檢查畫面上顯示的設定檔（通常是 `~/.claude/settings.json`）是否已經有 `statusLine` 項目。

- **還沒有 statusline 嗎？** 選擇 **Copy JSON**。只把 `statusLine` 項目合併到你的設定中，其他項目保持不變。helper 請留在畫面顯示的安裝路徑。它會顯示每週百分比；如果只有五小時區間可用，就顯示五小時百分比。
- **已經有自訂的顯示內容嗎？** 如果它會寫入[相容的快取](#limits-from-a-statusline-of-your-own)，就保持原狀。否則請先把現有的指令存下來，再選擇 **Custom statusline → Copy example**。把 `node /path/to/previous.mjs` 換成你的執行檔與引數。保留複製來的指令中的 helper 路徑與 ` -- ` 分隔符號，然後更新現有的 `statusLine` 項目。

舉例來說，如果顯示用的腳本放在名稱含空格的資料夾中，指令可能會像這樣。

```sh
node "/path/to/agent-usage/claude-statusline.mjs" -- node "/path/to/My Scripts/status.mjs"
```

包裝指令時，helper 會儲存額度欄位，並把原始輸入傳給你的指令。顯示內容由你的指令決定。如果用到管線、重新導向或 shell 函式，請把原本的指令放進獨立的腳本，並在 `--` 之後傳入該腳本的直譯器與路徑。在 Windows 上，請傳入原生執行檔，或 `node` 加上腳本路徑。這個包裝程式無法直接啟動 `.cmd` 或 `.bat` 啟動器。Agent Usage 絕不會編輯你的 Claude 設定。若要復原變更，請還原先前的 `statusLine` 項目，或移除你加入的項目。

**驗證任一種設定。** 重新啟動 Claude Code，送出一則訊息，然後在 Agent Usage 中按 `r`。只有在 [Claude Code 的 statusline 輸入](https://code.claude.com/docs/en/statusline)提供了有效的額度時，helper 才會寫入 `~/.claude/statusline/.usage-cache.json`。如果兩個區間都沒有，它不會動先前的快取。

![Power Tools Settings 中的自訂 statusline 說明與快取格式](../images/claude-statusline.webp)

<a id="set-up-pi"></a>

### 設定 Pi

如果 Pi 在這台電腦上執行，請開啟 **Subscriptions → Set up Pi**。第一個路徑是 Agent Usage 內附的檔案。第二個是 Pi 尋找該副本的位置。這張圖中的路徑屬於示範環境，請使用你電腦上顯示的路徑。

![Pi 設定畫面，顯示來源檔案、目的地與重新載入指令](../images/pi-setup.webp)

1. 找到 **Copy this file** 底下顯示的檔案。使用預設的 Herdr 主目錄時，它是 `~/.config/herdr-app/mods/agent-usage/pi-quotas.js`。
2. 把檔案複製到 `~/.pi/agent/extensions/pi-quotas.js`。必要時請建立資料夾。**Copy source path** 與 **Copy destination path** 會把路徑放到剪貼簿。你仍然需要自己複製檔案。開啟 Hide Names 時，畫面會隱藏私人資料夾，但按鈕複製的是完整路徑。
3. **僅適用於多個設定檔。** 在啟動 Pi 之前設定環境變數 `PI_HERDR_ACCOUNT`。為每個設定檔取一個自己的標籤，例如 `work` 或 `personal`。在 Bash 或 Zsh 這類 shell 中，`PI_HERDR_ACCOUNT=work pi` 會只為那次啟動設定它。請使用 1–24 個小寫字母、數字或連字號，並以字母或數字開頭。標籤無效會讓擴充功能停止儲存。兩個設定檔如果標籤相同（包含都沒有標籤），會互相覆寫對方的讀數，並共用同一個服務供應商與來源的連結。
4. 如果你設定了標籤，請重新啟動 Pi。否則在 Pi 中執行 `/reload`。送出一則訊息。開啟 Agent Usage，按 `r`，然後查看 **Subscriptions → Additional sources**。當回覆提供了支援的 Claude 或 Codex 額度時，就會出現獨立的一列。更新 helper 之後，請複製新檔案並再次重新載入 Pi。

**要到哪裡檢查。** 擴充功能會寫入 `~/.local/state/herdr-usage/quotas/`。標籤為 `work` 的設定檔可能產生 `pi-claude-work.json`、`pi-bridge-claude-work.json` 或 `pi-codex-work.json`。即使標籤相同，直接使用的 Claude 與 Claude Bridge 也會分開。如果沒有出現檔案，請檢查標籤，以及回覆中是否含有額度。

**透過 Pi 使用 ChatGPT 嗎？** 擴充功能同時接受 `openai` 與 `openai-codex`。有些回覆不含額度標頭或事件。如果 Codex 的區間不見了或看起來很舊，請用同一個 ChatGPT 訂閱登入 Codex CLI，然後開啟 **Subscriptions → Codex → Check online**。在 Agent Usage 中按 `r`，並在 **Additional sources** 底下尋找 **Codex CLI**。確認帳號相符之後，你可以把它[連結](#link-two-readings)到 Codex。[線上檢查](#online-quota-checks)不需要 Codex 對話或 Pi 擴充功能就能運作。

擴充功能只會觀察回應中已經存在的額度欄位。它不發出任何請求、不儲存任何憑證，也不需要 Claude Code 的 statusline。能否取得讀數取決於服務供應商與傳輸方式。一般的 API key 可能不會提供訂閱讀數。這項整合不會匯入 Pi 的 session、token 或費用。

<a id="online-quota-checks"></a>

### 線上額度檢查

**線上檢查預設為關閉。** 若要允許對某個服務供應商進行檢查，請在 **Collection** 啟用該 agent，並在 **Subscriptions** 開啟它的 **Check online** 開關。這可能會立即觸發一次檢查。不需要額外的額度工具。每個指令都會使用執行它的那台機器上已安裝的 CLI 與目前的登入狀態。

| 觸發檢查的動作 | 執行的位置 |
|---|---|
| 開啟完整的儀表板、在那裡按 `r`，或讓它自動重新整理 | 這台電腦與已連線的機器 |
| 重新整理小工具或精簡對話框，或在 Herdr 處於作用中時讓它們每五分鐘輪詢一次 | 僅這台電腦 |
| 開啟 Power Tools Settings | 不檢查。Settings 會顯示最新的結果。 |

開關顯示的是權限。服務供應商下方的文字顯示每台機器的結果。沒有回報完成的檢查，會在 2 分半鐘後變成 **Check interrupted**。這包含本機掃描失敗時尚未完成的遠端檢查，或該機器沒有在 120 秒內回應儀表板的情況。如果檢查失敗，你可能仍會看到較舊的讀數以及上次成功的時間。請確認指名的那台機器上已安裝 CLI 並已登入，然後在儀表板按 `r` 重試。

關閉 **Check online** 可以阻止新的檢查。正在執行的指令可能會跑完。在 **Collection** 關閉 agent 會暫停檢查，並保留權限供日後使用。

在 Windows 上，選用的線上檢查會使用 Windows PowerShell，讓每個指令與它的子程序保持在一起。如果系統不允許這樣的設定，Agent Usage 會略過該指令。本機的用量收集仍可運作。

**Codex。** 每台機器會使用自己的 Codex CLI 登入，透過 [Codex app-server](https://developers.openai.com/codex/app-server/) 查詢五小時與每週的帳號額度。這需要 ChatGPT 登入。Agent Usage 不會開啟任何對話，也不會讀取任何憑證。它會把最新的讀數與 session 歷史及 Pi 檔案分開保存。

- 每台機器會顯示為獨立的 **Codex CLI** 來源。遠端的列會包含機器名稱。只有在雙方使用同一個訂閱時，才把來源連結到內建的 Codex 列或獨立的 Codex 檔案。
- 連結是針對特定機器與帳號 ID 的摘要值。ID 不同就需要重新確認。如果 CLI 沒有提供 ID，讀數會保持獨立。你可以用 **Show** 隱藏舊的 session 讀數。
- 檢查失敗時，先前的讀數會維持原本的時效。同一個帳號的部分回覆只會更新它所包含的區間。登出會在下次檢查時清除那台機器的線上讀數。停用檢查會隱藏 CLI 讀數，session 與 Pi 讀數仍可使用。

**Copilot。** 內建列會標示出擁有最新快取或 session 讀數的機器。線上檢查會向 Copilot CLI 查詢帳號額度，不會開啟聊天。每台機器的 **Copilot CLI** 讀數一開始都是獨立的，因為回覆中沒有經過驗證的帳號 ID。

- 只有在檢查過兩個帳號之後，才確認[連結](#link-two-readings)。一個連結會把某台機器的 CLI 與畫面所示機器上的一筆快取項目配對。單獨的 session 讀數無法連結。
- 如果所選的快取項目或機器變了，CLI 讀數會保持獨立。選擇 **Review link…** 來確認新的來源。在同一台機器上**變更 CLI 登入之前請先 Unlink**。Agent Usage 無法從 CLI 的回應偵測到這項變更。
- Chat、Completions 與 premium requests 會各自獨立更新。連結之後，premium 的更新會讓每個快取的 Free 餘額持續顯示，直到它重置或有更新的餘額出現。每個餘額都會顯示自己的時效。如果檢查失敗或你把它關掉，[離線快取](#copilot-quota-and-charges)仍然有效。

**Antigravity。** Agent Usage 會執行 `agy usage --json`，並在每台機器上針對每個區間取用量最高的有效模型群組。它會各自選出最新的有效每週與五小時讀數，因此某台機器的部分回覆不會讓另一台機器剩餘的區間消失。關閉線上檢查會隱藏內建的額度。對話紀錄的收集可以離線運作。

**在不同機器上使用不同帳號嗎？** 內建的讀取器仍會依 agent 跨機器選擇讀數。這樣的選擇無法驗證每台機器都使用同一個帳號。明確的連結則適用於額外來源。

<a id="add-a-local-quota-source"></a>

### 新增本機額度來源

應用程式可以在這台電腦的 `~/.local/state/herdr-usage/quotas/` 中寫入一個小型 JSON 檔案。每個來源、服務供應商與帳號各用一個檔案。每次收到回覆後，先寫入暫存檔，再把它重新命名以覆蓋先前的檔案。以下範例說明其格式。測試之前，請把範例時間換成實際的觀測時間與重置時間。

```json
{
  "v": 1,
  "provider": "example",
  "source": "client",
  "account": "work",
  "at": 1800000000000,
  "week": { "pct": 42, "resets": 1800259200000 },
  "fiveHour": { "pct": 11, "resets": 1800007200000 }
}
```

- `at` 與 `resets` 請使用 Unix 毫秒。觀測時間不能在未來。每個重置時間都必須晚於 `at`，且在該區間長度加五分鐘之內。
- 提供 `week`、`fiveHour` 或兩者皆提供。`pct` 請使用**已使用**的百分比，數值介於 0 到 100。零是有效值。沒有的區間請省略。過期的區間會等待新的讀數。
- 每個識別碼請使用 1–24 個小寫字母、數字或連字號。`provider` 與 `source` 請以字母開頭。選填的 `account` 也可以用數字開頭。請使用可區別、不含敏感資訊的標籤。不要放入憑證、access token 與原始標頭。
- 請使用一般、非隱藏的 `.json` 檔案，大小最多 8 KiB。Agent Usage 最多檢查 256 個目錄項目，並最多讀取 32 個檔案。它會忽略符號連結。服務供應商、來源與帳號標籤相同時，以最新的有效觀測為準。

在儀表板按 `r`，並查看 **Subscriptions → Additional sources**。移除檔案後，該讀數會在下次成功重新整理時移除。已儲存的連結可以用 **Unlink** 移除。

<a id="collection"></a>

### Collection

<a id="simple-mode"></a>

#### Simple mode

如果你只需要額度與預測，請開啟 **Agent Usage → Collection → Simple mode**。側欄仍會顯示每個訂閱最緊迫的額度。點一下它，或使用平常的快捷鍵，就能看到**所有**目前的區間，包含同一個帳號的每週與五小時額度。每個長條顯示已使用的百分比，短短的直線標記則代表平均步調。長條下方會顯示推估值或預計用完的時間，以及額度何時重置。

![精簡的 Agent Usage 對話框，含每週、每月與五小時額度](../images/usage-simple.webp)

Simple mode 使用[小工具的本機檢查](#the-sidebar-widget)。Codex 仍會讀取最新 session 的結尾來取得速率限制。選用的線上檢查只在這台電腦上執行。如果你的版面中沒有小工具，檢查會在精簡對話框開啟時執行。遠端讀數可能會過期。

Agent Usage 會在所有機器上略過完整的 session、專案、費用與 devcontainer 掃描。已經在執行的指令可以跑完。已儲存的歷史紀錄、價格與偏好設定都會保留。切換模式會關閉目前的用量檢視，Settings 則保持開啟。關閉 Simple mode 並重新開啟 Agent Usage，即可恢復儀表板與它的掃描。

<a id="agents-and-devcontainers"></a>

#### Agent 與 devcontainer

在 **Agents** 底下，選擇 Agent Usage 要在這台電腦與已連線的機器上讀取哪些應用程式。五個 agent 預設全部開啟。關閉某個 agent 會略過它的檔案與線上檢查，並保留它的歷史紀錄。匯入的訂閱仍可運作。儀表板會立即重新整理。當你變更有額度的 agent 時，側欄也會再檢查一次。

**Collect devcontainer usage** 對 Claude Code 與 Codex 預設為開啟。如果你只在主機上執行 agent，請把它關閉，這樣下次重新整理時每台機器都會略過 Docker。重新開啟會還原已儲存的容器用量。Docker 警告中的 **Open settings** 連結會直接帶你到這個開關。

<a id="models"></a>

### Models

**Other models** 清單包含透過 Claude Code 或 Codex 找到的第三方模型，以及設有規則或價格的模型**。Show all** 會納入其餘的模型。讓模型維持 **Auto** 就會使用[自動分類](#how-automatic-model-classification-works)，或選擇 **Other**、**Claude** 或 **Codex** 來修正它的分類。OpenCode 與 Antigravity 會留在各自的群組中。使用你自己的 key 的 Copilot 呼叫，在沒有自訂價格時算作 Other。

在儀表板上尚未定價的第三方模型旁邊選擇 **Set price…**，或在 **Models** 中選擇 **Price…**。以每百萬 token 的美元金額輸入輸入與輸出價格。快取輸入如果留空，就使用輸入價格。按 Enter 或 **Save**。切換到另一個價格時，尚未完成的輸入會保留在 **Resume draft** 底下，直到你關閉 Settings**。Cancel** 會捨棄目前的草稿。估算值會標上 ≈。已儲存的價格只在模型算作 Other 時才適用。

**Patterns** 可以把一個選擇、一個價格或兩者套用到多個名稱。用 `*` 代表任意字元，例如 `qwen*`。選擇 **Other**、**Claude or Codex** 或 **Price…**。比對時不分大小寫。完全相符的名稱優先於樣式，其次是非萬用字元數量最多的樣式。× 會移除樣式與它的價格。變更會重新整理開啟中的儀表板。

<a id="forecast"></a>

### Forecast

同一份每週時間表會套用到儀表板、側欄與 Simple mode 中的所有 agent。預設是**每天 08:00 到午夜**，以你的當地時間為準。

![Forecast 設定：平日有午休、週六時間較短、週日休息](../images/usage-forecast.webp)

1. 在某一天旁邊選擇 **Edit**。以 24 小時制輸入開始與結束時間。一天的結束請用 `24:00`。
2. 每段休息之後的時段，請各選一次 **Add period**。例如，午休一小時就輸入 `09:00–12:30` 與 `13:30–18:00`。跨夜的班請在午夜切開，分到兩天。
3. 休假日請移除所有時段。一週內至少要保留一個活動時段。
4. 在 **Also apply to** 底下，選取其他要使用相同時間的日子**。Save** 也會取代那些日子的時間**。Restore defaults** 會重設整週。

儲存後會重新計算目前的每週與每月預測，包含已經過去的時間。日光節約時間切換時，被跳過的分鐘不會增加時間，重複的分鐘只要落在你的時間內，每次都會計入。休息期間的實際用量仍會計入。如果你的 agent 經常在午休或夜間工作，請把那些時間納入，估算會更準。五小時額度、近期的用量激增與終端機的 statusline 都與這份時間表無關。

<a id="will-it-last"></a>

## 夠不夠用

**Forecasts** 會顯示重置時的預期用量、你可能在何時達到額度上限，或已用盡的額度何時重置。每則每週或每月預測都有一個彩色的風險指示。第二行顯示每日預算或近期的用量激增。尺規、圖表與側欄會把推估的用完時間四捨五入到同一個半小時。

**為什麼我已經超過步調，卻還夠用？** 步調線顯示的是，如果平均分配用量，到現在你應該用掉多少。推估值至少會計入一個平均的活動日。每日預算使用同一個平均值，計算方式是每週排定的時數除以有活動時間的天數。以預設時間表來說，在第一天一早，已使用 8% 會推估為整週 56%，即使你已經超過步調線。

- **尺規**會把每個訂閱的週或月，與較短的額度（例如五小時）歸在一起。空間足夠時，一列可以放兩條。在有資料的情況下，彩色區段會估算各專案的占比。斜線網底表示推估的額外用量。刻度標示午夜；如果是較短的區間，則標示小時。Copilot 的每月尺規會標示星期一，並顯示讀數的時效。
- **圖表**會比較已記錄的用量、平均步調與推估值。陰影標示休息時間與休假日。平均步調與推估值在這些時間會保持水平。Copilot 的每月圖表每天一階。寬度達 900 px 時可並排兩張圖表，達 1200 px 時可並排三張。放不下或有四張以上時，預測會上下堆疊，你可以用圖表名稱或箭頭切換圖表。按 Tab 讓焦點移到圖表控制項，再按 Enter 或 Space 啟用它。
- **近期的用量激增**會顯示為第二條虛線推估，條件是用量在至少 20 分鐘內上升至少兩個百分點，而且照這個速度，會在最新讀數之後的八小時內、並在重置之前用完每週額度。
- **Burning now** 顯示過去一小時內活動的專案，包含 Herdr 以外的 session。在有專案資料的情況下，它會估算每小時用量，以及額度的 1% 值多少費用。Copilot 使用 credits 或 premium requests。

<a id="where-it-went"></a>

## 用到哪裡去了

- **Range** 會把過去 24 小時、7 天、30 天或全部歷史（`1` 到 `4`）與前一個期間比較（如果有的話）。它會顯示 token、其組成與費用。
- **Projects** 清單會顯示 token、費用與占比，旁邊附有走勢小圖。點一下某一列可以篩選儀表板，點一下已開啟專案的名稱則可前往它的 space。同一個專案在各處都使用同一種顏色。同名的專案會以上層資料夾或機器名稱區分。
- **長條與最大的 session。** 長條會依專案堆疊每小時、每天或每週的用量。session 清單包含用量達到或超過該範圍平均值的 session。
- **模型與機器。** 依 agent、模型與機器比較 token 與費用。展開某台機器可以看到 devcontainer 與 plugin eval。Copilot 的群組包含它的 Claude 與 GPT 呼叫**。Other models** 包含透過 Claude Code 或 Codex 使用的第三方模型，以及使用你自己的 key 的 Copilot 呼叫，後者會標示為 **Copilot (BYOK)**。

<a id="the-year"></a>

## 全年

行事曆顯示過去十二個月、最忙碌的一天、活動天數與最長的連續紀錄。另有長條分別顯示先前各週的尖峰用量，以及最多十二個先前的 Copilot 月份。長條在 85% 時轉為琥珀色，在 100% 時轉為紅色。

如果 Codex 短暫回報了較晚的重置時間，隨後又回到原本的區間，這個暫時的區間會被略過。虛線外框標示提早結束的一週。把游標移上去，可以看到它持續了多久，以及提早多久重置。

<a id="the-sidebar-widget"></a>

## 側欄小工具

每個訂閱各有一列，顯示它最緊迫的額度。點一下讀數可以開啟儀表板，或在 [Simple mode](#simple-mode) 中開啟精簡清單。小工具的高度從 62 px 開始，三列時增加到 84 px，六列時達到 144 px。超出的列可以捲動。自訂的高度會維持不變。

- **預測。** 頁尾會標示出預計最先用完的額度。已用盡的額度會保留 100% 的長條。如果全部都用盡了，預測會留白。當所有讀數都是最新的、還有餘裕，而且沒有近期的用量激增時，它會顯示「both will last」或「all will last」。
- **游標停留。** 把游標指向某一列，可以預覽它的預測或重置時間。移開後會恢復摘要。在收合的側欄中，請把游標停在標誌或百分比上。
- **時效。** 超過六小時的 Claude、Copilot、Antigravity、Codex CLI 與匯入讀數會以較暗的顏色顯示。頁尾會優先採用較新的預測。最後一個已知的區間重置之後，會顯示 **Awaiting reading**，直到下一次回報為止。從未回報過額度的 agent 不會有額度列。新的 0% 是有效的讀數。
- **重新整理。** 點一下重新整理圖示，可以立即進行本機輪詢。當 Herdr 處於作用中時，小工具每分鐘檢查一次 Claude 與 Copilot 的快取及匯入的檔案，每五分鐘檢查一次 Codex。它也會接收儀表板的結果。小工具會略過在 **Collection** 中停用的 agent。匯入的檔案不受影響。[線上檢查](#online-quota-checks)有各自的開關。

<a id="keys"></a>

## 按鍵

- **Simple mode** — `r` 重新整理本機額度，`h` 切換 Hide Names，Escape 關閉清單。
- **儀表板** — `1` 到 `4` 選擇範圍，`r` 重新整理，`h` [隱藏名稱](hide-names.md)。Escape 會先清除專案篩選，再關閉儀表板。
- **Settings** — Tab 與 Shift-Tab 在控制項之間移動。Enter 或 Space 啟用取得焦點的按鈕或開關。Escape 會先從設定步驟或連結確認頁面返回，然後才關閉 Settings。× 會直接關閉 Settings。

預設的 `keys.json` 在 `global` 中把 `cmd-shift-u` 綁定到 `mod.open:agent-usage`。你也可以綁定 `agent-usage.refresh`、`agent-usage.day`、`agent-usage.week`、`agent-usage.month`、`agent-usage.all`、`agent-usage.names`、`agent-usage.claude`、`agent-usage.codex`、`agent-usage.copilot`、`agent-usage.agy` 與 `agent-usage.settings`（也可以寫成 `agent-usage.providers`）。

<a id="where-the-figures-come-from"></a>

## 數字的來源

預設情況下，收集器會讀取每台機器上的檔案。只有[線上額度檢查](#online-quota-checks)會要求已啟用的 CLI 聯絡它的服務供應商。

Token 包含輸入、輸出、快取寫入與快取讀取。Claude Code 與 OpenCode 會回報費用。Agent Usage 會依它的價格表估算 Codex 的費用，並依你的[自訂價格](#models)估算其他模型的費用。≈ 符號表示估算值。Copilot 的費用以 [credits 或 requests](#copilot-quota-and-charges) 顯示。

- **Claude Code 與 Codex。** [收集器](../../packages/agent-usage/mods/agent-usage/collect.mjs)會讀取 `~/.claude/projects` 中的 Claude Code 對話紀錄與費用紀錄，以及 `~/.codex/sessions` 中的 Codex session。有 ripgrep 時會使用它。
- **GitHub Copilot CLI。** 收集器會讀取 `~/.copilot/session-state/<session>/events.jsonl`，或 `COPILOT_HOME` 底下對應的資料夾。[額度與費用的細節](#copilot-quota-and-charges)說明了為什麼專案用量可能與帳號餘額不同。
- **Antigravity CLI。** 收集器會讀取 `~/.gemini/antigravity-cli/brain/<id>/.system_generated/logs/transcript.jsonl` 中的 planner 回應，每個步驟讀一次。Session 標題、專案與 subagent 的細節在可取得時來自 `conversation_summaries.db`。專案也可能來自 `history.jsonl`。Agy 的模型會留在自己的群組中，沒有價格。
- **OpenCode。** 收集器會透過 Node 內建的 `node:sqlite` 以唯讀方式讀取 `~/.local/share/opencode/opencode.db`；如果 Node 不支援唯讀 SQLite，則使用 `sqlite3` 指令。它會遵循 `XDG_DATA_HOME` 與 `OPENCODE_DB`。如果資料庫被鎖定或無法讀取，或兩種 SQLite 讀取方式都無法使用，Agent Usage 會略過 OpenCode 掃描，並照常收集其他 agent。OpenCode 2 的助理回覆與壓縮（compaction）用量會計入 token 與回報的金額。較舊的資料庫與等待遷移的 session 也受支援。費用為零或缺少費用時會顯示「no price」。OpenCode 本身沒有額度讀數。如果你透過 OpenCode 使用 Claude 或 ChatGPT 訂閱，這些呼叫會消耗該訂閱的額度。內建的額度明細只能把這些用量歸到 Claude Code 或 Codex 記錄過的專案。
- **Codex session 額度。** 收集器會略過 subagent 中從上層 session 複製來的讀數，以及 Spark 這類模型專屬的額度。同一個區間內下降至少三個百分點時，需要至少十分鐘後出現第二個較低的讀數，才會確認為重置。
- **Claude 額度。** 內建的讀取器使用位於 `~/.claude/statusline/.usage-cache.json` 的 [statusline 快取](#set-up-claude-code)。閒置的 session 可能會用較舊的讀數覆寫較新的讀數。會追蹤每個 session 最後一次讀數（`week.seen`）的自訂 statusline，可以立即回報重置。否則讀取器會等待至少十分鐘後出現第二個較低的讀數，而且期間沒有出現更高的讀數。
- **Plugin eval。** 每個 `claude plugin eval` session 都有自己的設定資料夾。Agent Usage 會從 `evals/results` 或 plugin manifest 指定的資料夾讀取結果。它會把費用算在該 plugin 的專案底下。Token 需要保留的 trace（`--keep-temp`），一旦讀取過就會留在歷史紀錄中。請查看 **Machines → Plugin evals**。用 `--output-dir` 寫到其他位置的結果不在掃描範圍內。
- **其他機器。** Herdr 會在每台已連線的機器上用 `sh` 與 `node` 執行同一個收集器，並重複使用 `~/.cache/herdr-agent-usage` 中的副本。執行失敗、沒有 Node.js 或耗時超過 120 秒的機器會顯示為 **unreachable**。這個逾時包含複製收集器的時間。如果某台機器回報沒有 Node.js，掃描會立即停止等待那台機器。
- **Devcontainer。** Docker 探索對 Claude Code 與 Codex 預設為開啟。專案會包含其容器的用量。如果 Docker 失敗**，Machines** 會顯示錯誤。請在 [Collection](#collection) 中變更探索設定。
- **歷史紀錄。** 每台機器會把每日總計與區間讀數保存在 `~/.local/state/herdr-usage/`，讓用量紀錄可以比對話紀錄留得更久。Copilot 的月份存在 `copilot.json`。`agy.json` 中的 Antigravity 總計使用對話 ID，因此之後才辨識出來的專案只會計算一次。如果對話紀錄有一部分消失了，Agent Usage 會保留該對話與模型已儲存的每日總計。沒有 ID 的較舊總計會被保留。Agent Usage 無法可靠地修復那些總計中的重複項目。
- **Codex 價格。** 每次重新整理都會把 `collect.mjs` 中附日期的 `CODEX_PRICES` 表套用到已儲存的用量，包含過去的 GPT-6.3 Astra session。缺少的模型會顯示「no price」。

第一次掃描時，儀表板會在本機數字就緒後立即顯示，並在其他機器回覆時陸續加入。**Partial** 表示總計仍可能變動。請查看 **Machines** 底下，了解哪些機器還在讀取。如果這台電腦沒有在 120 秒內回應，請使用 **Try again**。

如果本機收集器失敗，把游標停在 **Try again** 旁邊的錯誤上可以看到細節**。Hide Names** 會隱藏可能包含個人路徑的錯誤細節。

重新整理時，先前完整的數字會持續顯示，直到掃描完成。如果那些數字已不符合你選擇的 agent，儀表板會像第一次掃描時一樣顯示部分結果。等待回覆期間，儀表板會保留你的專案篩選，並附上可清除它的 **×**；如果掃描完成後已不包含該專案，就會清除篩選。完整的儀表板在開啟且 Herdr 處於作用中時每五分鐘重新整理一次，有 agent 在工作時則每兩分鐘一次。

<a id="how-automatic-model-classification-works"></a>

### 自動模型分類的運作方式

Claude Code 與 Codex 可以透過閘道或 Ollama 這類本機服務執行第三方模型。有些紀錄會為不認識的模型回報預設 Claude 模型的價格。當 Agent Usage 辨識出第三方模型時，會排除那個價格。

- **Claude Code。** 如果某個模型只出現在模型價格不明的 session 中，就算作 Other。名稱含有 `claude` 的模型會留在 Claude 群組，以因應較新的 Claude 模型。
- **Codex。** 如果某個模型只透過 OpenAI 以外的服務供應商執行，而且在內建的價格表中沒有價格，就算作 Other。

每台機器會把它的判斷結果記在 `~/.local/state/herdr-usage/models.json`。閘道可能會用不同的名稱掩蓋模型，自訂的價格表也可能影響自動偵測。這些情況請在 [Models](#models) 中修正。

**Other models** 會計入用量總計、專案、長條與行事曆。主要使用這類模型的 session 會在 **Biggest sessions** 中顯示該群組的圖示。它們的費用需要自訂價格。把模型分類為 Other 會把它的 token 從訂閱的專案明細中移除。服務供應商回報的額度百分比則維持不變。

<a id="copilot-quota-and-charges"></a>

### Copilot 額度與費用

**餘額有多新？** 預設情況下，Agent Usage 會使用所有機器中最新儲存的額度，包含較舊 session 檔案中的快照。每筆快取項目都保有各自的每月歷史，即使兩個帳號在同一時間重置也一樣。送出訊息可能會增加 token，卻不會更新那個餘額。若要手動更新快取，請在 Copilot CLI 中執行 `/usage`，然後在儀表板按 `r`。Agent Usage 讀取的是儲存的檔案，絕不會解析該指令的畫面輸出。

Copilot CLI 與 VS Code 的 Copilot 都可以更新 `copilot-user-cache.json`。較舊的 CLI 版本可能只把回應保留在記憶體中。如果設定了 `COPILOT_CACHE_HOME`，收集器會到那裡尋找，否則就到該平台的快取資料夾尋找。

| 平台 | 預設資料夾 |
|---|---|
| macOS | `~/Library/Caches/copilot` |
| Linux | `$XDG_CACHE_HOME/copilot` 或 `~/.cache/copilot` |
| Windows | `%LOCALAPPDATA%\copilot` |

**哪些會計入額度？** 每月餘額（`premium_interactions`）涵蓋所有用戶端，包含 VS Code 與 github.com。Agent Usage 只能把費用歸到它讀得到的 CLI session。它會依這些 session 估算內建尺規的專案區段，因此在其他用戶端完成的工作可能會出現在 CLI 專案底下。[連結](#link-two-readings)到快取的 CLI 讀數會保留這樣的分配。沒有連結的 CLI 讀數則沒有。

Copilot Free 會分別顯示 **Chat** 與 **Completions**，並附上剩餘數量與每個讀數的時效。側欄會優先採用有效的 Chat，其次是 Completions，再來是 premium 讀數。premium 額度為無限或零時，不會有 premium 圖表。Session 用量仍會顯示。以你自己的 key 計費的呼叫會出現在 **Other models** 底下，不計入 Copilot 的額度。

**顯示的是哪一種單位？** Agent Usage 在整個收集範圍內，跨機器使用同一種單位。

- 當最新的內建讀數顯示為依 token 計費（`token_based_billing`），而且至少有一次呼叫記錄了 credits 時，會顯示 **AI Credits**。`usage.copilotUsage.totalNanoAiu` 的每一個單位是十億分之一個 credit。缺少這個欄位的呼叫沒有 credit 數字，因此總計可能不完整。
- 其他情況一律使用 **Premium requests**，以呼叫的倍數（`usage.cost`）計算。如果方案以 credits 列出額度，卻沒有任何呼叫記錄 credits，額度仍以 credits 顯示。由於單位不同，**Burning now** 會省略速率。

較舊的 CLI 版本可能只記錄回覆的輸出 token。當單次呼叫的關閉摘要與該回覆相符時，Agent Usage 會補上輸入、快取 token 與請求費用。否則就只計算輸出 token。devcontainer 中的 Copilot session 不在掃描範圍內。

<a id="limits-from-a-statusline-of-your-own"></a>

### 用你自己的 statusline 提供額度

[內附的 helper](../../packages/agent-usage/mods/agent-usage/claude-statusline.mjs) 就是一個可運作的範例。若要使用你自己的寫入程式，請從 stdin 讀取一次 [Claude Code 的 JSON 輸入](https://code.claude.com/docs/en/statusline)。繼續把你的顯示內容輸出到 stdout。只把額度欄位儲存到 `~/.claude/statusline/.usage-cache.json`。同樣的說明也可以在 **Custom statusline → Copy format guide** 底下取得。

| 輸入欄位 | 快取鍵 | 值 |
|---|---|---|
| `rate_limits.seven_day.used_percentage` | `sevenDay` | 已使用的百分比，0–100 |
| `rate_limits.seven_day.resets_at` | `sevenDayResets` | Unix 秒 × 1,000 |
| `rate_limits.five_hour.used_percentage` | `fiveHour` | 已使用的百分比，0–100 |
| `rate_limits.five_hour.resets_at` | `fiveHourResets` | Unix 秒 × 1,000 |

快取範例，其中的時間戳記僅供示意，單位為 Unix 毫秒

```json
{
  "sevenDay": 42,
  "sevenDayResets": 1800259200000,
  "fiveHour": 11,
  "fiveHourResets": 1800007200000
}
```

請使用實際的重置時間。Claude 快取與[本機額度檔案](#add-a-local-quota-source)的格式不同。只有在兩個欄位都存在時，才納入某個 Claude 區間。零是有效值。如果兩個區間都沒有，就不要動檔案。請以不可分割的方式取代檔案，並維持檔案為私有。Agent Usage 會用檔案的修改時間作為讀數的時效。現有的腳本如果使用 ISO 格式的重置日期或選用的 `week` 歷史，可以繼續這樣寫。內附的 helper 也會寫入那份歷史，以及相同結構的 `fiveHourWindow`：它會保留每個 Claude Code session 的最後一次讀數，因此閒置的 session 重新繪製較舊的讀數時無法拉低快取，而區間內的額度重置仍會立即顯示。

---

[回到 README](../../.github/README.md)
