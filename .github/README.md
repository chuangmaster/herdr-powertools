# Herdr Power Tools

> **這是繁體中文翻譯。** 原文是英文的 [README.md](../README.md)（English），以原文為準；各功能的詳細說明頁也有中文版，在 [docs/zh-TW/](../docs/zh-TW/)。這個 repo 是 [stefanoginella/herdr-powertools](https://github.com/stefanoginella/herdr-powertools) 的 fork，`zc` 分支多了 [Process Explorer](#process-explorer) 面板和 `zc-powertool` 版面，差異與安裝方式見 [zc/README.md](../zc/README.md)。

## agent 寫程式的時候，你離程式碼不遠。

Power Tools 為 [Herdr](https://herdr.dev) 加上編輯器、專案搜尋和 Git 審查，讓你不必為了看 agent 做了什麼而切到 VS Code。可以整套安裝，也可以只挑需要的工具。

它不是 IDE。它涵蓋的是和 agent 一起工作時需要的事：讀程式碼、審查改動、做個小修正、然後 commit。如果你大部分的程式是自己手寫的，請繼續開著你的 IDE。如果你從來不看 agent 寫了什麼，你就用不到它。

![Herdr Power Tools：每週用量預測、專案資料夾和 Git 圖](../docs/images/power-tools.webp)

**支援的 agent。** Agent Usage 會讀取 Claude Code、Codex、GitHub Copilot CLI、OpenCode 和 Antigravity CLI。Pi 可以提供額度讀數。選用的 Git commit 訊息產生器可以使用 Claude、Codex 或 Copilot。檔案編輯器、搜尋、Git 工具和 Spaces 側欄在一般終端機下也能運作。agent 向 Herdr 回報狀態後，就會出現在 [Agents 側欄](../docs/zh-TW/unread-agents.md)。

[看整個視窗](../docs/images/overview.webp) · [安裝與更新](#安裝) · [升級先前的安裝](#升級先前的安裝)

*每張圖都是真實的 app，在示範用的工作區裡拍攝，其中的專案、session 和數字都是虛構的。*

## 有哪些功能

每個功能都有一頁完整說明：所有按鍵、限制和特殊情況。

| 功能 | 簡述 | Mod ID |
|---|---|---|
| [Agent Usage](../docs/zh-TW/usage.md) | 跨機器追蹤訂閱額度、token 用量和花費 | `agent-usage` |
| [Spaces 側欄](../docs/zh-TW/spaces-sidebar.md) | 把 space 分組、看 agent 動態、開啟本機 DDEV 服務 | `spaces-sidebar` |
| [Machine Stats](../docs/zh-TW/machine-stats.md) | 每台機器的 CPU、GPU、RAM、磁碟、功耗和溫度，顯示在側欄的機器名稱下方 | `machine-stats` |
| [Process Explorer](../packages/process-explorer/README.md) | 列出每個 process 的 CPU、記憶體和監聽的 port，可搜尋並終止。**此 fork 新增** | `process-explorer` |
| [Agents 側欄](../docs/zh-TW/unread-agents.md) | 追蹤任務、釘選 agent、把閒置的 agent 標為未讀 | `mark-agents-unread` |
| [Database Explorer](../docs/zh-TW/database-explorer.md) | 瀏覽本機資料表、審查 SQL 寫入。需要 Go helper | `database-explorer` |
| [Git Panel](../docs/zh-TW/git-panel.md) | commit 歷史、refs、分支審查和日常 Git 操作 | `git-panel` |
| [Git Diff](../docs/zh-TW/git-diff.md) | 並排的 diff 窗格，標出有變動的字 | `git-diff` |
| [File Editor](../docs/zh-TW/file-editor.md) | 在窗格裡編輯和預覽檔案，也能從終端機裡 Cmd-click 路徑開啟 | `file-editor`、`editor-links` |
| [Project Search](../docs/zh-TW/project-search.md) | 在專案的所有檔案裡搜尋和取代 | `project-search` |
| [Back and Forward](../docs/zh-TW/back-forward.md) | 回到你剛離開的分頁和窗格 | `back-and-forward` |
| [Power Tools Settings](../docs/zh-TW/powertools-settings.md) | 開關各項功能，設定外部 app、Quick Actions、Agent Usage 和分頁列標籤 | `powertools-settings` |
| [Quick Actions](../docs/zh-TW/quick-actions.md) | 執行為目前專案存好的指令 | `quick-actions` |
| [Spotify Mini](../docs/zh-TW/spotify-mini.md) | 控制 Mac 上的 Spotify 播放器、開啟歌曲以便收藏、開啟釘選的播放清單 | `spotify-mini` |
| [Go To](../docs/zh-TW/go-to.md) | 預覽等待中的 agent，跳到指定的窗格 | `go-to` |
| [Go to File](../docs/zh-TW/go-to-file.md) | 輸入部分檔名，開啟專案裡的任何檔案 | `go-to-file` |
| [File Explorer](../docs/zh-TW/file-actions.md) | 有圖示、變更標記、拖放和搜尋捷徑的 Files 面板 | `file-explorer` |
| [Hide Names](../docs/zh-TW/hide-names.md) | 把內容周圍的名稱換成假名，方便截圖或分享畫面 | `hide-names`、`tabs-names`、`pane-names`、`side-names`、`toast-names` |
| [Equalize panes](../docs/zh-TW/pane-menu.md) | 從終端機右鍵選單，讓分頁裡的窗格平均分配空間 | `pane-menu` |

`herdr-powertools` 版面把 Editor、Files、Search 和 Git 一起放在分頁列上，並顯示以上所有功能；你不在的窗格會變淡，分隔線在滑鼠移上去時亮起。這個 repo 也包含作者的快捷鍵和設定、給 coding agent 的說明，以及[拍這些圖片的腳本](../docs/screenshots/README.md)。

從 command palette 開啟 **[Power Tools Settings](../docs/zh-TW/powertools-settings.md) → Features**，可以開關 Spotify Mini、Machine stats、Agent Usage，或 Spaces 裡的 Docker 和 DDEV。也可以設定統計數據多久更新一次。這些偏好設定適用於所有版面**。Settings → Look** 控制窗格間距、側欄按鈕、space 標記，以及 agent 和 helper 的顯示方式。

## 導覽

### Agent Usage

**你的額度撐得到重置嗎？** 追蹤每週和每月的預測。在儀表板上開啟 **Settings**，可以選擇訂閱方案、把同一個帳號的讀數連結起來、控制資料收集、設定模型價格。[看每種 agent 回報什麼](../docs/zh-TW/usage.md#what-works-out-of-the-box)，以及如何設定 [Claude Code](../docs/zh-TW/usage.md#set-up-claude-code) 或 [Pi](../docs/zh-TW/usage.md#set-up-pi)。Codex、Copilot 和 Antigravity 的線上查詢預設是關閉的。

![Usage 對話框：每個 agent 依專案拆分的預測和尺規，Claude 和 Codex 的每週圖表、Copilot 的每月圖表，上面疊著側欄小工具](../docs/images/usage.webp)

- **把一週畫成圖：** 已使用量對照平均步調，以及照這個步調會在哪裡用完。
- **現在正在燒：** 過去一小時內用過 agent 的專案，以及速度多快。
- **用到哪裡去了：** 依專案、模型、session 和機器列出 token 和花費，並把一整年畫成日曆。

<kbd>Cmd</kbd>+<kbd>Shift</kbd>+<kbd>U</kbd> 開啟它，Spaces 上方的小工具讓額度一直看得到。開啟 [Simple mode](../docs/zh-TW/usage.md#simple-mode) 可以只顯示額度和預測，並暫停用量掃描。[Agent Usage 的完整說明](../docs/zh-TW/usage.md)

### Spaces 側欄

看到每個 space 的分支、agent 和容器。把 space 拖進資料夾，之後在同一個專案開的 space 會自動加入。

![Spaces 側欄：資料夾展開的樣子，以及同樣的資料夾收合成數字的樣子](../docs/images/spaces-sidebar.webp)

- **Agent。** 每個 space 上的數字是它的 agent 數量。顏色表示是否有 agent 或 helper 需要你。在 **Settings → Look → Agents** 可以選擇[把 agent 顯示在各自的 space 底下](../docs/zh-TW/spaces-sidebar.md#agents-under-their-spaces)，或保留獨立的清單。
- **容器就在那一列：** 一個按鈕啟動和停止專案的 DDEV 或 Docker Compose 容器。在執行中的本機 DDEV 專案上按右鍵，可以開啟它的網站、Mailpit 或 Adminer（如果有的話）。
- **順序是真的：** `space.next` 和 `space.prev` 會照畫面上的順序走。

[Spaces 側欄的完整說明](../docs/zh-TW/spaces-sidebar.md)

### Machine Stats

在側欄的每台機器底下顯示它有多忙：CPU、GPU、RAM 和磁碟，還有功耗和溫度。這台電腦和每台連線的機器（macOS、Linux 或 Windows）都會讀取，Herdr 在前景時每 10 秒一次，其他機器上不需要安裝任何東西。[每個數字的意義與限制](../docs/zh-TW/machine-stats.md)

![Spaces 側欄：This computer 底下的 CPU、GPU、RAM 和 SSD 數字、功耗和溫度](../docs/images/machine-stats.webp)

### Process Explorer

*這是此 fork 新增的功能，原版沒有。*

**誰占用了這個 port？誰在吃 CPU？** 右側面板列出這台電腦的每個 process，以及它的 CPU、記憶體和正在監聽的 port。選一個就能把它關掉。

- **搜尋：** 輸入名稱、PID 或 port 來篩選。輸入 `:5173` 這種寫法只比對 port，找出占用某個 port 的 process 最快。
- **排序和篩選：** 依 **CPU**、**Memory** 或 **Port** 排序，**With ports only** 只留下有在監聽 port 的 process。
- **結束 process：** 點一列選取它，再選 **Terminate**（請它自己結束）或 **Force kill**（強制結束）。
- **只補上 Machine Stats 沒有的：** 清單上方的一行顯示 Load、Swap 和記憶體壓力（Pressure），數值偏高時會變色。CPU 和 RAM 的總量請看側欄的 Machine Stats。齒輪裡的 **Overview** 可以換成完整的 CPU／記憶體卡片（**Full**），或關掉（**Off**）。
- **更新頻率：** 齒輪裡的 **Refresh every** 可選 1 到 30 秒或 **Paused**，**Refresh now** 立即更新。面板沒有顯示時不會在背景更新。

在 `zc-powertool` 版面裡，按分頁列右上角的 **Processes** 按鈕開啟或關閉。它只讀這台電腦，不讀遠端機器；程式裡有 macOS、Linux 和 Windows 三種平台的讀取方式。[Process Explorer 的說明](../packages/process-explorer/README.md)（英文）

### Agents 側欄

看誰需要你，以及每個 agent 正在做什麼。可以依優先度或 space 分組、把 agent 釘選到最上面、展開它的 helper。

![Agents 清單：閒置的 agent 被標為未讀後，從 Idle 移到 Done 的前後對照](../docs/images/unread-agents.webp)

- **追蹤任務。** Agents 清單（或把 agent 顯示在 space 底下的 Spaces 側欄）會顯示 [Claude Code、Codex 和 OMP 的任務進度](../docs/zh-TW/unread-agents.md#set-up-task-lists)。你正在看的 agent 和任何需要你的 agent 會展開檢查清單；其他工作中的 agent 只顯示目前的任務。
- **回頭看答案。** 點一下閒置 agent 上的圓環，把它標為未讀。那個點會留著，直到你回來、清除它，或 agent 再次開始工作。

<kbd>Cmd</kbd>+<kbd>Alt</kbd>+<kbd>1</kbd> 到 <kbd>9</kbd> 會依清單順序跳到前九個 agent。[Agents 側欄的完整說明](../docs/zh-TW/unread-agents.md)

### Database Explorer

![本機資料庫窗格](../docs/images/database-explorer.webp)

瀏覽目前 space 裡的 SQLite、MySQL、MariaDB 和 PostgreSQL。在確認之前檢查 SQL 並預覽支援的寫入操作。[建置 helper 並連線](../docs/zh-TW/database-explorer.md)。

### Git Panel

**把你所在的 repo 畫成圖。** 每個分支是一條 commit 線，尚未 commit 的內容在最上面；另一個檢視列出分支、remote、tag 和 stash。

![Git 面板：commit 和分支的圖，以及 Refs 檢視](../docs/images/git-panel.webp)

- **日常的 git，點一下就好：** stage、commit、fetch、pull、push、切換、開分支、打 tag 和 stash。
- **幫你寫訊息：** 請 Copilot、Claude 或 Codex 寫 commit 訊息，然後自己修改。
- **GitHub 一目了然：** 有 [`gh`](https://cli.github.com) 的話，分支會顯示它的 pull request，commit 會顯示它的 checks。開啟失敗的 check 可以閱讀和複製 job log。
- **Go to Open Checkout** 帶你從已 checkout 的分支跳到它開著的 space。
- **不做激烈的事：** 它從不 rebase、merge、reset 或 force。那些留在終端機裡做。

[Git 面板的完整說明](../docs/zh-TW/git-panel.md)

### Git Diff

**一個檔案一個檔案地讀改動。** 在 Git 面板點一個檔案，它的 diff 會開在窗格裡：空間夠的話並排顯示，標出有變動的字，沒變的行收合起來。

![diff 窗格：並排的改動，標出變動的字，其中一個檔案勾選為已看過](../docs/images/git-diff.webp)

<kbd>J</kbd> 和 <kbd>K</kbd> 在檔案間移動，<kbd>V</kbd> 把檔案標為已看過並前往下一個，<kbd>S</kbd> 在 Split 和 Unified 之間切換。展開間隔可以看更多上下文，也可以 stage 單一個 hunk。選擇 **Review branch…** 可以和某個 base 比較、對改動的行儲存意見，並回到上次審查之後的改動。[diff 窗格的完整說明](../docs/zh-TW/git-diff.md)

### File Editor

**終端機旁邊的編輯器。** 在 Files 面板單擊檔案，會在同一個斜體分頁裡瀏覽。在 Files 裡按 Enter 或開始編輯，會讓那個分頁保持開啟；預設雙擊也會。<kbd>Cmd</kbd>+<kbd>S</kbd> 存檔，不會自動存任何東西，未存的文字在重啟後還在。

![編輯器裡的 Markdown 檔案，以及它的預覽](../docs/images/file-editor.webp)

- **從終端機：** Cmd-click `src/app.ts:42:7`，會開在那一行那一欄。
- **預覽：** Markdown、圖片、PDF、Office 和 OpenDocument 檔案、CSV、SVG 和 HTML。可以捲動頁面、用縮圖跳轉，或依工作表瀏覽活頁簿。部分格式需要選用的本機工具。
- **一次看兩個檔案：** <kbd>Cmd</kbd>+<kbd>\\</kbd> 或拖曳分頁，把檔案放到第二側，在第一個旁邊或下面。Markdown 可以在那裡邊打字邊顯示預覽。
- **自上次 commit 以來：** 文字旁的一條標記顯示新增、修改和刪除的行。
- **常用工具：** 尋找和取代、多重游標、行操作和註解指令。

[檔案編輯器的完整說明](../docs/zh-TW/file-editor.md)

### Project Search

**在整個專案裡搜尋和取代。** <kbd>Cmd</kbd>+<kbd>Shift</kbd>+<kbd>F</kbd> 在 Search 和 Files 之間切換。在 repo 裡，搜尋會隨著你打字即時執行。開啟取代列，每個符合項目會顯示它將變成什麼。[由 ripgrep 驅動](https://github.com/BurntSushi/ripgrep)

![編輯器旁的搜尋面板：依檔案分組的符合項目，各自顯示取代後的結果](../docs/images/project-search.webp)

- **縮小範圍：** 區分大小寫、全字比對、正規表示式、要包含和排除的檔案。
- **取代**單一項目、一個檔案或全部，並可復原上一次取代。
- **瀏覽結果：** 在任何地方用 <kbd>F4</kbd> 和 <kbd>Shift</kbd>+<kbd>F4</kbd>。

[專案搜尋的完整說明](../docs/zh-TW/project-search.md)

### Go To

**看誰需要你。** 按 <kbd>Cmd</kbd>+<kbd>P</kbd> 預覽等待最久的 agent 的問題。按 Enter 開啟它的窗格，或打字尋找其他 agent、space、分頁或終端機。

![Go To 顯示某個 agent 需要你核准才能執行的指令](../docs/images/go-to.webp)

[Go To 的完整說明](../docs/zh-TW/go-to.md)

### Go to File

**任何檔案，幾個字母就到。** <kbd>Cmd</kbd>+<kbd>O</kbd>，然後輸入部分檔名：字的順序不拘，`gp main` 會找到 `git-panel/main.js`，`:12` 會跳到指定行。什麼都沒輸入時，最近開過的檔案排在前面。

![Go to File 彈出視窗：輸入了兩個字，以及符合的檔案](../docs/images/go-to-file.webp)

[Go to File 的完整說明](../docs/zh-TW/go-to-file.md)

### File Explorer

**Files 面板，變成檔案管理員。** 右鍵可以新增、重新命名、建立複本、複製、貼上和丟到垃圾桶，拖曳可以搬移，<kbd>Cmd</kbd>+<kbd>Z</kbd> 復原上一次的搬移、重新命名或丟垃圾桶。

![Files 面板和它的右鍵選單，在編輯器旁](../docs/images/file-actions.webp)

- **一眼看懂：** 各種檔案類型的圖示、內含改動的資料夾上的小點，以及編輯器中開啟的檔案會標示出來。
- **送到終端機：** 把檔案拖到終端機上會貼上它的路徑，是把檔案交給 agent 的快速方式。
- **進進出出。** 從 Finder 把檔案拖進來、用[設定好的外部 app](../docs/zh-TW/external-apps.md) 開啟，或在桌面的檔案管理員裡顯示。
- **搜尋：** 標題列可以開啟 Project Search，資料夾選單可以把搜尋範圍縮小到那個資料夾。

[File Explorer 的完整說明](../docs/zh-TW/file-actions.md)

### Hide Names

**不含專案名稱的截圖。** <kbd>Cmd</kbd>+<kbd>Shift</kbd>+<kbd>H</kbd> 會把內容周圍的每個 space、資料夾、分頁、分支和機器換成看起來合理的假名，而且每次都是同一個。Database Explorer 也會遮住名稱、儲存格的值和 SQL。終端機、檔案和 diff 維持可見。

![同一個視窗兩次：一次是真實名稱，一次是假名](../docs/images/hide-names.webp)

[Hide Names 的完整說明](../docs/zh-TW/hide-names.md)

### 工作區控制

在 agent 或終端機上按右鍵並選擇 **Equalize panes**，讓分頁裡的每個窗格（包含編輯器和 diff）平均分配空間。[Equalize panes](../docs/zh-TW/pane-menu.md)

使用狀態列的箭頭、<kbd>Cmd</kbd>+<kbd>Shift</kbd>+<kbd>←</kbd>/<kbd>→</kbd>，或在終端機上按滑鼠側鍵，回到你離開的分頁、窗格和側邊面板，即使重啟之後也可以。在任一箭頭上按右鍵可以跳到最近的工作區。**Quick Actions** 用 <kbd>Alt</kbd>+<kbd>Q</kbd> 或旁邊的狀態列按鈕開啟。專案指令存一次，之後就能在該專案所在機器的新終端機分頁裡執行。

![Quick Actions 和存好的 DDEV 指令、最近工作區選單，以及狀態列裡的 Back 和 Forward 箭頭](../docs/images/workspace-tools.webp)

[Back and Forward](../docs/zh-TW/back-forward.md) · [Quick Actions](../docs/zh-TW/quick-actions.md)

### Spotify Mini

Spotify 播放時，狀態列的等化器會跳動。暫停時歌曲、演出者和控制鈕會留在原位。長名稱會捲動。**Ctrl+Cmd+P** 可以從終端機播放或暫停**，Ctrl+Cmd+M** 開啟播放器，裡面有封面、音量和釘選的播放清單。適用於 macOS 上的 Spotify 桌面版和免費帳號。[Spotify Mini 的控制與設定](../docs/zh-TW/spotify-mini.md)

![Spotify Mini 和釘選的播放清單，以及播放中和暫停時在狀態列裡的控制鈕](../docs/images/spotify-mini.webp)

## 到處都一樣

有三件事對每個功能都成立，所以各頁不再重複：

- **其他機器。** 檔案、搜尋、Git 和編輯器透過 Herdr 在 space 所在的機器上執行，不需要額外安裝。桌面 app、Finder、檔案剪貼簿和垃圾桶則作用在本機檔案上。如果某個遠端檔案在這台 Mac 的相同路徑也存在，[File Explorer](../docs/zh-TW/file-actions.md) 可以開啟或顯示本機的那一份。
- **不會無聲無息地覆寫或遺失任何東西。** 對已存在的名稱做檔案操作會被拒絕；存檔時若檔案在別處被改過會先詢問；被捨棄的 git 改動會變成 stash；Git 面板在改動任何東西之前，會先確認它顯示的狀態仍然成立。
- **在背景保持安靜。** 面板只在自己顯示在畫面上、而且 Herdr 是使用中的 app 時讀取資料，你回來時再補上。

## 按鍵

全部在 `keys.json` 裡。各功能的說明頁會講每個鍵做什麼；這裡列的是要複製到你自己的 `keys.json` 的內容。

| 用途 | 複製 |
|---|---|
| Files 面板的復原 | `global` 裡的 `"cmd-z": "file-explorer.undo"` |
| Files 面板的 Copy Path、Copy Relative Path 和 Move to Trash | `mod:file-explorer` 區段 |
| 編輯器 | `mod:file-editor` 和 `mod:file-editor > Input` 區段，加上 `global` 的 `cmd-shift-e`，用 Power Tools 分頁列開關它的窗格 |
| Git Panel | `global` 的 `ctrl-cmd-g`，用 Power Tools 分頁列開關 Git |
| Database Explorer | `global` 的 `ctrl-cmd-d`，用 Power Tools 分頁列開關 Databases，以及 `mod:database-explorer > Input` 區段 |
| Project Search | `mod:project-search` 和 `mod:project-search > Input` 區段，以及 `global` 的 `cmd-shift-f`、`f4`、`shift-f4` |
| Go To | `mod:go-to > Input` 區段和 `global` 的 `cmd-p`，取代 `mod.open:picker` |
| Go to File | `mod:go-to-file > Input` 區段，以及 `global` 的 `cmd-o` |
| Back and Forward | `global` 的 `cmd-shift-left` 和 `cmd-shift-right` |
| Quick Actions | `global` 的 `alt-q` |
| Spotify Mini | `global` 裡的 `spotify-mini` 動作（Ctrl+Cmd 加 M、P、方向鍵或 L） |
| Hide Names | `global` 的 `cmd-shift-h` |
| Usage | `global` 的 `cmd-shift-u` |
| 跳到某個 agent | `global` 的 `cmd-alt-p`（下一個需要注意的）和 `cmd-alt-1` 到 `cmd-alt-9` |

沒有綁鍵的指令（資料夾、Git 面板的、diff 的、編輯器更多的指令）在 command palette（Cmd+Shift+P）裡，也列在各自的說明頁上。

## 安裝

> 要安裝這個 fork 的 `zc` 版本（含 Process Explorer 面板），請看 [zc/README.md](../zc/README.md)，一個指令就能裝好。以下是原作者的安裝方式。

### 用 herdr-pkg 安裝與更新

先啟動 Herdr 一次。如果你還沒在用社群的 [herdr-pkg 管理器](https://github.com/manastalukdar/herdr-pkg#install)，從這個 repo 的 clone 安裝它。下面的完整安裝會用到 `gh` 和 `jq`。請用 `gh auth login` 登入，因為光是檔案圖示就超過 GitHub 匿名使用者每小時的下載額度。

```sh
git clone https://github.com/manastalukdar/herdr-pkg.git ../herdr-pkg
python3 ../herdr-pkg/scripts/install.py --no-adopt
```

在這個 repo 的 checkout 裡，安裝每個 mod 套件，然後安裝並選用版面。

```sh
(
  set -e
  repo=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
  pkg="${HERDR_APP_HOME:-$HOME/.config/herdr-app}/mods/pkg/pkg.py"
  install_package() {
    python3 "$pkg" --json install "$1" --yes | jq -er '
      if .ok then
        (.items[] | "Installed \(.kind) \(.name)"),
        (.skipped_keys[] | "Shortcut already in use: \(.key) (\(.section))")
      else error(.reason)
      end'
  }
  for directory in packages/*/mods; do
    install_package "$repo/${directory%/mods}"
  done
  install_package "$repo"
  herdr-app do layout.switch '{"name":"herdr-powertools"}'
)
```

只要單一功能的話，安裝 [packages/](../packages) 底下它的資料夾。如果你之前裝過 Space Folders，請依照 [Spaces 側欄的升級說明](../docs/zh-TW/spaces-sidebar.md#upgrading-from-space-folders)。

```sh
repo=$(gh repo view --json nameWithOwner --jq .nameWithOwner)
pkg="${HERDR_APP_HOME:-$HOME/.config/herdr-app}/mods/pkg/pkg.py"
python3 "$pkg" install "$repo/packages/agent-usage" --yes
```

各功能的 recipe 說明 mod 要放在哪裡，以及它們會開啟哪些搭配的工具。管理器回報的快捷鍵衝突請自行解決。

**在 Windows 上。** 這些筆記來自一份 Windows 11 搭配 Herdr 0.1.20 的回報（[#14](https://github.com/stefanoginella/herdr-powertools/issues/14)）；作者沒有 Windows 機器可以測試。請在 Git Bash 裡執行上面的腳本，並用 `py -3` 取代 `python3`（在 Windows 上 `python3` 往往只是 Microsoft Store 的別名）。`jq` 和 ripgrep 可以用 winget 安裝（`jqlang.jq`、`BurntSushi.ripgrep.MSVC`）。`file-explorer` 套件大約要十分鐘，因為它約 1,280 個檔案是一個一個抓的。Spotify Mini 只能在 macOS 上運作，版面沒有它的套件也能用（見下方的相依性）。

**在 Windows 上，從 clone 安裝。** 安裝 [Git for Windows](https://git-scm.com/download/win)、Node.js 和 ripgrep（PATH 上要有 `rg.exe`；用 winget 的 `BurntSushi.ripgrep.MSVC`，沒有 winget 的話從它的 releases 下載 zip），啟動 Herdr 一次，然後在這個 repo 的 clone 裡執行 `py -3 docs\install-windows.py`。它會把 Spotify Mini 以外的每個 mod 複製到 Herdr 目錄，在你的 `keys.json` 裡還沒被占用的鍵上加入 `keys.windows.json` 的快捷鍵（舊檔會留成 `keys.json.bak-powertools`），檢查每個 mod，然後切換到版面。`git pull` 之後再執行一次。在 Windows 上：

- mod 用 Git for Windows 的 `sh.exe` 執行它們的檔案和 Git 腳本：Herdr 自己的 `exec` 在 Windows 的 PATH 上找不到 `sh`（`sh.js`）。
- 「移到資源回收筒」、它的復原，以及檔案的複製和貼上，是透過檔案總管的資源回收筒和剪貼簿。在沒有資源回收筒的磁碟上（網路磁碟、USB 隨身碟），「移到資源回收筒」會拒絕執行，而不是讓 Windows 直接永久刪除檔案；檔案太大放不進回收筒時，會出現 Windows 自己的詢問，和檔案總管裡一樣。
- 快捷鍵是 `keys.windows.json`：Alt+P Go To、Alt+Shift+P 下一個需要注意的 agent、Alt+O Go to File、Alt+E Editor、Alt+G Git、Alt+Shift+D Databases、Alt+Shift+F Search（F4 和 Shift+F4 逐筆瀏覽符合項目）、Alt+Shift+U Usage、Ctrl+Shift+H 隱藏名稱、Alt+Shift+Left 和 Right 是 Back 和 Forward、Alt+Shift+Z 在 Files 裡復原、Alt+Shift+C 和 Alt+Shift+R 在 Files 裡 Copy Path 和 Copy Relative Path、Delete 把 Files 裡選取的項目移到資源回收筒、Alt+Shift+1 到 9 跳到 agent、Alt+Q Quick Actions；編輯器裡的 Ctrl+S、Ctrl+F、Ctrl+H、F3、Ctrl+D 和其他的鍵和 VS Code 一樣。Ctrl+Enter 在 Git 面板裡 commit，在 Database Explorer 裡執行 SQL。Herdr 自己的 Windows 按鍵維持原樣。
- Windows 上還沒有的：Markdown 預覽裡的圖片，以及 Herdr 啟動時 Hide Names 重新顯示名稱（它的檢查用到 `ps`）：Herdr 關閉時隱藏的名稱會維持隱藏，直到你切換回來。

### 升級先前的安裝

開啟 **Packages** 並選擇 **Update all**，更新已安裝的 mod 和版面。新增的工具和日後的快捷鍵變更是分開處理的。想看到每日更新狀態的話，加一個版面區塊 `{"mod":"pkg","props":{"bar":true}}`。

請把版面、Hide Names、Power Tools Settings 和你使用的功能一起更新。Hide Names 的狀態列會用新的共用偏好設定顯示已安裝的功能。你第一次開啟更新後的 Power Tools 版面時，它會匯入先前的功能選擇。

如果你同時使用 Agent Usage 和 Power Tools Settings，請兩個套件都更新，才能使用整合後的 [Agent Usage 設定](../docs/zh-TW/usage.md#settings)。Agent Usage 單獨使用也可以。你的歷史紀錄、存好的偏好設定和運作中的 Claude statusline 都會延續。

### 相依性與版面配置

- 這套工具是以 Herdr 0.1.21 開發的。版面需要 0.1.19 以上（因為它的選項，以及依程式上色的分頁和窗格標題）。
- `file-explorer`、`project-search`、`go-to-file`、`editor-links` 和 `git-panel` 會在 `file-editor` 裡開檔。`git-panel` 需要 `git-diff`，點檔案時開的就是它。
- `project-search` 和 `go-to-file` 需要 [ripgrep](https://github.com/BurntSushi/ripgrep)（`brew install ripgrep`），被搜尋的專案所在的其他機器上也要有。Git 面板的 GitHub 標記需要 [`gh`](https://cli.github.com)，它的訊息產生器需要已登入的 `claude`、`codex` 或 `copilot` CLI。
- 版面沒有 `agent-usage` 也能載入。裝了的話，它讀取的每台機器上都需要 Node.js 18 以上。[OpenCode](../docs/zh-TW/usage.md#where-the-figures-come-from) 需要 Node 的唯讀 SQLite 支援，或 `sqlite3` 指令。
- `editor-links` 是由版面的 `"link_handlers": ["editor-links"]` 啟用的（Herdr 第一次看到這個 mod 時，會把它加到你自己的版面）。
- `go-to`、`go-to-file` 和 `agent-usage` 對話框不在任何版面裡：由它們的按鍵開啟。
- `machine-stats` 自己在版面裡不畫任何東西：它的列是 `spaces-sidebar` 畫的。和 Spotify Mini 一樣，版面沒有它也能用：它的 **Machine stats** 開關會隱藏收集器的區塊。在 Mac 上，溫度和功耗需要 [macmon](https://github.com/vladkens/macmon)；Linux 和 Windows 上的 GPU 數字需要 `nvidia-smi`。
- `spotify-mini` 只能在 macOS 上運作。沒有它的話，版面會把它的位置留空。
- Hide Names 套件提供開關。開啟時，Agent Usage、Power Tools Settings 和其他參與的 mod 會[偽裝名稱](../docs/zh-TW/hide-names.md)。

要把單一個 mod 放進你的版面，把 `spaces` 區塊設成 `{ "mod": "spaces-sidebar" }`、`agents` 區塊設成 `{ "mod": "mark-agents-unread" }`、`files` 區塊設成 `{ "mod": "file-explorer" }`，或 `changes` 區塊設成 `{ "mod": "git-panel" }`。用量小工具用一個 62 px 的區塊，內容是 `{ "mod": "agent-usage", "props": { "role": "side" } }`。Machine stats 用一個 0 px 的區塊，內容是 `{ "mod": "machine-stats", "props": { "headless": true } }`，列由 `spaces-sidebar` 畫。如 `herdr-powertools.json` 所示，`project-search` 需要面板，以及一個永遠顯示的區塊，props 是 `{ "keys": true, "show": { ... } }`。那個區塊可以是 0 px 高，負責處理 Cmd+Shift+F。編輯 Herdr 內建的版面之前請先複製一份。

```sh
herdr-app do layout.clone '{"name":"main","as":"my-layout"}'
```

這個版面和複製來的 mod 是 Herdr 的 `main`、`spaces`、`agents`、`files`、`tabs`、`pane`、`workspace-status` 和 `toast` 的複本，所以之後 Herdr 對那些做的改動不會反映過來。

## 這個 repo 怎麼運作

mod 的原始碼在 `packages/<feature>/mods/` 底下，版面在 `layouts/`。Herdr 執行的是它自己目錄（Herdr home：`~/.config/herdr-app`，或 `HERDR_APP_HOME`）裡的複本。把這個 repo clone 到其他任何地方，然後執行 `python3 docs/sync-mods.py`，把 mod 和版面複製到 home。加上 `--watch` 可以在你編輯時持續同步那些複本，讓 Herdr 熱重載。這個腳本需要 `rsync`。要在另一個 app home 裡測試，把相同的路徑用 `--home` 傳給腳本，並用 `HERDR_APP_HOME` 傳給 Herdr。請用複本，不要用符號連結：Herdr 不會重新載入透過連結取得的 mod。

每次同步之後，如果 home 裡有名為 `post-sync` 的可執行檔，腳本會執行它：這是在這個版面之上建立個人版面的地方。根目錄的 `keys.json` 是參考用的鍵位表，各套件的快捷鍵由它產生。你自己的 `keys.json` 留在 home 裡，`--check` 會列出它綁得不一樣的快捷鍵。

如果你的 checkout 就是你的 Herdr home（這個頁面的早期版本允許這樣做），請在 pull 之前把 repo 搬出去。你的分支會跟著走，你的設定、按鍵和 Herdr 的狀態會留在原地：

```sh
mkdir ~/herdr-powertools
mv ~/.config/herdr-app/.git ~/herdr-powertools/
cd ~/herdr-powertools && git restore . && git pull
python3 docs/sync-mods.py
```

之後留在 home 裡的 `packages/`、`docs/` 和其他 repo 檔案就可以刪掉了。

要讓那些複本和 git 保持一致，在每個 clone 裡開啟一次 repo 的 hooks：`git config core.hooksPath .githooks`。pull、checkout 或 rebase 之後，它們會同步 home。push 之前，它們會檢查 home 的內容和 checkout 一致（`python3 docs/sync-mods.py --check`）、共用 helper 的複本相符（`python3 docs/check-shared.py`）、這次 push 改到的每個套件的測試都通過，以及圖庫檔案是最新的；`git push --no-verify` 會跳過這些檢查。home 裡放的是主要 checkout 的複本：在連結的 worktree（`git worktree add`）裡，hooks 既不同步也不比對，除非設定了 `POWERTOOLS_SYNC=1`。

圖庫檢查需要 Pillow。從 repo 根目錄設定一次，讓 Herdr 和你的終端機用同一個 Python 做圖庫檢查。

```sh
python3 -m venv .venv
.venv/bin/python -m pip install Pillow
```

沒有 `.venv/bin/python` 時，hook 會使用 PATH 上的 `python3`。

要送修正或提議新功能，請先讀 [CONTRIBUTING.md](../CONTRIBUTING.md)。

## 授權

Herdr Power Tools 以及衍生自 Herdr 的部分是 Apache-2.0。內附的 Material Icon Theme 圖示、Back and Forward、Quick Actions，以及為 Spotify Mini 改寫的 macOS 通知監聽器是 MIT。[LICENSE](../LICENSE) · [NOTICE](../NOTICE)
