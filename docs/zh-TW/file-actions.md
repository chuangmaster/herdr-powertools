> 這是繁體中文翻譯，原文是 [file-actions.md](../file-actions.md)，以原文為準。

<a id="file-explorer"></a>

# File Explorer

在 Files 面板中瀏覽並管理專案檔案。樹狀清單會顯示檔案類型圖示與 Git 變更標記。點一下檔案即可在編輯器中預覽；鍵盤焦點會留在 Files，就像 VS Code 的 Explorer 一樣，所以方向鍵與 Cmd+Backspace 仍然作用在樹狀清單上。按 Enter 可讓檔案保持開啟，並開始在裡面輸入。預設情況下，點兩下也有相同的效果。按住 Alt 點擊，則會在編輯器的另一側開啟它，與目前顯示的檔案並排。[File Editor](file-editor.md)

![Files 面板，含檔案類型圖示、巢狀 checkout 的 Git 徽章、變更標記與右鍵選單](../images/file-actions.webp)

*Files 面板，顯示某個檔案的右鍵選單，以及 `demo-checkout` 上的 Git 徽章。*

- **圖示。** 每個檔案與資料夾都有來自 Material Icon Theme 的圖示。被忽略的項目會以淡色顯示。淡色資料夾上出現明亮的 Git 徽章，代表它是被外層 repository 忽略的巢狀 checkout。裡面的檔案遵循該巢狀 checkout 自己的 Git 忽略規則。[Material Icon Theme](https://github.com/material-extensions/vscode-material-icon-theme)
- **編輯器中的檔案：** 分頁的編輯器所顯示的檔案，會在樹狀清單中反白標示。當它位於收合的資料夾內時，改為反白那個資料夾。
- **資料夾中的變更。** 當資料夾所屬的 repository 中有修改、新增或移除的檔案時，資料夾會顯示一個圓點。展開巢狀 checkout 就能看到它自己的變更標記。裡面全部都是新檔案時圓點為綠色，全部都被移除或有任何衝突時為紅色，其他情況則是已修改檔案的顏色。
- **Open Diff。** 在有變更的檔案上按右鍵，可在該分頁的 [Git Diff 檢視器](git-diff.md)中開啟它。如果檔案同時有已暫存與未暫存的變更，會開啟在未暫存的變更處。這也適用於新的未追蹤檔案，以及巢狀 checkout 中有變更的檔案。
- **Open History。** 在 Git 有紀錄的檔案上按右鍵，可在該分頁的 [Git Diff 檢視器](git-diff.md#a-files-history)中看到變更過它的 commit，最新的排在最前面。有變更與沒有變更的檔案都有這個選項，巢狀 checkout 中的檔案也有；新檔案與被忽略的檔案則沒有，因為沒有任何 commit 變更過它們。
- **在其他地方開啟。** 在本機的檔案或資料夾上按右鍵，可用可用的外部 app 開啟它，或在桌面的檔案管理員中顯示它。對於你經常用外部程式開啟的類型，請到 **Power Tools Settings… → External Apps → File Explorer**，輸入副檔名，例如 `.pdf, .png`，然後選擇 **Apply**。點兩下符合的本機檔案時，只會用系統預設 app 開啟它。點一下則會在點兩下的間隔時間過後，於 File Editor 中預覽它。按 Enter 會立刻讓它在編輯器中保持開啟。清空欄位並套用，即可讓所有檔案恢復預設行為。[外部 app](external-apps.md)
- **這台 Mac 上的本機副本。** 在遠端 space 中的單一檔案上按右鍵。如果執行 Herdr 的 Mac 上，相同的絕對路徑有一個檔案存在，請在 **Local copy on this Mac** 底下選擇 **Open with Default App** 或 **Reveal in Finder**。Files 只檢查路徑。它不會比對內容、傳輸檔案，也不會檢查兩者是否同步。點兩下仍然會在 File Editor 中開啟遠端的檔案。
- **開啟專案：** 同一個選單的最後是專案；在標題列或清單下方的空白處按右鍵，會顯示專案，以及目前顯示的資料夾可以接受的動作：新檔案、新資料夾、貼上。
- **新增檔案或資料夾：** 按右鍵，選 New File 或 New Folder，然後替它命名。它會建立在你點擊的資料夾中、你點擊的檔案旁邊，或者當你點擊的是標題列或清單下方的空白處時，建立在最上層資料夾中。新檔案會在編輯器中開啟。
- **重新命名：** 按右鍵，選 Rename。名稱會被選取，但不包含副檔名。
- **建立副本：** 按右鍵，選 Duplicate。副本的命名方式與 Finder 相同：`notes copy.md`，接著是 `notes copy 2.md`。
- **刪除：** 按右鍵，選 Move to Trash，或在鍵盤焦點位於 Files 時按 Cmd+Backspace。它會立刻消失，就像在 Finder 中一樣：toast 會告訴你移走了什麼，按 Cmd+Z 或從垃圾桶都可以把它救回來。在沒有垃圾桶的地方（Linux、WSL、已連線機器上的資料夾），選單會顯示 Delete Permanently…，按鍵也是同樣的動作：兩者都會先以紅色詢問，並列出將被刪除的項目，因為這個動作無法復原。
- **一次處理多個。** 按住 Cmd 點擊檔案或資料夾，可把它加入選取範圍或從中移除；按住 Shift 點擊，則會選取從上一次點擊的那一列開始的每一列；鍵盤焦點位於 Files 時，Shift+↑ 與 Shift+↓ 也有相同的效果。這些動作只會選取：不會開啟檔案，也不會收合資料夾。單純點一下就會回到只選取一列。拖曳其中一個已選取的列，即可移動全部；在其中一個上按右鍵，可對全部執行 Copy、Copy Path、Copy Relative Path 與 Move to Trash；或是按 Cmd+Backspace。當資料夾與它裡面的東西同時被選取時，資料夾會連同裡面的內容一起處理。
- **移動：** 把檔案或資料夾拖到某個資料夾上就會放進去，拖到某個檔案上會放在那個檔案旁邊，拖到清單下方則會放到最上層資料夾。拖曳時，它的名稱會跟著游標移動，toast 會告訴你它去了哪裡。選取的多個項目會一起移動，而且只有全部都能移動時才會移動：如果目的地已經有相同的名稱，或其中兩個項目名稱相同，就一個都不會移動，toast 會說明原因。在編輯器中開啟的檔案會跟著它們移動。
- **拖到終端機：** 把檔案或資料夾拖到終端機上，就會把它的路徑貼到那裡，加上引號且不會按下 Enter：這是把檔案交給 agent 的快速方法。拖曳多個已選取項目中的一個，會貼上全部的路徑。不會移動任何東西。
- **復原：** Cmd+Z 會撤銷上一次的移動、重新命名或丟到垃圾桶，只限一次，toast 會告訴你它做了什麼。被丟進垃圾桶的檔案會從垃圾桶回來。一次移動或丟棄多個之後，按一次 Cmd+Z 會把全部都撤銷。永久刪除無法撤銷。這是為了補救手滑：它在五分鐘內有效，且面板必須仍在顯示同一個資料夾。建立副本、複製或新增檔案或資料夾之後，沒有可以撤銷的東西。
- **從 Finder：** 把檔案或資料夾從 Finder 拖放到某個資料夾上；拖放到某個檔案上會放到那個檔案所在的資料夾；拖放到清單下方則是最上層資料夾。它們是被複製過來的：原始檔案會留在原處。
- **Add Files…：** 按右鍵，選 Add Files…，然後在系統的檔案選擇器中挑選。它們會以相同的方式被複製進來。
- **用鍵盤瀏覽。** 點擊一個資料夾，或用窗格導覽把焦點移到 Files。用 ↑ 與 ↓ 移動，→ 展開資料夾或進入它的第一個子項目，← 收合它或移到它的上層，Enter 開啟選取的項目。Escape 會回到窗格。
- **顯示目前的檔案。** 點擊搜尋按鈕旁邊的靶心圖示，或從編輯器的 command palette 選擇 **Reveal Active File in Files**。這會打開它的各層上層資料夾，把那一列捲動到看得見的地方，並把鍵盤焦點放到樹狀清單上。該檔案必須位於 Files 正在顯示的資料夾內。
- **搜尋：** 標題列的放大鏡會前往[搜尋面板](project-search.md)，在資料夾上按右鍵則會提供 Find in Folder。
- **與剪貼簿之間的往來：** 按右鍵，Copy 會把檔案或資料夾放到剪貼簿，供你在 Finder 中按 Cmd+V；Paste 會把在 Finder 或這裡複製的東西複製進來。無法拖曳到 Finder：Herdr 的檔案拖曳只能留在它的視窗內。
- **Copy Path 與 Copy Relative Path：** 在檔案或資料夾上按右鍵，可把它的路徑以文字形式放到剪貼簿：完整路徑，或是相對於 Files 所顯示資料夾的路徑（`src/app.js`），與 Search 的選單複製的方式相同。在標題列或清單下方的空白處按右鍵，會提供針對目前顯示資料夾的 Copy Path。鍵盤焦點位於 Files 時，Option+Cmd+C 與 Shift+Option+Cmd+C 會複製選取項目的路徑與相對路徑，就像 VS Code 的 explorer 一樣。選取多個時會全部複製，一個一行。toast 會顯示複製了什麼。與 Copy 不同，這些功能在任何地方都能用，包含已連線機器上的資料夾，這時的路徑是那台機器上的路徑。

絕不會覆寫任何東西：新增檔案或資料夾、重新命名、移動、複製或貼上時，如果目標名稱已經存在，就會被拒絕。

面板會即時注意到磁碟上的變更，而在 Herdr 位於背景時會暫停：等你回來時再補上。在大型 repository 中，如果某次讀取很慢，之後它讀取 git 的頻率會降低。

外部 app 與顯示檔案的功能，是在執行 Herdr 的電腦上運作。剪貼簿、**Add Files…**、從桌面拖放與垃圾桶，可在 macOS 與 Windows 上運作：在 Windows 上，選單會顯示 **Move to Recycle Bin**，檔案會進入資源回收筒，復原（Alt+Shift+Z）可以把它救回來（在沒有資源回收筒的磁碟上，例如網路磁碟或 USB 隨身碟，這個動作會被拒絕，而不是永久刪除），Copy 與 Paste 則透過 File Explorer 的剪貼簿進行（在那裡按 Ctrl+V）。在 Windows 上，路徑的按鍵是 Alt+Shift+C（Copy Path）與 Alt+Shift+R（Copy Relative Path）；相對路徑的各部分之間以 `/` 分隔，完整路徑則是以 Windows 的命名方式表示的目前顯示資料夾，後面接上那個相對路徑，與 Search 複製的結果相同。在 Windows 上，用 Ctrl 點擊與 Shift 點擊選取多個，Delete 鍵會把選取的項目移到資源回收筒。在 Linux 上，用 Ctrl 點擊與 Shift 點擊來選取；Cmd+Backspace 是 Super 鍵加 Backspace。對於已連線機器上的資料夾，選單提供 New File、New Folder、Rename、Duplicate、Copy Path、Copy Relative Path 與 Delete Permanently…。拖曳仍然可以移動，復原也可以還原移動或重新命名。

復原是 `file-explorer.undo` 這個指令，在 `keys.json` 的 `global` 底下綁定，這樣當鍵盤焦點在終端機時它也能運作，而拖曳之後焦點正是在那裡。它在 Files 面板顯示時有效。綁定在那裡會帶來兩個結果：終端機程式不再收到 Cmd+Z，而且在那五分鐘內習慣性按下的 Cmd+Z 會撤銷上一次的檔案動作。文字欄位（例如重新命名的對話框）保有自己的復原功能。

Copy Path 與 Copy Relative Path 是 `file-explorer.copy-path` 與 `file-explorer.copy-relative-path` 這兩個指令，刪除鍵則是 `file-explorer.delete`，全都在 `keys.json` 的 `mod:file-explorer` 底下綁定（`"cmd-backspace": "file-explorer.delete"`；在 `keys.windows.json` 中是 `delete`）：它們只在鍵盤焦點位於 Files 時有效，作用在選取的項目上，沒有選取時則作用在鍵盤焦點所在的項目上，其他情況下不會有任何作用。

---

[回到 README](../../.github/README.md)
