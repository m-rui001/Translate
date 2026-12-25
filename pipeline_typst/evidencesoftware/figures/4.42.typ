// 图 4.42　个人职业路径随年份的变化（色块表示职业类别）
#import "kit_es.typ": *

#let W = 735
#let H = 727
#escanvas(W, H, 10cm, (P, u) => {
  // 职业时间轴：每行按颜色分段量取，再按图例着色重绘
  let rows = (
    (15, ((258, 305, "#0080ff"), (305, 328, "#00e600"), (328, 351, "#0080ff"), (352, 398, "#00e600"), (398, 445, "#a000ff"), (445, 468, "#00e600"), (469, 492, "#a000ff"), (492, 538, "#ff00a0"), (538, 562, "#ff8000"), (562, 689, "#ff0000"),)),
    (107, ((282, 305, "#00ff80"), (305, 351, "#00e600"), (352, 608, "#ff0000"), (609, 689, "#00e600"),)),
    (190, ((223, 226, "#00e600"), (226, 228, "#4040ff"), (258, 281, "#0080ff"), (282, 305, "#00e600"), (305, 492, "#ff0000"), (492, 690, "#4040ff"),)),
    (272, ((282, 305, "#00ff80"), (305, 351, "#ff0000"), (352, 375, "#00ffff"), (375, 398, "#ccff00"), (398, 422, "#0080ff"), (422, 445, "#00ffff"), (445, 538, "#ff0000"), (539, 608, "#ccff00"), (609, 689, "#ff0000"),)),
    (364, ((217, 219, "#00e600"), (227, 229, "#00e600"), (304, 398, "#ccff00"), (399, 515, "#ff0000"), (515, 562, "#00e600"), (562, 689, "#ff0000"),)),
    (465, ((221, 224, "#00e600"), (240, 243, "#4040ff"), (249, 251, "#00e600"), (257, 259, "#00e600"), (265, 268, "#4040ff"), (328, 351, "#ccff00"), (352, 689, "#ff0000"),)),
    (538, ((235, 328, "#ff0000"), (328, 422, "#ff8000"), (422, 689, "#ff0000"),)),
  )
  for r in rows {
    for s in r.at(1) {
      draw.rect(P(s.at(0), r.at(0) - 6), P(s.at(1), r.at(0) + 6), fill: rgb(s.at(2)), stroke: none)
    }
  }
  draw.line(P(216.5, 631), P(684, 631), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(216.5, 631), P(216.5, 630), stroke: (paint: black, thickness: 0.6pt))
  draw.line(P(216.5, 631), P(216.5, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 216.5, 639, "1980", size: 8.5, anchor: "north")
  draw.line(P(333.0, 631), P(333.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 333.0, 639, "1985", size: 8.5, anchor: "north")
  draw.line(P(450.0, 631), P(450.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 450.0, 639, "1990", size: 8.5, anchor: "north")
  draw.line(P(567.0, 631), P(567.0, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 567.0, 639, "1995", size: 8.5, anchor: "north")
  draw.line(P(683.5, 631), P(683.5, 625), stroke: (paint: black, thickness: 0.6pt))
  T(P, 683.5, 639, "2000", size: 8.5, anchor: "north")
  T(P, 450, 690, "年份", size: 11, anchor: "north", fill: black)
  TY(P, 55, 340, "职业路径", size: 11)
  draw.rect(P(96, 126.0), P(118, 144.0), fill: rgb("#ff0000"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 135.0, "IT", size: 9.75, anchor: "west")
  draw.rect(P(96, 166.7), P(118, 184.7), fill: rgb("#ff8000"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 175.7, "学校", size: 9.75, anchor: "west")
  draw.rect(P(96, 207.4), P(118, 225.4), fill: rgb("#ccff00"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 216.4, "非 IT 专业人员", size: 9.75, anchor: "west")
  draw.rect(P(96, 248.10000000000002), P(118, 266.1), fill: rgb("#00e600"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 257.1, "工艺", size: 9.75, anchor: "west")
  draw.rect(P(96, 288.8), P(118, 306.8), fill: rgb("#00ff80"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 297.8, "销售额", size: 9.75, anchor: "west")
  draw.rect(P(96, 329.5), P(118, 347.5), fill: rgb("#00ffff"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 338.5, "技术员", size: 9.75, anchor: "west")
  draw.rect(P(96, 370.20000000000005), P(118, 388.20000000000005), fill: rgb("#0080ff"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 379.20000000000005, "文书", size: 9.75, anchor: "west")
  draw.rect(P(96, 410.90000000000003), P(118, 428.90000000000003), fill: rgb("#4040ff"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 419.90000000000003, "IT 管理", size: 9.75, anchor: "west")
  draw.rect(P(96, 451.6), P(118, 469.6), fill: rgb("#a000ff"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 460.6, "非 IT 经理", size: 9.75, anchor: "west")
  draw.rect(P(96, 492.3), P(118, 510.3), fill: rgb("#ff00a0"), stroke: (paint: black, thickness: 1.0pt))
  T(P, 132, 501.3, "失业", size: 9.75, anchor: "west")
})
