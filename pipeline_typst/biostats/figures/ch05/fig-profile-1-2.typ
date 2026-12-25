// FastQC 质量得分剖面（Reverse 方向，双样本分面，手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 8cm, height: 11cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt)
#let u = 8.0 / 640
#let panel(u, x0, y0, name, reads) = {
  draw.rect(P(u, x0, y0), P(u, x0 + 255, y0 + 800), fill: white, stroke: 0.8pt + black)
  draw.rect(P(u, x0, y0), P(u, x0 + 255, y0 + 26), fill: rgb("#D9D9D9"), stroke: 0.8pt + black)
  txt(u, x0 + 4, y0 + 9, name, size: 8pt, anchor: "west")
  for c in range(0, 84) {
    let xc = x0 + 8 + c * 2.9
    for q in range(0, 9) {
      let qq = q * 4.4 + 12
      draw.rect(P(u, xc, y0 + 800 - (qq - 10) * 20), P(u, xc + 2.4, y0 + 800 - (qq + 3.5 - 10) * 20), fill: rgb("#EDEDED").transparentize(40%), stroke: none)
    }
  }
  let gpts = ()
  for c in range(0, 84) {
    let xc = x0 + 8 + c * 2.9
    let q = 36 + 3.0 * calc.sin(c * 0.5) - if c > 55 { (c - 55) * 0.55 + 4.5 * calc.sin(c * 1.9) } else { 0 }
    gpts.push((xc, y0 + 800 - (q - 10) * 20))
  }
  pl(u, gpts, stroke: 1.2pt + rgb("#35B779"))
  let opts = ()
  for c in range(0, 84) {
    let xc = x0 + 8 + c * 2.9
    let q = 38 + 2.5 * calc.sin(c * 0.7 + 1) - if c > 55 { (c - 55) * 0.72 + 6.5 * calc.sin(c * 2.3) } else { 0 }
    opts.push((xc, y0 + 800 - (q - 10) * 20))
  }
  pl(u, opts, stroke: (paint: rgb("#F8961E"), thickness: 1pt, dash: "dashed"))
  pl(u, ((x0 + 8, y0 + 600), (x0 + 250, y0 + 600)), stroke: 0.8pt + rgb("#E41A1C"))
  txt(u, x0 + 8, y0 + 768, "Reads: " + reads, size: 9pt, fill: rgb("#E41A1C"))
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
  txt(u, 65, 8, "Reverse", size: 15pt)
  panel(u, 80, 60, "D0_S188_L001_R2_001.fa", "7793")
  panel(u, 350, 60, "D1_S189_L001_R2_001.fa", "5869")
  txtr(u, 62, 480, "Quality Score", size: 11pt)
  txt(u, 620, 670, "100%", size: 8pt, fill: rgb("#E41A1C"))
  txt(u, 620, 820, "0%", size: 8pt, fill: rgb("#E41A1C"))
})
