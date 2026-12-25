// 图 3.92 —— 尼安德特人祖源比例随 B 统计量分箱的变化（欧洲/亚洲，常染色体 vs X 染色体）
// 原图 900×800
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 900
#let H = 800
#let wcm = 12.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#222222")
  let red = rgb("#d84a3a")
  let blue = rgb("#3a4a9a")
  let ox = 145
  let oy = 710
  let pw = 720
  let ph = 610
  let tx(b) = ox + (b - 0.3) / 5.1 * pw
  let ty(v) = oy - v / 0.031 * ph
  ln((ox, oy), (ox + pw, oy), stroke: st(o, 1pt))
  ln((ox, oy), (ox, 70), stroke: st(o, 1pt))
  for (i, lab) in ("1", "2", "3", "4", "5").enumerate() {
    let x = tx(i + 1)
    ln((x, oy), (x, oy + 7), stroke: st(o, 1pt))
    txt(x, oy + 30, lab, size: 10.9pt)
  }
  for (i, lab) in ("0.000", "0.005", "0.010", "0.015", "0.020", "0.025", "0.030").enumerate() {
    let y = ty(i * 0.005)
    ln((ox, y), (ox - 7, y), stroke: st(o, 1pt))
    txt(ox - 12, y, lab, size: 9.8pt, anchor: "east")
  }
  txt(45, oy - ph / 2, "Neanderthal ancestry", size: 10.9pt, angle: 90deg)
  txt(ox + pw / 2, oy + 70, "B statistic (binned)", size: 10.9pt)
  // 系列数据（b=1..5）
  let autoEur = (0.0031, 0.0079, 0.0120, 0.0150, 0.0210)
  let autoAsi = (0.0030, 0.0070, 0.0110, 0.0140, 0.0200)
  let xEur = (0.0040, 0.0060, 0.0070, 0.0090, 0.0130)
  let xAsi = (0.0040, 0.0070, 0.0080, 0.0090, 0.0150)
  // 线段
  let line(vals, col, dash) = {
    for i in range(4) {
      ln((tx(i + 1), ty(vals.at(i))), (tx(i + 2), ty(vals.at(i + 1))), stroke: st(col, 1.6pt, dash: dash))
    }
    for i in range(5) { circle(tx(i + 1), ty(vals.at(i)), 5, fill: col, stroke: none) }
  }
  line(autoEur, red, "solid")
  line(autoAsi, blue, "solid")
  line(xEur, red, "dashed")
  line(xAsi, blue, "dashed")
  // 图例
  ln((180, 65), (230, 65), stroke: st(red, 1.6pt)); txt(240, 65, "Autosomes (European)", size: 9.8pt, anchor: "west")
  ln((180, 100), (230, 100), stroke: st(red, 1.6pt), dash: "dashed"); txt(240, 100, "X (European)", size: 9.8pt, anchor: "west")
  ln((180, 135), (230, 135), stroke: st(blue, 1.6pt)); txt(240, 135, "Autosomes (Asian)", size: 9.8pt, anchor: "west")
  ln((180, 170), (230, 170), stroke: st(blue, 1.6pt), dash: "dashed"); txt(240, 170, "X (Asian)", size: 9.8pt, anchor: "west")
})
