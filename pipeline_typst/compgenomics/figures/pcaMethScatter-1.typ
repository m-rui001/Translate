// 两个基因表达散点图（左:PYGL vs CD33；右:旋转后的主成分 Comp.1 vs Comp.2），按白血病亚型着色。原图 1632×960。
#set page(width: 14cm, height: 8.235cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 1632
#let P(x, y) = (x * u, -y * u)

// 生成稳定的伪随机数用于散点抖动
#let rnd(i, k) = calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453)
// 颜色定义
#let cols = (ALL: rgb("#000000"), AML: rgb("#d81e4a"), CLL: rgb("#4cc83a"), CML: rgb("#1f6fd4"), NoL: rgb("#2bc8d8"))
// 左图散点（左图与右图互为坐标旋转/平移关系的示意）
#let left-pts = (
  // AML 红色群（上方）
  (0.1, 0.75, "AML"), (0.25, 0.9, "AML"), (0.35, 1.1, "AML"), (0.6, 1.25, "AML"),
  (0.75, 0.95, "AML"), (0.85, 0.85, "AML"), (0.35, 1.55, "AML"), (0.4, 1.0, "AML"),
  (-1.1, 0.2, "AML"), (-0.05, 0.3, "AML"), (-0.5, 0.25, "AML"), (-0.4, -0.95, "AML"),
  // CLL 绿色群（左下）
  (-1.35, -1.25, "CLL"), (-1.2, -1.3, "CLL"), (-1.25, -1.45, "CLL"), (-1.05, -1.4, "CLL"),
  (-1.0, -0.55, "CLL"), (-0.9, -0.6, "CLL"), (-0.8, -0.7, "CLL"), (-0.6, -0.75, "CLL"),
  (-1.25, -1.5, "CLL"), (-1.4, -1.95, "CLL"), (-1.25, 0.18, "CLL"), (-1.3, -1.95, "CLL"),
  // CML 深蓝群与 NoL 青色群（右上）
  (1.25, 0.8, "CML"), (1.3, 0.95, "CML"), (1.35, 0.7, "CML"), (1.15, 0.6, "CML"),
  (1.4, 0.5, "CML"), (0.95, 0.45, "CML"), (1.0, 0.25, "CML"), (1.5, 0.55, "CML"),
  (0.85, 0.55, "NoL"), (0.75, 0.3, "NoL"), (0.65, 0.5, "NoL"), (0.8, 0.6, "NoL"),
  (0.7, 0.85, "NoL"), (0.55, 0.7, "NoL"), (0.9, 0.75, "NoL"),
  // ALL 黑色点（散布）
  (-1.3, 0.15, "ALL"), (-0.65, -0.2, "ALL"), (-0.55, -1.1, "ALL"), (-0.95, -1.45, "ALL"),
  (-1.3, -1.55, "ALL"), (-0.9, -1.9, "ALL"), (-0.2, 0.85, "ALL"), (0.85, 0.55, "ALL"),
  (-1.1, -0.45, "ALL"),
)
// 右图散点（Comp.1 vs Comp.2）
#let right-pts = (
  (-1.4, 0.65, "AML"), (-1.3, 0.35, "AML"), (-1.2, 0.25, "AML"), (-0.6, 0.45, "AML"),
  (-0.15, 0.1, "AML"), (-1.4, 0.5, "AML"), (-1.35, 0.55, "AML"), (0.15, 0.55, "AML"),
  (-1.3, 0.1, "CLL"), (-0.2, 0.55, "CLL"), (0.45, 0.45, "CLL"), (0.55, 0.3, "CLL"),
  (1.0, 0.35, "CLL"), (1.1, 0.15, "CLL"), (1.3, 0.1, "CLL"), (1.4, -0.1, "CLL"),
  (1.65, -0.2, "CLL"), (1.55, 0.05, "CLL"), (0.7, 0.25, "CLL"), (1.9, 0.1, "CLL"),
  (1.95, -0.1, "CLL"), (1.85, -0.55, "CLL"), (1.25, -0.55, "CLL"), (-0.05, 0.2, "CLL"),
  (-0.7, -0.15, "CML"), (-0.85, -0.25, "CML"), (-0.95, -0.1, "CML"), (-1.05, -0.35, "CML"),
  (-1.2, -0.5, "CML"), (-1.25, -0.75, "CML"), (-0.6, -0.05, "CML"),
  (-0.75, -0.15, "NoL"), (-0.55, 0.0, "NoL"), (-0.8, -0.05, "NoL"), (-0.65, 0.1, "NoL"),
  (-0.85, -0.2, "NoL"), (-0.5, -0.2, "NoL"),
  (0.15, 0.9, "ALL"), (0.45, 0.55, "ALL"), (0.95, 0.65, "ALL"), (0.6, -0.45, "ALL"),
  (1.1, -0.35, "ALL"), (1.2, -0.55, "ALL"), (0.05, -0.25, "ALL"), (-1.55, 0.35, "ALL"),
  (0.35, 0.05, "ALL"),
)

// 单个面板绘制函数（坐标映射函数在外部定义，面板仅负责画图）
#let panel(bx0, bx1, by0, by1, xmin, xmax, ymin, ymax, pts, xlab, ylab, ticksx, ticksy) = {
  let px(v) = bx0 + (v - xmin) / (xmax - xmin) * (bx1 - bx0)
  let py(v) = by0 + (ymax - v) / (ymax - ymin) * (by1 - by0)
  draw.line(P(bx0, by0), P(bx1, by0), P(bx1, by1), P(bx0, by1), P(bx0, by0), stroke: 1.8pt + black)
  for v in ticksx {
    draw.line(P(px(v), by1), P(px(v), by1 + 22), stroke: 1.6pt + black)
    draw.content(P(px(v), by1 + 56), text(size: 10.7pt)[#v], anchor: "center")
  }
  for v in ticksy {
    draw.line(P(bx0, py(v)), P(bx0 - 22, py(v)), stroke: 1.6pt + black)
    draw.content(P(bx0 - 48, py(v)), text(size: 10.7pt, rot(-90deg, reflow: true)[#v]), anchor: "center")
  }
  for (x, y, g) in pts {
    draw.circle(P(px(x), py(y)), radius: 8.5 * u, fill: cols.at(g), stroke: none)
  }
  draw.content(P((bx0 + bx1) / 2, by1 + 112), text(size: 11.2pt)[#xlab], anchor: "center")
  draw.content(P(bx0 - 158, (by0 + by1) / 2), text(size: 11.2pt, rot(-90deg, reflow: true)[#ylab]), anchor: "center")
}
// 左右两面板的坐标映射
#let lpx(v) = 135 + (v + 2.2) / 4.4 * 620
#let lpy(v) = 180 + (2.2 - v) / 4.4 * 580
#let rpx(v) = 1000 + (v + 4.2) / 8.4 * 580
#let rpy(v) = 180 + (2.2 - v) / 4.4 * 580

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1632, 960), fill: white, stroke: none)

  // ===== 左图 =====
  panel(135, 755, 180, 760, -2.2, 2.2, -2.2, 2.2, left-pts,
    "PYGL (ENSG00000100504)", "CD33 (ENSG00000105383)", (-2, -1, 0, 1, 2), (-2, -1, 0, 1, 2))
  // 原点出发的方向箭头（灰色与粉色）
  draw.line(P(lpx(0), lpy(0)), P(lpx(0.75), lpy(-0.9)), stroke: 4.5pt + rgb("#8d8d8d"), mark: (end: "stealth", size: 5.8pt))
  draw.line(P(lpx(0), lpy(0)), P(lpx(1.15), lpy(0.9)), stroke: 4.5pt + rgb("#f0a0b0"), mark: (end: "stealth", size: 5.8pt))
  draw.line(P(lpx(0.72), lpy(0.68)), P(lpx(0.95), lpy(0.72)), stroke: 4.5pt + rgb("#f0a0b0"), mark: (end: "stealth", size: 5.0pt))
  // 图例
  let lx = 700
  let ly = 560
  for (i, (g, c)) in (("ALL", "ALL"), ("AML", "AML"), ("CLL", "CLL"), ("CML", "CML"), ("NoL", "NoL")).enumerate() {
    draw.rect(P(lx, ly + i * 58), P(lx + 34, ly + i * 58 + 34), fill: cols.at(c), stroke: none)
    draw.content(P(lx + 48, ly + i * 58 + 14), text(size: 10.7pt)[#g], anchor: "west")
  }

  // ===== 右图 =====
  panel(1000, 1580, 180, 760, -4.2, 4.2, -2.2, 2.2, right-pts,
    "Comp.1", "Comp.2", (-4, -2, 0, 2, 4), (-2, -1, 0, 1, 2))
  draw.line(P(rpx(0), rpy(0)), P(rpx(0), rpy(-1.05)), stroke: 4.5pt + rgb("#8d8d8d"), mark: (end: "stealth", size: 5.8pt))
  draw.line(P(rpx(0), rpy(0)), P(rpx(-1.55), rpy(0.0)), stroke: 4.5pt + rgb("#f0a0b0"), mark: (end: "stealth", size: 5.8pt))
  draw.line(P(rpx(-0.9), rpy(0.2)), P(rpx(-0.5), rpy(0.35)), stroke: 4.5pt + rgb("#f0a0b0"), mark: (end: "stealth", size: 5.0pt))
})
