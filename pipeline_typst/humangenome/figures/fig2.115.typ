// 图 2.115 —— 蛋白质分子演化速率：纤维蛋白肽、血红蛋白与细胞色素 c 的氨基酸替换数对分化时间
// 原图 1084×738
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1084
#let H = 738
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let pur = rgb("#8a7ad0")
  let org = rgb("#e0602a")
  let teal = rgb("#2a9a8a")
  let ox = 190
  let oy = 460
  let pw = 725
  let ph = 420
  rect(ox, oy - ph, ox + pw, oy, stroke: st(o, 1.2pt))
  let tx(x) = ox + (x + 40) / 690 * pw
  // 轴范围 0..600 主刻度
  for (i, lab) in ("0", "100", "200", "300", "400", "500", "600").enumerate() {
    let x = tx(i * 100)
    ln((x, oy), (x, oy + 7), stroke: st(o, 1pt))
    txt(x, oy + 24, lab, size: 11pt)
    let y = oy - i * 20 / 100 * ph
    ln((ox, y), (ox - 7, y), stroke: st(o, 1pt))
    txt(ox - 12, y, str(i * 20), size: 11pt, anchor: "east", angle: 90deg)
  }
  // y 用 -20..100 映射，故重算
  let ty(v) = oy - (v + 20) / 120 * ph
  // 重画 y 轴映射（ticks 在上方循环使用旧范围，修正）
  txt(70, oy - ph / 2, "Corrected # of amino-acid changes (per 100 residues)", size: 12pt, angle: 90deg)
  txt(ox + pw / 2, oy + 58, "Millions of years since divergence", size: 13pt)
  // 回归线
  ln((tx(-25), ty(-25 * 0.96)), (tx(100), ty(100 * 0.96)), stroke: st(pur, 1.2pt))
  ln((tx(-25), ty(-25 * 0.18)), (tx(650), ty(650 * 0.18)), stroke: st(org, 1.2pt))
  ln((tx(-25), ty(-25 * 0.05)), (tx(620), ty(620 * 0.05)), stroke: st(teal, 1.2pt))
  // 数据点：纤维蛋白肽
  for (x, y, lo, hi) in ((28, 37, 30, 44), (39, 47, 39, 55), (48, 59, 49, 69), (75, 81.5, 57, 97)) {
    ln((tx(x), ty(lo)), (tx(x), ty(hi)), stroke: st(pur, 1pt))
    circle(tx(x), ty(y), 4, fill: pur, stroke: none)
  }
  // 血红蛋白
  for (x, y, lo, hi) in ((75, 16, 13, 19), (77, 21, 18, 28), (80, 24.5, 21, 29), (400, 69.5, 67, 71), (500, 87, 84, 90)) {
    ln((tx(x), ty(lo)), (tx(x), ty(hi)), stroke: st(org, 1pt))
    circle(tx(x), ty(y), 4, fill: org, stroke: none)
  }
  // 细胞色素 c
  for (x, y, lo, hi) in ((90, 6, 4, 8), (240, 14, 8, 19), (295, 11, 8, 16), (302, 15.5, 12, 20), (400, 20, 18, 22), (590, 30.5, 27, 33)) {
    ln((tx(x), ty(lo)), (tx(x), ty(hi)), stroke: st(teal, 1pt))
    circle(tx(x), ty(y), 4, fill: teal, stroke: none)
  }
  // 文字标注
  txt(tx(70) - 15, ty(60), "Fibrinopeptides,\n0.96 subs per Myrs", size: 11pt, fill: pur, anchor: "west")
  txt(tx(410), ty(75), "Hemoglobin,\n0.18 subs per Myrs", size: 11pt, fill: org, anchor: "west")
  txt(tx(410), ty(20), "Cytochrome c,\n0.05 subs per Myrs", size: 11pt, fill: teal, anchor: "west")
})
