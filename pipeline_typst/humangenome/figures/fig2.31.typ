// 图 2.31 —— 人类群体 SFS：稀有变异过量（对数坐标，AA/EA 数据 vs 期望）
// 原图 1428×1456
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1428
#let H = 1456
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#1f3fc8")
  let rd = rgb("#d9482b")
  let ox = 250
  let oy = 1230
  let pw = 1100
  let ph = 1150
  // 轴
  ln((ox, oy), (ox + pw, oy), stroke: st(ink, 1.2pt))
  ln((ox, oy), (ox, oy - ph), stroke: st(ink, 1.2pt))
  ln((ox, 80), (ox + pw, 80), stroke: st(ink, 1.2pt))
  ln((ox + pw, 80), (ox + pw, oy), stroke: st(ink, 1.2pt))
  // y 轴 log 10^0..10^-5
  let yv(i) = 110 + i * (1090 / 5)
  for i in range(6) {
    let y = yv(i)
    ln((ox - 8, y), (ox, y), stroke: st(ink, 1pt))
    txt(ox - 18, y, ("10⁰", "10⁻¹", "10⁻²", "10⁻³", "10⁻⁴", "10⁻⁵").at(i), size: 6.9pt, anchor: "east")
  }
  txt(45, 680, "比例", size: 8.7pt, angle: 90deg)
  // x 轴 1,10,100,1000
  let xv(i) = ox + (if i == 0 { 30 } else if i == 1 { 340 } else if i == 2 { 680 } else { 1100 })
  for (i, lab) in ("1", "10", "100", "1000").enumerate() {
    let x = xv(i)
    ln((x, oy), (x, oy + 12), stroke: st(ink, 1pt))
    txt(x, oy + 40, lab, size: 7.5pt)
  }
  txt(750, 1380, "次要等位基因计数", size: 10pt, weight: "bold")
  // 期望黑线：对数线性
  let exp = ()
  for i in range(160) {
    let t = i / 159.0
    let x = 200 + t * 1050
    let p = 0.12 * calc.pow(calc.pow(1000, 1 - t), -0.98)
    let y = oy - (calc.log(p, base: 10) + 5) / 5 * (oy - 110)
    exp.push((x, y))
  }
  curve(exp, stroke: st(rgb("#1a1a1a"), 2.4pt))
  // AA/EA 曲线（幂律 + 噪声，尾部平台）
  let data(col, shift, amp) = {
    let pts = ()
    for i in range(260) {
      let t = i / 259.0
      let x = 200 + t * 1100
      let n = calc.pow(1000, t)
      let p0 = amp * calc.pow(n, -shift) / 1000
      let plat = 0.00004
      let p = calc.max(plat, p0)
      let y = oy - (calc.log(p, base: 10) + 5) / 5 * (oy - 110)
      pts.push((x, y + 8 * calc.sin(i * 3.1) + 6 * calc.sin(i * 7.7)))
    }
    curve(pts, stroke: st(col, 1.8pt))
  }
  data(bl, 0.75, 4.2)
  data(rd, 1.02, 5.0)
  // 图例
  ln((820, 130), (900, 130), stroke: st(bl, 3pt)); txt(920, 130, "非裔 AA", size: 8.1pt, anchor: "west", weight: "bold")
  ln((820, 200), (900, 200), stroke: st(rd, 3pt)); txt(920, 200, "欧裔 EA", size: 8.1pt, anchor: "west", weight: "bold")
  ln((820, 270), (900, 270), stroke: st(rgb("#1a1a1a"), 3pt)); txt(920, 270, "期望值", size: 8.1pt, anchor: "west", weight: "bold")
})
