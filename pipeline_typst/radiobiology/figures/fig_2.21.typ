// =====================================================================
// 图 2.21 —— 低 LET 与高 LET 下多种正常组织/肿瘤的等效应总剂量
// 与分次剂量关系（iso-effect plots），含 1–13 号组织图例。
// 原图：fig_2.21.png（1248×550 px）
// 纯 CeTZ：双面板、反向对数横轴（10→0.5 Gy）、对数纵轴（0–100 Gy）、
// 编号曲线与右侧统一组织图例。
// 数据曲线为按原图趋势的示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 550
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let dk = rgb("#2b1a3a")
#let purple = rgb("#6a3d8c")

// 半对数映射：Dose/fraction 反向 10→0.5
#let px(x0, x1, d) = x0 + (calc.log(10 / d, base: 10) / calc.log(20, base: 10)) * (x1 - x0)
#let py(y0, y1, v) = y0 - ((calc.log(calc.max(v, 0.5), base: 10) + 1) / 3) * (y0 - y1)

// 折线曲线
#let drawcurve(pts, x0, x1, y0, y1, dash: none, th: 1.2pt) = {
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.line(P(px(x0, x1, a.at(0)), py(y0, y1, a.at(1))), P(px(x0, x1, b.at(0)), py(y0, y1, b.at(1))), stroke: (paint: dk, thickness: th, dash: dash))
  }
}
// 编号圆圈
#let numtag(x, y, s) = {
  draw.circle(P(x, y), radius: 8 * u, fill: rgb("#e6c8f0"), stroke: (paint: purple, thickness: 0.8pt))
  T(x, y, s, size: 6.5pt, fill: rgb("#4a1a6a"))
}
// 坐标轴
#let panelAxes(x0, x1, y0, y1, title) = {
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.9pt)
  draw.line(P(x0, y0), P(x0, y1), stroke: 0.9pt)
  for v in (0, 2, 5, 10, 20, 50, 100) {
    let yy = py(y0, y1, if v == 0 { 0.9 } else { v })
    draw.line(P(x0 - 5, yy), P(x0, yy), stroke: 0.8pt)
    T(x0 - 22, yy, str(v), size: 8pt)
  }
  for d in (10, 5, 2, 1, 0.5) {
    let xx = px(x0, x1, d)
    draw.line(P(xx, y0), P(xx, y0 + 5), stroke: 0.8pt)
    T(xx, y0 + 16, str(d), size: 8pt)
  }
  T((x0 + x1) / 2, y0 + 38, [分次剂量 (Gy)], size: 10pt)
  draw.content(P(x0 - 48, (y0 + y1) / 2), text(size: 10pt, rotate(-90deg, reflow: true)[多种等效应的总剂量 (Gy)]), anchor: "center")
  T((x0 + x1) / 2, y1 - 18, title, size: 11pt, fill: purple, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左面板 Low LET =================
  let lx0 = 85
  let lx1 = 365
  let ly0 = 440
  let ly1 = 50
  panelAxes(lx0, lx1, ly0, ly1, [低 LET])

  // 曲线数据（dose/fraction, total dose）
  let curvesL = (
    (dash: none, pts: ((9, 30), (6, 42), (3, 62), (2, 75), (1.6, 78)), n: "12", nx: 3, ny: 70),
    (dash: "dashed", pts: ((9, 18), (5, 24), (2, 38), (1.2, 60), (1.0, 66)), n: "10", nx: 1.5, ny: 62),
    (dash: "dashed", pts: ((8, 14), (5, 20), (2, 32), (1.1, 42)), n: "8", nx: 2, ny: 34),
    (dash: none, pts: ((9, 10), (5, 30), (2, 42)), n: "11", nx: 8, ny: 15),
    (dash: none, pts: ((9, 8), (5, 22), (2, 38), (1.1, 46)), n: "6", nx: 1.2, ny: 46),
    (dash: none, pts: ((8, 8), (5, 18), (2, 32), (1.2, 36)), n: "5", nx: 1.8, ny: 32),
    (dash: "dashed", pts: ((8, 12), (4, 22), (2, 32), (1.2, 35)), n: "9", nx: 1.6, ny: 24),
    (dash: "dashed", pts: ((9, 20), (4, 26), (1.5, 32), (0.8, 34)), n: "7", nx: 9, ny: 22),
    (dash: "dashed", pts: ((8, 22), (4, 30), (1.5, 36), (0.8, 38)), n: "4", nx: 0.8, ny: 33),
    (dash: "dashed", pts: ((7, 15), (3, 26), (1.2, 34)), n: "3", nx: 2.2, ny: 26),
    (dash: "dashed", pts: ((2.5, 8), (1.2, 10)), n: "2", nx: 3.2, ny: 10),
    (dash: "dashed", pts: ((8, 11), (2, 22)), n: "1", nx: 0.7, ny: 7),
  )
  for c in curvesL {
    drawcurve(c.pts, lx0, lx1, ly0, ly1, dash: c.dash)
    // 末端标签
    let last = c.pts.at(c.pts.len() - 1)
    numtag(px(lx0, lx1, last.at(0)) + 6, py(ly0, ly1, last.at(1)) - 10, c.n)
  }
  // 额外编号点
  numtag(px(lx0, lx1, 8.5), py(ly0, ly1, 33) - 10, "11")

  // ================= 中面板 High LET =================
  let hx0 = 650
  let hx1 = 930
  let hy0 = 440
  let hy1 = 50
  panelAxes(hx0, hx1, hy0, hy1, [高 LET])

  let curvesH = (
    (dash: "dashed", pts: ((9, 20), (4, 26), (2, 30), (1.1, 33)), n: "13", nx: 3.5, ny: 30),
    (dash: "dashed", pts: ((8, 22), (3, 20), (1.2, 21)), n: "12", nx: 8.5, ny: 22),
    (dash: none, pts: ((8, 16), (4, 20), (1.2, 21)), n: "14", nx: 6, ny: 22),
    (dash: none, pts: ((8, 15), (4, 19), (1.2, 21)), n: "9", nx: 0.8, ny: 18),
    (dash: none, pts: ((8, 14), (4, 18), (1.2, 20)), n: "11", nx: 8, ny: 16),
    (dash: none, pts: ((8, 15), (4, 17), (2, 11), (1.1, 11)), n: "7", nx: 1.0, ny: 11),
    (dash: "dashed", pts: ((4, 7), (2, 6), (1.2, 6.5)), n: "5", nx: 0.9, ny: 6),
    (dash: "dashed", pts: ((4, 5.5), (2, 5.5), (1.2, 6.2)), n: "4", nx: 0.9, ny: 4),
    (dash: none, pts: ((4, 5), (2, 5.2), (1.2, 5.4)), n: "3", nx: 1.8, ny: 4.3),
    (dash: "dashed", pts: ((2, 7.5), (1.2, 7.5)), n: "2", nx: 0.8, ny: 7),
    (dash: none, pts: ((2, 7), (1.2, 7)), n: "1", nx: 0.8, ny: 6),
    (dash: none, pts: ((8, 15), (4, 18), (2, 20), (1.2, 21)), n: "14", nx: 4.5, ny: 20),
  )
  for c in curvesH {
    drawcurve(c.pts, hx0, hx1, hy0, hy1, dash: c.dash)
    let last = c.pts.at(c.pts.len() - 1)
    numtag(px(hx0, hx1, last.at(0)) + 6, py(hy0, hy1, last.at(1)) - 8, c.n)
  }
  numtag(px(hx0, hx1, 8.5), py(hy0, hy1, 19), "11")
  numtag(px(hx0, hx1, 2), py(hy0, hy1, 25), "13")

  // ================= 右侧组织图例 =================
  // 13 个编号 + 名称（自上而下）
  let organs = (
    ("13", "皮肤坏死"),
    ("12", "口腔黏膜坏死"),
    ("11", "脊髓"),
    ("10", "皮肤脱屑"),
    ("9", "皮肤晚期改变"),
    ("8", "皮肤挛缩"),
    ("7", "皮肤脱屑"),
    ("6", "腰神经根功能"),
    ("5", "肺"),
    ("4", "空肠集落"),
    ("3", "纤维肉瘤"),
    ("2", "生精集落"),
    ("1", "椎体生长"),
    ("2", "造血集落"),
    ("1", "甲状腺"),
  )
  let rx = 1000
  let ry = 30
  for i in range(organs.len()) {
    let (n, name) = organs.at(i)
    let yy = ry + i * 26
    numtag(rx, yy, n)
    // 小图标框（简化）
    draw.rect(P(rx + 16, yy - 8), P(rx + 50, yy + 8), fill: rgb("#f4ecf8"), stroke: (paint: rgb("#c8b0d8"), thickness: 0.6pt))
    T(rx + 60, yy, name, size: 7.5pt, anchor: "west")
  }
  // 线型图例
  draw.line(P(rx + 10, 500), P(rx + 55, 500), stroke: (paint: dk, thickness: 1.2pt))
  T(rx + 62, 500, [晚反应组织], size: 8pt, anchor: "west")
  draw.line(P(rx + 10, 526), P(rx + 55, 526), stroke: (paint: dk, thickness: 1.2pt, dash: "dashed"))
  T(rx + 62, 526, [急性反应组织], size: 8pt, anchor: "west")
})
