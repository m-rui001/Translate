// =====================================================================
// 图 7.29 —— 合格评定流程概览（五阶段箭头流程）
// 原图：figures/fig7.29.jpg（778×179）
// 结构：上方五个椭圆阶段；下方五段箭头形流程条依次相连；第 3、4 个
//       椭圆被青色圆角框圈出表示重点关注；末端箭头为最终结论。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 179
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#3b5f8f")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 上方：五个阶段椭圆（立体阴影）----
  let stage(cx, cy, rx, ry, lines, sz: 8.2pt) = {
    ell(cx, cy + 4, rx, ry, fill: rgb("#cfd2d6"), stroke: none)
    ell(cx, cy, rx, ry, fill: rgb("#f7f7f7"), stroke: 1.0pt + rgb("#555555"))
    let n = lines.len()
    for (i, s) in lines.enumerate() {
      txt(cx, cy + (i - (n - 1) / 2) * 15, s, size: sz, fill: rgb("#333333"))
    }
  }
  stage(88, 52, 70, 36, ([Manufacturing\ Processes\ and Post-\ Processes],), sz: 8.2pt)
  stage(188, 52, 68, 36, ([材料],), sz: 10pt)
  stage(346, 52, 68, 36, ([零件评估],), sz: 10pt)
  stage(446, 52, 62, 34, ([设计],), sz: 10pt)
  stage(596, 52, 66, 36, ([零件评估],), sz: 10pt)
  // 青色圆角框圈住第 3、4 个阶段
  draw.rect(P(270, 4), P(530, 102), fill: none, stroke: 1.8pt + rgb("#4a9fc0"), radius: 10pt)

  // ---- 下方：五段箭头流程条 + 结论块（6 个等宽小格）----
  let y0 = 116
  let y1 = 172
  let tip = 10
  let segs = (
    ([工艺变量固定],),
    ([工艺稳定受控],),
    ([力学性能表征充分且足够稳定],),
    ([增材制造零件结构性能可预测],),
    ([具备完成后处理的能力],),
    ([可考虑用增材制造生产零件],),
  )
  for i in range(0, 6) {
    let xa = 2 + i * 129
    let xb = xa + 129
    let pts = ((xa, y0), (xb - tip, y0), (xb, (y0 + y1) / 2), (xb - tip, y1), (xa, y1), (xa + tip, (y0 + y1) / 2))
    pl(pts, close: true, fill: if i == 5 { rgb("#ececef") } else { white }, stroke: 0.8pt + rgb("#444444"))
    let lines = segs.at(i)
    let n = lines.len()
    let sz = if i == 5 { 5.6pt } else { 5.0pt }
    for (j, lt) in lines.enumerate() {
      txt((xa + xb) / 2 + (if i == 0 { 4 } else { 0 }), (y0 + y1) / 2 + (j - (n - 1) / 2) * 11, lt, size: sz, fill: rgb("#333333"))
    }
  }
})
