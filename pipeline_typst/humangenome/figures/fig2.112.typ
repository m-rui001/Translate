// 图 2.112 —— 多基因性状的选择：A. 选择前后多基因评分分布右移 B. 适应通过等位基因频率改变
// 原图 1568×548 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 548
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let red = rgb("#e0503a")
  let blu = rgb("#3a3ad0")
  // A 标题
  txt(20, 40, "A. SELECTION ON A", size: 8.9pt, anchor: "west")
  txt(55, 95, "POLYGENIC TRAIT", size: 8.9pt, anchor: "west")
  // 坐标轴
  ln((60, 390), (520, 390), stroke: st(o, 6pt))
  // 两条正态分布
  let curveA(mu, col) = {
    let pts = ()
    for i in range(0, 101) {
      let x = i / 100
      let y = 210 * calc.exp(-calc.pow((x - mu) / 0.22, 2) / 2)
      pts.push((60 + x * 460, 390 - y))
    }
    curve(pts, stroke: st(col, 6pt))
    curve(((60 + (mu - 0.45 * 0.22) * 460, 390), (60 + (mu - 0.45 * 0.22) * 460, 390 - 210 * calc.exp(-calc.pow(-0.45, 2) / 2))), stroke: st(col, 4pt))
    curve(((60 + (mu + 0.45 * 0.22) * 460, 390), (60 + (mu + 0.45 * 0.22) * 460, 390 - 210 * calc.exp(-calc.pow(0.45, 2) / 2))), stroke: st(col, 4pt))
    // 中位数竖线
    ln((60 + mu * 460, 390), (60 + mu * 460, 390 - 212), stroke: st(col, 3pt))
  }
  // 先画 BEFORE（左峰）
  curveA(0.48, o)
  curveA(0.62, o)
  txt(270, 150, "→", size: 11.8pt)
  txt(25, 220, "BEFORE", size: 8.9pt, anchor: "west")
  txt(440, 220, "AFTER", size: 8.9pt, anchor: "west")
  txt(90, 450, "DISTRIBUTIONS", size: 7.7pt, anchor: "west")
  txt(60, 505, "OF POLYGENIC", size: 7.7pt, anchor: "west")
  txt(105, 560, "SCORES", size: 7.7pt, anchor: "west")
  // B 标题
  txt(680, 40, "B. ADAPTATION THROUGH ALLELE", size: 8.9pt, anchor: "west")
  txt(720, 95, "FREQUENCY SHIFTS", size: 8.9pt, anchor: "west")
  // SNP 列标题
  txt(640, 160, "SNP 位点", size: 8.2pt)
  for (i, x) in (720, 825, 940, 1050, 1170).enumerate() {
    txt(x, 150, str(i + 1), size: 8.9pt)
  }
  txt(1250, 150, "· · ·", size: 10pt)
  // 竖线分隔
  ln((680, 210), (680, 470), stroke: st(o, 5pt))
  ln((680, 500), (680, 760), stroke: st(o, 5pt))
  txt(560, 340, "BEFORE", size: 8.9pt, anchor: "east")
  txt(560, 640, "AFTER", size: 8.9pt, anchor: "east")
  // 点阵（红/蓝点，带横线）
  let dots(before) = {
    let y0 = if before { 240 } else { 530 }
    for (i, x) in (720, 825, 940, 1050, 1170).enumerate() {
      for r in range(5) {
        let y = y0 + r * 46
        let col = if before {
          ((0, 1, 0, 1, 0), (0, 1, 0, 1, 0), (1, 0, 0, 1, 0), (1, 1, 0, 1, 0), (0, 0, 0, 1, 0)).at(i).at(r)
        } else {
          ((1, 0, 0, 0, 1), (0, 0, 1, 0, 0), (1, 0, 0, 1, 0), (0, 0, 0, 1, 0), (1, 0, 1, 0, 0)).at(i).at(r)
        }
        ln((x - 16, y), (x + 16, y), stroke: st(o, 4pt))
        circle(x, y, 11, fill: if col == 1 { red } else { blu }, stroke: none)
      }
    }
  }
  dots(true)
  dots(false)
})
