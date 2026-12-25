// =====================================================================
// 图 4.18 —— 混合点阵结构（实体外框 + 点阵填充）
// 原图：figures/fig4.18.jpg（510×410）
// 结构：轴测方形块：深灰实体侧壁与浅灰实体边框；顶面内侧为点阵
//       星形单胞阵列；左右有带孔连接耳（浅灰圆柱凸台）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 410
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let topc = rgb("#e0e0e0")
#let sidec = rgb("#7a7a7a")
#let sidec2 = rgb("#9a9a9a")
#let fames = rgb("#b0b0b0")
#let dark = rgb("#5a5a5a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 两侧连接耳 =================
  // 右耳（圆柱凸台）
  draw.rect(P(400, 146), P(452, 184), fill: fames, stroke: 0.7pt + dark)
  ell(426, 146, 26, 10, fill: rgb("#c8c8c8"), stroke: 0.7pt + dark)
  ell(426, 146, 16, 6, fill: rgb("#f0f0f0"), stroke: 0.5pt + dark)
  ell(426, 184, 26, 10, fill: fames, stroke: 0.7pt + dark)
  // 左耳
  draw.rect(P(24, 280), P(76, 318), fill: fames, stroke: 0.7pt + dark)
  ell(50, 280, 26, 10, fill: rgb("#c8c8c8"), stroke: 0.7pt + dark)
  ell(50, 280, 16, 6, fill: rgb("#f0f0f0"), stroke: 0.5pt + dark)
  ell(50, 318, 26, 10, fill: fames, stroke: 0.7pt + dark)

  // ================= 块体侧面 =================
  // 左前侧面
  pl(((124, 236), (300, 366), (300, 402), (124, 272)), close: true, fill: sidec, stroke: 0.8pt + dark)
  // 右前侧面
  pl(((300, 366), (466, 214), (466, 252), (300, 402)), close: true, fill: sidec2, stroke: 0.8pt + dark)
  // 顶面（包含实体边框）
  let top = ((124, 236), (306, 102), (466, 214), (300, 366))
  pl(top, close: true, fill: topc, stroke: 0.8pt + dark)

  // 内侧点阵区（比顶面内缩）
  let inner = ((164, 238), (310, 124), (426, 210), (290, 330))
  pl(inner, close: true, fill: rgb("#f4f4f4"), stroke: st(rgb("#a0a0a0"), 0.6pt))

  // 点阵单胞（星形/十字形）阵列
  let n = 11
  for i in range(n) {
    for j in range(n) {
      let vv = (i + 0.5) / n
      let uu = (j + 0.5) / n
      let x = (1 - uu) * (1 - vv) * 164 + uu * (1 - vv) * 310 + uu * vv * 426 + (1 - uu) * vv * 290
      let y = (1 - uu) * (1 - vv) * 238 + uu * (1 - vv) * 124 + uu * vv * 210 + (1 - uu) * vv * 330
      // 四角小斜杆 + 中心点（星形单胞）
      ln((x - 6, y), (x + 6, y), stroke: st(rgb("#8a8a8a"), 0.6pt))
      ln((x, y - 6), (x, y + 6), stroke: st(rgb("#8a8a8a"), 0.6pt))
      ln((x - 5, y - 5), (x + 5, y + 5), stroke: st(rgb("#a8a8a8"), 0.5pt))
      ln((x - 5, y + 5), (x + 5, y - 5), stroke: st(rgb("#a8a8a8"), 0.5pt))
      circle(x, y, 1.6, fill: rgb("#6a6a6a"), stroke: none)
    }
  }
  // 内框线
  pl(inner, close: true, stroke: st(rgb("#c0c0c0"), 1.0pt))
})
