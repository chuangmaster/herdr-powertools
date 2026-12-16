> 這是繁體中文翻譯，原文是 [git-diff.md](../git-diff.md)，以原文為準。

<a id="git-diff"></a>

# Git Diff

位於終端機旁邊、用來閱讀變更的窗格，在 [Git 面板](git-panel.md)中點擊檔案即可開啟：可以是未 commit 的內容、某個 commit、某個 stash、分支比較，或兩個 commit 之間的變更。它也能逐個 commit 顯示[單一檔案的歷史記錄](#a-files-history)。每個分頁一個；下一個被點擊的檔案會顯示在同一個窗格中。

![diff 窗格，包含檔案清單與一個變更過的函式](../images/git-diff.webp)

*並排顯示的未 commit 變更，變更的字詞有標示，並有一個檔案被勾選為已檢視。圖片中的名稱都是虛構的。*

- **Unified 與 Split**。使用標題列或按 `S` 切換。Auto 在兩欄都放得下時使用 Split，對新增或刪除的檔案則使用 Unified。Unified 會顯示兩邊的行號。
- **圖片**。點擊變更過的 PNG、JPEG、GIF 或 WebP，即可看到 **Before** 與 **After** 以及它們的像素尺寸。選擇 **Slider** 可在同一個畫面中比較兩個版本。拖曳分隔線，或點擊圖片上的任何位置，即可在左邊顯示 Before、右邊顯示 After。Split 把它們並排，Unified 則上下堆疊。按 `S` 可在可用的檢視之間循環切換。新增或刪除的圖片只顯示它唯一存在的版本。每個預覽最多接受 5 MiB 與 4,000 萬像素。檢視器在 macOS 上使用內建的圖片工具，在其他桌面系統或這些工具無法讀取的格式上則使用 ImageMagick 7。
- **換行**。依預設，長行在兩種版面中都會換行。點擊 diff 上方的 **Wrap**，或在 command palette 中選擇 **Git Diff: Toggle Line Wrap**。窗格會記住你的選擇。關閉換行時，可左右捲動來閱讀長行。在 Split 中，水平捲軸會同時移動兩個程式碼欄，並讓行號與中央分隔線留在原位。
- **程式碼與字詞標示**。新增的行有綠色背景，移除的行有紅色背景。變更的字詞會有較深的底色。當重音符號或組合 emoji 的一部分有變更時，底色會涵蓋整個字符。語法顏色可標示常見程式碼格式中的關鍵字、字串、註解與數字。
- **Hunk 與上下文**。每個 hunk 會顯示它的起始行號，Git 有提供時也會顯示函式名稱。點擊間隔處，即可以每組最多 80 行的方式顯示其中未變更的行。點擊 **Hide** 可收合該間隔。按 `W` 或點擊 **Whole file**，可查看含上下文的完整 diff。
- **檔案**。清單顯示每個檔案的新增與刪除數量，並把未 commit 的變更分成已 stage 與未 stage 兩組。在寬窗格中，點擊標題列的 **Files** 可隱藏或顯示清單。窗格會記住你的選擇。窄窗格會自動隱藏清單。清單隱藏時點擊檔名，或在任何寬度下按 `F`，即可搜尋變更過的檔案。`J` 與 `K`、方向鍵，以及滑鼠的下一頁與上一頁按鈕，可在檔案之間移動。
- **Stage 或 unstage 單一 hunk**。在未 commit 變更的檢視中，點擊 hunk 標題中的 **Stage hunk** 或 **Unstage hunk**。Git 會更新 index，並讓你的工作檔案維持原樣。看完整個檔案之後，回到變更檢視即可 stage 個別的 hunk。要 stage 未追蹤的檔案或二進位檔，請使用 Git 面板。
- **Viewed（已檢視）**：`V` 或 Viewed 按鈕會勾選該檔案，並前往下一個尚未檢視的檔案。標題列會統計數量。未 commit 檔案上的勾選，在檔案再次變更時會消失。
- **兩個 commit**：在 Git 面板的圖表中選取兩個 commit（點擊，再按住 Shift 或 Cmd 點擊），然後點擊檔案。標題列會以簡短 ID 標示兩者，較舊的在前；檔案清單、各種檢視與勾選的運作方式都和單一 commit 相同。這些勾選屬於那一組 commit。當兩個 commit 互不相通時，標題列會顯示 **Separate lines of history**。
- **前往編輯器**：`O` 或鉛筆圖示，會在[編輯器](file-editor.md)中開啟該檔案目前的內容；對於未 commit 的檔案，會跳到第一個變更的行。

Herdr 處於使用中時，未 commit 的變更會隨著檔案變更而重新整理，在某次讀取較慢之後則會降低頻率。commit、stash、分支與兩個 commit 的比較都是唯讀的，檔案的歷史記錄也是。快捷鍵在窗格取得鍵盤焦點時有效。diff 最多顯示 6,000 行 patch。

![滑桿在左邊顯示先前的夕陽插圖，在右邊顯示修改後的夜景](../images/image-diff.webp)

<a id="a-files-history"></a>

## 檔案的歷史記錄

![單一檔案的歷史記錄：它的三個 commit 列在最新一個 commit 對它所做的變更旁邊](../images/file-history.webp)

變更過單一檔案的 commit，最新的在最前面，取代了原本檔案清單的位置。每一列都有 commit 的主旨、作者與日期，並會標示該 commit 是否新增、重新命名或刪除了檔案。點擊某一列，即可以同樣的 Unified 與 Split 檢視查看該 commit 對檔案所做的變更。

- **進入方式**。在這個窗格中，點擊檔案 diff 上方的時鐘圖示，或按 `H`：會顯示目前檔案的歷史記錄，並停在你正在閱讀的 commit，或在它之前最後一個變更過該檔案的 commit。**Open History** 也出現在 [Git 面板](git-panel.md)的檔案選單中、[Files](file-actions.md) 中 Git 已追蹤檔案的選單中，以及[編輯器](file-editor.md)的分頁選單中。
- **從一個 commit 到下一個**。`J`、向下鍵與滑鼠的下一頁按鈕，會前往較舊的 commit。`K`、向上鍵與上一頁按鈕，會前往較新的 commit。diff 上方的列會標示目前顯示的 commit，包含它的簡短 ID、作者與時間，以及它在清單中的位置。
- **重新命名**。歷史記錄會越過重新命名繼續往前追溯。重新命名檔案的 commit 會顯示 **Renamed**，上方的列會顯示檔案先前的名稱，diff 則只顯示該 commit 變更的行。更早的 commit 會以舊名稱讀取。
- **未 commit 的變更**。當檔案有未 commit 的變更時，不論是否已 stage，它們都會是第一列，並與上一個 commit 比較。要 stage 其中的某個 hunk，請從 Git 面板的未 commit 變更中開啟該檔案。
- **很長的歷史記錄**。一開始會讀取最新的 100 個 commit。捲動到清單底部、點擊 **Load older commits**，或在最後一列按 `J`，會繼續往回讀取，最多 3,000 個 commit。
- **Commit 清單**。在寬窗格中點擊 **Commits** 可隱藏或顯示清單。清單隱藏時點擊 diff 上方的主旨，或在任何寬度下按 `F`，即可依主旨、作者或 ID 的開頭尋找 commit。
- **返回**。從另一個 diff 開啟的歷史記錄，標題列的開頭會有一個箭頭。點擊它或按 `B`，即可回到窗格先前顯示的內容。

歷史記錄是從目前 checkout 的 commit 開始讀取的。如果是從一個它無法回溯到的 commit 開啟（例如位於另一個分支上的 commit），清單會從那個 commit 開始，而且沒有未 commit 變更的那一列。merge commit 絕不會成為一列，即使該 merge 本身變更了檔案也一樣：Git 在跨越重新命名追蹤檔案時，不會列出任何 merge commit。這裡沒有已檢視的勾選。新的 commit 與檔案的變更，會以未 commit 變更重新整理的同樣方式，顯示在已開啟的歷史記錄中。`O` 會以檔案目前的名稱開啟它目前的內容。

<a id="review-a-branch"></a>

## Review 分支

![分支比較，顯示 base、commit 範圍與 review 控制項](../images/branch-review.webp)

在 Git 面板的 Refs 檢視中，在你想閱讀的分支上按右鍵，選擇 **Review branch…**，然後選擇 base 分支。輸入文字可篩選，用方向鍵標示相符的項目，再按 Enter。repo 標題列的選單也為目前的分支提供同樣的動作。檢視器會顯示從共同祖先到被 review 的分支末端之間已 commit 的變更。兩個簡短的 commit ID 標示出確切的比較範圍**。Refresh** 會使用 repo 所在機器上可用的 refs，重新讀取兩個分支的末端。

- **Mark this revision reviewed** 會記住目前顯示的末端。再次開啟該分支，或在有更多 commit 之後重新整理，會顯示後續的變更**。Show whole branch** 與 **Since my last review** 可在這兩個範圍之間切換。如果原本的末端已不在新的歷史中，或共同祖先已經移動，檢視器會說明它為什麼開啟了整個分支。
- **Viewed** 套用於檔案在兩邊的內容與模式。diff 維持完全相同的檔案會保留勾選。閱讀你先前標記為已檢視的檔案的後續變更，會讓它在整個分支範圍中的勾選更新到最新狀態。你一開始跳過的檔案，仍需要 review 它原本的變更。
- 點擊新增或移除的行即可撰寫意見。在 Split 中，兩邊都有變更的列可讓你選擇要針對哪一邊。**Save note** 會保存它的路徑、原始版本、所在的一邊、行、摘錄與意見**。Notes** 會列出這個 checkout、分支與 base 的這些草稿，重新啟動後也一樣。只有當筆記的上下文恰好對應到一個變更的行時，它才會跟著那一行移動。對應不明確或找不到的行會被標記為已過時。
- 在 **Notes** 中勾選要包含的意見，然後選擇 **Copy review notes**。複製的內容會標示分支、base 與固定住的末端。已過時或未經驗證的筆記會留在清單中**。Remove** 會刪除已儲存的筆記。

你可以在 `keys.json` 中綁定 `git-diff.next`、`git-diff.prev`、`git-diff.viewed`、`git-diff.mode`、`git-diff.wrap`、`git-diff.whole`、`git-diff.edit`、`git-diff.files`、`git-diff.toggle-list`、`git-diff.history` 與 `git-diff.back`。使用 `git-diff.unified`、`git-diff.split`、`git-diff.slider` 或 `git-diff.auto` 可直接選擇版面。

---

[回到 README](../../.github/README.md)
