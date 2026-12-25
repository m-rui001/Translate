// =====================================================================
// 图 9.7  四种设置下的 ROC 曲线对比（2×2 面板）
// 原图：fig_9_7.png（1014×694 px）。曲线为按原图走势的近似族（幂函数
// 与 sigmoid 形组合）；图例文字、坐标轴、对角虚线均按原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13.5
#let u = W / 1014
#let H = 694
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.8pt, lang: "zh")

// 曲线形状函数：p=1 为直线；p<1 上凸；p>1 下凸；s 为混合 sigmoid 陡峭度
#let curve-pts(fn, X, Y) = {
  let pts = ()
  for i in range(0, 51) {
    let x = i / 50
    let y = calc.min(1.0, calc.max(0.0, fn(x)))
    pts.push(P(X(x), Y(y)))
  }
  pts
}

// 面板绘制：x,y 为绘图区左上，pw/ph 尺寸；series：(name, fn, color)
#let roc(x0, y0, pw, ph, series, leg-x, leg-y, title) = {
  let X(x) = x0 + x * pw
  let Y(y) = y0 + ph - y * ph
  for t in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x0, Y(t)), P(x0 + pw, Y(t)), stroke: 0.35pt + luma(215))
    draw.line(P(X(t), y0), P(X(t), y0 + ph), stroke: 0.35pt + luma(215))
  }
  // 对角虚线
  draw.line(P(X(0), Y(0)), P(X(1), Y(1)), stroke: (paint: luma(80), thickness: 0.6pt, dash: "dashed"))
  for s in series {
    let pts = curve-pts(s.at(1), X, Y)
    draw.line(..pts, stroke: 0.9pt + s.at(2))
  }
  draw.rect(P(x0, y0), P(x0 + pw, y0 + ph), fill: none, stroke: 0.8pt + luma(50))
  for t in (0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.content(P(X(t), y0 + ph + 11), text(size: 6.8pt)[#if t == 0 { "0.0" } else { str(t) }], anchor: "center")
    draw.content(P(x0 - 5, Y(t)), text(size: 6.8pt)[#if t == 0 { "0.0" } else { str(t) }], anchor: "east")
  }
  draw.content(P(x0 + pw / 2, y0 + ph + 26), text(size: 8pt)[假正率], anchor: "center")
  draw.content(P(x0 - 28, y0 + ph / 2), text(size: 8pt, rotate(-90deg)[真正率]), anchor: "center")
  // 图例
  let lh = 15
  let lw = 116
  draw.rect(P(leg-x, leg-y), P(leg-x + lw, leg-y + 12 + series.len() * lh), fill: rgb("#ffffffdd"), stroke: 0.5pt + luma(140))
  for (i, s) in series.enumerate() {
    let ly = leg-y + 14 + i * lh
    draw.line(P(leg-x + 6, ly), P(leg-x + 26, ly), stroke: 0.9pt + s.at(2))
    draw.content(P(leg-x + 31, ly), text(size: 6.8pt, s.at(0)), anchor: "west")
  }
  draw.content(P(x0 + pw / 2, y0 + ph + 68), text(size: 10pt, title), anchor: "center")
}

// 公用颜色
#let cols = (rgb("#1f77b4"), rgb("#ff7f0e"), rgb("#2ca02c"), rgb("#d62728"), rgb("#9467bd"), rgb("#8c564b"), rgb("#e377c2"), rgb("#7f7f7f"))

#canvas({
  draw.rect(P(0, 0), P(1014, 694), fill: white, stroke: none)
  // ---------------- (a) 左上 ----------------
  let sa = (
    ("simple-cnn", x => calc.min(1, 1.45 * calc.pow(x, 0.55)), cols.at(0)),
    ("resnet", x => calc.min(1, 1.2 * calc.pow(x, 0.85)), cols.at(1)),
    ("ensemble simple-cnn", x => calc.min(1, 1.1 * calc.pow(x, 1.2)), cols.at(2)),
    ("ensemble resnet", x => calc.min(1, 1.05 * calc.pow(x, 2.0)), cols.at(3)),
    ("AE-gmm", x => calc.min(1, 1.6 * calc.pow(x, 0.9)), cols.at(4)),
    ("AE-kmeans", x => calc.min(1, 1.5 * calc.pow(x, 2.4)), cols.at(5)),
    ("AE-rec", x => calc.min(1, 1.3 * (1 - calc.exp(-3.2 * x))), cols.at(6)),
  )
  roc(72, 32, 300, 250, sa, 300, 168, [(a) (a)])
  // ---------------- (b) 右上 ----------------
  let sb = (
    ("simple-cnn", x => calc.min(1, 1.5 * (1 - calc.exp(-7 * x))), cols.at(0)),
    ("resnet", x => calc.min(1, 1.25 * (1 - calc.exp(-4.5 * x))), cols.at(1)),
    ("ensemble simple-cnn", x => calc.min(1, 1.3 * calc.pow(x, 1.6)), cols.at(2)),
    ("ensemble resnet", x => calc.min(1, 1.1 * (1 - calc.exp(-6 * ((x - 0.12) * (x - 0.12))))), cols.at(3)),
    ("AE-gmm", x => calc.min(1, 1.15 * (1 - calc.exp(-12 * x))), cols.at(4)),
    ("AE-kmeans", x => calc.min(1, 1.15 * calc.pow(x, 1.9)), cols.at(5)),
    ("AE-rec", x => calc.min(1, 1.3 * (1 - calc.exp(-9 * x))), cols.at(6)),
  )
  roc(570, 32, 300, 250, sb, 798, 168, [(b) (b)])
  // ---------------- (c) 左下 ----------------
  let sc = (
    ("AE-gmm $D = 512, K = 9$", x => calc.min(1, 1.55 * calc.pow(x, 0.45)), cols.at(0)),
    ("AE-gmm $D = 256, K = 8$", x => calc.min(1, 1.3 * calc.pow(x, 0.75)), cols.at(1)),
    ("AE-gmm $D = 128, K = 8$", x => calc.min(1, 1.25 * calc.pow(x, 1.15)), cols.at(2)),
    ("AE-gmm $D = 64, K = 9$", x => calc.min(1, 1.2 * calc.pow(x, 1.7)), cols.at(3)),
    ("AE-gmm $D = 32, K = 9$", x => calc.min(1, 1.15 * calc.pow(x, 2.4)), cols.at(4)),
    ("AE-gmm $D = 16, K = 8$", x => calc.min(1, 1.1 * calc.pow(x, 3.2)), cols.at(5)),
    ("AE-gmm $D = 8, K = 9$", x => calc.min(1, 1.05 * calc.pow(x, 4.0)), cols.at(6)),
    ("AE-gmm $D = 4, K = 9$", x => calc.min(1, 1.05 * calc.pow(x, 5.0)), cols.at(7)),
  )
  roc(72, 390, 300, 250, sc, 300, 494, [(c) (c)])
  // ---------------- (d) 右下 ----------------
  let sd = (
    ("AE-gmm $K = 1$", x => calc.min(1, 1.55 * calc.pow(x, 0.35)), cols.at(0)),
    ("AE-gmm $K = 2$", x => calc.min(1, 1.45 * calc.pow(x, 0.42)), cols.at(1)),
    ("AE-gmm $K = 3$", x => calc.min(1, 1.4 * calc.pow(x, 0.5)), cols.at(2)),
    ("AE-gmm $K = 4$", x => calc.min(1, 1.35 * calc.pow(x, 0.58)), cols.at(3)),
    ("AE-gmm $K = 5$", x => calc.min(1, 1.3 * calc.pow(x, 0.66)), cols.at(4)),
    ("AE-gmm $K = 6$", x => calc.min(1, 1.28 * calc.pow(x, 0.74)), cols.at(5)),
    ("AE-gmm $K = 7$", x => calc.min(1, 1.25 * calc.pow(x, 0.82)), cols.at(6)),
    ("AE-gmm $K = 8$", x => calc.min(1, 1.22 * calc.pow(x, 0.9)), cols.at(7)),
    ("AE-gmm $K = 9$", x => calc.min(1, 1.2 * calc.pow(x, 1.0)), cols.at(0)),
    ("AE-gmm $K = 10$", x => calc.min(1, 1.18 * calc.pow(x, 1.1)), cols.at(1)),
  )
  roc(570, 390, 300, 250, sd, 798, 448, [(d) (d)])
})
