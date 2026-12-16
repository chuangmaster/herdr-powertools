> 這是繁體中文翻譯，原文是 [spaces-sidebar.md](../spaces-sidebar.md)，以原文為準。

<a id="spaces-sidebar"></a>

# Spaces 側欄

查看每個 space 的分支、agent 與容器，開啟本機的專案工具，並把 space 分組放進資料夾。資料夾裡可以再放資料夾，它們會縮排顯示在該資料夾底下、排在它的 space 之前。space 也可以留在最上層。

![Spaces 側欄，含三個資料夾、某個 space 的分支、它的容器與 agent，以及收合後的同一批資料夾](../images/spaces-sidebar.webp)

*側欄：由 space 組成的資料夾，每個 space 顯示分支、容器與 agent，以及同一批資料夾收合後只顯示數量的樣子。圖片中的名稱都是虛構的。*

每台機器都有自己的資料夾，顯示在它的標題列底下，而資料夾只能放那台機器的 space。

- **新增資料夾：** 點擊 Spaces 標題列中 `+` 旁邊的資料夾按鈕，或在標題列或清單下方的空白區域按右鍵：資料夾會建立在目前顯示的 space 所屬的機器上。在某台機器的標題列上按右鍵，可在那台機器上建立資料夾。若要在某個資料夾裡建立資料夾，請在那個資料夾上按右鍵：**New subfolder…**。
- **移動 space：** 把它拖到某個資料夾上就會放進去，拖到某一列上會放在那一列的前面或後面，拖到清單下方則會把它移出所有資料夾。或者在它上面按右鍵：Move to、Out of folder、New folder。
- **移動資料夾：** 拖曳它的標題列。放到另一個資料夾的標題列上會放進那個資料夾，放到那個標題列的上緣則會排在它前面。或者在它上面按右鍵**：Move to** 會列出它可以移入的資料夾**，Top level** 會把它移出所有資料夾。資料夾絕不會移進自己或自己裡面的資料夾。
- **在資料夾中新增 space：** 游標停在資料夾的標題列上時會出現 `+`，它會在那台機器的家目錄建立一個 space，並把它歸到這個資料夾。資料夾選單中的 **New space here** 使用的是同一個動作。兩者歸檔的都是它們所建立的那個 space。
- **重新命名或移除資料夾：** 在它上面按右鍵。移除資料夾時，它的 space 與資料夾會交給原本包含它的資料夾，或留在最上層。不會關閉任何東西。
- **收合：** 點擊標題列。收合的資料夾會顯示它包含多少個 space（連同它裡面各資料夾的也算在內），並在有 agent 需要你或有[未讀的工作](unread-agents.md)時顯示警示。

space 的那一列也會說明裡面正在執行什麼：

- 每個 space 會自動取得一個顏色。可從它的右鍵選單[選擇顏色或圖示](#colors-and-icons)。
- **分支：** 當 repo 與分支能提供名稱沒有說明的資訊時，會顯示在名稱後面，並附上它領先與落後多少。將游標移到上面可以看到完整內容。
- **Agents。** space 頭像上的數字是它的 agent 數量。數字的顏色代表最緊急的狀態，閒置則以圓環表示。[標記為未讀](unread-agents.md)的閒置 agent 會算作已完成。當 helper 需要你時，警示會顯示在該 space、收合後的窄欄（rail），以及它上方任何收合的資料夾上。沒有窗格的 helper 不會改變這個數量。
- **容器。** space 所屬專案的 DDEV 專案與 Docker Compose stack，會以按鈕的形式顯示在那一列的尾端，DDEV 是網站圖示，Docker 是鯨魚圖示。綠色代表正在執行。Compose stack 在它必要的設定服務成功結束之後，也可以是綠色。琥珀色代表 stack 只有部分在執行或狀態不健康。點擊按鈕可啟動或停止它的 stack，或用 space 選單一次處理一個 stack。以 Compose 為基礎的 dev container 有它自己的按鈕。既有的容器用 `start` 啟動，從未啟動過的 stack 使用 `up -d`，停止則使用 `stop`。探索功能使用 `sh`、`find` 與 Unix 風格的路徑，因此對原生 Windows 的支援有限。

在 **[Power Tools Settings](powertools-settings.md) → Features** 中關閉 **Docker and DDEV in Spaces**，就會停止在每台機器上掃描專案資料夾與檢查容器。按鈕與選單項目會消失。正在執行的容器會繼續執行。若要在開啟用量儀表板時也略過 Docker，請關閉 [Collect devcontainer usage](usage.md#collection) 或停用 Agent Usage。

在執行中的本機 DDEV 專案上按右鍵，會出現 **Open site** 與 **Open Mailpit**。當 DDEV 回報有一個具備網址的 Adminer 服務正在執行時，會出現 **Open Adminer**。每個連結都會用你的預設瀏覽器，開啟 DDEV 為該專案回報的 URL，包含自訂的連接埠。Mailpit 使用該專案的 DDEV router。

<a id="colors-and-icons"></a>

## 顏色與圖示

在 space、資料夾或子資料夾上按右鍵。直接在選單中挑選顏色或圖示，就會立刻變更。每一列有七個選項，最近用過的顏色與內建圖示排在最前面。用 Up 與 Down 選擇列，用 Left 與 Right 在列中移動，按 Enter 套用。

需要更多選項時，請開啟 **Color & Icon…**。點擊顏色或圖示就會立刻套用。選擇器會保持開啟，讓你嘗試不同的組合**。Done** 或 **Esc** 會關閉它並保留你的變更。每個項目在移動或重新命名之後，仍會保有自己的選擇。圖示與名稱會在每一層資料夾深度對齊。資料夾的顏色只影響圖示，絕不會傳給子項目。

![側欄與 Color & Icon 對話框，選取了藍綠色的圖層圖示](../images/space-appearance.webp)

- 從 36 種顏色中挑選一種；或拖曳紅、綠、藍滑桿預覽顏色，放開後套用；或輸入六位數的色碼，例如 `#FF5733`。
- 在 **Symbols**、**Development** 與 **Tools** 底下瀏覽 108 個圖示。資料夾圖示使用所選的顏色。space 圖示則放在以該顏色填滿的方塊上。
- 在同一個欄位中貼上一個 emoji 或一段完整的 `<svg>…</svg>`。貼上的 SVG 中的換行會被保留。**Choose file…** 也接受本機的 SVG、PNG 或 JPEG 檔案，大小上限為 2 MB。這兩種方式都請使用不含指令碼、連結圖片或外部資源的獨立 SVG。Herdr 會在這台電腦上存一份副本，並在你更換圖示或移除它的 space 或資料夾時，等到沒有其他項目使用它之後將它移除。
- emoji 與圖片會保留它們原本的顏色。對於 SVG，點擊著色選項可讓它配合資料夾的顏色，或與 space 的方塊形成對比。
- 選定的圖示會取代 space 的圓點或字母，在收合的側欄中也一樣。**Default icon** 會恢復原本的標記並保留你的顏色**。Reset to default** 還會恢復 space 的自動配色或資料夾的標準顏色。

<a id="agents-under-their-spaces"></a>

## 將 agent 顯示在所屬的 space 底下

在 Power Tools 版面中，**Settings → Look → Agents** 用來選擇 agent 列在哪裡。預設的 **Separate list** 會把 [Agents 側欄](unread-agents.md)留在 space 的下方**。Under their spaces** 則把每個 space 的 agent 直接顯示在它底下，每個 agent 後面跟著它的 helper。

正在等待的 agent 與 helper 會顯示 **Needs you**，空間不足時則顯示 `!`。收合的資料夾在裡面有誰需要你時會顯示 `!`。已完成與未讀的 agent 會有實心圓點與較粗的名稱。轉圈圖示代表工作中，圓環代表閒置。

![rate limits 這個 agent 顯示 Needs you。收合的 Lab 資料夾因為有一個等待中的 helper 而顯示驚嘆號。](../images/agents-under-spaces.webp)

agent 的那一列，運作方式與在 Agents 清單中相同。點擊它可前往該 agent，點擊它的圓環或圓點可將它標記為未讀或已讀。將游標移到上面可以釘選它，如果是閒置的 agent 還可以關閉它。在它上面按右鍵也有相同的動作，並附上用來標記你正在看的 agent 的按鍵。釘選的 agent 會排在它所屬 space 的 agent 最前面。點擊 agent 的圖示或它那一列上的箭頭符號，可以收合它的 helper。**Helpers** 選項決定它們一開始的狀態，而你自己收合的結果在兩種模式下都會保留。

點擊 space 那一列尾端的箭頭，可以隱藏或顯示它的 agent。只要 space 有 agent 列，箭頭就會一直顯示。不論 space 有沒有 agent，Docker 與 DDEV 的按鈕都會對齊。space 的數字仍然會計入它們，並使用其中最緊急者的顏色。側欄會記住哪些 space 是收合的。`agent.next`、`agent.prev` 與 `agent.select:N` 依照畫面上的順序：space 由上到下（包含收合的），每個 space 內則是釘選的 agent 優先。在窄欄上，每個 space 會保留它的標記與狀態符號，而且沒有 agent 列。

[Agent 任務](unread-agents.md#agent-tasks)在這裡的顯示方式與 Agents 清單相同：agent 的計數顯示在它那一列上，它的清單則顯示在它那一列與它的 helper 之間。有自己窗格的 helper，會在它底下顯示自己的任務。可用 [Power Tools Settings → Features](powertools-settings.md) 中的 **Agent tasks** 把它們關閉。

在你自己的版面中，請加入同樣的 `agents` 選項與它的 `set`，並在裡面保留一個 `mark-agents-unread` 的區塊：在 **Under their spaces** 模式下，這個區塊高度為 0 px，不會畫出任何東西，但它仍然會接收未讀按鍵、處理標記並寫入釘選狀態。

<a id="placement-and-order"></a>

## 位置與順序

位置在重新啟動後仍會保留。它也會依專案（repo，沒有的話則是資料夾）記住，所以下一個在已歸檔專案上開啟的 space，會落在同一個資料夾中。

space 的實際順序會跟著側欄，所以 `space.next`、`space.prev` 與 `space.select:N` 會與畫面上所顯示的一致。在兩台電腦上同時開啟 Herdr 時，每個畫面會保有自己的側欄順序，並且只移動在它那邊位置有變的 space：這時在另一個畫面上，按鍵可能會依照一個它沒有畫出來的順序。

本機 space 的選單可以用[外部 app](external-apps.md) 開啟它的專案資料夾。當 space 位於 repository 中時，使用的是 repository 的最上層資料夾，否則使用 space 的資料夾。

有三個指令可以在 `keys.json` 中綁定：`spaces-sidebar.new-folder`、`spaces-sidebar.fold-all` 與 `spaces-sidebar.unfold-all`。它們也在 command palette 中（Cmd+Shift+P）。

<a id="upgrading-from-space-folders"></a>

## 從 Space Folders 升級

請安裝 `spaces-sidebar` 套件。目前的 Power Tools 版面已經使用它的新名稱。在自訂版面中，請把 Spaces 區塊的 mod 從 `space-folders` 改為 `spaces-sidebar`。你個人的快捷鍵中如果有相同的前綴，也請一併更新。你的資料夾、專案歸屬與 space 順序會自動沿用。

如果你想保留已收合的機器標題列，請在第一次開啟新側欄之前，把 Herdr home 中的 `data/space-folders` 移到 `data/spaces-sidebar`。等你的版面與按鍵都改用新名稱之後，就可以移除舊的 mod。

---

[回到 README](../../.github/README.md)
