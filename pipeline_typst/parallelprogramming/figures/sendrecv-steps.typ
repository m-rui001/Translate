// =====================================================================
// 图 4.7  用两步 send/recv 完成三点组合
// 原图：pipeline_typst/parallelprogramming/figures/sendrecv-steps.png（2048×578 px）
// Step 1：每个进程把左边界发给左邻、并从右邻接收；
// Step 2：交换方向，发送右边界、从左侧接收。灰色格为 halo 数据。
// =====================================================================
#import "../figkit.typ": *

#let W = 15
#let u = W / 2048
#let H = 578 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

// 单个进程条：三个单元，边界 halo 用灰色
#let procbar(x0, y0) = {
  rc(P(x0, y0), P(x0 + 110, y0 + 90), fill: rgb("#d9d9d9"), stroke: 1.2pt + ink)
  rc(P(x0 + 110, y0), P(x0 + 390, y0 + 90), fill: white, stroke: 1.2pt + ink)
  rc(P(x0 + 390, y0), P(x0 + 500, y0 + 90), fill: rgb("#d9d9d9"), stroke: 1.2pt + ink)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(2048, 578), fill: white, stroke: none)

  // ---- Step 1（左半） ----
  tx(P(150, 25), "步骤 1", size: 12pt, weight: "bold")
  // 三个进程矩形：p-1, p, p+1
  let xs = (20, 430, 840)
  let labs = ([$p-1$], [$p$], [$p+1$])
  for (i, x) in xs.enumerate() {
    procbar(x, 175)
    tx(P(x + 250, 120), labs.at(i), size: 15pt)
  }
  // 箭头：p 的左 halo 发给 p-1（向左），p+1 的左 halo 发给 p（向左）
  // 底部标注 recv / send
  // 第一步：收到左侧数据（箭头向右进入左边界），并发送自己的左边界（向左）
  ln(P(365, 220), P(535, 220), thick: 1.8pt, arrow: true, scale: 0.7)
  ln(P(780, 220), P(950, 220), thick: 1.8pt, arrow: true, scale: 0.7)
  tx(P(150, 420), "从右侧接收，向左侧发送", size: 8.5pt)

  // ---- Step 2（右半） ----
  tx(P(1170, 25), "步骤 2", size: 12pt, weight: "bold")
  let xs2 = (1040, 1450, 1860)
  for (i, x) in xs2.enumerate() {
    procbar(x, 175)
    tx(P(x + 250, 120), labs.at(i), size: 15pt)
  }
  ln(P(1450, 220), P(1280, 220), thick: 1.8pt, arrow: true, scale: 0.7)
  ln(P(1860, 220), P(1690, 220), thick: 1.8pt, arrow: true, scale: 0.7)
  tx(P(1500, 420), "从左侧接收，向右侧发送", size: 8.5pt)
})
