// 不同聚类数 k 下的样本簇分配“拼布”图（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 12cm, height: 9.6cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 12.0 / 800
#let cols = (rgb("#E41A1C"), rgb("#377EB8"), rgb("#4DAF4A"), rgb("#984EA3"), rgb("#FF7F00"), rgb("#FFFF33"), rgb("#A65628"), rgb("#F781BF"))
#context canvas({
  bg(u, 800, 640)
  // 8 行（k=2..9），每行 120 个样本的簇归属
  for r in range(8) {
    let y0 = 70 + r * 62; let y1 = y0 + 54
    let k = r + 2
    for i in range(0, 120) {
      let t = i / 119
      // 沿样本顺序呈块状分配：按 sin 与分段组合生成连续区块
      let cid = int(calc.floor(k * (0.5 + 0.5 * calc.sin(t * 9 + r * 0.7) * calc.sin(t * 2.3))))
      cid = calc.max(0, calc.min(k - 1, cid))
      let x0 = 90 + i * 5.6; let x1 = x0 + 5.6
      draw.rect(P(u, x0, y0), P(u, x1, y1), fill: cols.at(calc.rem(cid, 8)), stroke: none)
    }
    txt(u, 82, (y0 + y1) / 2, str(k), size: 13pt, anchor: "east")
  }
  txt(u, 420, 626, "index", size: 16pt)
  txtr(u, 34, 320, "k", size: 16pt)
})
