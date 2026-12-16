> 這是繁體中文翻譯，原文是 [powertools-settings.md](../powertools-settings.md)，以原文為準。

<a id="power-tools-settings"></a>

# Power Tools Settings

從 command palette 開啟 **Power Tools Settings…**。在左側選擇一個區段。Tab 與 Shift-Tab 可在控制項之間移動。Space 或 Enter 會啟用取得焦點的按鈕或開關。× 會關閉 Settings。Escape 會先從 Agent Usage 的設定頁、預測編輯器或連結確認頁返回，然後才關閉 Settings。

![Power Tools Settings 顯示 External Apps 區段](../images/powertools-settings.webp)

**External Apps** 控制 File Explorer、Project Search 與 Spaces 側欄中的本機 **Open in** 選單。用開關啟用啟動器。上下箭頭可變更已啟用應用程式的順序。使用鉛筆圖示編輯自訂啟動器。變更會在你下次開啟選單時出現。

在 **File Explorer** 底下，輸入按兩下時要用系統預設應用程式開啟的副檔名，然後選擇 **Apply** 或按 Enter。例如，`.pdf, .png` 會以外部應用程式開啟本機的 PDF 與 PNG 圖片。比對時不分大小寫，也接受複合副檔名，例如 `.tar.gz`。這份清單一開始是空的。[File Explorer](file-actions.md)

**Add launcher…** 接受選單名稱、唯一的 ID，以及檔案或資料夾目標。若是指令，請把每個引數各自寫在一行。你也可以設定副檔名、搜尋結果比對的引數，或 macOS 的 bundle identifier。在這裡編輯啟動器，會保留它針對其他作業系統的定義**。Restore defaults…** 會先詢問，才用內建的預設項目取代整份清單。[外部應用程式的檔案格式](external-apps.md)

**Features** 控制 [Agent Usage](usage.md)、[Machine stats](machine-stats.md)、[Database Explorer](database-explorer.md)、[Docker and DDEV in Spaces](spaces-sidebar.md)、[Agent tasks](unread-agents.md#agent-tasks) 與 [Spotify Mini](spotify-mini.md) 的背景工作。每一項在已安裝且受支援時，一開始都是開啟的。把它關掉即可停止新的工作並隱藏它的控制項。已經在執行的指令可以執行完畢。重新開啟某項功能會還原你的偏好設定。Machine stats 開啟時，可選擇 10、30 或 60 秒的 **Stats refresh** 間隔。

![Power Tools Settings 顯示五個功能開關與 Stats refresh](../images/settings-features.webp)

這些選擇會跟著你跨版面套用。第一次使用更新後的 Power Tools 版面時，它會匯入先前在 **Settings → Look** 中為該版面儲存的選擇。Look 仍保留外觀與側欄的選項**。Docker and DDEV in Spaces** 開關控制的是側欄。若要在收集 agent 用量時也略過 Docker，請關閉 **Agent Usage → Collection → Collect devcontainer usage**。

**Quick Actions** 讓你選擇 agent 把新指令碼儲存在哪裡，以及新的背景工作可以執行多久**。Reset** 會還原預設的指令碼目錄。以分鐘為單位輸入逾時時間，然後點一下 **Apply** 或按 Enter。初始的逾時時間是 30 分鐘。Quick Actions 選擇器中的齒輪會直接開啟這個區段。[Quick Actions](quick-actions.md)

**Agent Usage** 會在該 mod 已安裝時出現。在 Agent Usage 中點一下 **Settings**，即可直接開啟這個區段。如果你只單獨使用 Agent Usage，同樣的分頁會在獨立的對話框中開啟。

| 分頁 | 在這裡做什麼 |
|---|---|
| [Subscriptions](usage.md#subscriptions) | 顯示或隱藏限額、[連結讀數](usage.md#link-two-readings)、設定 [Claude Code](usage.md#set-up-claude-code) 或 [Pi](usage.md#set-up-pi)，以及管理[線上檢查](usage.md#online-quota-checks)。 |
| [Collection](usage.md#collection) | 開啟 [Simple mode](usage.md#simple-mode)，以進行本機配額檢查並顯示精簡的限額清單。選擇在這裡以及已連線的機器上要讀取哪些 agent。啟用或停用針對 Claude Code 與 Codex 的 Docker 探索。 |
| [Models](usage.md#models) | 為第三方模型分類並設定價格。**Resume draft** 會在 Settings 保持開啟期間還原尚未完成的價格，包括從已儲存的儀表板開啟的模型。 |
| [Forecast](usage.md#forecast) | 為所有 agent 設定每日時數、休息時間與休假日。 |

**Show** 只會改變是否顯示。Codex、Copilot 與 Antigravity 各有一個獨立的 **Check online** 開關，預設為關閉。啟用其中一個，就會允許該 CLI 在這裡以及已連線的機器上聯絡它的供應商。Simple mode 只檢查這台電腦。

**Tab Bar** 有 **Toolbar labels**：開啟時，Power Tools 分頁列上的 Editor、Files、Search、Git 與 Databases 按鈕會顯示名稱；關閉時（預設），它們是圖示，游標指到時才會顯示各自的名稱。分頁列會立即變更。視窗若窄到放不下名稱，不論哪種設定都會顯示圖示；若窄到連圖示都放不下，則會隱藏按鈕，和以前一樣。
