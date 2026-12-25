// 图 2.12 —— Hardy–Weinberg de Finetti 三元图（原图 560×560）
// 三角形三顶点为 MM、MN、NN 基因型频率；红色曲线为 HWE 抛物线，两条紫色线为接受区域；
// 各国数据点以红色圆点标出，US 离 HWE 平衡最远。
#import "/figures/_vec_common.typ": *
#let W = 560
#let H = 560
#let u = 7.5 / W

// 二次贝塞尔弧：从 a 到 b，控制点 c
#let qarc(P, a, c, b, n: 40) = {
  let pts = ()
  for k in range(n + 1) {
    let s = k / n
    let t = 1 - s
    pts.push((t * t * a.at(0) + 2 * t * s * c.at(0) + s * s * b.at(0), t * t * a.at(1) + 2 * t * s * c.at(1) + s * s * b.at(1)))
  }
  pts
}

#fig(W, H, u, P => {
  let MM = (55, 470)
  let NN = (505, 470)
  let MN = (280, 50)
  // 三角形边框
  ln(P, (MM, MN, NN), closed: true, fill: none, paint: black, sw: 1.4pt)
  // 顶点标签
  t(P, 30, 495, "MM", size: 11pt, anchor: "center")
  t(P, 530, 495, "NN", size: 11pt, anchor: "center")
  t(P, 280, 32, "MN", size: 11pt, anchor: "center")
  // 两条紫色接受区域曲线（上、下边界）
  ln(P, qarc(P, (70, 452), (280, 60), (490, 452)), paint: rgb("#B23AC8"), sw: 1.8pt)
  ln(P, qarc(P, (78, 462), (280, 245), (482, 462)), paint: rgb("#B23AC8"), sw: 1.8pt)
  // 红色 HWE 曲线（居中）
  ln(P, qarc(P, (74, 458), (280, 165), (486, 458)), paint: rgb("#E02020"), sw: 2pt)
  // 数据点与标签（按原图大致位置）
  let pts = (
    ((292, 168), "US", (292, 145)),
    ((286, 262), "Uzbekistan", (300, 258)),
    ((280, 292), "China", (280, 280)),
    ((286, 325), "Italy", (286, 315)),
    ((282, 370), "Russia", (282, 385)),
  )
  for (pt, lab, lp) in pts {
    cr(P, pt.at(0), pt.at(1), 4.2 * u, fill: rgb("#E02020"))
    t(P, lp.at(0), lp.at(1), lab, size: 8.5pt, anchor: "center")
  }
}, size: 8pt)
