// 原图 fig13-5.png：贸易与民主回归模型的系数图（OLS 与 Logit 并列）
#set page(width: 15cm, height: 15 * 682 / 1232 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1232
#let H = 682
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#let X0 = 118.0; #let X1 = 1150.0
#let Y0 = 24.0; #let Y1 = 648.0
#let xp(v) = X0 + v / 1.6 * (X1 - X0)

// (行标签, OLS 点, OLS 下界, OLS 上界, Logit 点, Logit 下界, Logit 上界, 行 y)
#let rows = (
  ("民主水平（出口国）", 0.73, 0.52, 0.94, 0.97, 0.75, 1.19, 126),
  ("民主水平（进口国）", 0.22, 0.00, 0.49, 0.97, 0.75, 1.19, 288),
  ("GDP（出口国，对数）", 1.36, 1.17, 1.55, 1.27, 1.12, 1.42, 452),
  ("GDP（进口国，对数）", 1.31, 1.18, 1.44, 1.18, 1.06, 1.30, 612),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 纵轴（x=0）与横轴参考线
  draw.line(P(X0, Y0), P(X0, Y1), stroke: 0.8pt + black)
  draw.line(P(X0, Y1), P(X1, Y1), stroke: 0.8pt + black)
  draw.line(P(X0, Y1 - 8), P(X0, Y1 + 8), stroke: 0.6pt + black)

  // x 轴刻度 0.0–1.4
  for i in range(0, 8) {
    let v = i * 0.2
    draw.line(P(xp(v), Y1), P(xp(v), Y1 + 8), stroke: 0.6pt + black)
    draw.content(P(xp(v), Y1 + 22), text(size: 8.4pt, fill: black, str(calc.round(v, digits: 1))), anchor: "center")
  }
  draw.content(P((X0 + X1) / 2, 668), text(size: 9pt, fill: black, "系数值"), anchor: "center")

  // 系数与置信区间
  for r in rows {
    let (lab, ols, olo, ohi, log, llo, lhi, y) = r
    draw.content(P(X0 - 14, y), text(size: 8.4pt, fill: black, lab), anchor: "east")
    // OLS：灰色圆点与误差线
    draw.line(P(xp(olo), y + 6), P(xp(ohi), y + 6), stroke: 1.1pt + luma(150))
    draw.line(P(xp(olo), y + 1), P(xp(olo), y + 11), stroke: 1.1pt + luma(150))
    draw.line(P(xp(ohi), y + 1), P(xp(ohi), y + 11), stroke: 1.1pt + luma(150))
    draw.circle(P(xp(ols), y + 6), radius: 5 * u, fill: luma(150), stroke: none)
    // Logit：黑色方块与误差线
    draw.line(P(xp(llo), y - 6), P(xp(lhi), y - 6), stroke: 1.2pt + black)
    draw.line(P(xp(llo), y - 11), P(xp(llo), y - 1), stroke: 1.2pt + black)
    draw.line(P(xp(lhi), y - 11), P(xp(lhi), y - 1), stroke: 1.2pt + black)
    draw.line(P(xp(log) - 4.5, y - 10.5), P(xp(log) + 4.5, y - 10.5), P(xp(log) + 4.5, y - 1.5), P(xp(log) - 4.5, y - 1.5), close: true, fill: black, stroke: none)
  }

  // 图例
  draw.line(P(1010, 56), P(1058, 56), stroke: 1.1pt + luma(150))
  draw.circle(P(1034, 56), radius: 5 * u, fill: luma(150), stroke: none)
  draw.content(P(1068, 56), text(size: 8.4pt, fill: black, "OLS"), anchor: "west")
  draw.line(P(1010, 92), P(1058, 92), stroke: 1.2pt + black)
  draw.line(P(1029.5, 87.5), P(1038.5, 87.5), P(1038.5, 96.5), P(1029.5, 96.5), close: true, fill: black, stroke: none)
  draw.content(P(1068, 92), text(size: 8.4pt, fill: black, "Logit"), anchor: "west")
})
