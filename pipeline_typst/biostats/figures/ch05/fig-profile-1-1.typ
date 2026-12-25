// FastQC 质量得分剖面（Forward 方向，双样本分面，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8cm, height: 11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let u = 8.0 / 640
// 单个样本分面
#let panel(u, x0, y0, name, reads) = {
  draw.rect(P(u, x0, y0), P(u, x0 + 255, y0 + 800), fill: white, stroke: 0.8pt + black)
  draw.rect(P(u, x0, y0), P(u, x0 + 255, y0 + 26), fill: rgb("#D9D9D9"), stroke: 0.8pt + black)
  txt(u, x0 + 4, y0 + 9, name, size: 8pt, anchor: "west")
  // 灰色背景质量分布块
  for c in range(0, 84) {
    let xc = x0 + 8 + c * 2.9
    for q in range(0, 9) {
      let qq = q * 4.4 + 12
      let g = 0.86 + 0.07 * calc.sin(c * 0.4 + q * 1.7)
      draw.rect(P(u, xc, y0 + 800 - (qq - 10) * 20), P(u, xc + 2.4, y0 + 800 - (qq + 3.5 - 10) * 20), fill: rgb("#EDEDED").transparentize(40%), stroke: none)
    }
  }
  // 绿色中位数质量线
  let gpts = ()
  for c in range(0, 84) {
    let xc = x0 + 8 + c * 2.9
    let q = 33 + 3.5 * calc.sin(c * 0.35) + 2.2 * calc.sin(c * 1.3) - if c > 78 { (c - 78) * 1.2 } else { 0 }
    gpts.push((xc, y0 + 800 - (q - 10) * 20))
  }
  pl(u, gpts, stroke: 1.2pt + rgb("#35B779"))
  // 橙色虚线（下四分位质量）
  let opts = ()
  for c in range(0, 84) {
    let xc = x0 + 8 + c * 2.9
    let q = 35 + 2.5 * calc.sin(c * 0.5 + 1) - if c > 76 { (c - 76) * 2.0 } else { 0 }
    opts.push((xc, y0 + 800 - (q - 10) * 20))
  }
  pl(u, opts, stroke: (paint: rgb("#F8961E"), thickness: 1pt, dash: "dashed"))
  // 红色 100% 与 0% 参考线
  pl(u, ((x0 + 8, y0 + 600), (x0 + 250, y0 + 600)), stroke: 0.8pt + rgb("#E41A1C"))
  pl(u, ((x0 + 8, y0 + 760), (x0 + 250, y0 + 760)), stroke: 0.5pt + rgb("#E41A1C55"))
  txt(u, x0 + 8, y0 + 768, "Reads: " + reads, size: 9pt, fill: rgb("#E41A1C"))
  // 坐标轴
  txt(u, x0 - 8, y0 + 100, "40", size: 7pt, anchor: "east")
  txt(u, x0 - 8, y0 + 350, "30", size: 7pt, anchor: "east")
  txt(u, x0 - 8, y0 + 600, "20", size: 7pt, anchor: "east")
  txt(u, x0 - 8, y0 + 700, "10", size: 7pt, anchor: "east")
  txt(u, x0 - 8, y0 + 795, "0", size: 7pt, anchor: "east")
  for (t, lab) in ((0, "0"), (50, "50"), (100, "100"), (150, "150"), (200, "200"), (250, "250")) {
    txt(u, x0 + 10 + t * 0.96, y0 + 822, lab, size: 7pt)
  }
  txt(u, x0 + 128, y0 + 848, "Cycle", size: 10pt)
}
#context canvas({
  bg(u, 640, 880)
  txt(u, 65, 8, "Forward", size: 15pt)
  panel(u, 80, 60, "D0_S188_L001_R1_001.fa", "7793")
  panel(u, 350, 60, "D1_S189_L001_R1_001.fa", "5869")
  txtr(u, 62, 480, "Quality Score", size: 11pt)
  txt(u, 620, 670, "100%", size: 8pt, fill: rgb("#E41A1C"))
  txt(u, 620, 820, "0%", size: 8pt, fill: rgb("#E41A1C"))
})
