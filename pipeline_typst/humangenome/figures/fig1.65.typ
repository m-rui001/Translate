// 图 1.65 —— 体细胞组织中的突变累积：A. 年龄相关替代数 B. 各组织每年替代率
// 原图 762×357
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 762
#let H = 357
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(95, 16, "A. Substitutions as a function of age", size: 8.5pt, anchor: "west")
  let ox = 75
  let oy = 290
  let sx = 2.5
  let sy = 0.085
  arr((ox, oy), (ox + 270, oy), col: ink, t: 0.8pt, scale: 0.3)
  arr((ox, oy), (ox, 40), col: ink, t: 0.8pt, scale: 0.3)
  for i in range(5) {
    let y = oy - i * 500 * sy
    ln((ox - 4, y), (ox, y), stroke: st(ink, 0.6pt))
    txt(ox - 8, y, str(i * 500), size: 6.5pt, anchor: "east")
  }
  for i in range(6) {
    let x = ox + i * 20 * sx
    ln((x, oy), (x, oy + 4), stroke: st(ink, 0.6pt))
    txt(x, oy + 12, str(i * 20), size: 6.5pt)
  }
  txt(18, 170, "每个细胞的替换数", size: 8pt, angle: 90deg)
  txt(210, 330, "年龄（岁）", size: 8pt)
  // 置信带
  pl(((ox + 2 * sx, oy - 600 * sy), (ox + 30 * sx, oy - 720 * sy), (ox + 60 * sx, oy - 1350 * sy), (ox + 90 * sx, oy - 1700 * sy), (ox + 105 * sx, oy - 2300 * sy), (ox + 60 * sx, oy - 1450 * sy), (ox + 30 * sx, oy - 800 * sy), (ox + 2 * sx, oy - 580 * sy)), fill: rgb("#d9d9d9"), stroke: none, close: true)
  ln((ox + 2 * sx, oy - 200 * sy), (ox + 102 * sx, oy - 2150 * sy), stroke: st(rgb("#2f6b2f"), 1pt, dash: "dashed"))
  // 数据点（膀胱深绿、结肠浅绿）
  let pts = ((27, 780, "d"), (35, 860, "d"), (52, 1010, "d"), (56, 1500, "d"), (59, 1110, "l"), (63, 1440, "d"), (68, 1520, "d"), (72, 1620, "d"), (75, 1650, "l"), (78, 2050, "d"))
  for (age, v, c) in pts {
    circle(ox + age * sx, oy - v * sy, 3.2, fill: if c == "d" { rgb("#2f6b2f") } else { rgb("#8fc97a") })
  }
  // 图例
  rect(132, 35, 140, 42, fill: rgb("#2f6b2f"), stroke: none)
  txt(146, 40, "Bladder", size: 7pt, anchor: "west")
  rect(132, 52, 140, 59, fill: rgb("#8fc97a"), stroke: none)
  txt(146, 57, "Colon", size: 7pt, anchor: "west")
  // ===== 面板 B =====
  txt(390, 16, "B. Substitutions per year", size: 8.5pt, anchor: "west")
  let bx = 430
  let by = 290
  arr((bx, by), (bx + 300, by), col: ink, t: 0.8pt, scale: 0.3)
  arr((bx, by), (bx, 40), col: ink, t: 0.8pt, scale: 0.3)
  for i in range(7) {
    let y = by - i * 38
    ln((bx - 4, y), (bx, y), stroke: st(ink, 0.6pt))
    txt(bx - 8, y, str(i * 10), size: 6.5pt, anchor: "east")
  }
  txt(380, 170, "每个细胞每年的替换数", size: 8pt, angle: 90deg)
  let labs = ("Sperm", "Neurons", "Granulocytes", "肌肉细胞", "膀胱肌肉", "Urothelium", "结肠隐窝")
  let vals = (4, 20, 22, 23, 27, 41, 55)
  let errs = (1, 2, 2, 4, 4, 3, 14)
  for i in range(7) {
    let x = bx + 18 + i * 40
    let h = vals.at(i) * 3.8
    rect(x, by - h, x + 26, by, fill: rgb("#d9382b"), stroke: none)
    // 误差棒
    ln((x + 13, by - h - errs.at(i) * 3.8), (x + 13, by - h + 2), stroke: st(rgb("#555555"), 0.6pt))
    ln((x + 8, by - h - errs.at(i) * 3.8), (x + 18, by - h - errs.at(i) * 3.8), stroke: st(rgb("#555555"), 0.6pt))
    txt(x + 13, by + 14, labs.at(i), size: 6.5pt, angle: 50deg)
  }
})
