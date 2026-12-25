// 图 1.23：表面声道在不同距离处的声速剖面
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 926
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 多曲线声速剖面：横轴声速 1495–1510 m/s，纵轴深度 0–4000 m
  ln(P, ((104, 48), (1100, 48)), thick: 0.8pt)
  ln(P, ((104, 48), (104, 820)), thick: 0.8pt)
  ln(P, ((104, 820), (1100, 820)), thick: 0.8pt)
  for c in (1495, 1500, 1505, 1510) {
    let x = 104 + (c - 1495) / 15 * 996
    ln(P, ((x, 820), (x, 829)), thick: 0.8pt)
    tx(P, x, 850, str(c), size: 9pt)
  }
  for d in rstep(0, 4001, 500) {
    let y = 48 + d / 4000 * 772
    ln(P, ((104, y), (95, y)), thick: 0.8pt)
    tx(P, 87, y, str(d), size: 9pt, anchor: "east")
  }
  tx(P, 602, 886, "声速 (m/s)", size: 10pt)
  tx(P, 38, 434, "深度 (m)", size: 10pt, rot: -90deg)
  // 不同距离处的剖面（原图为多条近重叠曲线，浅层有小幅差异）
  let base = ((0, 1507.5), (200, 1506.8), (400, 1506.0), (600, 1505.3), (800, 1504.8), (1000, 1504.5), (1200, 1504.3), (1500, 1504.6), (2000, 1505.4), (2500, 1506.1), (3000, 1506.9), (3500, 1507.7), (4000, 1508.3))
  let xs(c) = 104 + (c - 1495) / 15 * 996
  let ys(d) = 48 + d / 4000 * 772
  for shift in (-0.5, -0.25, 0, 0.25, 0.5, 0.75) {
    let pts = base.map(((d, c)) => (xs(c + shift * calc.exp(-d / 900)), ys(d)))
    curve(P, pts, n: 8, paint: if shift == 0 { rgb("#2448b0") } else { luma(180) }, thick: if shift == 0 { 1.5pt } else { 0.6pt })
  }
})
