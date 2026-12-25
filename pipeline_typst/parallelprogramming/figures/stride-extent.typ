// =====================================================================
// 图 6.12  调整 extent 后的交错收集
// 原图：pipeline_typst/parallelprogramming/figures/stride-extent.png（1435×1120 px）
// 四行展示三种带步长数据（蓝/粉/绿）及其合并结果；
// 底部 P0/P1/P2 的缓冲通过实线/虚线箭头接收对应元素。
// =====================================================================
#import "../figkit.typ": *

#let W = 14
#let u = W / 1435
#let H = 1120 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let blue = rgb("#a8c8ea")
#let pink = rgb("#f0a8e0")
#let green = rgb("#a8e8a0")

// 一行 10 格，active 为 (下标, 颜色, 标签)
#let rowcells(y, active) = {
  for i in range(10) {
    let x = 10 + i * 108
    let hit = active.at(i, default: none)
    let f = if hit == none { white } else { hit }
    let lab = if hit == none { "" } else { "" }
    rc(P(x, y), P(x + 108, y + 76), fill: f, stroke: 1.4pt + ink)
    if lab != "" {
      tx(P(x + 54, y + 38), lab, size: 9pt)
    }
  }
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(1435, 1120), fill: white, stroke: none)

  // 顶部尺寸：extent 与 true extent
  ln(P(0, 40), P(75, 40), thick: 1pt, fill: rgb("#4a6a9a"))
  ln(P(0, 28), P(0, 52), thick: 1pt, fill: rgb("#4a6a9a"))
  ln(P(75, 28), P(75, 52), thick: 1pt, fill: rgb("#4a6a9a"))
  tx(P(0, 20), "范围", size: 10pt, anchor: "west")
  ln(P(0, 95), P(750, 95), thick: 1pt, fill: rgb("#4a6a9a"))
  ln(P(0, 83), P(0, 107), thick: 1pt, fill: rgb("#4a6a9a"))
  ln(P(750, 83), P(750, 107), thick: 1pt, fill: rgb("#4a6a9a"))
  tx(P(375, 78), "真实范围", size: 10pt)

  // 四行数据（profile 行）
  rowcells(144, (blue, none, none, blue, none, none, blue, none, none, none))
  rowcells(298, (none, pink, none, none, pink, none, none, pink, none, none))
  rowcells(452, (none, none, green, none, none, green, none, none, green, none))
  // 第四行：交错合并的 0..8
  rowcells(612, (blue, pink, green, blue, pink, green, blue, pink, green, none))

  // 小尺寸线（第 2/3 行上方，表示块大小/步长）
  for (x, y) in ((116, 285), (224, 439)) {
    ln(P(x, y), P(x + 92, y), thick: 0.9pt, fill: rgb("#4a6a9a"))
    ln(P(x, y - 8), P(x, y + 8), thick: 0.9pt, fill: rgb("#4a6a9a"))
    ln(P(x + 92, y - 8), P(x + 92, y + 8), thick: 0.9pt, fill: rgb("#4a6a9a"))
  }

  // 底部三个接收缓冲
  let boxes = ((10, 316, blue, [$P_0$]), (568, 872, pink, [$P_1$]), (1222, 1434, green, [$P_2$]))
  for (x0, x1, col, lab) in boxes {
    rc(P(x0, 948), P(x1, 1028), fill: col, stroke: 1.4pt + ink)
    let n = 3
    for k in range(1, n) {
      ln(P(x0 + (x1 - x0) * k / n, 948), P(x0 + (x1 - x0) * k / n, 1028), thick: 1.2pt)
    }
    tx(P((x0 + x1) / 2, 1065), lab, size: 16pt)
  }

  // 箭头：P0 -> 0,3,6；P1 -> 1,4,7（实线）；P2 -> 2,5,8（虚线）
  let targets = (0, 3, 6)
  for (k, ci) in targets.enumerate() {
    let tx = 64 + ci * 108
    blob((P(54, 944), P(tx * 0.5 + 27, 820), P(tx, 760), P(tx, 692)), thick: 2pt, closed: false, arrow: true, samples: 14)
    let tx2 = 172 + ci * 108
    blob((P(720, 944), P(720 + (tx2 - 720) * 0.4, 800), P(tx2, 750), P(tx2, 692)), thick: 2pt, closed: false, arrow: true, samples: 14)
    let tx3 = 280 + ci * 108
    blob((P(1330, 944), P(1330 + (tx3 - 1330) * 0.4, 800), P(tx3, 750), P(tx3, 692)), thick: 2pt, closed: false, arrow: true, samples: 14)
  }
})
