// 图 2.86 —— 新突变的固定概率：A. 随选择系数 s 变化；B. 极弱选择下的近中性区
// 原图 1087×437
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1087
#let H = 437
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let bl = rgb("#1a1ae0")
  // A
  txt(235, 28, "A. 固定概率", size: 14pt)
  let ax = 95
  let ay = 355
  let pw = 370
  let ph = 265
  rect(ax, ay - ph, ax + pw, ay, stroke: st(o, 1pt))
  let tx(s) = ax + (s + 0.01) / 0.02 * pw
  let tyA(p) = ay - p / 0.01 * ph
  for (i, lab) in ("−0.010", "−0.005", "0.000", "0.005", "0.010").enumerate() {
    let x = ax + i / 4 * pw
    ln((x, ay), (x, ay + 7), stroke: st(o, 1pt))
    txt(x, ay + 22, lab, size: 10pt)
  }
  for (i, lab) in ("0.000", "0.004", "0.008").enumerate() {
    let y = ay - i / 2 * 0.008 / 0.01 * ph
    ln((ax, y), (ax - 7, y), stroke: st(o, 1pt))
    txt(ax - 12, y, lab, size: 10pt, anchor: "east", angle: 90deg)
  }
  txt(42, ay - ph / 2, "概率", size: 11pt, angle: 90deg)
  txt(ax + pw / 2, ay + 50, "选择系数：s", size: 11pt)
  // 固定概率曲线：负 s 近平坦，正 s 线性上升
  let pts = ()
  for i in range(0, 201) {
    let s = -0.010 + i * 0.02 / 200
    let p = if s <= 0 { 0.00005 * calc.exp(s / 0.0008) } else { 0.0093 * s / 0.01 }
    pts.push((tx(s), tyA(p)))
  }
  curve(pts, stroke: st(bl, 1.2pt))
  txt(275, 148, "有利", size: 11pt)
  txt(145, 288, "有害", size: 11pt)
  // B
  txt(785, 28, "B. 固定概率（s 很小）", size: 14pt)
  let bx = 640
  let by = 355
  let bw = 370
  let bh = 265
  rect(bx, by - bh, bx + bw, by, stroke: st(o, 1pt))
  // 灰色近中性带
  rect(bx + 2 / 10 * bw, by - bh, bx + 5 / 10 * bw, by, fill: rgb("#e8e8e8"), stroke: none)
  rect(bx, by - bh, bx + bw, by, stroke: st(o, 1pt))
  for (i, lab) in ("−4", "−2", "0", "2", "4").enumerate() {
    let x = bx + (i - 2 + 2) / 10 * bw
    ln((x, by), (x, by + 7), stroke: st(o, 1pt))
    txt(x, by + 22, lab, size: 10pt)
  }
  for (i, lab) in ("0e+00", "2e-04", "4e-04").enumerate() {
    let y = by - i / 2 * 0.0004 / 0.0005 * bh
    ln((bx, y), (bx - 7, y), stroke: st(o, 1pt))
    txt(bx - 12, y, lab, size: 9.5pt, anchor: "east", angle: 90deg)
  }
  txt(598, by - bh / 2, "概率", size: 11pt, angle: 90deg)
  txt(bx + bw / 2, by + 50, "标度选择：2Ns", size: 11pt)
  let pts2 = ()
  for i in range(0, 201) {
    let x = -5 + i * 10 / 200
    let p = 0.0001 * calc.ln(1 + calc.exp(x))
    pts2.push((bx + (x + 5) / 10 * bw, by - p / 0.0005 * bh))
  }
  curve(pts2, stroke: st(bl, 1.2pt))
  // 1/(2N) 灰线
  ln((bx, by - 0.0001 / 0.0005 * bh), (bx + bw, by - 0.0001 / 0.0005 * bh), stroke: st(rgb("#999999"), 0.8pt))
  txt(bx + 0.70 * bw, by - 0.0001 / 0.0005 * bh + 14, "1/(2N)", size: 10pt)
  txt(bx + 0.32 * bw, by - 0.00028 / 0.0005 * bh, "近似", size: 10pt)
  txt(bx + 0.32 * bw, by - 0.00033 / 0.0005 * bh, "中性", size: 10pt)
})
