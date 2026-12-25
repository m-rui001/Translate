// =====================================================================
// 图 4.22 —— 通过简单倒圆消除应力集中与残余应力的示例
// 原图：figures/fig4.22.jpg（778×326）
// 结构：三个橄榄色 L 形截面：左：尖直角（引线标 Stress concentration
//       crack）；中：转角厚度不均（两个圆圈 + 双引线标 Uneven thickness
//       at corner so risk of residual stress and deformation）；右：圆角
//       （引线标 Filleted corner reduces risk ...）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 326
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let face = rgb("#a8a888")
#let face2 = rgb("#c0c0a0")
#let side = rgb("#8a8a6a")
#let side2 = rgb("#6e6e52")
#let edge = rgb("#5a5a3a")

// L 形截面（轴测）：kind 0 尖角，1 不等厚，2 圆角
#let lbracket(cx, kind: 0) = {
  // 竖直肢顶面
  // 外形轮廓（左侧竖肢 + 底部横肢）
  let x0 = cx
  let ytop = 26
  let ybot = 274
  let wv = 58
  let hh = 68
  // ---- 侧面（深色）----
  if kind == 2 {
    // 圆角：用折线近似圆弧
    pl(((x0 + 118, ytop + 24), (x0 + 118, ybot - 30), (x0 + 112, ybot - 22), (x0 + 100, ybot - 16), (x0 + 70, ybot - 16), (x0 + 26, ybot - 10), (x0, ybot)), close: true, fill: side, stroke: 0.6pt + edge)
  } else {
    pl(((x0 + 118, ytop + 24), (x0 + 118, ybot - 22), (x0 + 90, ybot), (x0, ybot)), close: true, fill: side, stroke: 0.6pt + edge)
  }
  // ---- 正面（橄榄色）----
  if kind == 2 {
    // 圆角外形
    pl(((x0, ytop), (x0 + wv, ytop + 16), (x0 + wv, ytop + 152), (x0 + wv + 8, ytop + 158), (x0 + wv + 20, ytop + 170), (x0 + 138, ytop + 190), (x0 + 148, ytop + 200), (x0 + 148, ytop + 226), (x0 + 140, ytop + 232), (x0 + 70, ytop + 232), (x0, ytop + 208)), close: true, fill: face2, stroke: 0.7pt + edge)
    // 倒圆处的亮面（弧面）
    pl(((x0 + wv, ytop + 152), (x0 + wv + 8, ytop + 158), (x0 + wv + 20, ytop + 170), (x0 + 138, ytop + 190), (x0 + 148, ytop + 200), (x0 + 146, ytop + 182), (x0 + 130, ytop + 160), (x0 + 100, ytop + 140), (x0 + wv, ytop + 132)), close: true, fill: rgb("#d0d0b0"), stroke: 0.5pt + edge)
    // 横肢顶面
    pl(((x0 + wv + 20, ytop + 170), (x0 + 138, ytop + 190), (x0 + 148, ytop + 200), (x0 + 238, ytop + 178), (x0 + 228, ytop + 160), (x0 + 148, ytop + 150)), close: true, fill: rgb("#d0d0b0"), stroke: 0.5pt + edge)
  } else {
    // 尖角
    pl(((x0, ytop), (x0 + wv, ytop + 16), (x0 + wv, ytop + 168), (x0 + 150, ytop + 188), (x0 + 150, ytop + 198), (x0 + 244, ytop + 178), (x0 + 244, ytop + 216), (x0 + 76, ytop + 236), (x0, ytop + 212)), close: true, fill: face2, stroke: 0.7pt + edge)
    // 横肢顶面
    pl(((x0 + wv, ytop + 168), (x0 + 150, ytop + 188), (x0 + 244, ytop + 178), (x0 + 156, ytop + 158)), close: true, fill: rgb("#d0d0b0"), stroke: 0.5pt + edge)
  }
  // 竖肢顶面（浅）
  pl(((x0, ytop), (x0 + wv, ytop + 16), (x0 + 76, ytop + 36), (x0 + 20, ytop + 20)), close: true, fill: rgb("#c8c8a8"), stroke: 0.5pt + edge)
  // 竖肢前侧面（稍深）
  pl(((x0, ytop), (x0 + wv, ytop + 16), (x0 + wv, ytop + 140), (x0, ytop + 124)), close: true, fill: face, stroke: 0.6pt + edge)
  // 横肢前侧面
  pl(((x0, ytop + 124), (x0 + 76, ytop + 140), (x0 + 76, ytop + 236), (x0, ytop + 212)), close: true, fill: face, stroke: 0.6pt + edge)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  lbracket(76, kind: 0)
  lbracket(324, kind: 1)
  lbracket(568, kind: 2)

  // ================= 左图标注 =================
  txt(8, 306, [应力集中裂纹], size: 7.8pt, fill: black, anchor: "west")
  ln((154, 290), (104, 232), stroke: st(black, 1.4pt))
  pl(((104, 232), (120, 236), (108, 248)), close: true, fill: black, stroke: none)

  // ================= 中图标注 =================
  // 两个黑圈
  circle(344, 224, 16, fill: none, stroke: st(black, 2.0pt))
  circle(450, 226, 18, fill: none, stroke: st(black, 2.0pt))
  txt(272, 282, [Uneven thickness at corner so risk], size: 7.8pt, fill: black, anchor: "west")
  txt(292, 298, [of residual stress and deformation], size: 7.8pt, fill: black, anchor: "west")
  // 双引线
  ln((310, 272), (340, 238), stroke: st(black, 1.4pt))
  pl(((340, 238), (330, 250), (344, 248)), close: true, fill: black, stroke: none)
  ln((448, 276), (448, 246), stroke: st(black, 1.4pt))
  pl(((448, 246), (442, 258), (454, 258)), close: true, fill: black, stroke: none)

  // ================= 右图标注 =================
  txt(520, 282, [Filleted corner reduces risk of stress], size: 7.8pt, fill: black, anchor: "west")
  txt(542, 298, [concentration and residual stress], size: 7.8pt, fill: black, anchor: "west")
  ln((622, 274), (622, 182), stroke: st(black, 1.4pt))
  pl(((622, 182), (616, 196), (628, 196)), close: true, fill: black, stroke: none)
})
