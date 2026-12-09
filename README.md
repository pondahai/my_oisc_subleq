# my_oisc_subleq

> 本 repo 是《親手造一顆CPU》一書的配套資源。書稿總目錄：https://hackmd.io/@pondahai/S1DKhHIl7x

## 書中章節與檔案對照

| 章節 | 檔案 |
| --- | --- |
| 第 8 章　一個指令就夠了 | 網頁模擬器 [subleq_simulator](https://github.com/pondahai/subleq_simulator) |
| 第 9 章　規格與架構 | [A16D16/](A16D16/)、[A16D16_HC/block_diagram.png](A16D16_HC/block_diagram.png) |
| 第 10 章　從 A16D8 到 A16D16 | [A16D8/](A16D8/)（8 位元資料版）、[A16D16/](A16D16/) |
| 第 11 章　控制單元與時序 | [A16D16_HC/oisc_D16A16bit_hc.circ](A16D16_HC/oisc_D16A16bit_hc.circ)（Logisim-evolution HC 版） |
| 第 12 章　從模擬到實體 | TTL 版電路檔、實體照片、[firmware/](firmware/) |
| 第 13 章　除錯實錄 | [A16D16/logi7400ic.circ](A16D16/logi7400ic.circ)（修改版 74 系列零件庫，原作 [r0the/logi7400](https://github.com/r0the/logi7400)，LGPL-3.0） |
| 第 14 章　寫程式給自己的 CPU | [A16D16_HC/rps.txt](A16D16_HC/rps.txt)（剪刀石頭布）、組譯器 [sblasm](https://github.com/pondahai/sblasm) |
| 書稿 | [manuscript/](manuscript/) |

---

I built a subleq CPU using TTL ICs. I previously completed an 8-bit version, which I successfully simulated in Logisim and then ran on a breadboard. However, the 8-bit architecture (8-bit data bus but 16-bit address bus) has a flaw that prevents the CPU from calculating the address of an indirect address in a program. Therefore, I am currently planning a completely 16-bit version.  
  
I present the previous 8-bit PCB version in this short video: https://www.youtube.com/shorts/maiimB-jLfw
I use the STM32F103 as a simulated RAM, and then I dump the RAM data to the terminal display through the STM32F103's UART. The video is displaying the output of the HELLO WORLD string.  
  
I have more information about my home-made subleq CPU here: https://www.facebook.com/DaHaiDeCPU/photos  
  
logisim TTL version(8bit databus)
![](main.png)

breadboard version  
![](IMG_1575.jpeg)

subleq_anima.gif
![](subleq_anima.gif)
