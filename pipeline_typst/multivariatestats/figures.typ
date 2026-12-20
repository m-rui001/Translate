#import "template.typ": *
// ============================================================
//  《实域与复域中的多元统计分析》插图（CeTZ 0.5.3 重绘）
//  所有坐标单位为 cm；中文标注与注释。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import draw: *

#let ink = rgb("#1c2733")
#let soft = rgb("#5b6b7c")
#let acc = rgb("#1f4e79")
#let acc2 = rgb("#b2894a")
#let lab(body, size: 8pt) = text(size: size, fill: ink, body)

// ---------- 图 1.1：平面上的点 P = (1, 2) ----------
#let fig1_1() = figcetz("1.1", [平面上的点 $P = (1, 2)$], canvas(length: 1.15cm, {
  // 坐标轴
  line((-1.2, 0), (4.0, 0), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  line((0, -0.9), (0, 3.6), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  content((4.05, -0.38), lab[$x$], anchor: "west")
  content((-0.35, 3.55), lab[$y$], anchor: "east")
  content((-0.32, -0.35), lab([$O$]))
  // 刻度与虚线
  line((1, 0), (1, 2), stroke: (paint: soft.lighten(35%), thickness: 0.55pt, dash: "dashed"))
  line((0, 2), (1, 2), stroke: (paint: soft.lighten(35%), thickness: 0.55pt, dash: "dashed"))
  content((1, -0.38), lab[$1$])
  content((-0.32, 2), lab[$2$])
  // 点 P
  circle((1, 2), radius: 0.075, fill: acc)
  content((1.32, 2.18), lab([$P = (1, 2)$]))
}), width: 62%)

// ---------- 图 1.2：由两个向量生成的平行四边形 ----------
#let fig1_2() = figcetz("1.2", [由两个向量生成的平行四边形], canvas(length: 1.0cm, {
  let P = (1.15, 2.45)
  let Q = (3.55, 1.55)
  let S = (4.70, 4.00)
  // 坐标轴
  line((-0.6, 0), (5.6, 0), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  line((0, -0.5), (0, 4.5), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  content((5.65, -0.35), lab[$x$], anchor: "west")
  content((-0.30, 4.45), lab[$y$], anchor: "east")
  content((-0.28, -0.32), lab([$O$]))
  // 平行四边形
  line((0, 0), P, stroke: 1.1pt + acc)
  line((0, 0), Q, stroke: 1.1pt + acc2)
  line(P, S, stroke: 1.1pt + acc2)
  line(Q, S, stroke: 1.1pt + acc)
  content((-0.62, 2.55), lab([$U = overline(O P)$]), anchor: "east", size: 7.4pt)
  content((1.75, 1.02), lab([$V = overline(O Q)$]), size: 7.4pt)
  // 顶点
  for (pt, name, pos) in ((P, [$P$], (-0.12, 0.25)), (Q, [$Q$], (0.05, -0.42)), (S, [$S$], (0.28, 0.12))) {
    circle(pt, radius: 0.06, fill: ink)
    content((pt.at(0) + pos.at(0), pt.at(1) + pos.at(1)), lab(name))
  }
  // 垂足 R 与高 P R
  let qlen = calc.sqrt(Q.at(0) * Q.at(0) + Q.at(1) * Q.at(1))
  let t = (P.at(0) * Q.at(0) + P.at(1) * Q.at(1)) / (qlen * qlen)
  let R = (t * Q.at(0), t * Q.at(1))
  line(P, R, stroke: (paint: soft, thickness: 0.6pt, dash: "dashed"))
  line((R.at(0), R.at(1) - 0.16), (R.at(0) + 0.16, R.at(1) - 0.16), stroke: 0.6pt + soft)
  content((R.at(0) + 0.22, R.at(1) - 0.38), lab([$R$], size: 7pt))
  // 角 theta
  arc((0, 0), radius: 0.62, start: 22deg, stop: 64deg, stroke: 0.7pt + acc)
  content((0.40, 0.80), lab([$theta$], size: 7pt))
  arc((0, 0), radius: 0.95, start: 0deg, stop: 22deg, stroke: 0.6pt + soft)
  content((0.98, 0.16), lab([$theta_2$], size: 6.8pt))
  arc((0, 0), radius: 1.05, start: 0deg, stop: 64deg, stroke: 0.6pt + soft)
  content((0.50, 1.35), lab([$theta_1$], size: 6.8pt))
}), width: 62%)

// ---------- 图 14.1.1：六个家庭的消费轮廓 ----------
#let fig14_1_1() = figcetz("14.1.1", [六个家庭的轮廓图：每周在 4 种物品上的支出], canvas(length: 1.15cm, {
  // 坐标轴
  line((0, 0), (5.1, 0), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  line((0, 0), (0, 4.8), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  for i in range(1, 5) {
    line((i, 0), (i, 0.10), stroke: 0.6pt + soft)
    content((i, -0.32), lab[#i], size: 7pt)
  }
  for y in (1, 2, 3, 4) {
    line((0, y), (0.10, y), stroke: 0.6pt + soft)
    content((-0.28, y), lab[#(y * 10)], size: 7pt)
  }
  content((5.25, -0.35), lab([物品], size: 7pt), anchor: "west")
  content((-0.55, 4.55), lab([每周支出], size: 6.8pt), anchor: "east")
  let fams = (
    ("F1 与 F6", rgb("#b04a3a"), ((1, 3.45), (2, 3.85), (3, 4.55), (4, 3.85))),
    ("F2", rgb("#3a6b8a"), ((1, 3.15), (2, 3.25), (3, 4.35), (4, 2.85))),
    ("F3", rgb("#7a9a3c"), ((1, 3.35), (2, 3.65), (3, 3.75), (4, 2.35))),
    ("F4", rgb("#9a6a2a"), ((1, 2.75), (2, 2.95), (3, 2.35), (4, 1.45))),
    ("F5", rgb("#6a4a8a"), ((1, 3.05), (2, 3.05), (3, 3.05), (4, 3.05))),
  )
  for (name, col, pts) in fams {
    for k in range(pts.len() - 1) {
      line(pts.at(k), pts.at(k + 1), stroke: 1.05pt + col)
    }
    for pt in pts {
      circle(pt, radius: 0.075, fill: col, stroke: white, stroke-thickness: 0.4pt)
    }
  }
  // 标注
  content((4.15, 3.95), lab([F1 与 F6], size: 6.6pt), anchor: "west")
  content((4.15, 3.15), lab([F5], size: 6.6pt), anchor: "west")
  content((4.15, 2.45), lab([F3], size: 6.6pt), anchor: "west")
  content((4.15, 1.75), lab([F2], size: 6.6pt), anchor: "west")
  content((4.15, 1.10), lab([F4], size: 6.6pt), anchor: "west")
}), width: 64%)

// ---------- 图 15.2.1：原始 10 个数据点的立体图 ----------
#let fig15_2_1() = figcetz("15.2.1", [原始 10 个数据点], canvas(length: 1.05cm, {
  // 立方体线框（斜投影）
  let O = (0, 0)
  let X = (4.2, 0.5)
  let Y = (1.15, 1.15)
  let Z = (0, 4.4)
  let Pt = (x, y, z) = (O.at(0) + x / 10 * X.at(0) + y / 10 * Y.at(0), O.at(1) + x / 10 * X.at(1) + y / 10 * Y.at(1) + z / 10 * Z.at(1) + y / 10 * Y.at(1))
  let P = (x, y, z) => (x + 0.12 * y, 0.10 * x + 0.30 * y + z)
  // 用简单斜投影：x 向右、y 向右上、z 向上
  let box(c) = c
  line(P(0, 0, 0), P(4.2, 0, 0), stroke: 0.55pt + soft)
  line(P(0, 0, 0), P(0, 2.0, 0), stroke: 0.55pt + soft)
  line(P(0, 0, 0), P(0, 0, 4.4), stroke: 0.55pt + soft)
  line(P(4.2, 0, 0), P(4.2, 2.0, 0), stroke: 0.55pt + soft)
  line(P(4.2, 0, 0), P(4.2, 0, 4.4), stroke: 0.55pt + soft)
  line(P(0, 2.0, 0), P(4.2, 2.0, 0), stroke: 0.55pt + soft)
  line(P(0, 2.0, 0), P(0, 2.0, 4.4), stroke: 0.55pt + soft)
  line(P(0, 0, 4.4), P(4.2, 0, 4.4), stroke: 0.55pt + soft)
  line(P(0, 0, 4.4), P(0, 2.0, 4.4), stroke: 0.55pt + soft)
  line(P(4.2, 0, 4.4), P(4.2, 2.0, 4.4), stroke: 0.55pt + soft)
  line(P(0, 2.0, 4.4), P(4.2, 2.0, 4.4), stroke: 0.55pt + soft)
  line(P(4.2, 2.0, 4.4), P(4.2, 2.0, 0), stroke: 0.55pt + soft)
  // 10 个数据点（按原图大致位置）
  let pts = (
    ("A_1", (1.20, 0.35, 0.55)), ("A_2", (2.10, 0.55, 2.15)),
    ("A_3", (3.10, 0.45, 3.35)), ("A_4", (3.65, 0.95, 1.15)),
    ("A_5", (0.65, 1.35, 3.65)), ("A_6", (1.95, 1.45, 1.15)),
    ("A_7", (2.95, 1.55, 2.55)), ("A_8", (3.75, 1.35, 3.65)),
    ("A_9", (0.95, 1.75, 2.15)), ("A_10", (2.55, 1.80, 0.45)),
  )
  for (name, (x, y, z)) in pts {
    let p = P(x, y, z)
    circle(p, radius: 0.055, fill: acc)
    content((p.at(0) + 0.16, p.at(1) + 0.10), lab([$#name$], size: 6.4pt))
  }
  // 轴标签
  content((P(4.2, 0, 0).at(0) + 0.12, P(4.2, 0, 0).at(1) - 0.30), lab([第 1 变量], size: 6.4pt))
  content((P(0, 2.0, 0).at(0), P(0, 2.0, 0).at(1) + 0.28), lab([第 2 变量], size: 6.4pt))
  content((P(0, 0, 4.4).at(0) - 0.25, P(0, 0, 4.4).at(1) + 0.10), lab([第 3 变量], size: 6.4pt), anchor: "east")
}), width: 58%)

// ---------- 图 15.2.2：第二主成分对第一主成分的散点 ----------
#let fig15_2_2() = figcetz("15.2.2", [在 $A_i$ 处评估的第一与第二主成分之间的关系], canvas(length: 1.1cm, {
  line((-1.0, 0), (4.4, 0), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  line((0, -2.8), (0, 2.6), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  content((4.5, -0.35), lab([第一主成分], size: 6.6pt), anchor: "west")
  content((-0.20, 2.45), lab([第二主成分], size: 6.6pt), anchor: "east")
  for x in (-0.9, 0.9, 1.8, 2.7, 3.6) {
    line((x, 0), (x, 0.09), stroke: 0.5pt + soft)
    content((x, -0.35), lab[#x], size: 6pt)
  }
  for y in (-2, -1, 1, 2) {
    line((0, y), (0.09, y), stroke: 0.5pt + soft)
    content((-0.25, y), lab[#y], size: 6pt)
  }
  let pts = (
    ("A_1", (-0.55, -0.75)), ("A_2", (0.35, 0.65)), ("A_3", (1.95, 2.15)),
    ("A_4", (0.55, 0.85)), ("A_5", (1.25, 1.65)), ("A_6", (1.05, 1.35)),
    ("A_7", (2.25, -0.55)), ("A_8", (1.35, 0.65)), ("A_9", (3.35, -2.35)),
    ("A_10", (2.85, -1.15)),
  )
  for (name, (x, y)) in pts {
    circle((x, y), radius: 0.07, fill: acc2)
    content((x + 0.18, y + 0.12), lab([$#name$], size: 6.4pt))
  }
}), width: 62%)

// ---------- 图 15.6.1：行轮廓点与列轮廓点 ----------
#let fig15_6_1() = figcetz("15.6.1", [行轮廓点与列轮廓点], canvas(length: 1.05cm, {
  line((-3.8, 0), (2.6, 0), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  line((0, -2.6), (0, 3.2), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  content((2.7, -0.35), lab([第一主成分], size: 6.4pt), anchor: "west")
  content((-0.18, 3.05), lab([第二主成分], size: 6.4pt), anchor: "east")
  // 行点
  let rpts = (("r_1", (-2.15, -0.65)), ("r_2", (-0.85, -0.25)), ("r_3", (-0.35, 0.55)), ("r_4", (0.35, 0.95)))
  for (name, (x, y)) in rpts {
    circle((x, y), radius: 0.065, fill: acc)
    content((x - 0.12, y + 0.22), lab([$#name$], size: 6pt))
  }
  // 列点
  let cpts = (("c_1", (-0.25, -1.65)), ("c_2", (0.15, 2.55)), ("c_3", (1.65, 0.35)))
  for (name, (x, y)) in cpts {
    circle((x, y), radius: 0.065, fill: acc2)
    content((x + 0.16, y + 0.08), lab([$#name$], size: 6pt))
  }
}), width: 60%)

// ---------- 图 15.7.1：多重列联图 ----------
#let fig15_7_1() = figcetz("15.7.1", [多重列联图], canvas(length: 1.05cm, {
  line((-1.2, 0), (2.8, 0), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  line((0, -2.2), (0, 1.8), stroke: 0.7pt + soft, mark: (end: (symbol: ">", fill: soft)))
  content((2.95, -0.35), lab([主成分 1], size: 6.4pt), anchor: "west")
  content((-0.18, 1.65), lab([主成分 2], size: 6.4pt), anchor: "east")
  let pts = (
    ([D], (-0.45, 1.05)), ([W], (0.75, 1.45)), ([B], (0.25, -0.65)),
    ([L], (-0.35, 0.55)), ([U], (0.35, 0.25)), ([M], (0.65, -1.55)),
    ([N], (0.95, -0.15)), ([T], (1.15, 0.65)),
  )
  for (name, (x, y)) in pts {
    content((x, y), text(size: 6.4pt, fill: ink, name), anchor: "center")
  }
}), width: 52%)
