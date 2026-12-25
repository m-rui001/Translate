// =====================================================================
// 图 3.6 —— 海洋物种对假设毒物的敏感性累积频率图（物种敏感性分布 SSD）
// 原图：figures/fig3.6.jpg（652×609 px，书内中文版）
// 对数横轴（有毒物质浓度，μg/L，0.01–100000）+ 线性纵轴（受影响物种
// 百分比，0–100）；红色 S 形累积曲线 + 27 个黑色三角数据点。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 11
#let px-w = 652
#let px-h = 609
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let c-ink = rgb("#111111")
#let c-red = rgb("#d9483b")

// 坐标换算：x 为浓度（对数刻度），y 为百分比
// 由原图刻度：0.01 在 x=96，每十倍 77 px；0 在 y=510，每 20% 约 99 px
#let X(logv) = 96 + (logv + 2) * 77
#let Y(pct) = 510 - pct * 4.94

// 对数轴上的主/次刻度
#let log-ticks = {
  let out = ()
  // 主刻度：0.01, 0.1, 1, 10, 100, 1000, 10000, 100000
  for d in range(-2, 4) {
    for m in range(1, 10) {
      let x = X(d + calc.log(m, base: 10))
      if x <= 634 {
        if m == 1 {
          out.push((x, 9))
        } else if m == 2 or m == 5 {
          out.push((x, 7))
        } else {
          out.push((x, 5))
        }
      }
    }
  }
  out
}

// 黑色三角数据点（逐点取自原图）
#let tris = (
  (161.7, 492.8), (223.4, 474.9), (225.5, 456.9), (230.3, 439.7),
  (243.8, 421.8), (248.6, 404.6), (266.0, 386.8), (276.6, 369.0),
  (280.8, 352.0), (282.9, 334.0), (285.4, 316.8), (288.3, 298.9),
  (288.4, 281.4), (288.6, 263.6), (302.4, 245.8), (311.0, 228.6),
  (318.6, 210.8), (324.3, 192.9), (326.9, 175.7), (334.5, 157.9),
  (342.4, 140.6), (393.2, 122.9), (405.0, 105.0), (431.2, 87.7),
  (435.1, 70.0), (492.9, 52.6), (516.2, 34.9),
)

// 红色 S 曲线采样点（像素坐标）
#let curve = (
  (119, 510), (140, 509), (160, 507), (180, 499), (200, 488), (220, 466),
  (240, 431), (260, 385), (280, 331), (300, 276), (320, 223), (340, 178),
  (360, 139), (380, 108), (400, 84), (420, 66), (440, 53), (460, 43),
  (480, 36), (500, 31), (520, 27), (540, 24), (560, 22), (580, 21),
  (600, 20), (620, 19), (640, 19),
)

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(76, 19), P(76, 510), stroke: (paint: c-ink, thickness: 1.1pt))
  draw.line(P(98, 530), P(633, 530), stroke: (paint: c-ink, thickness: 1.1pt))
  // y 轴刻度 0–100（步长 20）
  for i in range(6) {
    let v = i * 20
    let yy = Y(v)
    draw.line(P(76, yy), P(84, yy), stroke: (paint: c-ink, thickness: 1.1pt))
    draw.content(P(66, yy), anchor: "east", text(size: 8.5pt, c-ink)[#v])
  }
  // x 轴对数刻度线
  for t in log-ticks {
    draw.line(P(t.at(0), 530), P(t.at(0), 530 + t.at(1)), stroke: (paint: c-ink, thickness: 0.8pt))
  }
  // x 轴主刻度标签
  for (d, lab) in ((-2, "0.01"), (-1, "0.1"), (0, "1"), (1, "10"), (2, "100"), (3, "1000"), (4, "10000")) {
    draw.content(P(X(d), 558), anchor: "center", text(size: 8.5pt, c-ink)[#lab])
  }

  // ---------- 轴标题（保持书内中文版排版） ----------
  draw.content(P(28, 265), anchor: "center", text(size: 6.4pt, c-ink)[敏感物种百分比])
  draw.content(P(356, 587), anchor: "center", text(size: 10pt, c-ink)[有毒物质浓度（微克每升）])

  // ---------- 红色累积频率曲线 ----------
  for i in range(curve.len() - 1) {
    draw.line(P(curve.at(i).at(0), curve.at(i).at(1)),
      P(curve.at(i + 1).at(0), curve.at(i + 1).at(1)),
      stroke: (paint: c-red, thickness: 1.25pt))
  }

  // ---------- 黑色三角数据点 ----------
  for t in tris {
    let (x, y) = t
    draw.line(P(x, y - 8), P(x - 7, y + 5), P(x + 7, y + 5), close: true,
      fill: rgb("#111111"), stroke: none)
  }
})
