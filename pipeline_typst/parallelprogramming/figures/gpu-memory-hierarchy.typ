// =====================================================================
// 图 42.4  CUDA 内存层次结构
// 原图：pipeline_typst/parallelprogramming/figures/gpu-memory-hierarchy.png（1857×1832 px）
// GPU Grid 内包含多个 Block，每个 Block 含 Shared Memory、Registers、Threads、Local Memory；
// Global / Constant / Texture Memory 对全部线程可见；CPU 通过双向箭头访问三块全局内存。
// =====================================================================
#import "../figkit.typ": *

#let W = 12
#let u = W / 1000
#let H = 986 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.53pt, lang: "en")

#let blue-bg = rgb("#a9c9ec")
#let yellow = rgb("#f7c31d")
#let red = rgb("#ff1a00")
#let green = rgb("#a4f26a")
#let orange = rgb("#f07818")
#let cpu-blue = rgb("#a9c9ec")

// 双向竖直箭头
#let dblv(x, y1, y2, s: 0.55) = {
  ln(P(x, y1), P(x, y2), thick: 0.66pt, arrow: true, scale: s)
  ln(P(x, y2), P(x, y1), thick: 0.66pt, arrow: true, scale: s)
}
// 双向水平箭头
#let dblh(x1, x2, y, s: 0.55) = {
  ln(P(x1, y), P(x2, y), thick: 0.66pt, arrow: true, scale: s)
  ln(P(x2, y), P(x1, y), thick: 0.66pt, arrow: true, scale: s)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1000, 986), fill: white, stroke: none)

  // GPU Grid 外框
  rc(P(278, 40), P(938, 922), fill: blue-bg, stroke: 0.44pt + luma(140))
  tx(P(300, 72), "GPU 网格", size: 6.18pt, weight: "bold", anchor: "west")

  // 两个 Block
  let block(x0, label) = {
    rc(P(x0, 125), P(x0 + 310, 615), fill: yellow, stroke: 0.44pt + luma(140))
    tx(P(x0 + 10, 148), label, size: 5.74pt, weight: "bold", anchor: "west")
    // Shared Memory
    rc(P(x0 + 10, 213), P(x0 + 300, 278), fill: red, stroke: 0.44pt + luma(120))
    tx(P(x0 + 155, 245), "共享内存", size: 4.86pt, anchor: "center")
    // 两个线程单元
    for k in (0, 1) {
      let bx = x0 + 10 + k * 150
      // Registers
      rc(P(bx, 296), P(bx + 100, 358), fill: red, stroke: 0.44pt + luma(120))
      tx(P(bx + 50, 327), "寄存器", size: 4.86pt, anchor: "center")
      // Thread
      rc(P(bx, 390), P(bx + 100, 480), fill: green, stroke: 0.44pt + luma(120))
      tx(P(bx + 50, 435), "线程 (" + str(k) + ", 0)", size: 4.42pt, anchor: "center")
      // Local Memory
      rc(P(bx, 512), P(bx + 100, 603), fill: orange, stroke: 0.44pt + luma(120))
      tx(P(bx + 50, 544), "局部", size: 4.42pt, anchor: "center")
      tx(P(bx + 50, 568), "内存", size: 4.42pt, anchor: "center")
      // Registers <-> Thread
      dblv(bx + 50, 358, 390)
      // Thread <-> Local Memory
      dblv(bx + 50, 480, 512)
      // Thread 向下连到 Global / Constant / Texture
      for (xx, yy) in ((bx + 88, 630), (bx + 80, 725), (bx + 92, 820)) {
        ln(P(xx, 480), P(xx, yy), thick: 0.66pt, arrow: true, scale: 0.55)
        ln(P(xx, yy), P(xx, 480), thick: 0.66pt, arrow: true, scale: 0.55)
      }
    }
    // Shared Memory 与 Registers、Thread 的竖直双向箭头
    dblv(x0 + 132, 278, 296, s: 0.45)
    dblv(x0 + 163, 278, 390)
  }
  block(286, "线程块 (0, 0)")
  block(608, "线程块 (1, 0)")

  // 三块全局内存
  for (yy, label) in ((630, "全局"), (725, "常量"), (820, "纹理")) {
    rc(P(280, yy), P(918, yy + 72), fill: orange, stroke: 0.44pt + luma(120))
    tx(P(298, yy + 22), label, size: 5.3pt, anchor: "west")
    tx(P(298, yy + 48), "内存", size: 5.3pt, anchor: "west")
  }

  // CPU
  rc(P(131, 640), P(228, 913), fill: cpu-blue, stroke: 0.44pt + luma(140))
  tx(P(180, 668), "CPU", size: 6.18pt, weight: "bold", anchor: "center")

  // CPU 与三块内存的双向水平箭头
  dblh(228, 280, 666)
  dblh(228, 280, 761)
  dblh(228, 280, 856)
})
