// =====================================================================
// 图 5.4 —— 沿支气管树的气道阻力（CeTZ 手绘矢量重绘）
// 原图：figures/fig5.4.png（1500×1532 px）
// 横轴：气道分支世代（generation）；纵轴：单个气道阻力（cm 水柱/(L/sec)）。
// 数据点在中等大小的细支气管（约第 3–5 代）处最高，而非最细的终末细支气管：
// 后者数量极多、总横截面积大，故总阻力反而很小。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1532
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#f0f0f0")
#let INK = rgb("#111111")
#let MAR = rgb("#662022")

#let t(x, y, body, size: 11pt, fill: INK, anchor: "center", weight: "regular") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}
#let pl(pts, col: INK, th: 1pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: col, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 坐标轴 ----------
  let ax-x = 291
  let ax-y = 1313
  let ax-right = 1455
  let ax-top = 29
  pl(((ax-x, ax-top), (ax-x, ax-y), (ax-right, ax-y)), th: 1.6pt)

  // 横轴刻度（分支世代）：0–20，每 5 一代
  let xt = ((291, "0"), (584, "5"), (886, "10"), (1172, "15"), (1448, "20"))
  for (x, s) in xt {
    pl(((x, ax-y - 24), (x, ax-y + 24)), th: 1.4pt)
    t(x, ax-y + 78, s, size: 15pt)
  }
  // 纵轴刻度：0–0.08，步长 0.02
  let yt = ((1313, "0"), (1021, "0.02"), (726, "0.04"), (430, "0.06"), (136, "0.08"))
  for (y, s) in yt {
    pl(((ax-x - 24, y), (ax-x + 24, y)), th: 1.4pt)
    t(ax-x - 48, y + 4, s, size: 15pt, anchor: "east")
  }

  // ---------- 轴标题 ----------
  draw.content(P(70, 670), anchor: "center", rotate(-90deg, reflow: true, text(font: ("Arial", "Noto Sans SC"), size: 16pt, weight: "bold", fill: INK)[阻力 (cmH2O/(L/s))]))
  t(850, 1430, [气道分级], size: 16pt, weight: "bold")
  t(850, 1508, [（气管 = 0）], size: 15pt)

  // ---------- 17 个数据点（逐点量自原图）----------
  let dots = (
    (348, 283), (410, 230), (470, 155), (512, 44), (580, 174), (646, 405),
    (703, 664), (772, 799), (822, 976), (886, 1104), (950, 1170), (1004, 1240),
    (1063, 1272), (1120, 1280), (1180, 1280), (1242, 1280), (1289, 1292),
  )
  for (x, y) in dots {
    draw.circle(P(x, y), radius: 15 * u, fill: MAR, stroke: none)
  }
})
