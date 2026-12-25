// 图 1.63：水听器 2（上）和 4（下）的声学数据频谱图
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 817
#let H = 975
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 两幅上下排列的频谱图，记录起始 2001-03-22 20:16:30
  let x0 = 78
  let x1 = 780
  let panels = ((y0: 42, y1: 455, tag: "水听器 2"), (y0: 520, y1: 933, tag: "水听器 4"))
  for pn in panels {
    let (y0, y1) = (pn.y0, pn.y1)
    spec-bg(P, x0, y0, x1, y1, base: luma(232), streaks: 55)
    box(P, x0, y0, x1, y1, fill: none, stroke: luma(40), sw: 0.8pt)
    tx(P, x0 + 8, y0 + 18, pn.tag, size: 9pt, anchor: "west")
    // 频率刻度 0–25 kHz
    for (k, v) in enumerate(("0", "5", "10", "15", "20", "25")) {
      let yy = y1 - k / 5 * (y1 - y0)
      tx(P, x0 - 10, yy, v, size: 8pt, anchor: "east")
    }
    tx(P, 32, (y0 + y1) / 2, "频率 (kHz)", size: 9pt, rot: -90deg)
    // 时间刻度
    for (k, v) in enumerate(("0", "2", "4", "6", "8", "10")) {
      let xx = x0 + k / 5 * (x1 - x0)
      ln(P, ((xx, y1), (xx, y1 + 5)), thick: 0.6pt)
      tx(P, xx, y1 + 20, v, size: 8pt)
    }
    tx(P, (x0 + x1) / 2, y1 + 48, "时间 (s)", size: 9pt)
  }
  tx(P, 430, 20, "2001-03-22 20:16:30", size: 9pt)
  // 上频谱图中的鲸叫谐波带（约 2–5 kHz，随时间起伏）
  for k in range(0, 5) {
    let fy = 2.5 + k * 0.55
    let pts = ()
    for i in range(0, 40) {
      let t = i / 39
      let f = fy + 0.25 * calc.sin(t * 9 + k) + 0.12 * calc.sin(t * 21 + k * 2)
      pts = pts + ((x0 + t * (x1 - x0), 455 - f / 25 * 413),)
    }
    curve(P, pts, n: 3, paint: luma(55), thick: 3.2pt)
    curve(P, pts.map(((xx, yy)) => (xx, yy - 3)), n: 3, paint: luma(85), thick: 1.8pt)
  }
  // 下频谱图：同一组瞬态延后 3.5 s
  for k in range(0, 5) {
    let fy = 2.5 + k * 0.55
    let pts = ()
    for i in range(0, 40) {
      let t = i / 39
      let f = fy + 0.25 * calc.sin(t * 9 + k) + 0.12 * calc.sin(t * 21 + k * 2)
      let xx = x0 + (0.35 + t * 0.65) * (x1 - x0)
      if xx <= x1 { pts = pts + ((xx, 933 - f / 25 * 413),) }
    }
    curve(P, pts, n: 3, paint: luma(55), thick: 3.2pt)
    curve(P, pts.map(((xx, yy)) => (xx, yy - 3)), n: 3, paint: luma(85), thick: 1.8pt)
  }
})
