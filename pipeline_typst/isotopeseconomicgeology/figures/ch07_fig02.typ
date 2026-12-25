// 图 7.2 εHf 图中影响 Hf 同位素特征的地质过程
#import "iso_lib.typ": *
#set page(width: 14cm, height: 14cm * 708 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 708
#let u = 14cm / W

#context canvas({
  bg(u, W, H)
  txt(u, 35, 300, [εHf], size: 14pt, weight: "bold")
  txt(u, 550, 678, [年龄 (Ma)], size: 15pt, weight: "bold")
  ln(u, 110, 30, 110, 600, w: 1.2pt); ln(u, 110, 600, 900, 600, w: 1.2pt)
  // 亏损地幔
  ln(u, 110, 20, 990, 330, c: black, w: 2pt, dash: "dashed")
  txt(u, 155, 45, [亏损地幔], size: 13pt, rot: 18deg)
  // CHUR
  ln(u, 110, 320, 990, 320, c: rgb("#d63a3a"), w: 2.5pt)
  txt(u, 125, 300, [CHUR], size: 12pt, c: rgb("#d63a3a"))
  // 灰色地壳带：先画斜带
  let band(x1, x2) = {
    let y1 = 600 - (x1 - 110) * 0.58
    let y2 = 600 - (x2 - 110) * 0.58
    pg(u, ((x1, y1), (x2, y2), (x2, y2 - 95), (x1, y1 - 95)), fill: rgb("#b0b0b0"), stroke: none, sw: 0pt)
  }
  band(110, 560); band(270, 850)
  // 新地壳加入
  ar(u, 665, 155, 560, 168, w: 1.2pt)
  lines(u, 680, 138, ([通过以下方式形成新地壳：], [地幔输入]), size: 11pt, lh: 18, anchor: "west")
  txt(u, 470, 230, [稳定地壳/内部重熔], size: 12pt, rot: -29deg)
  txt(u, 370, 465, [稳定地壳/内部重熔], size: 12pt, rot: -29deg)
  // t2, t1 虚线
  ln(u, 545, 145, 545, 600, c: black, w: 1.5pt, dash: "dotted")
  ln(u, 820, 225, 820, 600, c: black, w: 1.5pt, dash: "dotted")
  ar(u, 545, 250, 545, 415, w: 1pt); ar(u, 545, 445, 545, 590, w: 1pt)
  txt(u, 560, 400, [混合], size: 11pt, anchor: "west")
  txt(u, 535, 625, [t_2], size: 14pt); txt(u, 810, 625, [t_1], size: 14pt)
  for (v, x) in ((0, 110), (1000, 290), (2000, 500), (3000, 710), (4000, 900)) { ln(u, x, 600, x, 612, w: 0.8pt); txt(u, x, 625, str(v), size: 10pt) }
  // 右侧竖向双箭头
  ar(u, 930, 35, 930, 250, c: rgb("#888888"), w: 12pt)
  ar(u, 930, 245, 930, 30, c: rgb("#888888"), w: 12pt)
  txt(u, 930, 20, [放射成因], size: 12pt, c: rgb("#888888")); txt(u, 930, 0, [“初生”], size: 12pt, c: rgb("#888888"))
  ar(u, 930, 365, 930, 570, c: rgb("#888888"), w: 12pt)
  ar(u, 930, 570, 930, 360, c: rgb("#888888"), w: 12pt)
  txt(u, 930, 630, [非放射成因], size: 12pt, c: rgb("#888888")); txt(u, 930, 650, [“演化”], size: 12pt, c: rgb("#888888"))
})
