// 图 2.54 —— 人类与黑猩猩热点不共享：A. 热点峰不重叠 B. 模拟共享分布与观测值
// 原图 850×504（含上下正文的截图）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 850
#let H = 504
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e0503a")
  let bl = rgb("#2b4fd8")
  let hd = ("Segoe Print", "Arial")
  txt(2, 20, "chimpanzees found no meaningful overlap of hotspot locations between", size: 11pt, anchor: "west")
  txt(2, 46, "humans and chimps beyond random expectations ¹⁹¹:", size: 11pt, anchor: "west")
  txt(10, 105, "A. Sharing of recombination hotspots", size: 10pt, anchor: "west")
  txt(340, 105, "B. Simulated distributions of sharing", size: 10pt, anchor: "west")
  // A 两排峰
  ln((10, 200), (290, 200), stroke: st(rd, 1.6pt))
  let peak(x, ybase, hgt, col) = {
    curve(((x - 14, ybase), (x - 7, ybase), (x - 3, ybase - hgt), (x + 3, ybase - hgt), (x + 7, ybase), (x + 14, ybase)), stroke: st(col, 2pt))
  }
  peak(60, 200, 60, rd); peak(160, 200, 55, rd); peak(240, 200, 75, rd)
  ln((10, 275), (290, 275), stroke: st(bl, 1.6pt))
  peak(35, 275, 35, bl); peak(95, 275, 20, bl); peak(160, 275, 55, bl); peak(215, 275, 20, bl); peak(250, 275, 30, bl)
  // 椭圆
  let oval(cx, cy, rx, ry, col) = {
    let pts = ()
    for i in range(30) { let t = i / 29 * 6.283; pts.push((cx + rx * calc.cos(t), cy + ry * calc.sin(t))) }
    curve(pts, stroke: st(col, 1.6pt), close: true)
  }
  oval(160, 235, 52, 90, rgb("#333333"))
  oval(240, 172, 40, 65, rgb("#333333"))
  txt(240, 150, "NO", size: 12pt, anchor: "west", font: hd)
  txt(225, 175, "OVERLAP", size: 12pt, anchor: "west", font: hd)
  txt(155, 320, "OVERLAP", size: 12pt, font: hd)
  // B 直方图
  let bx = 360
  let by = 300
  ln((bx, by), (840, by), stroke: st(ink, 0.8pt))
  ln((bx, by), (bx, 120), stroke: st(ink, 0.8pt))
  for i in range(4) {
    let y = by - i * 40
    ln((bx - 4, y), (bx, y), stroke: st(ink, 0.6pt))
    txt(bx - 8, y, str(i * 0.1), size: 7pt, anchor: "east")
  }
  txt(325, 220, "Frequency", size: 9pt, angle: 90deg)
  for i in range(6) {
    let x = bx + i * 80
    ln((x, by), (x, by + 5), stroke: st(ink, 0.6pt))
    txt(x, by + 14, str(i * 0.2), size: 7pt)
  }
  txt(650, 345, "Fraction of shared hotspots", size: 10pt)
  // 左分布（灰）
  let heights = (0.03, 0.075, 0.14, 0.195, 0.185, 0.177, 0.097, 0.066, 0.045, 0.012, 0.004, 0.002)
  for (i, hh) in heights.enumerate() {
    let x = 385 + i * 11
    rect(x, by - hh * 200, x + 10, by, fill: rgb("#c8c8c8"), stroke: st(ink, 0.4pt))
  }
  // 右分布（黑）
  let hd2 = ((0.62, 0.024), (0.64, 0.042), (0.66, 0.07), (0.68, 0.13), (0.70, 0.20), (0.72, 0.15), (0.74, 0.195), (0.76, 0.13), (0.78, 0.09), (0.80, 0.06), (0.88, 0.026))
  for (x0, hh) in hd2 {
    let x = 385 + x0 / 0.2 * 80
    rect(x - 5, by - hh * 200, x + 4, by, fill: rgb("#2a2a2a"), stroke: st(ink, 0.4pt))
  }
  txt(430, 140, "Observed", size: 8pt, anchor: "west")
  arr((405, 158), (405, 240), col: ink, t: 0.8pt, scale: 0.4)
  rect(660, 115, 676, 126, fill: rgb("#c8c8c8"), stroke: st(ink, 0.4pt)); txt(685, 122, "0% shared", size: 7pt, anchor: "west")
  rect(660, 135, 676, 146, fill: rgb("#2a2a2a"), stroke: st(ink, 0.4pt)); txt(685, 142, "100% shared", size: 7pt, anchor: "west")
  // 底部正文
  txt(2, 380, "An independent study of recombination events in pedigrees in a", size: 11pt, anchor: "west")
  txt(2, 408, "European-American population showed that, even within humans, not", size: 11pt, anchor: "west")
})
