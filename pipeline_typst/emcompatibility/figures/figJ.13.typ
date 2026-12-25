// 图 J.13 土耳其 TSE 符合性标志：红色菱形框与 TSE 字样
#import "./_kit.typ": *
#fig(191, 124, 8.0, u => {
  let red = rgb("#d42a24")
  let dia = ((95, 8), (182, 62), (95, 116), (8, 62))
  pl(u, (dia.at(0), dia.at(1), dia.at(2), dia.at(3), dia.at(0)), stroke: 3.0pt + red)
  txt(u, 95, 64, text(weight: "bold", size: 24pt, "TSE"), fill: red)
})
