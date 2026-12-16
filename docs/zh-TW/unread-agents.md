> 這是繁體中文翻譯，原文是 [unread-agents.md](../unread-agents.md)，以原文為準。

<a id="agents-sidebar"></a>

# Agents 側欄

<a id="mark-agents-unread"></a>

查看哪些 agent 需要你，追蹤它們的[任務](#agent-tasks)，並跳到它們的終端機。釘選 agent 可讓它留在最上方，將它標記為未讀則方便你之後回來看它的回覆。

套件資料夾與 mod ID 仍然是 `mark-agents-unread`。既有的版面、快捷鍵與任務 hook 不需要任何變更就能繼續運作。

<a id="find-an-agent"></a>

## 尋找 agent

使用 **Agents** 旁邊的排序按鈕，在 **Priority** 與 **Grouped by space** 之間切換。Priority 會把 agent 分組放在 **Needs you**、**Done**、**Working** 與 **Idle** 底下。不論哪一種檢視，釘選的 agent 都排在最前面。點擊群組標題可以收合或展開它。

- **跳到某個 agent。** 點擊它那一列。Cmd+Alt+1 到 Cmd+Alt+9 會依清單順序選取前九個 agent。Windows 的快捷鍵是 Alt+Shift+1 到 Alt+Shift+9。
- **跳到下一個需要關注的 agent。** Cmd+Alt+P（Windows 為 Alt+Shift+P）會執行 `mark-agents-unread.next-attention`。它會依序走過等待中的 agent，接著是已完成與手動標記為未讀的回覆，順序與 [Go To](go-to.md) 相同。從另一個窗格回來時，會清除未讀標記，並為下一次跳轉記住你的位置。如果唯一未讀的 agent 已經是目前的焦點，再次選取它不會清除標記。這在兩種側欄排列方式下都能運作。command palette 中把它稱為 **Go to Next Agent Needing Attention**。
- **顯示 helper。** 點擊 agent 的圖示或它那一列上的箭頭，可以收合或展開它的 helper。需要你的 helper 一定會顯示。點擊 helper 可開啟它的窗格，或預覽它的終端機。
- **釘選或取消釘選。** 點擊游標移到某一列上時出現的圖釘，或在那一列上按右鍵，選擇 **Pin to the top** 或 **Unpin**。那一列會立刻移動。如果釘選狀態無法儲存，那一列會移回原位。
- **關閉 agent。** 將游標移到那一列上，或在上面按右鍵並選擇 **Close**。這會結束它的終端機。只有具備窗格、沒有釘選也沒有未讀標記的閒置 agent 才能使用 Close。

在 Power Tools 版面中，**Settings → Look → Agents → Under their spaces** 會把 agent 列移到 [Spaces 側欄](spaces-sidebar.md#agents-under-their-spaces)中。釘選、未讀標記、Close 與列選單在那裡同樣有效。數字快捷鍵會依照新的順序。任務清單在那裡也會顯示在 agent 底下。

<a id="mark-an-agent-unread"></a>

## 將 agent 標記為未讀

點擊閒置 agent 那一列上的空心圓環，或在那一列上按右鍵並選擇 **Mark as unread**。圓環會變成實心圓點。在優先順序檢視中，未釘選的 agent 會從 **Idle** 移到 **Done**。

![Agents 清單中的一個閒置 agent，在標記為未讀並移到 Done 之前與之後的樣子](../images/unread-agents.webp)

點擊圓點或選擇 **Mark as read** 即可清除標記。當你去過另一個窗格之後回到這個 agent，或 agent 再次開始工作時，標記也會清除。

Spaces 側欄會在該 agent 所屬的 space，以及它上方任何收合的資料夾上，把被標記的 agent 算作已完成。對於分頁列與音效，Herdr 仍然把它視為閒置。

對於目前焦點所在的 agent，請使用 command palette 中的 **Mark Agent Unread / Read**，或在 `keys.json` 中綁定 `mark-agents-unread.toggle`。

<a id="agent-tasks"></a>

## Agent 任務

Agents 清單會在每個 agent 的那一列底下，顯示 Claude Code 的任務、Codex 的計畫與 OMP 的待辦事項；當 agent 顯示在所屬的 space 底下時，[Spaces 側欄](spaces-sidebar.md#agents-under-their-spaces)也會顯示。你用 OMP 的 `/todo` 所做的編輯也會出現在這裡。對於 Claude Code，側欄同時支援 TaskCreate 與較舊的 TodoWrite 清單。當 Claude Code 刪除任務檔案時，它會從 session 的對話紀錄（transcript）重建已完成的清單。

- **你正在看的 agent，以及需要你的 agent，** 會顯示完整的清單：已完成的任務會打勾並加上刪除線，進行中的任務有轉圈圖示，其餘則是尚待處理的。超過 8 行時，最早的任務會收合成「N earlier」，它會說明其中有多少尚未完成（將游標移到上面可以閱讀，點擊它可看到完整清單），結尾的部分則收合成「N more」。
- **其他任何 agent** 在工作時，會在它那一列底下顯示一行，也就是它正在進行的任務；完成之後，則只在它那一列上顯示計數（「2/5」、「✓ 3/3」）。
- **列上的計數** 可用來手動顯示或收合清單。
- **agent 做到一半停下來的任務** 會顯示 ✕：agent 被中斷之後，紀錄仍會把它保留為「進行中」，所以轉圈圖示只在 agent 工作時顯示。

當 Herdr 的視窗可見時，側欄每四秒會讀取一次本機 agent 自己的任務清單。如果 Power Tools 無法把 agent 對應到某個 session，它就不顯示清單，而不會依專案資料夾去猜。若要隱藏任務清單並停止讀取，請在 [Power Tools Settings → Features](powertools-settings.md) 中關閉 **Agent tasks**。

<a id="set-up-task-lists"></a>

### 設定任務清單

- **Claude Code：** 不需要設定。在 Herdr 中啟動 Claude Code 即可。側欄會把前景程序對應到 Claude 自己的 session 紀錄。如果你使用 `CLAUDE_CONFIG_DIR`，請在同時啟動 Herdr 與 Claude Code 的環境中設定它。
- **OMP：** 在 Herdr 中以隨附的擴充功能啟動 OMP。它會跟著 `/new`、`/resume` 與 `/fork` 運作，不需要重新啟動 OMP：

  ```sh
  omp --extension "$HOME/.config/herdr-app/mods/mark-agents-unread/omp-tasks.ts"
  ```

  如果使用自訂的 Herdr home，請改用已安裝擴充功能的路徑。你可以把相同的參數加到你平常啟動 OMP 的指令中。
- **Codex：** 完成下方的設定之後，在 Herdr 中啟動 `codex --no-daemon`。內嵌的伺服器讓 hook 能夠驗證 session 屬於哪一個終端機。共用的 daemon 無法可靠地取得那個終端機的身分。如果你使用 `CODEX_HOME`，請在同時啟動 Herdr 與 Codex 的環境中設定它，側欄才找得到對話紀錄。

把下列項目加到 `$CODEX_HOME/hooks.json`（預設為 `~/.codex/hooks.json`）。請保留既有的 hook。如果你已經有 Power Tools 的 `SessionStart` 項目，只需要加入 `PostToolUse`。兩個項目都請使用已安裝的 `codex-tasks.mjs` 的絕對路徑。在 Windows 上也可以使用正斜線。`node` 與 `hc` 必須在 hook 的 PATH 上。

```json
{
  "hooks": {
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "node \"/path/to/herdr-app/mods/mark-agents-unread/codex-tasks.mjs\""
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "^update_plan$",
        "hooks": [
          {
            "type": "command",
            "command": "node \"/path/to/herdr-app/mods/mark-agents-unread/codex-tasks.mjs\""
          }
        ]
      }
    ]
  }
}
```

在 `$CODEX_HOME/config.toml`（通常是 `~/.codex/config.toml`）中啟用計畫工具。Codex CLI 0.177.4 預設是關閉的。

```toml
[tools.update_plan]
enabled = true
```

在 Codex 中，開啟 `/hooks` 檢視並信任這兩個 hook，然後用 `codex --no-daemon` 重新啟動。請讓兩者都維持同步執行，更新才會依序送達。在你送出第一個提示之前，Codex 可能不會回報 session。如果啟動器隱藏了前景程序，請直接啟動原生的 `codex` 或 `codex.exe`。

當 Codex 呼叫 `update_plan` 時，清單就會出現。想試試看的話，請要求 Codex 用那個工具規劃三個步驟，並在每個步驟之後更新它。

`SessionStart` 會把終端機連結到 session。單靠它，側欄就能讀取直接的計畫呼叫，以及在 code mode 中把步驟直接寫出來的簡單呼叫。選用的 `PostToolUse` hook 還能擷取由變數組成的步驟。它會把每個程序與 session 最新的步驟名稱與狀態，保存在 `~/.cache/herdr-powertools/codex-plans/` 中。只要這份副本存在，側欄就會優先使用它。每次更新都會移除超過七天的副本。你可以隨時刪除這個快取。

如果回報新 session 的兩次嘗試都失敗，hook 只有在能夠辨識新的 session，並驗證終端機標籤屬於同一個 Codex 程序較早的 session 時，才會嘗試清除舊的檢查清單。如果程序查詢失敗，或 Herdr 的核心無法讀取或清除標籤，舊的檢查清單可能會保留到下一次成功回報為止。

在原生 Windows 上，當 Herdr 回報的是 PowerShell 而不是 agent 時，Claude Code 與 OMP 也能運作，只要那個 shell 有一個可辨識的 agent 子程序。如果有多個直接的 agent 子程序，或有額外的啟動器隱藏了 agent，請直接啟動原生的 agent。在擴充功能安裝或更新之前就已經在執行的 OMP session，請重新啟動。讀取清單需要 Git for Windows。

其他機器上的 agent 與 Copilot CLI 不會顯示任務。Claude Code 只在需要時才載入任務工具，而某些模型需要在它的環境中設定 `CLAUDE_CODE_ENABLE_TODO_TOOLS=1`（在 Claude 的 `settings.json` 的 `env` 底下）。有自己窗格的 helper agent 也可以顯示它的任務。名稱被隱藏時，任務會顯示為「Task 1」、「Task 2」，依此類推。

---

[回到 README](../../.github/README.md)
