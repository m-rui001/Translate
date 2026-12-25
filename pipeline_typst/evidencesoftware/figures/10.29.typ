// =====================================================================
// 图 10.29 —— Cassandra 故障后果与故障类型的热图
// 原图：figures/10.29.png（753×1975，裁去上方留白，保留热图与标签）
// 6 行（后果） × 8 列（故障类型）；白色边框分隔单元格，颜色由
// 橙→黄→绿→青→蓝→紫→红映射故障数量。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 753
#let H = 610
#let oy = 1345
#let wcm = 8.9
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, rect, txt, rtxt, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.rtxt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(24), lang: "zh", region: "cn")

#context canvas({
  bg()
  let rows = (
    ([陈旧], (1, 2, 2, 0, 10, 2, 22, 1)),
    ([性能], (26, 7, 1, 3, 149, 196, 6, 20)),
    ([操作失败], (19, 92, 6, 3, 204, 6, 29, 7)),
    ([丢失], (4, 10, 1, 0, 50, 1, 13, 1)),
    ([下降], (16, 33, 28, 5, 56, 7, 20, 23)),
    ([损坏的], (3, 22, 0, 0, 120, 8, 16, 0)),
  )
  let colnames = ("配置", "硬件", "挂起", "负载", "逻辑", "优化", "竞争", "空间")
  let color(v) = {
    if v == 0 { rgb("#ff7f00") }
    else if v <= 2 { rgb("#ffff00") }
    else if v <= 10 { rgb("#ffe600") }
    else if v <= 16 { rgb("#e6f000") }
    else if v <= 20 { rgb("#b8f000") }
    else if v <= 29 { rgb("#72e600") }
    else if v <= 56 { rgb("#00e000") }
    else if v <= 100 { rgb("#00e5ff") }
    else if v <= 125 { rgb("#0000ff") }
    else if v <= 155 { rgb("#a000ff") }
    else if v <= 198 { rgb("#ff00c8") }
    else { rgb("#ff0000") }
  }

  let gx = 160
  let gy = 18
  let cw = 70
  let ch = 68
  // 行标签与总标题
  rtxt(40, 225, 90deg, [效果], px: 30)
  for (i, row) in rows.enumerate() {
    txt(gx - 12, gy + i * ch + ch / 2, row.at(0), px: 25, anchor: "east")
  }
  // 网格与颜色
  for (i, row) in rows.enumerate() {
    for (j, v) in row.at(1).enumerate() {
      let xp = gx + j * cw
      let yp = gy + i * ch
      let col = color(v)
      rect(xp, yp, xp + cw, yp + ch, fill: col, c: white, w: 2.0)
      txt(xp + cw / 2, yp + ch / 2, str(v), px: 24, c: black)
    }
  }
  // 列标签（斜排 45° 以对齐原图密排效果）
  for j in range(8) {
    let xp = gx + j * cw + cw / 2
    rtxt(xp - 2, gy + 6 * ch + 44, -45deg, colnames.at(j), px: 24)
  }
})
