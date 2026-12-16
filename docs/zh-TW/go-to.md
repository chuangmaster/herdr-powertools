> 這是繁體中文翻譯，原文是 [go-to.md](../go-to.md)，以原文為準。

<a id="go-to"></a>

# Go To

在 Mac 上按 **Cmd+P**，在 Windows 上按 **Alt+P**。第一個正在等你的 agent 已經被選取。按 **Enter** 就會直接前往它的窗格，即使有好幾個 agent 共用同一個分頁也一樣。

![Go To，其中有 Codex 的核准提示、一則已完成的回覆、執行中的 agent、其他窗格，以及收合的 Idle](../images/go-to.webp)

<a id="choose-where-to-go"></a>

## 選擇要去哪裡

- **Needs you** 把等待最久的排在最前面。agent 有說明原因時，該列會顯示 Approval、Question 或 Sign in。
- **Finished & unread** 包含你還沒看過的回覆，以及你[標記為未讀](unread-agents.md)的 agent。較新的回覆排在前面。agent 旁邊的時間是它目前狀態已持續的時間。把它標記為未讀會保留那個時間。
- **Working** 列出仍在執行的 agent。
- **Tabs & terminals** 包含 shell 與編輯器窗格，即使它們和 agent 並列也一樣。
- **Idle** 每次一開始都是收合的。點一下標題，或選取它並按 Enter，即可展開或收合。

使用 ↑ 與 ↓ 移動，按 Enter 或點一下即可開啟，按 Esc 則關閉。沒有自己窗格的 helper 會以 peek（快速檢視）的方式開啟。瀏覽清單不會動到未讀標記。

以任意順序輸入字詞，即可跨 space、機器、已命名的分頁、窗格名稱、agent 標題與程式進行搜尋。例如，`atlas codex` 會找到 Atlas 中的 Codex。即使 Idle 是收合的，相符的結果也會包含閒置的 agent。你為窗格取的名稱排第一，接著是 agent 的標題，然後是已命名的分頁。如果這些都幫不上忙，就以專案為主。分頁與窗格的編號可用來區分其他部分完全相同的列。你也可以搜尋這些標籤，例如 `Pane 2`。

<a id="preview"></a>

## 預覽

所選 agent 的預覽會在可取得時顯示它回報的訊息。否則 Go To 會在該 agent 目前的終端機畫面上，尋找最近的回覆或核准提示。這在 Claude Code 與 Codex 上效果最好。它可能會漏掉已經捲出畫面的訊息，或把其他輸出誤認為回覆。預覽只是簡短的摘錄。開啟窗格才會看到完整的前後文。

Go To 不保留任何訊息歷史，也不讀取任何對話記錄檔。[Hide Names](hide-names.md) 會停用預覽，並替換結果中的名稱。搜尋同時接受顯示的名稱與原本的名稱。你在搜尋欄位中輸入的文字會維持可見。

<a id="jump-without-opening-go-to"></a>

## 不開啟 Go To 直接跳轉

安裝了 [Agents 側欄](unread-agents.md)時，在 Mac 上按 **Cmd+Alt+P**、在 Windows 上按 **Alt+Shift+P**，會依序走過 Needs you 與 Finished & unread。從其他窗格開始時，會從最上面開始。當開啟一則回覆而清除了它的未讀標記時，下一次跳轉會沿著清單繼續往下。到了尾端會繞回開頭，並略過執行中與閒置的 agent。

<a id="install-the-shortcuts"></a>

## 安裝快捷鍵

Go To 不需要版面區塊。請從[套件的按鍵設定](../../packages/go-to/keys.json)合併 `global` 的快捷鍵與整個 `mod:go-to > Input` 區段，或使用 [Windows 的按鍵設定](../../keys.windows.json)。如果安裝程式保留了 Herdr 的 Cmd+P 快捷鍵，請把它的動作從 `mod.open:picker` 改成 `mod.open:go-to`。兩個選擇器都會保持安裝。若要保留 Herdr 的快捷鍵，請指定另一個按鍵，或從 command palette 開啟 **Go To…**。

新的選擇器是用來切換的。Herdr 的 New Tab 與 New Space 指令仍然可以從 command palette 以及它們平常的快捷鍵使用。[Go to File](go-to-file.md) 仍然是 Cmd+O。

---

[回到 README](../../.github/README.md)
