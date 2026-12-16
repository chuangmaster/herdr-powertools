> 這是繁體中文翻譯，原文是 [git-panel.md](../git-panel.md)，以原文為準。

<a id="git-panel"></a>

# Git Panel

按 **Ctrl+Cmd+G**，或點擊 Power Tools 分頁列上的 **Git**（分支圖示），即可顯示 Git 面板。再用一次其中任一種方式即可關閉。面板會跟隨目前聚焦窗格所在的 repo，不論它在這台 Mac 上還是另一台機器上。

![Git 面板的 commit 與分支圖表，以及分支、remote、tag 與 stash 的清單](../images/git-panel.webp)

*含有未 commit 內容的圖表，以及 Refs 檢視。圖片中的名稱都是虛構的。*

- **Graph（圖表）**：每個分支、tag 與 remote 分支都以一條條 commit 線呈現，最新的在最上面，merge 以曲線繪製。填滿底色的名稱是你目前所在的分支。帶有小雲朵的名稱，表示它和它的 remote 分支位於同一個位置。把滑鼠移到分支標籤上可看到完整名稱。在它的 commit 列上按右鍵可複製分支名稱。如果有多個分支共用該 commit，選單會依名稱列出它們。HEAD 是一個圓環，merge 則是空心的。在日期之前，每個 commit 都有一個圓圈，裡面是作者的姓名縮寫，同一個名字的顏色永遠相同。在較窄的列上，分支標籤與 commit 主旨會讓位給 workflow 圓點、姓名縮寫與日期。一開始會讀取前 1,000 個 commit，捲動到底（或點擊「Load more」）時再讀取接下來的 1,000 個。
- **未 commit 的變更**：在圖表最上方自成一列，以虛線掛在 HEAD 上。選取它時，面板的下半部會列出檔案，包含已 stage 與未 stage 的。
- **多個 repo**：面板顯示的是窗格所在資料夾所屬的 repo。還有其他 repo 時，標題列中的名稱會變成一份清單：包含在該 repo 內的 repo（巢狀 repo、submodule，最深到往下五層資料夾），以及它本身所在的上層 repo。如果資料夾本身不是 repo 但裡面有一些 repo，深度可達 WordPress 網站的佈景主題與外掛（`wordpress/wp-content/themes/<name>`），則會顯示第一個，其餘的列在清單中。面板會記住該資料夾的選擇。如果選取的 worktree 被移除，面板會回到該資料夾自己的 repo。如果機器無法連線，或拒絕存取該資料夾，面板會保留選擇並顯示錯誤。已安裝套件的資料夾（`node_modules`、`vendor`、`.venv`、`target`）與上傳檔案的資料夾（`uploads`）不會被搜尋，家目錄也不會。
- **Stage 與 commit**。檔案列上的 `+` 與 `−` 可以 stage 與 unstage 該檔案。使用標題上的相同按鈕可處理全部檔案，或使用 diff 窗格來 stage 單一 hunk。輸入訊息後按 Cmd+Enter（Windows 與 Linux 上為 Ctrl+Enter）或點擊 Commit。面板會為每個 worktree 與機器記住你的草稿，即使你切換終端機的目錄或重新開啟 Herdr 也一樣。按鈕會顯示這次 commit 將包含多少個檔案。沒有任何內容被 stage 時，**Commit all** 會包含所有變更。
- **讓工具代寫訊息**。訊息欄位下方的星芒圖示，會標示將收到 diff 的[撰寫工具](#the-message-writer)。點擊它或執行 **Git: Write Commit Message**，即可取得一則 Conventional Commit 格式、風格與該 repo 先前 commit 一致的訊息。如果欄位是隱藏的，這個指令會先把它顯示出來。確認撰寫工具無誤後，再執行一次指令或點擊星芒圖示。結果會填入欄位。如果你在撰寫工具執行期間輸入了內容**，Use generated message** 可讓你決定是否取代自己的草稿。
- **單一 commit**：點擊它即可閱讀它的訊息，並在下方看到它的檔案。點擊檔案即可在 [diff 窗格](git-diff.md)中查看它的 diff。
- **兩個 commit**：點擊其中一個，再按住 Shift 或 Cmd 點擊另一個（Linux 與 Windows 上為按住 Ctrl 點擊）。兩列都會維持選取，並標示為 **from** 與 **to**，下半部則列出兩者之間有差異的檔案；不論你先點哪一個，較舊的 commit 都排在前面。點擊檔案即可在 [diff 窗格](git-diff.md)中查看該項變更。或者在第二個 commit 上按右鍵並選擇 **Compare with Selected Commit**，這也會在 diff 窗格中開啟第一個檔案。點擊下半部的 **from** 或 **to**，可把圖表捲動到該 commit。用同樣的方式加入第三個 commit，則改為拿它和第一個比較。一般的點擊會回到單一 commit。當兩者位於不同的歷史線上時，面板與 diff 窗格都會說明：此時比較的是一個 commit 的檔案與另一個 commit 的檔案，只有第一個 commit 才有的內容會顯示為已移除。
- **Review 分支**：在 Refs 中的本機或 remote 分支上按右鍵，選擇 **Review branch…**，然後挑選 base。[diff 窗格](git-diff.md)會開啟已 commit 內容的比較，並記住你最後標記為已 review 的版本。repo 選單也為目前 checkout 的分支提供這個功能。
- **Refs**：另一個檢視列出分支、stash、各個 remote 的分支，以及 tag，各自位於一個可摺疊的區段中。你目前所在的分支排在最前面，接著是最近變更過的。分支會顯示它最新 commit 的主旨、相對於 upstream 領先與落後多少、當它所有的 commit 都已包含在目前 checkout 的內容中時顯示 **merged**，否則在沒有 upstream 時顯示 **local**。如果 Git 再也找不到 upstream，本機分支仍會顯示，並帶有 **Upstream missing** 標記。把滑鼠移到標記上可看到 upstream 的名稱。remote 的區段一開始是摺疊的。tag 顯示最新的五個，較長的區段則顯示前 100 列，直到你點擊 **Show all** 為止**。Branches** 旁邊的 `+` 會從目前的 commit 建立分支。滑鼠的上一頁按鈕會回到圖表。
- **在 Refs 中尋找並操作**：在清單上方的欄位中輸入文字，即可依名稱篩選每個區段，stash 則依訊息篩選。Escape 會清空欄位。指標停在某一列上時，按鈕會取代該列的日期：分支是 **Switch**（當另一個 worktree 已開啟該分支時則是 **Go to**），stash 是 **Apply**，tag 是 **Show in Graph**，`⋯` 則是該列的選單。點擊分支可選取它的 commit，按兩下可切換到該分支，或按右鍵並選擇 **Show in Graph**。點擊 stash 可在下半部查看它的檔案，再點一次或點它的 `✕` 則把檔案收起來。Refs 只有在檢視 stash 時才顯示下半部：commit 欄位與 commit 的檔案位於 Graph 檢視中。
- **切換分支**。點擊標題列中的目前分支，或在 Git 面板開啟時從 command palette 選擇 **Git: Switch Branch**。可依名稱搜尋本機與 remote 分支，並看到它們最新的 commit 主旨與追蹤計數。使用 ↑ 或 ↓，然後按 Enter。已經在另一個 worktree 中的分支，在有可用的 Herdr checkout 時會開啟該 checkout。選擇 remote 分支時，會切換到追蹤該 remote ref 的本機分支，沒有的話則建立一個。
- **Go to Open Checkout** 出現在已 checkout 的本機分支的右鍵選單中。它會聚焦到 repo 所在機器上一個已經在該分支上工作的終端機。當有多個 space 符合時，請依名稱挑選一個。當沒有任何 space 開啟它時，面板會告訴你。
- **刪除本機分支**。在 Refs 中的分支上按右鍵，選擇 **Delete Branch…**。如果 Git 表示該分支尚未完全 merge，第二個對話框會提供 **Cancel** 或 **Delete Anyway**。你可能會失去只存在於該分支上的 commit。remote 分支不會有任何變動。
  - 如果該分支正在使用中，**Go to Open Checkout** 會尋找位於該分支上的 Herdr 終端機。請先在那裡切換到另一個分支，再試一次。
  - 如果該分支已變更或已消失，**Refresh** 會重新載入清單。它絕不會重試刪除。
- **Fetch、pull、push**：標題列中的三個按鈕，並顯示各個方向有多少個 commit 在等待。Pull 只做 fast-forward。Push 絕不會強制推送，沒有 upstream 的分支會被 push 到 `origin` 並開始追蹤它。
- 在 commit、分支、tag、stash 或檔案上**按右鍵**，可使用其餘功能：在此建立新的分支或 tag、切換、fast-forward、push、刪除分支或 tag、套用或捨棄 stash、在[編輯器](file-editor.md)中開啟檔案、複製 ID、名稱或路徑。
- **檔案的歷史記錄**：在下半部的檔案上按右鍵並選擇 **Open History**，即可在 [diff 窗格](git-diff.md#a-files-history)中查看變更過它的 commit。如果是從某個 commit 的檔案開啟，會先顯示該 commit。Git 尚未追蹤的檔案沒有歷史記錄可開啟。
- **Stash**：變更清單中的「Stash all」會把所有未 commit 的內容收起來，未追蹤的檔案也包含在內。stash 會像 commit 一樣顯示它的檔案，並有 Apply 與 Pop。
- **捨棄**：在變更過的檔案上按右鍵，選擇 Discard Changes。它會先詢問，而且變更並不會被丟掉：它們會變成一個名為「Discarded: …」的 stash，可以再次套用。同時有已 stage 變更的檔案也會回到上次 commit 的狀態，stash 則會保存兩者。
- **全部捨棄**。在變更清單中的任一檔案上，或在圖表最上方的 **Uncommitted changes** 列上按右鍵，選擇 **Discard All…**。這會把已 stage 與未 stage 的變更放進同一個復原用的 stash。勾選 **Also remove untracked files** 可把那些檔案也放進同一個 stash。被忽略的檔案不會受到影響。要復原變更，請在 **Refs → Stashes** 下尋找 **Discarded: all changes**。
- **GitHub**：當 repo 位於 GitHub 上，而且已安裝並登入 [`gh`](https://cli.github.com) 時，分支會顯示它開啟中的 pull request 編號及其檢查狀態，commit 會顯示代表其 workflow 執行結果的圓點（綠色、紅色，或執行中時為黃色），tag 則會標示它是否為 release。選單可在 GitHub 上開啟它們。面板顯示期間每分鐘讀取一次，workflow 執行期間會更頻繁。沒有 `gh` 時就只是不會有這些標記。

Rebase、merge、cherry-pick、reset 與 force push 仍留在終端機中進行。rebase 或 merge 進行期間，面板只會唯讀顯示，並會說明這一點。

點擊 commit 詳細資料中的 **failed**，或 Refs 中紅色的 pull request 檢查，即可檢視 GitHub Actions 的失敗。commit 與分支的選單也提供 **Show Failed Step…**。視窗會開在失敗的 job 上，顯示其中失敗的步驟名稱，並抓取它們的記錄。選取另一個失敗的 job 即可檢視它**。Copy log** 會複製顯示出來的片段（最多為最後 160 行與 32 KiB）**。Open on GitHub** 會開啟原始的執行或檢查，記錄已過期時也可以。來自其他供應商的檢查，會以它們自己的連結開啟。

![一個失敗的測試步驟及其可複製的輸出](../images/failed-ci.webp)

在變更任何東西之前，面板會確認它先前顯示的內容仍然正確：HEAD 還在同一個分支上，被點擊的分支或 stash 仍是同一個 commit。如果 agent 在這期間移動了什麼，面板就不會做任何事，並會說明原因。

面板只有在顯示於畫面上時才會讀取 repo：在這台 Mac 上是檔案變更時，在另一台機器上則是每隔幾秒。Herdr 在背景時，它不會讀取任何東西，也不會向 GitHub 查詢任何東西，直到你回來為止。

面板顯示期間，command palette 與 `keys.json` 可以呼叫 `git-panel.branches`、`git-panel.fetch`、`git-panel.pull`、`git-panel.push`、`git-panel.refresh` 與 `git-panel.write`。

<a id="the-message-writer"></a>

## 訊息撰寫工具

Git Panel 會在開啟時，以及你執行 **Git: Refresh** 時檢查這台電腦的 PATH，即使是遠端的 repo 也一樣。這項檢查只尋找可執行檔，不會啟動撰寫工具、讀取專案檔案或連線到模型。它無法檢查你的登入狀態或模型存取權。

在你選擇撰寫工具之前，面板會依下列順序使用第一個已安裝的選項。

1. Claude Haiku（`claude`）
2. Codex GPT-6 Luna（`codex`）
3. Copilot Auto（`copilot`）

點擊撰寫工具旁邊的箭頭，或在星芒圖示上按右鍵，即可選擇 Claude（Haiku 或 Sonnet）、Codex（GPT-6 Luna 或 GPT-6.1 Terra）或 Copilot（Auto 或 GPT-5.3 Codex）。面板會記住你的選擇。如果撰寫工具不存在或執行失敗，你的草稿會原封不動。**Choose writer…** 會開啟選擇器。面板絕不會改用其他供應商重試。

如果你看到 **Set up writer…**，請在這台電腦上安裝一個 CLI、登入，然後執行 **Git: Refresh**。你隨時都可以自己輸入訊息。

這個程式在這台電腦上執行，使用你自己的登入身分，位於你的家目錄中，而且不帶任何工具。Claude 與 Codex 不保留 session；Copilot 會保留一份本機的 session 記錄。送給它的提示內容包括：即將 commit 的 diff（已 stage 的內容，沒有的話則是全部，在 60,000 個字元處截斷）、新檔案的文字（數千個字元）、分支名稱，以及最近十二則 commit 訊息。因此，那份 diff 中的任何內容都會送到 GitHub Copilot、Anthropic 或 OpenAI：當變更中含有機密內容時，請先看過再使用。對於位於另一台機器上的 repo，git 是在那台機器上讀取，程式則仍然在這裡執行。

要使用 Copilot，請安裝 [GitHub Copilot CLI](https://docs.github.com/en/copilot/how-tos/copilot-cli)，並在終端機中以 `copilot login` 登入。面板會直接呼叫 `copilot`；不需要其他的 agent 執行器。在 Windows 上，請用 `winget install GitHub.Copilot` 安裝：以 npm 安裝只會提供一個 `copilot.cmd` 指令碼，面板無法啟動它。面板會停用工具、內建的 MCP 伺服器、專案指示、提問與遠端匯出。產生訊息之前，它會列出已設定的 MCP 伺服器，並在該次呼叫中逐一停用，而不會變更你的設定。這樣可以避免為了一項不需要工具的工作而啟動自訂的工具伺服器。如果無法讀取該清單，你的草稿會維持不變，面板則會回報錯誤。GPT-5.3 Codex 使用低推理強度；Auto 則讓 CLI 自行選擇模型與推理強度。Copilot CLI 的啟動時間與模型選擇，仍然會影響所需的時間。

誰可以撰寫、使用哪個模型，取決於 `packages/git-panel/mods/git-panel/write.js` 最上方的清單：模型的名稱是該程式自己使用的名稱（`copilot --model`、`claude --model`、`codex exec --model`）。Copilot Auto 讓 CLI 選擇一個可用的模型；特定的模型則取決於你的 CLI 版本與帳號。

---

[回到 README](../../.github/README.md)
