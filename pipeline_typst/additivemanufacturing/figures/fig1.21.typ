// =====================================================================
// 图 1.21 —— 从 PBF-LB/P 粉饼中回收粉末及受影响区域
// 原图：figures/fig1.21.jpg（778×334）
// 结构：左：线框立方体，顶面四角与底面中央有绿色/红色星标，标注
//       “more 受影响”与“-时间 -位置”（黄底红字）；右：粉末
//       粉饼零件照片（白/黄管件）与绿/红箭头标注 slightly/heavily
//       受影响；下方文字 热值 / 激光功率；右下：橙色
//       表皮（橘皮）小方块照片。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 334
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let green = rgb("#1a9a3a")
#let red = rgb("#e02a1a")
#let starcol = rgb("#1a9a3a")

// 五角星
#let star(cx, cy, r, col) = {
  let pts = ()
  for i in range(10) {
    let a = (i * 36 - 90) * 1deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
    pts.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  pl(pts, close: true, fill: col, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：线框立方体 =================
  let w = 0.8pt + rgb("#333333")
  let tA = (24, 58)
  let tB = (152, 16)
  let tC = (208, 66)
  let tD = (74, 110)
  let bA = (24, 204)
  let bB = (152, 160)
  let bC = (208, 210)
  let bD = (74, 254)
  // 后棱
  ln(tA, bA, stroke: w)
  ln(bA, bB, stroke: w)
  ln(bB, bC, stroke: w)
  // 其余棱
  for (t, b) in ((tA, bA), (tB, bB), (tC, bC), (tD, bD)) { ln(t, b, stroke: w) }
  ln(tA, tB, stroke: w); ln(tB, tC, stroke: w); ln(tC, tD, stroke: w); ln(tD, tA, stroke: w)
  ln(bA, bD, stroke: w); ln(bD, bC, stroke: w)
  // 底面前棱
  ln(bA, bD, stroke: w)

  // 顶面四角绿星
  star(40, 46, 12, starcol)
  star(68, 96, 12, starcol)
  star(190, 58, 12, starcol)
  star(156, 22, 12, starcol)
  // 底面中央红星
  star(120, 216, 13, red)

  // 标注箭头与文字
  // 右侧向下箭头 + more 受影响
  draw.line(P(244, 46), P(244, 156), stroke: st(rgb("#333333"), 1.6pt), mark: (end: "stealth", scale: 0.5))
  txt(258, 60, [更多], size: 10pt, fill: black, anchor: "west")
  txt(258, 82, [受影响], size: 10pt, fill: black, anchor: "west")
  // 底部斜箭头 + more 受影响
  draw.line(P(30, 282), P(132, 286), stroke: st(rgb("#333333"), 1.6pt), mark: (end: "stealth", scale: 0.5))
  txt(152, 284, [更多], size: 10pt, fill: black, anchor: "west")
  txt(152, 304, [受影响], size: 10pt, fill: black, anchor: "west")

  // 黄底红字框
  draw.rect(P(250, 204), P(334, 268), fill: rgb("#f5e04e"), stroke: none)
  txt(262, 222, [-时间], size: 13pt, fill: red, anchor: "west")
  txt(262, 250, [-位置], size: 13pt, fill: red, anchor: "west")

  // ================= 右上：粉饼零件（白/黄管件）=================
  draw.rect(P(360, 24), P(670, 172), fill: rgb("#8a8a8a"), stroke: none)
  // 白灰阴影台
  draw.rect(P(372, 86), P(660, 168), fill: rgb("#9a9a9a"), stroke: none)
  // 管件（白/淡黄）：斜向大圆筒 + 球形接头 + 两个开口圆筒
  // 左侧大圆筒（斜向左前）
  pl(((392, 92), (442, 74), (486, 124), (458, 166), (414, 162), (388, 128)), close: true, fill: rgb("#e8e4d8"), stroke: st(rgb("#b0a890"), 0.7pt))
  ell(424, 140, 34, 30, fill: rgb("#d8d4c8"), stroke: st(rgb("#b0a890"), 0.7pt))
  ell(424, 140, 24, 21, fill: rgb("#6a6a68"), stroke: none)
  // 中间管段
  pl(((446, 80), (486, 72), (534, 96), (540, 122), (500, 136), (462, 118)), close: true, fill: rgb("#ece8dc"), stroke: st(rgb("#b0a890"), 0.7pt))
  // 球接头
  ell(560, 92, 30, 28, fill: rgb("#ece8dc"), stroke: st(rgb("#b0a890"), 0.7pt))
  // 右上开口圆筒
  draw.rect(P(586, 42), P(626, 86), fill: rgb("#ece8dc"), stroke: st(rgb("#b0a890"), 0.7pt))
  ell(606, 42, 20, 11, fill: rgb("#f4f0e4"), stroke: st(rgb("#b0a890"), 0.7pt))
  ell(606, 42, 13, 7, fill: rgb("#8a8a86"), stroke: none)
  // 右下短圆筒
  draw.rect(P(558, 124), P(604, 162), fill: rgb("#e4e0d4"), stroke: st(rgb("#b0a890"), 0.7pt))
  ell(581, 162, 23, 10, fill: rgb("#d0ccc0"), stroke: st(rgb("#b0a890"), 0.7pt))
  // 黄斑（受热区域）
  ell(532, 130, 20, 10, fill: rgb("#d8c89a"), stroke: none)

  // 绿色箭头 + 轻微影响
  txt(552, 18, [轻微影响], size: 10pt, fill: green)
  ln((574, 26), (596, 58), stroke: st(green, 1.8pt))
  pl(((596, 58), (584, 46), (598, 44)), close: true, fill: green, stroke: none)
  // 红色箭头 + 严重影响
  txt(500, 190, [严重影响], size: 10pt, fill: red)
  ln((486, 182), (430, 152), stroke: st(red, 1.8pt))
  pl(((430, 152), (444, 152), (436, 164)), close: true, fill: red, stroke: none)

  // ================= 右下：热值 / 激光功率 + 橘皮 =================
  txt(384, 278, [热值], size: 14pt, fill: black)
  txt(384, 306, [激光功率], size: 14pt, fill: black)
  // 小方块照片（橙色表皮，纹理）
  draw.rect(P(640, 232), P(760, 316), fill: rgb("#d8d8d8"), stroke: 0.7pt + rgb("#888888"))
  for k in range(0, 8) {
    let y = 240 + k * 10
    draw.rect(P(646, y), P(754, y + 8), fill: if calc.rem(k, 3) == 0 { rgb("#e8b070") } else { rgb("#c8a070") }, stroke: none)
    ln((646, y + 4), (754, y + 5 + (if calc.rem(k, 2) == 0 {2} else {-2})), stroke: st(rgb("#a88050"), 0.5pt))
  }
  // 蓝色标签 橘皮
  txt(762, 244, [橘皮], size: 9pt, fill: rgb("#2a5ac8"), anchor: "east")
  ln((700, 270), (752, 252), stroke: st(rgb("#2a5ac8"), 1.2pt))
})
