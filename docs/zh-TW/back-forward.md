> 這是繁體中文翻譯，原文是 [back-forward.md](../back-forward.md)，以原文為準。

<a id="back-and-forward"></a>

# Back and Forward

點一下狀態列中的 **Back**，或按 <kbd>Cmd</kbd>+<kbd>Shift</kbd>+<kbd>←</kbd>，即可回到你在切換 space 或跳到某個 agent 之前所使用的分頁。Herdr 會還原你在那個分頁中最後使用的窗格，包括檔案編輯器或 diff 窗格，以及當時在它旁邊的側邊面板：Files、Search、Git，或是沒有面板**。Forward**（<kbd>Cmd</kbd>+<kbd>Shift</kbd>+<kbd>→</kbd>）會帶你沿著同樣的造訪記錄往前走。箭頭變暗表示那個方向沒有造訪記錄。

在任一個箭頭上按右鍵（即使是變暗的箭頭），即可看到 **Recent workspaces**。你造訪過的每個開啟中的 space 只會出現一次，最近的排在最前面，目前的 space 旁邊會有勾號。點一下名稱，即可直接切換到該 space 所選的分頁與窗格**。Back** 會讓你回到剛剛離開的分頁。

在 Power Tools 版面中，把游標指向終端機，再按滑鼠的 **Back** 或 **Forward** 按鈕，即可使用工作區歷史。在分割的分頁中，游標的位置決定你使用的是哪一份歷史。游標在 File Editor 上時，這兩個按鈕會切換檔案；在 diff 上時，則會在有變更的檔案之間移動。

滑鼠有回報修飾鍵時，按住 **Option**（Alt）再按側鍵，也能在其他面板上瀏覽工作區歷史。在 macOS 上使用 MX Master 3 時，Herdr 可能會把這些操作當成單純的側鍵點擊來接收。

在同一個分頁內切換窗格或開啟另一個側邊面板，會更新你返回時的位置。往回走之後再選擇不同的分頁，會開始一條新的路徑。已關閉的分頁會被略過。如果窗格已經關閉，箭頭會開啟它的分頁，並使用 Herdr 所選取的窗格。如果該面板已經不在版面中，箭頭會讓面板保持原狀。

歷史最多保留 100 筆分頁造訪記錄與 100 個不重複的最近工作區，而且在重新啟動、切換版面與重新載入 mod 之後仍然保留。位在離線機器上的分頁會留在歷史中，並在它恢復連線之前被略過。command palette 中也有 **Go Back** 與 **Go Forward**。這些按鍵會執行 `keys.json` 全域區段中的 `back-and-forward.back` 與 `back-and-forward.forward`。

改編自以 MIT 授權的 [PostHog mod](https://github.com/PostHog/herdr/tree/8b0be111696030a626c47f90dceb77a579d33768/back-forward)。

[回到 README](../../.github/README.md)
