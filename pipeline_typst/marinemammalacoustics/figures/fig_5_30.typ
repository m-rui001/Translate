// 图 5.30：竖琴海豹水下声类型频谱示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 751
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 19 个声型小面板，4 列 × 5 行
  let tags = ("1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19")
  for (k, tag) in tags.enumerate() {
    let col = calc.rem(k, 4)
    let row = calc.floor(k / 4)
    let x0 = 70 + col * 195
    let y0 = 50 + row * 140
    box(P, x0, y0, x0 + 170, y0 + 105, fill: white, stroke: luma(80), sw: 0.6pt)
    tx(P, x0 + 150, y0 + 16, tag, size: 8pt)
    if k == 0 { ln(P, ((x0 + 20, y0 + 55), (x0 + 150, y0 + 55)), paint: ink, thick: 3pt) }
    else if k == 1 { curve(P, ((x0 + 30, y0 + 30), (x0 + 55, y0 + 45), (x0 + 140, y0 + 45)), n: 6, paint: ink, thick: 2.5pt) }
    else if k == 2 { for j in range(0, 3) { ln(P, ((x0 + 30 + j * 40, y0 + 65), (x0 + 55 + j * 40, y0 + 65)), paint: ink, thick: 3pt) } }
    else if k == 3 { for j in range(0, 7) { let xx = x0 + 25 + j * 15; ln(P, ((xx, y0 + 50 + calc.sin(j * 2) * 8), (xx + 12, y0 + 55 - calc.sin(j * 2) * 8)), paint: ink, thick: 1.5pt) } }
    else if k == 4 { curve(P, ((x0 + 25, y0 + 40), (x0 + 80, y0 + 55), (x0 + 140, y0 + 75)), n: 6, paint: ink, thick: 3pt) }
    else if k == 5 { curve(P, ((x0 + 30, y0 + 25), (x0 + 50, y0 + 50), (x0 + 75, y0 + 80)), n: 6, paint: ink, thick: 3pt); curve(P, ((x0 + 80, y0 + 25), (x0 + 100, y0 + 50), (x0 + 125, y0 + 80)), n: 6, paint: ink, thick: 3pt) }
    else if k == 6 { for j in range(0, 3) { ln(P, ((x0 + 60, y0 + 35 + j * 15), (x0 + 120, y0 + 35 + j * 15)), paint: ink, thick: 2.5pt) } }
    else if k == 7 { curve(P, ((x0 + 40, y0 + 65), (x0 + 70, y0 + 75), (x0 + 120, y0 + 80)), n: 6, paint: ink, thick: 2.5pt) }
    else if k == 8 { for j in range(0, 3) { curve(P, ((x0 + 20 + j * 45, y0 + 55), (x0 + 35 + j * 45, y0 + 70), (x0 + 50 + j * 45, y0 + 55)), n: 5, paint: ink, thick: 2.5pt) } }
    else if k == 9 { for j in range(0, 4) { let xx = x0 + 30 + j * 30; curve(P, ((xx, y0 + 60), (xx + 12, y0 + 45), (xx + 24, y0 + 60)), n: 5, paint: ink, thick: 2pt) } }
    else if k == 10 { ln(P, ((x0 + 45, y0 + 25), (x0 + 65, y0 + 80)), paint: ink, thick: 3pt); ln(P, ((x0 + 95, y0 + 25), (x0 + 115, y0 + 80)), paint: ink, thick: 3pt) }
    else if k == 11 { for j in range(0, 4) { ln(P, ((x0 + 35 + j * 22, y0 + 90), (x0 + 55 + j * 22, y0 + 35)), paint: ink, thick: 2.5pt) } }
    else if k == 12 { for j in range(0, 3) { ln(P, ((x0 + 25, y0 + 40 + j * 18), (x0 + 145, y0 + 40 + j * 18)), paint: ink, thick: 2.2pt) } }
    else if k == 13 { for j in range(0, 3) { ln(P, ((x0 + 55, y0 + 35 + j * 20), (x0 + 110, y0 + 35 + j * 20)), paint: ink, thick: 2.5pt) } }
    else if k == 14 { for j in range(0, 4) { let xx = x0 + 45 + j * 22; ln(P, ((xx, y0 + 45), (xx, y0 + 80)), paint: ink, thick: 3pt) } }
    else if k == 15 { ln(P, ((x0 + 40, y0 + 80), (x0 + 40, y0 + 25)), paint: ink, thick: 2.5pt); ln(P, ((x0 + 95, y0 + 80), (x0 + 95, y0 + 25)), paint: ink, thick: 2.5pt) }
    else if k == 16 { curve(P, ((x0 + 40, y0 + 80), (x0 + 70, y0 + 60), (x0 + 110, y0 + 35)), n: 6, paint: ink, thick: 2.5pt) }
    else if k == 17 { for j in range(0, 4) { let xx = x0 + 35 + j * 25; curve(P, ((xx, y0 + 85), (xx + 8, y0 + 25), (xx + 16, y0 + 85)), n: 5, paint: ink, thick: 2pt) } }
    else { for j in range(0, 3) { let xx = x0 + 40 + j * 40; curve(P, ((xx, y0 + 80), (xx + 8, y0 + 30), (xx + 16, y0 + 80)), n: 5, paint: ink, thick: 2pt) } }
  }
})
