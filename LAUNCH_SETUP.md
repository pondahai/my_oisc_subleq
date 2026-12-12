# 本機啟動檔重建說明（Logisim-evolution 5.0.4-HC）

本專案的點兩下啟動檔（`run_16bit_hc.bat`、`run_16bit_ttl_hc.bat`）因包含個人雲端硬碟路徑，不納入 git 追蹤。  
換到另一台 Windows 電腦拉下本 repo 後，可直接將以下提示詞貼給 AI 助手快速重建：

```text
請幫我在專案根目錄建立兩個本機啟動檔 run_16bit_hc.bat 和 run_16bit_ttl_hc.bat（不要 commit 到 git）：

1. 先確認本機是否已安裝 Java（java -version），並找出這台電腦上雲端硬碟裡的兩個檔案路徑：
   - logisim-evolution-holycross\logisim-evolution.jar（確認版本是 5.0.4-HC）
   - oisc_subleq\logi7400\logi7400ic_hc.circ
2. run_16bit_hc.bat：用 javaw 啟動 A16D16_HC\oisc_D16A16bit_hc.circ
3. run_16bit_ttl_hc.bat：用 javaw 啟動 A16D16\oisc_D16A16bit_ttl_hc.circ，並加上參數：
   -sub "logi7400/logi7400ic_hc.circ" "<找到的 logi7400ic_hc.circ 路徑>"
   （注意 5.0.4-HC 是單橫線 -sub，不是 --sub）
4. 寫檔注意事項：
   - 一定要用 Windows CRLF 換行 + UTF-8（無 BOM），開頭加 @echo off 與 chcp 65001 >nul（避免中文路徑解析錯亂）
   - 用 start "" javaw -jar ... 啟動，不留黑色 cmd 視窗，並先檢查檔案是否存在
```

## 備忘
* **推薦版本**：`Logisim-evolution 5.0.4-HC`（`v5.3.0`/`v5.3.1` 存 `Non-Volatile` RAM 有 `ClassCastException` 崩潰 Bug）。
* **載入剪刀石頭布程式**：對 RAM 按右鍵 → `Load Memory Image...` → 選擇 `A16D16_HC\rps.txt` → 格式選 **`v2.0 raw`**。
