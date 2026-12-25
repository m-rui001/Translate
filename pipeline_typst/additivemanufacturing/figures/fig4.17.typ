// =====================================================================
// 图 4.17 —— 内部点阵结构（实体外壳 + 内部点阵）
// 原图：figures/fig4.17.jpg（510×530）
// 结构：轴测方形板，外壳为半透明浅灰色实体边框（边缘加厚），内部
//       为浅灰点阵芯；左右各有一个带孔连接耳。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 530
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let s1 = rgb("#c8c8c8")
#let s2 = rgb("#9a9a9a")
#let s3 = rgb("#e0e0e0")
#let s4 = rgb("#6a6a6a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 连接耳（右、左）=================
  // 右耳：灰色半透明带孔
  ell(408, 130, 54, 58, fill: s2, stroke: 0.7pt + s4)
  ell(408, 130, 28, 31, fill: white, stroke: 0.7pt + s4)
  ell(408, 130, 20, 23, fill: rgb("#eeeeee"), stroke: 0.5pt + s4)
  // 左耳
  ell(104, 408, 52, 56, fill: s2, stroke: 0.7pt + s4)
  ell(104, 408, 27, 30, fill: white, stroke: 0.7pt + s4)
  ell(104, 408, 19, 22, fill: rgb("#eeeeee"), stroke: 0.5pt + s4)

  // ================= 主体板 =================
  // 侧面（左前）
  let side = ((44, 230), (244, 386), (244, 446), (44, 292))
  pl(side, close: true, fill: rgb("#a8a8a8"), stroke: 0.8pt + s4)
  // 侧面（右前）
  let side2 = ((244, 386), (468, 196), (468, 258), (244, 446))
  pl(side2, close: true, fill: rgb("#8a8a8a"), stroke: 0.8pt + s4)
  // 顶面外框（实体边框）
  let top = ((44, 230), (274, 42), (468, 196), (244, 386))
  pl(top, close: true, fill: rgb("#d0d0d0"), stroke: 0.8pt + s4)

  // 内部点阵区（内缩的四边形）
  let inner = ((92, 228), (276, 82), (420, 192), (238, 342))
  pl(inner, close: true, fill: rgb("#e4e4e4"), stroke: st(rgb("#a0a0a0"), 0.7pt))

  // 点阵单胞（浅灰细密斜线/小十字）
  let n = 12
  for i in range(n) {
    for j in range(n) {
      // 内缩四边形参数
      let vv = (i + 0.5) / n
      let uu = (j + 0.5) / n
      // 内缩四边形：左 92,228；上 276,82；右 420,192；下 238,342
      let x = (1 - uu) * (1 - vv) * 92 + uu * (1 - vv) * 276 + uu * vv * 420 + (1 - uu) * vv * 238
      let y = (1 - uu) * (1 - vv) * 228 + uu * (1 - vv) * 82 + uu * vv * 192 + (1 - uu) * vv * 342
      // 十字单胞
      ln((x - 7, y), (x + 7, y), stroke: st(rgb("#b0b0b0"), 0.6pt))
      ln((x, y - 7), (x, y + 7), stroke: st(rgb("#b0b0b0"), 0.6pt))
      ln((x - 5, y - 5), (x + 5, y + 5), stroke: st(rgb("#c0c0c0"), 0.5pt))
      ln((x - 5, y + 5), (x + 5, y - 5), stroke: st(rgb("#c0c0c0"), 0.5pt))
      circle(x, y, 1.2, fill: rgb("#9a9a9a"), stroke: none)
    }
  }
  // 半透明外壳边框：用白色细线勾出内框
  pl(inner, close: true, stroke: st(s3, 1.2pt))
  // 中心小孔（白点）
  circle(260, 208, 4, fill: white, stroke: 0.5pt + s4)
})
