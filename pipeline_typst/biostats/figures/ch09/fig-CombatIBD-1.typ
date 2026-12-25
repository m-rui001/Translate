#import "../_vec_common.typ": *
// ComBat 批次校正后的 IBD 数据三组双标图（Dim1 vs Dim2）
#fig(832, 560, 12 / 832, P => {
  gpanel(P, 110, 40, 700, 490, xg: (150, 260, 400, 540, 650), yg: (60, 160, 270, 380, 480))
  draw.line(P(420, 40), P(420, 490), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(110, 270), P(700, 270), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  // 三个批次的多边形（绿、橙、紫）
  let green = ((500, 150), (560, 80), (630, 110), (650, 190), (600, 240), (520, 210))
  let orange = ((130, 260), (270, 225), (420, 185), (560, 235), (660, 330), (650, 460), (560, 495), (420, 420), (300, 490), (130, 420))
  let purple = ((420, 85), (470, 60), (500, 80))
  for poly in (green, orange) {
    let q = poly.map(((x, y)) => P(x, y))
    draw.line(..q, closed: true, fill: none, stroke: (paint: rgb("#1f8a70"), thickness: 1.1pt))
  }
  draw.line(P(420, 85), P(470, 60), P(500, 80), stroke: (paint: rgb("#5b4a8a"), thickness: 1.1pt))
  // 组标签
  let pt(x, y, s, c: black, sz: 7pt) = t(P, x, y, s, size: sz, fill: c, anchor: "center")
  pt(390, 50, [IBS1], c: rgb("#5b4a8a"))
  pt(455, 45, [IBSCb], c: rgb("#5b4a8a"))
  pt(490, 38, [IC], c: rgb("#5b4a8a"))
  pt(575, 70, [2CF], c: rgb("#1f8a70"))
  pt(640, 115, [20CF], c: rgb("#1f8a70"))
  pt(450, 105, [IBSC], c: rgb("#1f8a70"))
  pt(360, 160, [2M], c: rgb("#1f8a70"))
  pt(500, 140, [CNTRCF], c: rgb("#1f8a70"))
  pt(560, 190, [IBP], c: rgb("#1f8a70"))
  pt(640, 200, [CP], c: rgb("#1f8a70"))
  pt(485, 230, [IBSc1], c: rgb("#1f8a70"))
  pt(560, 220, [CntrCb], c: rgb("#1f8a70"))
  pt(590, 250, [QCC], c: rgb("#1f8a70"))
  pt(430, 265, [20PF], c: rgb("#1f8a70"))
  pt(150, 290, [CNTRDF], c: rgb("#b3541e"))
  pt(200, 265, [IBSF], c: rgb("#b3541e"))
  pt(140, 330, [CNTR23DF], c: rgb("#b3541e"))
  pt(320, 265, [IBSP], c: rgb("#b3541e"))
  pt(500, 300, [IBS1], c: rgb("#b3541e"))
  pt(560, 310, [IBSPb], c: rgb("#b3541e"))
  pt(590, 330, [CNTRPF], c: rgb("#b3541e"))
  pt(610, 380, [CNTR23CF], c: rgb("#b3541e"))
  pt(360, 370, [IBSc1], c: rgb("#b3541e"))
  pt(450, 385, [CntrPb], c: rgb("#b3541e"))
  pt(540, 395, [CNTR23MF], c: rgb("#b3541e"))
  pt(610, 430, [CNTRMF], c: rgb("#b3541e"))
  pt(185, 405, [IM], c: rgb("#b3541e"))
  pt(240, 430, [CD], c: rgb("#b3541e"))
  pt(380, 440, [IBSD], c: rgb("#b3541e"))
  pt(160, 470, [20MF], c: rgb("#b3541e"))
  // 坐标标签
  t(P, 405, 530, [Dim1 (21.2%)], size: 9pt, anchor: "center")
  t(P, 35, 265, [Dim2 (11.9%)], size: 9pt, anchor: "center", rot: -90deg)
  for (x, s) in ((160, [-40]), (400, [0]), (640, [40])) {
    t(P, x, 512, s, size: 8pt, anchor: "center")
  }
  for (y, s) in ((55, [50]), (160, [25]), (270, [0]), (380, [-25]), (485, [-50])) {
    t(P, 100, y, s, size: 8pt, anchor: "end")
  }
  // 图例
  t(P, 735, 180, [分组], size: 9pt)
  let leg(y, c, s) = {
    draw.rect(P(730, y), P(752, y + 22), fill: white, stroke: c, )
    t(P, 765, y + 11, s, size: 8pt)
  }
  draw.rect(P(740, 195), P(758, 213), fill: white, stroke: (paint: rgb("#1f8a70"), thickness: 1.1pt))
  t(P, 770, 204, [1], size: 8pt)
  draw.rect(P(740, 225), P(758, 243), fill: white, stroke: (paint: rgb("#b3541e"), thickness: 1.1pt))
  draw.line(P(749, 228), P(743, 240), P(755, 240), closed: true, fill: rgb("#b3541e"), stroke: none)
  t(P, 770, 234, [2], size: 8pt)
  draw.rect(P(740, 255), P(758, 273), fill: white, stroke: (paint: rgb("#5b4a8a"), thickness: 1.1pt))
  draw.rect(P(743, 259), P(754, 270), fill: rgb("#5b4a8a"), stroke: none)
  t(P, 770, 264, [3], size: 8pt)
})
