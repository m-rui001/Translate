// 图 J.9 日本 PSE 标志（A 类菱形、B 类圆形）与 VCCI 标志
#import "./_kit.typ": *
#fig(89, 209, 6.5, u => {
  let dk = rgb("#1a1a1a")
  // A 类：菱形框内 PSE
  let dia = ((44, 6), (78, 36), (44, 66), (10, 36))
  pl(u, (dia.at(0), dia.at(1), dia.at(2), dia.at(3), dia.at(0)), stroke: 1.6pt + dk)
  txt(u, 44, 26, "PS", size: 8pt)
  txt(u, 44, 42, "E", size: 8pt)
  // B 类：圆框
  circ(u, 44, 99, 29, stroke: 1.6pt + dk)
  txt(u, 44, 90, "PS", size: 8pt)
  txt(u, 44, 106, "E", size: 8pt)
  // VCCI 圆角矩形
  draw.rect(P(u, 14, 144), P(u, 74, 190), fill: white, stroke: (paint: dk, thickness: 1.6pt), radius: 6pt)
  txt(u, 44, 166, text(weight: "bold", size: 14pt, "VCCI"))
})
