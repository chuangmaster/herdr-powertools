> 這是繁體中文翻譯，原文是 [machine-stats.md](../machine-stats.md)，以原文為準。

<a id="machine-stats"></a>

# Machine Stats

每台機器有多忙，就顯示在 Spaces 側欄中機器名稱的正下方：CPU、GPU、RAM 與磁碟，外加功耗與溫度。這台電腦和每一台已連線的機器都看得到，支援 macOS、Linux 與 Windows，其他機器上不需要安裝任何東西。

![Spaces 側欄，在 This computer 底下有一列 CPU、GPU、RAM 與 SSD 數值，以及功耗與溫度](../images/machine-stats.webp)

<a id="what-the-row-shows"></a>

## 這一列顯示什麼

| 欄位 | macOS | Linux | Windows |
|---|---|---|---|
| CPU | macmon，否則 `iostat` | `/proc/stat` | `typeperf` |
| GPU | macmon，否則 `ioreg` | `nvidia-smi` | `nvidia-smi` |
| RAM | macmon，否則 `vm_stat` | `/proc/meminfo` | `typeperf` |
| 磁碟 | 資料卷宗（`df`） | `/`（`df`） | 系統磁碟機（`typeperf`） |
| 功耗 | macmon：整個系統 | CPU 封裝（RAPL）＋ NVIDIA GPU | CPU 封裝（Intel RAPL）＋ NVIDIA GPU |
| 溫度 | macmon：CPU | CPU 的感測器，否則用 GPU 的 | NVIDIA GPU 的 |

CPU、GPU、RAM 與磁碟各有一個圖示、一個數值，下方還有一條細細的負載條；把游標停在其中一項上，就會顯示它的名稱。功耗與溫度位在機器名稱的右側，也就是上面那一行。側欄非常窄時，四個欄位會變成兩行，CPU 與 GPU 在上，RAM 與磁碟在下。數值在變高之前都是一般樣式。負載條是藍色的，數值與負載條從 70% 起變成洋紅色，從 85% 起變成亮洋紅色；磁碟的負載條是灰色的，從 85% 與 95% 起跟著數值一起變色。機器讀不到的 CPU、RAM 或磁碟數值會顯示為 `–`，欄位本身仍然保留。在 Linux 或 Windows 上若沒有 NVIDIA GPU，GPU 欄位會省略；機器無法得知功耗與溫度時，這兩項也會省略，例如沒有安裝 macmon 的 Mac。CPU＋GPU 的功耗並不等於機器從插座取用的電力：主機板、記憶體、磁碟機、風扇以及電源供應器的損耗都還要另外加上去。

只有這台電腦時，側欄裡沒有機器標頭，所以這一列會放在它自己的「This computer」標籤底下。

<a id="the-detail-card"></a>

## 詳細資訊卡

點一下某一列即可開啟詳細資訊卡，點卡片外面或按 Escape 即可關閉。卡片上有每項數值的負載條、開機時間，以及

| | macOS | Linux | Windows |
|---|---|---|---|
| CPU | 晶片名稱；P 核心與 E 核心的時脈及每個核心的負載（macmon） | 型號、平均時脈、每個核心的負載 | 型號、目前時脈、每個核心的負載 |
| GPU | GPU 時脈及其在統一記憶體中所占的份額（macmon） | NVIDIA 名稱、時脈、VRAM 已用量 / 總量 | 相同 |
| RAM | 已用量 / 總量、可用量、swap | 相同 | 相同，swap 取自分頁檔 |
| 磁碟 | 每個本機卷宗：可用空間、大小、使用比例、SSD 或 HDD（`diskutil`） | 除了 loop 裝置與 `/boot` 以外的每個 `/dev` 磁碟，SSD 或 HDD（`/sys/block/*/queue/rotational`） | 每個有代號的磁碟機，連同其標籤，SSD 或 HDD（`Get-PhysicalDisk`） |

另外還有拆成 CPU 與 GPU 的功耗，以及溫度的來源。這一列只保留系統磁碟；卡片則列出每一個磁碟，系統磁碟排第一，而當系統磁碟是傳統旋轉式硬碟時，這一列磁碟圖示所顯示的名稱會是 HDD 而不是 SSD。CPU 的名稱只會查詢一次：在 Linux 與 macOS 上是在機器第一次讀取時（出現新卷宗時會再查一次），在 Windows 上則是跟卡片的額外資訊一起查（見下文）。磁碟是 SSD 還是 HDD，在 Linux 上每次都會讀取；在 Mac 上是第一次讀取時查詢，出現新卷宗時再查一次；在 Windows 上則是在開始收集時查詢，所以之後才加入的磁碟機不會有種類資訊，要等你重新啟動 Herdr，或把 Machine stats 關掉再打開才會有。卡片的清單只會查詢本機磁碟：網路共用（NFS、SMB、CIFS）一律不查，所以即使其中一個不再回應，也不會拖住讀取。這一列本身的磁碟數值仍然是系統磁碟的數值，一如以往，不論 `/` 是從哪裡掛載的。在 Mac 上，共用同一個容器的 APFS 卷宗算作一個磁碟。

在 Windows 上，卡片的額外資訊（CPU 的名稱、每個磁碟機的種類、標籤與大小、分頁檔的大小）需要幾秒鐘才能查到，所以會在一次讀取之後、這一列有了第一批數值時，另外單獨查詢。沒有任何一次讀取會等它們：卡片會從它們取得之後的那一次讀取開始顯示（最多晚一個 Stats refresh 的間隔），而呼叫若失敗、花太久或只取回一部分，十分鐘後會再試一次。

隱藏名稱時（[Hide Names](hide-names.md)），已連線機器的卡片標題為「Remote」（這台電腦的仍然是「This computer」），磁碟路徑或標籤中的任何名稱都不會顯示。保留下來的內容不會指出任何人：`/`、Windows 磁碟機的代號，以及每個 Unix 系統都有的第一層資料夾（`/mnt`、`/media`、`/home`、`/Volumes`…）。含有帳號的家目錄會顯示為 `~`，Linux 卸除式磁碟的 `/media/<account>/<label>` 會去掉帳號，而路徑的其他每一個部分，例如磁碟機的標籤，都會換成虛構的名稱：`/home/<account>/Storage/blue` 讀起來像 `~/Archive/Clients`，`/mnt/<a client's name>` 則像 `/mnt/Prototypes`。在同一張卡片上，同一個名稱不論出現在哪裡都會得到同一個虛構名稱，而兩個不同的名稱絕不會共用同一個。讀取失敗時，只會說明讀取失敗，不會透露更多。

在 Mac 上，[macmon](https://github.com/vladkens/macmon)（`brew install macmon`）不需要 `sudo` 就能讀取溫度與功耗。沒有它的話，這一列只有 CPU、GPU、RAM 與磁碟。

<a id="linux-cpu-power"></a>

## Linux 的 CPU 功耗

Linux 從 CPU 的能量計數器 `/sys/class/powercap/intel-rapl:0/energy_uj` 讀取 CPU 的功耗。許多發行版只允許 root 讀取，因為它的讀數可能透露機器上其他工作負載的一些資訊（[Intel 的說明](https://www.intel.com/content/www/us/en/developer/articles/technical/software-security-guidance/advisory-guidance/running-average-power-limit-energy-reporting.html)）。這個套件只在帳號本來就能讀取時才讀取，絕不會要求更多權限：否則那台機器的那一列就沒有 CPU 功耗（NVIDIA GPU 的功耗仍會顯示）。

<a id="when-it-reads"></a>

## 何時讀取

每 10 秒一次，而且只在 Herdr 是作用中視窗時讀取。**[Power Tools Settings](powertools-settings.md) → Features** 中的 **Stats refresh** 可以把間隔改成 30 或 60 秒。在那裡關閉 **Machine stats**，即可移除這些列，並停止計時器以及所有本機與遠端的檢查。Power Tools 會捨棄任何還在途中的讀數。重新開啟時會從頭開始。

每台機器各自讀取，所以速度慢的機器不會拖住其他列。一次讀取若只取回 CPU、RAM 與磁碟中的一部分，其餘的會顯示 `–`。已連線的機器若讀取失敗，會保留上一次的數值並以暗色顯示，而且在它再次回應之前，查詢的頻率會降低（最長每 5 分鐘一次）。沒有連線的機器不會有這一列：它的標頭已經說明了狀況（例如正在睡眠）。Hide Names 在這裡同樣適用：讀取失敗的訊息可能提到機器名稱，所以不會顯示。

<a id="limits"></a>

## 限制

- 開始收集時，Machine Stats 會向 Windows 查詢其顯示語言的計數器名稱。目前的版本在英文版 Windows 上測試過，較早的版本在德文版 Windows 上測試過。測試中會模擬日文、中文與俄文的計數器名稱及編碼。
- Windows 需要系統管理員權限才能讀取 CPU 的溫度，所以那裡的溫度是 GPU 的。CPU 的功耗來自 Intel 的計數器，大多數 AMD 處理器沒有這個計數器。
- Linux 的 CPU 功耗需要帳號能讀取 `/sys/class/powercap/intel-rapl:0/energy_uj`（見上文）。
- 這些數值會跟著 Herdr 的狀態一起儲存，而一列不會顯示超過三分鐘之前的數值：功能被移除時，或重新啟動後第一次讀取之前，這個套件不會在畫面上留下舊的樣本。
- 已在 macOS 上搭配一台已連線的 Windows 11 機器、WSL 中的 Ubuntu，以及一台使用 Intel 內建顯示晶片的原生 Ubuntu 20.04.6 遠端機器試用過。在 Windows 上執行 Herdr 本身則尚未測試。

<a id="in-your-own-layout"></a>

## 用在你自己的版面中

給收集器一個高度為 0 px 的區塊，放在版面中任何一個永遠存在的位置：`{ "mod": "machine-stats", "props": { "headless": true } }`。接著 `spaces-sidebar` 就會畫出這些列。在沒有 `spaces-sidebar` 的版面中，請給這個區塊實際的大小並拿掉 `headless`：它會自己畫出每一台機器。當你沒有已儲存的 **Stats refresh** 選擇時，它的 `interval` prop 會設定兩次讀取之間的秒數。

[回到導覽](../../.github/README.md)
