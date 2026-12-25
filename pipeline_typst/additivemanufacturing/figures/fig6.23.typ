// =====================================================================
// 图 6.23 —— AM 模具镶件上的附加夹具（加快 CNC 装夹）
// 原图：figures/fig6.23.jpg（778×355）
// 结构：左：CNC 加工中心外形（矢量示意）；右上：带 T 型槽的机床
//       工作台；右中：带多个型腔的模具镶件；右下：小夹块；两条红
//       色引线说明“使 CNC 装夹更快的安装夹具”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 355
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#c02020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：CNC 机床（示意）=================
  // 底座
  draw.rect(P(2, 250), P(240, 345), fill: rgb("#4a4a4a"), stroke: none)
  // 机身外壳
  pl(((18, 150), (210, 150), (210, 300), (18, 300)), close: true, fill: rgb("#e8e8e8"), stroke: 0.8pt + rgb("#555555"))
  // 左侧门
  draw.rect(P(26, 176), P(108, 286), fill: rgb("#d0d0d0"), stroke: 0.8pt + rgb("#666666"))
  draw.rect(P(66, 176), P(70, 286), fill: rgb("#666666"), stroke: none)
  // 右控制面板（黑）
  draw.rect(P(112, 164), P(204, 286), fill: rgb("#2a2a2a"), stroke: 0.8pt + rgb("#111111"))
  draw.rect(P(120, 172), P(196, 210), fill: rgb("#b0b0b0"), stroke: none)
  draw.rect(P(124, 180), P(190, 204), fill: rgb("#e8e8e8"), stroke: 0.4pt + rgb("#888888"))
  for r in range(3) {
    for c in range(4) {
      circle(128 + c * 16, 222 + r * 14, 4, fill: rgb("#555555"), stroke: 0.4pt + rgb("#999999"))
    }
  }
  // 顶部机组与信号灯
  draw.rect(P(104, 110), P(190, 164), fill: rgb("#e0e0e0"), stroke: 0.8pt + rgb("#555555"))
  txt(50, 128, [MCS], size: 9pt, fill: rgb("#333333"), weight: "bold", anchor: "west")
  // 三色信号灯
  draw.rect(P(198, 92), P(206, 158), fill: rgb("#4a4a4a"), stroke: none)
  circle(202, 100, 5, fill: rgb("#3aa03a"), stroke: none)
  circle(202, 116, 5, fill: rgb("#e0c020"), stroke: none)
  circle(202, 132, 5, fill: rgb("#c83a2a"), stroke: none)

  // ================= 右上：T 型槽工作台 =================
  // 平行长条（轴测）
  let n = 6
  for k in range(n) {
    let y = 26 + k * 22
    let ox = 26 - k * 8
    pl(((302 + ox, y), (600 + ox, y - 14), (612 + ox, y - 2), (314 + ox, y + 12)), close: true, fill: rgb("#9a9a9a"), stroke: 0.7pt + rgb("#5a5a5a"))
    // 槽（深色线）
    ln((318 + ox, y + 8), (604 + ox, y - 6), stroke: st(rgb("#5a5a5a"), 1.4pt))
  }
  // 工作台端面
  pl(((302, 26), (302, 160), (330, 164), (330, 30)), close: true, fill: rgb("#7a7a7a"), stroke: 0.6pt + rgb("#555555"))
  pl(((600, 26), (612, 26), (612, 150), (600, 150)), close: true, fill: rgb("#7a7a7a"), stroke: 0.6pt + rgb("#555555"))

  // ================= 右中：模具镶件（带型腔）=================
  let blk = ((516, 132), (674, 86), (778, 136), (620, 194))
  pl(blk, close: true, fill: rgb("#a8a8a8"), stroke: 0.8pt + rgb("#444444"))
  // 侧面厚度
  pl(((516, 132), (620, 194), (620, 220), (516, 160)), close: true, fill: rgb("#8a8a8a"), stroke: 0.8pt + rgb("#444444"))
  pl(((620, 194), (778, 136), (778, 162), (620, 220)), close: true, fill: rgb("#7a7a7a"), stroke: 0.8pt + rgb("#444444"))
  // 型腔（多个凹槽）
  for (x, y, w, h) in (
    (552, 130, 34, 16), (592, 124, 34, 16), (634, 112, 40, 18), (676, 100, 34, 14),
    (566, 150, 30, 14), (604, 142, 34, 16), (644, 132, 40, 16), (690, 120, 30, 12),
  ) {
    pl(((x, y), (x + w, y - 8), (x + w + 10, y + 2), (x + 10, y + 10)), close: true, fill: rgb("#666666"), stroke: 0.5pt + rgb("#333333"))
    pl(((x, y), (x + 10, y + 10), (x + 10, y + 18), (x, y + 8)), close: true, fill: rgb("#555555"), stroke: none)
  }
  // 红色圈出右端小夹块位置
  circle(708, 188, 13, fill: none, stroke: 2.0pt + red)
  // 下方单独的小夹块（绿色）
  let clamp = ((676, 250), (712, 240), (736, 256), (700, 268))
  pl(clamp, close: true, fill: rgb("#7fb0c8"), stroke: 0.7pt + rgb("#3a6a80"))
  pl(((676, 250), (700, 268), (700, 286), (676, 268)), close: true, fill: rgb("#5a90a8"), stroke: 0.7pt + rgb("#3a6a80"))
  pl(((700, 268), (736, 256), (736, 274), (700, 286)), close: true, fill: rgb("#4a7a90"), stroke: 0.7pt + rgb("#3a6a80"))
  circle(706, 262, 5, fill: rgb("#e8e8e8"), stroke: 0.6pt + rgb("#333333"))

  // ================= 文字与红色引线 =================
  txt(770, 16, [Mounting fixture to make CNC], size: 11pt, fill: black, weight: "bold", anchor: "east")
  txt(770, 34, [machine setup faster], size: 11pt, fill: black, weight: "bold", anchor: "east")
  ln((700, 44), (708, 174), stroke: st(red, 1.8pt))
  ln((470, 200), (132, 258), stroke: st(red, 1.8pt))
})
