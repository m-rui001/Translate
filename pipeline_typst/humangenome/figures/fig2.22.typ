// 图 2.22 —— 合并树、突变与单倍型：A. 7 个突变的树 B. 6 条单倍型
// 原图 3162×1500，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3162
#let H = 1500
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e0403a")
  let bl = rgb("#3050d8")
  let o = rgb("#333333")
  txt(10, 70, "A. 带突变的树", size: 15pt, anchor: "west")
  txt(1850, 70, "B. 单倍型", size: 15pt, anchor: "west")
  // 树
  let leaf(x, y, lab) = {
    circle(x, y, 8, stroke: st(rd, 2.6pt))
    txt(x, y + 40, lab, size: 13pt, fill: rd)
  }
  let lx = (450, 640, 820, 1000, 1270, 1410)
  for (i, x) in lx.enumerate() { leaf(x, 1300, ("A", "B", "C", "D", "E", "F").at(i)) }
  // 拓扑
  ln((450, 1292), (450, 1040), stroke: st(rd, 2.6pt))
  ln((640, 1292), (640, 1040), stroke: st(rd, 2.6pt))
  ln((450, 1040), (640, 1040), stroke: st(rd, 2.6pt))
  ln((545, 1040), (545, 880), stroke: st(rd, 2.6pt)); ln((545, 880), (930, 880), stroke: st(rd, 2.6pt))
  ln((820, 1292), (820, 1200), stroke: st(rd, 2.6pt)); ln((1000, 1292), (1000, 1200), stroke: st(rd, 2.6pt)); ln((820, 1200), (1000, 1200), stroke: st(rd, 2.6pt))
  ln((910, 1200), (910, 880), stroke: st(rd, 2.6pt))
  ln((930, 880), (930, 640), stroke: st(rd, 2.6pt)); ln((930, 640), (537, 640), stroke: st(rd, 2.6pt))
  ln((545, 880), (545, 640), stroke: st(rd, 2.6pt)); ln((537, 640), (537, 300), stroke: st(rd, 2.6pt))
  ln((1270, 1292), (1270, 1200), stroke: st(rd, 2.6pt)); ln((1410, 1292), (1410, 1200), stroke: st(rd, 2.6pt)); ln((1270, 1200), (1410, 1200), stroke: st(rd, 2.6pt))
  ln((1340, 1200), (1340, 300), stroke: st(rd, 2.6pt)); ln((1340, 300), (1900, 300), stroke: st(rd, 2.6pt))
  ln((1900, 300), (1900, 1200), stroke: st(rd, 2.6pt))
  ln((537, 300), (1900, 300), stroke: st(rd, 2.6pt))
  ln((537, 300), (537, 200), stroke: st(rd, 2.6pt))
  // 突变点（蓝点）
  let mut(x, y, n) = {
    circle(x, y, 13, fill: bl)
    txt(x + 30, y - 10, str(n), size: 14pt, fill: bl)
  }
  mut(537, 760, 1)
  mut(537, 450, 2)
  mut(730, 760, 3)
  mut(1070, 1080, 4)
  mut(1900, 650, 5)
  mut(1900, 1050, 6)
  mut(1470, 1250, 7)
  // 箭头
  arr((2050, 700), (2400, 700), col: o, t: 3pt, scale: 0.9)
  // 单倍型
  let rows = ("A", "B", "C", "D", "E", "F")
  for (i, lab) in rows.enumerate() {
    let y = 300 + i * 160
    txt(2300, y, lab, size: 15pt, fill: rd)
    ln((2380, y), (3100, y), stroke: st(o, 4pt))
  }
  let dotm(x, y, n, label: none) = {
    circle(x, y, 12, fill: bl)
    if label != none { txt(x, y - 35, str(n), size: 12pt, fill: bl) }
  }
  // A: 1, 3, 2
  dotm(2560, 300, 1, label: 1); dotm(2810, 300, 2, label: 2); dotm(2880, 300, 3, label: 3)
  // B: 3, 2
  dotm(2560, 460, 1); dotm(2880, 460, 3)
  // C: 3, 2, 4
  dotm(2560, 620, 1); dotm(2880, 620, 2); dotm(2980, 620, 4)
  // D: 3, 2, 4
  dotm(2560, 780, 1); dotm(2880, 780, 2); dotm(2980, 780, 4)
  // E: 5, 7
  dotm(2420, 940, 5); dotm(2960, 940, 7)
  // F: 6, 7
  dotm(2420, 1100, 6); dotm(2900, 1100, 7); dotm(3010, 1100, 6)
  // 标注
  txt(2540, 200, "1", size: 12pt, fill: bl); txt(2840, 200, "3", size: 12pt, fill: bl); txt(2960, 230, "2", size: 12pt, fill: bl)
  txt(2920, 580, "4", size: 12pt, fill: bl)
  txt(2420, 1240, "5", size: 12pt, fill: bl); txt(2850, 1180, "7", size: 12pt, fill: bl); txt(2980, 1180, "6", size: 12pt, fill: bl)
})
