// =====================================================================
// 图 42.5  NVIDIA GPU 的内存模型
// 原图：pipeline_typst/parallelprogramming/figures/nvidia-gpu-memory.png
// 顶部红色 DRAM 含 Global/Local 与 Const/Texture（片上缓存）；
// 下方为若干 Block（浅蓝），每个 Block 含 Registers、Threads、Shared Memory。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 1000
#let H = 433 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.42pt, lang: "en")

#let red = rgb("#ff1a00")
#let green = rgb("#a4f26a")
#let blue-bg = rgb("#a9c9ec")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 433), fill: white, stroke: none)

  // 顶部 DRAM
  rc(P(10, 18), P(980, 150), fill: red, stroke: none)
  tx(P(495, 48), "DRAM", size: 11.04pt, anchor: "center")
  tx(P(365, 82), "（全局、局部）", size: 10.49pt, anchor: "center")
  tx(P(640, 82), "（常量、纹理）", size: 10.49pt, anchor: "center")
  tx(P(640, 120), "（片上缓存）", size: 10.49pt, anchor: "center")

  // 三个 Block
  let block(x0) = {
    rc(P(x0, 200), P(x0 + 290, 408), fill: blue-bg, stroke: 0.55pt + luma(110))
    tx(P(x0 + 12, 212), "线程块", size: 6.07pt, weight: "bold", anchor: "west")
    // Registers
    for x in (x0 + 8, x0 + 88, x0 + 220) {
      rc(P(x, 222), P(x + 48, 255), fill: red, stroke: none)
      tx(P(x + 24, 232), "寄存器", size: 4.69pt, anchor: "center")
    }
    tx(P(x0 + 190, 240), "...", size: 7.18pt, anchor: "center")
    // Threads
    for x in (x0 + 8, x0 + 88, x0 + 210) {
      rc(P(x, 272), P(x + 52, 330), fill: green, stroke: none)
      tx(P(x + 26, 301), "线程", size: 5.52pt, anchor: "center")
    }
    tx(P(x0 + 180, 300), "...", size: 7.18pt, anchor: "center")
    // Shared Memory
    rc(P(x0 + 8, 374), P(x0 + 282, 400), fill: red, stroke: none)
    tx(P(x0 + 145, 387), "共享内存", size: 4.97pt, anchor: "center")
    // Registers <-> Thread 竖直双向箭头
    for x in (x0 + 32, x0 + 114, x0 + 236) {
      ln(P(x, 255), P(x, 272), thick: 0.77pt, arrow: true, scale: 0.5)
      ln(P(x, 272), P(x, 255), thick: 0.77pt, arrow: true, scale: 0.5)
    }
    // Thread <-> Shared Memory 竖直双向箭头
    for x in (x0 + 32, x0 + 114, x0 + 236) {
      ln(P(x, 330), P(x, 374), thick: 0.77pt, arrow: true, scale: 0.5)
      ln(P(x, 374), P(x, 330), thick: 0.77pt, arrow: true, scale: 0.5)
    }
    // DRAM <-> Block 竖直双向箭头
    for x in (x0 + 32, x0 + 114, x0 + 236) {
      ln(P(x, 150), P(x, 200), thick: 0.83pt, arrow: true, scale: 0.55)
      ln(P(x, 200), P(x, 150), thick: 0.83pt, arrow: true, scale: 0.55)
    }
  }
  block(10)
  block(312)
  tx(P(645, 250), "...", size: 14.35pt, anchor: "center")
  tx(P(645, 300), "...", size: 14.35pt, anchor: "center")
  tx(P(645, 350), "...", size: 14.35pt, anchor: "center")
  block(690)
})
