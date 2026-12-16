> 這是繁體中文翻譯，原文是 [spotify-mini.md](../spotify-mini.md)，以原文為準。

<a id="spotify-mini"></a>

# Spotify Mini

控制執行 Herdr 的那台 Mac 上的 Spotify 桌面應用程式，從另一台機器上的 space 也可以。Spotify Free 就能使用。你的登入資訊留在 Spotify 裡。

![Spotify Mini 中 Bird of Prey 的 Stargazer，以及狀態列中暫停與播放時的控制項](../images/spotify-mini.webp)

預覽圖顯示的是 *Stray Feathers* 中的 5:34 版本。[在 Spotify 上聆聽 Stargazer](https://open.spotify.com/track/1gWKIOySPIvxvV3GwGA5Rf)

<a id="playback-and-like"></a>

## 播放與 Like

狀態列在播放時**以及暫停時**，都會持續顯示曲目、演出者、Previous、Play/Pause、Next 與 Like。左側的等化器在播放時會動，暫停時靜止不動。較長的文字會在控制項旁邊慢慢捲動：它會緩緩開始移動、減速到停止，並在兩端各停留兩秒。點一下等化器或曲目即可開啟播放器。Spotify 關閉或沒有曲目時，點靜止的等化器會開啟播放器。Hide Names 會把狀態文字與工具提示改成「Spotify」。

在 **[Power Tools Settings](powertools-settings.md) → Features** 中關閉 **Spotify Mini**，即可移除狀態列項目、關閉播放器，並停止監聽播放狀態的變化。目前的 helper 可以執行完畢。快捷鍵與 command palette 項目會告訴你到哪裡重新開啟它。Spotify 本身會繼續播放，你的釘選項目也會保留。在其他平台上，面板會顯示 **Requires macOS**。沒有這個套件時，狀態列會把這個位置空出來。

點一下愛心並選擇 **Open song in Spotify to save**，即可開啟該曲目，並在 Spotify 中把它儲存到 **Liked Songs**。開啟歌曲不會改變它的儲存狀態，所以重複點選也不會把它移除。在愛心上按右鍵，還會多出 **Toggle Like / Unlike**。選取該項目會送出 Spotify 的快捷鍵，而焦點仍留在 Herdr。它會加入尚未儲存的曲目，或移除已儲存的曲目。愛心的外框維持中性樣式，因為 Spotify 的桌面指令碼介面沒有提供可靠的已儲存狀態指標。[Spotify 的鍵盤快捷鍵](https://support.spotify.com/us/article/keyboard-shortcuts/)

Spotify Mini 使用本機的桌面應用程式，所以搭配 Spotify Free 也能運作。Spotify 的 Web API 另外提供一個儲存動作，可以讓已儲存的曲目繼續留在 Liked Songs 中。要為該 API 擁有個人的 Development Mode 應用程式，需要 Spotify Premium。[Spotify 的儲存 API](https://developer.spotify.com/documentation/web-api/reference/save-library-items) · [Spotify 的開發模式指南](https://developer.spotify.com/documentation/web-api/tutorials/february-2026-migration-guide)

<a id="keyboard-controls"></a>

### 鍵盤控制

只要 Spotify Mini 在狀態列中，中間那一欄的按鍵在作用中的 Herdr 視窗內任何地方都有效，包括你正在終端機裡打字的時候。在沒有狀態列項目的版面中，這些按鍵在播放器開啟時有效。Spotify Mini 關閉時，播放控制鍵可能會顯示 Herdr 的指令錯誤，而且不會送任何東西給 Spotify。右邊那一欄的按鍵在開啟的播放器內有效。釘選表單會保留一般的文字編輯按鍵。

| 動作 | Herdr 內任何地方 | 在播放器中 |
|---|---|---|
| 開啟或關閉播放器 | Ctrl+Cmd+M | Escape 關閉 |
| 播放或暫停 | Ctrl+Cmd+P | Space |
| 上一首 / 下一首 | Ctrl+Cmd+Left / Right | Left / Right |
| 音量降低 / 提高 10 點 | Ctrl+Cmd+Down / Up | Down / Up |
| 開啟歌曲的 Save 選單 | Ctrl+Cmd+L | L |

把游標停在狀態列按鈕上，即可看到它所設定的快捷鍵。全域快捷鍵設定在 `keys.json` 中。

播放器會顯示專輯封面、專輯名稱、已播放時間、曲目長度與音量滑桿。較長的曲名與演出者名稱會各自獨立捲動。沒有封面圖時，封套會顯示一張唱片。瀏覽播放器時，播放按鍵有效。在釘選表單中，字母、空格與方向鍵會編輯你的文字。

<a id="pinned-playlists"></a>

## 釘選的播放清單

1. 在 Spotify 中，使用 **Share → Copy link to playlist**。
2. 在迷你播放器中，選取 **+ Pin**，輸入名稱、貼上連結，然後選取 **Save pin**。Spotify 播放清單 URI 也可以。
3. 點一下已儲存的名稱，即可在 Spotify 中開啟該播放清單。使用 **−** 取消釘選。用另一個名稱釘選同一個連結，會更新它原有的項目。

**Spotify Search** 會在桌面應用程式中開啟搜尋**。My Playlists** 會帶你前往 Spotify 的播放清單檢視。已儲存的釘選項目存放在這台 Mac 的 `data/spotify-mini/playlists.json` 中。Git 會忽略該目錄。這個 mod 會儲存顯示名稱與播放清單 ID，並捨棄分享參數。

Mac 應用程式的指令碼介面提供目前的曲目與播放控制。它沒有公開播放清單的集合，而經過測試的桌面應用程式，在其 Playlists 輔助使用檢視中也沒有公開播放清單連結。

開啟播放器時，可能會從 Spotify 的圖片 CDN 下載目前的專輯封面。最新下載的八張封面會保留在被忽略的 `data/spotify-mini/art/` 目錄中。

<a id="macos-permissions"></a>

## macOS 權限

macOS 詢問時，請允許 Herdr 控制 Spotify。愛心選單的 Like / Unlike 動作與 My Playlists 會送出鍵盤快捷鍵，需要 **System Settings → Privacy & Security → Accessibility**。My Playlists 還需要 **Automation → System Events**。播放、搜尋與開啟釘選的播放清單則直接使用 Spotify 應用程式。這個 mod 不需要開發者應用程式、token 或訂閱。

[回到導覽](../../.github/README.md)
