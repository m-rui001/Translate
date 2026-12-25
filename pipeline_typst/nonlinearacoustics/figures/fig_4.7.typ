// =====================================================================
// 图 4.7 —— 波形随传播距离演化的 p-τ 关系（a–g，离散标记点 1–7）
// 原图：figures/fig_4.7.png（882×461 px）
//   (a) x=0 → (b) x<x̄ → (c) x=x̄ → (d) x>x̄ → (e)–(g) x≫x̄
//   每幅小图：纵轴 p、横轴 τ；黑色圆点为离散标记，折线连接，标注编号 1–7
// 坐标沿用原图像素（左上原点，y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 882
#let H = 461
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

// 绘制一个子面板：axes 原点 (ox, oy)，数据点（相对坐标，y 向上为正的屏幕像素偏移）
#let panel(ox, oy, pts, labs, xlab: "τ", ylab: "p", ytop: 120, ybot: 45, xright: 235) = {
  // 纵轴
  draw.line(P(ox, oy + ybot), P(ox, oy - ytop), stroke: 1pt)
  draw.line(P(ox, oy - ytop), P(ox - 4, oy - ytop + 11), stroke: 1pt)
  draw.line(P(ox, oy - ytop), P(ox + 4, oy - ytop + 11), stroke: 1pt)
  draw.content(P(ox - 4, oy - ytop - 2), text(size: 9pt, style: "italic")[#ylab], anchor: "east")
  // 横轴
  draw.line(P(ox, oy), P(ox + xright, oy), stroke: 1pt)
  draw.line(P(ox + xright, oy), P(ox + xright - 10, oy - 4), stroke: 1pt)
  draw.line(P(ox + xright, oy), P(ox + xright - 10, oy + 4), stroke: 1pt)
  draw.content(P(ox + xright + 2, oy - 10), text(size: 9pt, style: "italic")[#xlab], anchor: "west")
  // 折线与圆点
  let abspts = pts.map(q => (ox + q.at(0), oy - q.at(1)))
  draw.line(..abspts.map(q => P(q.at(0), q.at(1))), stroke: 1.3pt)
  for (i, q) in abspts.enumerate() {
    draw.circle(P(q.at(0), q.at(1)), radius: 4.2 * u, fill: black, stroke: none)
  }
  // 编号标注（位置可单独微调）
  for (i, lb) in labs.enumerate() {
    let q = abspts.at(i)
    draw.content(P(q.at(0) + lb.at(1), q.at(1) + lb.at(2)), text(size: 8.5pt)[#lb.at(0)], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 上排 (a)–(d) ----------
  // (a) x = 0：点 1→2→3→4→5→6→7，峰值在第 5 点
  panel(28, 215, ((0, 0), (22, -35), (62, 0), (70, 28), (112, 82), (152, 48), (190, 0)),
    (("1", -14, 0), ("2", -2, 12), ("3", -10, 8), ("4", -10, -12), ("5", 0, -14), ("6", 8, -12), ("7", 0, -12)))
  draw.content(P(115, 270), text(size: 9.5pt)[(a) #h(4pt) x = 0], anchor: "center")

  // (b) x < x̄：波形略陡
  panel(330, 215, ((0, 0), (20, -35), (58, 0), (66, 28), (104, 82), (144, 48), (180, 0)),
    (("1", -14, 0), ("2", -2, 12), ("3", -10, 8), ("4", -10, -12), ("5", 0, -14), ("6", 8, -12), ("7", 0, -12)))
  draw.content(P(415, 270), text(size: 9.5pt)[(b) #h(4pt) x < x̄], anchor: "center")

  // (c) x = x̄：4 点上升到 5 陡化
  panel(605, 215, ((0, 0), (18, -35), (52, 0), (54, 27), (84, 82), (120, 48), (158, 0)),
    (("1", -14, 0), ("2", -2, 12), ("3", -10, 8), ("4", -10, -12), ("5", 0, -14), ("6", 8, -12), ("7", 0, -12)))
  draw.content(P(690, 270), text(size: 9.5pt)[(c) #h(4pt) x = x̄], anchor: "center")

  // (d) x > x̄：4→5 近乎竖直，5→6 陡降
  panel(835, 215, ((0, 0), (14, -35), (48, 0), (48, 28), (58, 82), (102, 48), (145, 0)),
    (("1", -14, 0), ("2", -2, 12), ("3", -8, 10), ("4", -12, -10), ("5", 2, -14), ("6", 8, -12), ("7", 0, -12)))
  draw.content(P(900, 202), text(size: 9.5pt)[(d) #h(4pt) x > x̄], anchor: "center")

  // ---------- 下排 (e)–(g) ----------
  // (e) 折叠消失，仅剩 1、3、4/6、7 等
  panel(120, 365, ((0, 0), (24, -102), (26, -28), (100, -4), (150, 0)),
    (("1", -14, 0), ("4", 4, -59), ("3", -8, 10), ("7", 0, -12)))
  draw.content(P(150, 430), text(size: 9.5pt)[(e)], anchor: "center")

  // (f) 进一步演化：4,6 合并、3 靠近原点
  panel(455, 365, ((0, 0), (18, -80), (82, -8), (168, 0)),
    (("1", -14, 0), ("4,6", 22, -68), ("3", -14, 6), ("7", 0, -12)))
  draw.content(P(490, 430), text(size: 9.5pt)[(f)], anchor: "center")

  // (g) x ≫ x̄：近似斜直线
  panel(690, 365, ((0, 0), (12, -22), (180, -2)),
    (("1", -14, 0), ("3", -4, 10), ("7", 0, -12)))
  draw.content(P(740, 430), text(size: 9.5pt)[(g) #h(4pt) x ≫ x̄], anchor: "center")
})
