# TTL 16-bit CPU 終端機輸入（`0xFFFF`）除錯與環境筆記

日期：2026-12-12  
目標電路：`A16D16/oisc_D16A16bit_ttl_hc.circ`  
測試程式：`A16D16_HC/rps.txt`（16-bit SUBLEQ 剪刀石頭布，`v2.0 raw` 格式載入 RAM）

---

## 一、Logisim-evolution HC 版本選擇與踩坑紀錄

* **原本環境**：雲端硬碟備份為 `5.0.0-HC`（封存於 `logisim-evolution-holycross_5.0.0_archive`），有「點擊畫面任意處誤觸發時脈」的舊 Bug。
* **踩坑（`v5.3.1-HC`）**：
  * 2026/04 的 RAM/ROM 重構導入回歸 Bug：當 RAM 設為 `Non-Volatile` 時存檔會拋出 `ClassCastException: RamContents cannot be cast to RomContents`，並將 `.circ` 檔截斷成 0 bytes。
  * 存檔還會把 `<mappings>` 清空成 `<mappings/>`，導致換回舊版時所有元件滑鼠右鍵選單失效。
* **最終採用版本**：**`v5.0.4-HC`**（2025/01 正式版）
  * 已修復 `v5.0.0` 點畫面誤觸發時脈、多位元常數數值跑掉等問題。
  * 完整支援 `Non-Volatile` RAM 存檔（開檔自帶 `rps.txt`）。
* **啟動檔**：
  * 專案根目錄建立 `run_16bit_hc.bat` 與 `run_16bit_ttl_hc.bat`（使用 Windows CRLF 換行 + `chcp 65001` 處理中文路徑；`5.0.4-HC` 使用單橫線參數 `-sub`）。

---

## 二、TTL 版鍵盤輸入（`0xFFFF`）的 4 個問題與修正

`rps.txt` 讀鍵盤的核心指令為 `0156: FFFF 00AC 0159`（`subleq 0xFFFF, 0x00AC, 0x0159`），語意是「從鍵盤 `0xFFFF` 讀一個字元，直接寫入 `mem[0x00AC]`（繞過減法器）」。

### 1. 按下一個字元後無限重複
* **原因**：Keyboard 的觸發線原本接在 `AND(NOT(IO_R_OE), BLOAD)`，但 `subleq 0xFFFF, 0x00AC` 是在 **`ALOAD`** 階段讀取 `0xFFFF`，因此該 `AND` 閘永遠為 `0`，Keyboard 緩衝區從未消耗字元。
* **修正**：加入 `OR` 閘，改為 `AND(NOT(IO_R_OE), ALOAD OR BLOAD)`。

### 2. 資料匯流排高 8 位元浮接
* **原因**：原本鍵盤輸出端只有 1 顆 8-bit `74244` 驅動 `DATA[0..7]`，`DATA[8..15]` 未接（高阻抗）。
* **修正**：補上第 2 顆 `74244`（致能同接 `IO_R_OE`，輸入全接 `0`），確保讀鍵盤時輸出完整 16-bit（例如 `'r'` = `0x0072`）。

### 3. 字元被吃掉但程式沒收到（上升緣競爭 + `Read_enable` 短接）
* **原因**：
  * `Keyboard` 預設 `Rising Edge` 觸發，作為內建元件反應比 `IC_74273`（A 暫存器子電路）快，導致 `ALOAD` 上升緣時 Keyboard 搶先清空字元成 `0x00`，`74273` 鎖到 `0x0000`。
  * 單純改 `Falling Edge` 後，因為原本把 `Keyboard.Read_enable` 與 `Keyboard.Clock` 短接，下降緣瞬間 `RE = 0`，被 `Keyboard.java` 判斷 `enable != FALSE` 跳過，導致又變回重複輸入。
* **修正**：
  * 拆掉 `Keyboard` 的 `Read_enable` 與 `Clock` 之間的短接線（`Read_enable` 懸空不接）。
  * 將 `Keyboard` 的 `Trigger` 設為 **`Falling Edge`（下降緣）**。
  * 時序變成：`ALOAD` 上升緣 `74273` 先穩穩鎖存字元 → `ALOAD` 下降緣 Keyboard 才將字元彈出消耗。

### 4. 輸入字元直接印在 TTY 上，但程式收不到（資料來源與寫入目的地混用）
* **原因**：
  * `IOWEN = AND(nFFFF, A16)`（其中 `nFFFF` 是 `FFFF_touch` 的 `Qbar`，`A16` 是當下寫入位址 `ADDR == 0xFFFF` 的低電位有效訊號）。
  * 原本「選擇寫入資料來源」與「決定寫入目的地（TTY / RAM）」都共用 `IOWEN`：當 `subleq 0xFFFF, 0x00AC` 寫回 `0x00AC` 時，雖然 `IOWEN = 0` 正確選了 `IO_DATA_W_LATCH`（直接送 `A`），卻同時造成：
    1. `TTY` 致能（`NOT(IOWEN)`）被誤打開 → 把輸入字母直接印到 TTY。
    2. `RAM.S` 寫入（`NOT(RAM_DATA_W_LATCH)`）被誤關掉 → `0x0072` 沒寫進 `mem[0x00AC]`，程式比對失敗跳回等待輸入。
* **修正**：將「資料來源」與「寫入目的地」拆開：
  * **資料來源**（`IO_DATA_W_LATCH` vs `RAM_DATA_W_LATCH`）：維持用 `IOWEN = AND(nFFFF, A16)`（讀過 `0xFFFF` 或正在寫 `0xFFFF` 都繞過減法器送 `A`）。
  * **寫入目的地**（只看當下位址 `A16`，不看 `FFFF_touch`）：
    * **`TTY` 致能**：改接 `NOT(A16)`（只有目標位址真的是 `0xFFFF` 才輸出到 TTY）。
    * **`RAM.S`（Store 寫入）**：改接 `WR_nRD AND A16`（只要正在寫入且目標位址不是 `0xFFFF` 就寫進 RAM）。

---

## 三、結果

TTL 16-bit 版（`A16D16/oisc_D16A16bit_ttl_hc.circ`）成功在 `Logisim-evolution 5.0.4-HC` 上正常執行 `rps.txt`，鍵盤輸入、TTY 輸出與剪刀石頭布遊戲流程皆運作正常。
