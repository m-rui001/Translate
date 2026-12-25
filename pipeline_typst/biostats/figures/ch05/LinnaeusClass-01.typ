// 林奈分类阶元：Animalia 分支树（手写 CeTZ）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 9cm, height: 7.56cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt)
#let u = 9.0 / 883
#context canvas({
  bg(u, 883, 742)
  draw.rect((0, 0), (9, -7.56), fill: rgb("#4F764F"), stroke: none)
  let blk = rgb("#111111")
  // 根：Animalia
  txt(u, 478, 48, "Animalia", size: 30pt)
  ln(u, 478, 90, 478, 360, stroke: 7pt + blk)
  // 第二层：Chordata 与 Arthropoda
  ln(u, 214, 360, 655, 360, stroke: 7pt + blk)
  ln(u, 214, 360, 214, 440, stroke: 7pt + blk)
  ln(u, 655, 360, 655, 440, stroke: 7pt + blk)
  txt(u, 180, 320, "Chordata", size: 30pt)
  txt(u, 655, 320, "Arthropoda", size: 30pt)
  // 第三层：Vertebrata / Chelicerata
  ln(u, 140, 470, 288, 470, stroke: 7pt + blk)
  ln(u, 140, 470, 140, 680, stroke: 7pt + blk)
  ln(u, 288, 470, 288, 680, stroke: 7pt + blk)
  txt(u, 150, 450, "Vertebrata", size: 29pt)
  ln(u, 588, 470, 736, 470, stroke: 7pt + blk)
  ln(u, 588, 470, 588, 680, stroke: 7pt + blk)
  ln(u, 736, 470, 736, 680, stroke: 7pt + blk)
  txt(u, 650, 450, "Chelicerata", size: 28pt)
  // 叶节点
  txt(u, 140, 725, "Mammalia", size: 26pt)
  txt(u, 300, 725, "Pisces", size: 26pt)
  txt(u, 470, 725, "Merostomata", size: 25pt)
  txt(u, 745, 725, "Pycnogonida", size: 25pt)
})
