# zc 版：Herdr Power Tools 加上 Process Explorer

這是 [Herdr Power Tools](https://github.com/stefanoginella/herdr-powertools) 的 fork。原版功能的中文說明見 [中文 README](../.github/README.md)。`main` 分支和原作者一致，我的改動都在 `zc` 分支。

## 和原版的差別

- **版面 `zc-powertool`**（`layouts/zc-powertool.json`）：原版版面，右側面板多一個 Processes 頁。
- **Process Explorer**（`packages/process-explorer/`）：本機的 CPU、記憶體，以及每個 process 的 CPU、記憶體和它監聽的 port；可依名稱、PID、port 搜尋，並終止 process。
- **分頁列的 Processes 按鈕**：在 `packages/hide-names/mods/tabs-names/panels.js` 加了一筆。只有版面含 `processes` 區塊時才會出現，所以原版版面不受影響。
- **我的個人設定**（`zc/`）：`keys.json`、`settings.json`、`AGENTS.local.md`。

## 安裝

需要 Herdr 0.1.19 以上（先啟動一次）、`python3`、`rsync`；搜尋功能需要 [ripgrep](https://github.com/BurntSushi/ripgrep)，Agent Usage 需要 Node.js 18 以上。其餘相依工具見[原版 README](../README.md#dependencies-and-layout-placement)。

```sh
git clone https://github.com/chuangmaster/herdr-powertools.git
cd herdr-powertools
zc/setup.sh
herdr-app do layout.switch '{"name":"zc-powertool"}'
```

`zc/setup.sh` 會安裝全部的 mod 和兩個版面，快捷鍵只補上你還沒綁的鍵，不會取代你原有的，也不會動你的 `settings.json`。

注意：這些 mod 會執行 `git`、`sh`、`rg`、`ps`、`lsof` 等程式，Agent Usage 會讀取各 agent 的 session 紀錄。安裝前請先看過原版 README。

### 在我自己的電腦上

```sh
zc/setup.sh --mine
```

多做一件事：用 `zc/` 裡的 `keys.json`、`settings.json`、`AGENTS.local.md` 取代該電腦上的，原檔會留成 `*.bak-<時間>`。

## 維護

- 在 Herdr 裡改了版面、Process Explorer 或個人設定後：`zc/backup.sh`，再 commit。
- 改其他 mod：改 `packages/` 裡的檔案，再執行 `python3 docs/sync-mods.py`。
- 跟上原作者：

  ```sh
  git fetch upstream
  git checkout main && git merge --ff-only upstream/main && git push
  git checkout zc && git merge main
  zc/setup.sh
  ```

## 授權

和原專案相同，Apache-2.0。`packages/process-explorer/` 是我自己寫的，同樣以 Apache-2.0 釋出。改動清單見根目錄的 `NOTICE`。
