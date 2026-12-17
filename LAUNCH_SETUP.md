# 啟動說明（Logisim-evolution 5.0.4-HC）

本專案根目錄提供兩個 Windows 萬用啟動檔（不含個人路徑，已納入 git 追蹤）：

* `run_16bit_hc.bat`：開啟 `A16D16_HC\oisc_D16A16bit_hc.circ`
* `run_16bit_ttl_hc.bat`：開啟 `A16D16\oisc_D16A16bit_ttl_hc.circ`（使用專案內的 `A16D16\logi7400\logi7400ic_hc.circ`）

## 使用方式（二擇一）

1. **設定環境變數 `LOGISIM_JAR`（推薦）**  
   將 Windows 使用者環境變數 `LOGISIM_JAR` 指向您電腦上的 `logisim-evolution.jar`（例如在 PowerShell 執行）：
   ```powershell
   [Environment]::SetEnvironmentVariable("LOGISIM_JAR", "D:\tools\logisim-evolution.jar", "User")
   ```
   設定後直接點兩下 `.bat` 即可開啟（換電腦也只需重設一次環境變數）。
2. **直接放入專案根目錄**  
   將 `logisim-evolution.jar` 複製到本 repo 根目錄（已加入 `.gitignore`，不會被誤推上 git）。

## 備忘

* **前置需求**：本機需已安裝 Java（`javaw` 需在 `PATH` 中）。
* **推薦版本**：`Logisim-evolution 5.0.4-HC`（`v5.3.0`/`v5.3.1` 存 `Non-Volatile` RAM 有 `ClassCastException` 崩潰 Bug）。
* **載入剪刀石頭布程式**：對 RAM 按右鍵 → `Load Memory Image...` → 選擇 `A16D16_HC\rps.txt` → 格式選 **`v2.0 raw`**。
