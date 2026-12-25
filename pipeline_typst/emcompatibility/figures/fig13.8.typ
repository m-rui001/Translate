// 图 13.8 屏蔽体上的孔缝：(a) 单缝长度 l；(b) 缝阵列 l_array 与孔阵行
#import "./_kit.typ": *
#fig(1316, 720, 12.5, u => {
  let sh = rgb("#cfcfcf")
  let dk = rgb("#444444")
  // ---------- (a) 单缝 ----------
  rect(u, 12, 72, 300, 220, fill: sh, stroke: 0.6pt + rgb("#999999"))
  rect(u, 56, 100, 236, 118, fill: white, stroke: 0.7pt + dk)
  arr(u, (56, 88), (236, 88), col: ink, t: 0.6pt, scale: 0.3, both: true)
  ln(u, (56, 82), (56, 100), stroke: 0.4pt + dk)
  ln(u, (236, 82), (236, 100), stroke: 0.4pt + dk)
  txt(u, 146, 80, "$l$", size: 8pt)
  txt(u, 156, 238, "(a)", size: 8pt)
  // ---------- (b) 缝阵列 ----------
  rect(u, 420, 72, 678, 220, fill: sh, stroke: 0.6pt + rgb("#999999"))
  rect(u, 438, 112, 512, 130, fill: white, stroke: 0.7pt + dk)
  rect(u, 524, 112, 598, 130, fill: white, stroke: 0.7pt + dk)
  rect(u, 608, 112, 666, 130, fill: white, stroke: 0.7pt + dk)
  arr(u, (438, 96), (666, 96), col: ink, t: 0.6pt, scale: 0.3, both: true)
  ln(u, (438, 90), (438, 112), stroke: 0.4pt + dk)
  ln(u, (666, 90), (666, 112), stroke: 0.4pt + dk)
  txt(u, 552, 88, "$l_\"array\"$", size: 8pt)
  arr(u, (524, 142), (598, 142), col: ink, t: 0.6pt, scale: 0.3, both: true)
  ln(u, (524, 136), (524, 152), stroke: 0.4pt + dk)
  ln(u, (598, 136), (598, 152), stroke: 0.4pt + dk)
  txt(u, 561, 158, "$l$", size: 8pt)
  txt(u, 546, 238, "(b)", size: 8pt)
  // ---------- 下方：圆孔阵列 ----------
  rect(u, 190, 380, 480, 566, fill: sh, stroke: 0.6pt + rgb("#999999"))
  // 孔阵：7 列 × 6 行
  for r in range(0, 6) {
    for c in range(0, 8) {
      let cx = 214 + c * 34
      let cy = 398 + r * 30
      circ(u, cx, cy, 10, fill: white, stroke: 0.5pt + dk)
    }
  }
  // l_array 标注
  arr(u, (204, 368), (466, 368), col: ink, t: 0.6pt, scale: 0.3, both: true)
  ln(u, (204, 362), (204, 388), stroke: 0.4pt + dk)
  ln(u, (466, 362), (466, 388), stroke: 0.4pt + dk)
  txt(u, 335, 360, "$l_\"array\"$", size: 8pt)
  // 单个孔径 l
  arr(u, (306, 398), (340, 398), col: ink, t: 0.6pt, scale: 0.3, both: true)
  ln(u, (306, 390), (306, 408), stroke: 0.4pt + dk)
  ln(u, (340, 390), (340, 408), stroke: 0.4pt + dk)
  txt(u, 323, 390, "$l$", size: 7pt)
  // 行标注
  ln(u, (486, 392), (514, 392), stroke: 0.5pt + dk)
  txt(u, 518, 392, "第一排", size: 7pt, anchor: "left")
  ln(u, (486, 422), (514, 422), stroke: 0.5pt + dk)
  txt(u, 518, 422, "第二排", size: 7pt, anchor: "left")
  txt(u, 518, 452, "...", size: 7pt, anchor: "left")
})
