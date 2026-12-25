// 图 3.8 Bajo de la Alumbrera 斑岩不同方法 206Pb/238U 年龄对比
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 827 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 827
#let u = 15cm / W

#let group(x, col, vals, lo, hi, width) = {
  for (i, v) in vals.enumerate() {
    let xx = x + i * width
    let y = 775 - (v - 6.2) * 85
    ln(u, xx, y - 22, xx, y + 22, c: col, w: 1.2pt)
  }
  let ylo = 775 - (lo - 6.2) * 85; let yhi = 775 - (hi - 6.2) * 85
  dk(u, x - 25, ylo, 4, fill: rgb("#333333"))
  rc(u, x - 10, (ylo + yhi) / 2 - 8, 90, 16, fill: gray, stroke: none)
  dk(u, x + 85, yhi, 4, fill: rgb("#333333"))
}

#context canvas({
  bg(u, W, H)
  frame(u, 110, 65, 1350, 720, sw: 1pt)
  txt(u, 45, 420, [$""^(206)"Pb"$/$""^(238)"U"$ date (Ma)], size: 12pt, rot: -90deg, weight: "bold")
  for (v, y) in ((6.5, 740), (7.0, 625), (7.5, 510), (8.0, 395), (8.5, 280)) {
    ln(u, 102, y, 118, y, w: 1pt); txt(u, 88, y, str(v), size: 10pt, anchor: "east")
    ln(u, 110, y, 1460, y, c: rgb("#dddddd"), w: 0.5pt)
  }
  // 顶部分组横线
  ln(u, 130, 55, 850, 55, c: red, w: 5pt); txt(u, 480, 35, [晚期 P3 斑岩], size: 12pt, c: red, weight: "bold")
  ln(u, 890, 55, 1050, 55, c: green, w: 5pt); txt(u, 970, 35, [早期 P3 斑岩], size: 12pt, c: green, weight: "bold")
  ln(u, 1080, 55, 1460, 55, c: rgb("#4a6fa5"), w: 5pt); txt(u, 1250, 35, [P2 斑岩], size: 12pt, c: rgb("#3a5f95"), weight: "bold")
  // 数据组（示意性重排；保留组均值与图内标注）
  group(160, rgb("#d9534f"), (6.8, 6.9, 7.0, 7.05, 7.1, 7.12, 7.08, 7.0, 7.15, 7.2, 7.1, 7.18, 7.25, 7.05, 7.3, 7.0, 6.95), 7.03, 7.14, 8)
  group(440, rgb("#d9534f"), (6.55, 6.65, 6.72, 6.68, 6.74, 6.7, 6.62, 6.8, 6.75, 6.6, 6.72, 6.76, 6.82, 6.9, 7.05, 7.2, 7.35, 7.5, 7.6, 7.4, 7.55, 7.65, 7.5, 7.7, 7.8, 8.0, 7.6), 6.62, 6.78, 7)
  group(650, rgb("#d9534f"), (7.04, 7.06, 7.08, 7.1, 7.09, 7.12, 7.14), 7.06, 7.10, 8)
  group(730, rgb("#d9534f"), (7.1, 7.1, 7.12, 7.15, 7.14, 7.18), 7.11, 7.16, 7)
  group(900, rgb("#4f9a5a"), (7.1, 7.12, 7.1, 7.15, 7.2, 7.1), 7.09, 7.12, 7)
  group(1000, rgb("#4f9a5a"), (7.05, 7.08, 7.1, 7.12, 7.14, 7.18, 7.2, 7.16), 7.07, 7.13, 15)
  group(1140, rgb("#5b7db1"), (7.4, 7.6, 7.8, 8.0, 8.1, 7.9, 8.05, 8.2, 8.3, 8.0, 8.1, 7.8, 7.6, 8.0, 8.2, 8.1, 7.9, 7.7, 8.3, 8.4, 8.0, 8.1, 7.9, 8.2, 8.0, 8.0, 8.1, 8.2), 8.03, 8.07, 5)
  group(1330, rgb("#5b7db1"), (7.12, 7.14, 7.16, 7.2, 7.18, 7.22, 7.25, 7.28, 7.2, 7.18, 7.24, 7.3), 7.18, 7.24, 5)
  group(1400, rgb("#5b7db1"), (7.05, 7.08, 7.1, 7.12, 7.15, 7.18, 7.2, 7.22, 7.24, 7.25), 7.09, 7.12, 6)
  // 文字注记
  lines(u, 190, 100, ([*LA-ICP-MS*], [(Harris et al., 2004)], [*7.098 ± 0.071 Ma*], [n=34, MSWD=1.6], [(7.10 ± 0.07 Ma)], [n=34, MSWD=1.81]), size: 8pt, lh: 17)
  lines(u, 470, 100, ([*LA-ICP-MS*], [(Harris et al., 2008)], [*6.701 ± 0.065 Ma*], [n=27, MSWD=1.2], [(6.96 ± 0.09 Ma)], [n=24, MSWD=1.01]), size: 8pt, lh: 17)
  lines(u, 700, 120, ([*CA-ID-TIMS*], [*ET2535 稀释剂*], [(Buret et al., 2016)], [*7.0963 ± 0.0085 Ma*], [n=8, MSWD=1.7]), size: 8pt, lh: 17)
  lines(u, 700, 640, ([*CA-ID-TIMS*], [*ET2535 稀释剂*], [(von Quadt et al., 2011)], [*7.140 ± 0.052 Ma*], [n=3, MSWD=3.9]), size: 8pt, lh: 17)
  lines(u, 930, 500, ([*CA-ID-TIMS*], [*ET2535 稀释剂*], [(Buret et al., 2016)], [*7.1022 ± 0.0075 Ma*], [n=8, MSWD=1.7]), size: 8pt, lh: 17)
  lines(u, 1150, 570, ([*LA-ICP-MS*], [(Harris et al., 2004)], [*8.05 ± 0.11 Ma*], [n=28, MSWD=1.5], [(8.02 ± 0.14 Ma)], [n=21, MSWD=1.67]), size: 8pt, lh: 17)
  lines(u, 1290, 100, ([*CA-ID-TIMS*], [*ET2535 稀释剂*], [(von Quadt et al., 2011)], [*7.220 ± 0.013 Ma*], [n=3, MSWD=0.99]), size: 8pt, lh: 17)
  lines(u, 1290, 640, ([*CA-ID-TIMS*], [*ET2535 稀释剂*], [(Buret et al., 2016)], [*7.1102 ± 0.0093 Ma*], [n=5, MSWD=2.1]), size: 8pt, lh: 17)
  // 引线箭头
  ar(u, 750, 210, 735, 690, w: 0.8pt)
  ar(u, 1210, 150, 1290, 560, w: 0.8pt)
  // 顶部分组竖线
  ln(u, 360, 70, 360, 800, c: red, w: 2pt)
  ln(u, 450, 70, 450, 800, c: red, w: 2pt)
  ln(u, 640, 70, 640, 800, c: red, w: 2pt)
  ln(u, 850, 70, 850, 800, c: green, w: 2pt)
  ln(u, 1045, 70, 1045, 800, c: gray, w: 2pt)
})
