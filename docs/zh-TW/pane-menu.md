> 這是繁體中文翻譯，原文是 [pane-menu.md](../pane-menu.md)，以原文為準。

<a id="equalize-panes"></a>

# Equalize panes

在分割的分頁中，對終端機或 agent 按右鍵，然後選擇 **Zoom** 下方的 **Equalize panes**。它會讓該分頁中的每個窗格平均分得可用空間，包括 File Editor 與 Git Diff。每個窗格都會保留自己的位置與內容。例如，當兩個窗格上下堆疊在單一窗格的旁邊時，堆疊的那一組會得到大約三分之二的寬度。分隔線的間隙與四捨五入可能讓各區域的面積略有差異。

![agent 右鍵選單中 Zoom 下方的 Equalize panes](../images/pane-menu.webp)

如果分頁處於放大（Zoom）狀態，**Equalize panes** 會在調整大小之後顯示整個分頁。當右鍵點擊會傳給終端機程式時，Shift+右鍵可開啟 Herdr 的選單。

Power Tools 版面在 Herdr 0.1.21 及之後的版本使用這個選單。若要在另一個個人版面中使用它，請安裝 `pane-menu`，並把版面根節點的 `"terminal_menu"` 設為 `"pane-menu"`。

[回到 README](../../.github/README.md)
