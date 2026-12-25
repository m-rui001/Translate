// 图 J.6 CE 符合性标志（两个圆弧 C、E 构成）
#import "./_kit.typ": *
#fig(121, 89, 7.5, u => {
  let dk = rgb("#1a1a1a")
  draw.arc((32, 46), start: 48deg, stop: 312deg, radius: 22, stroke: 7.5pt + dk)
  draw.arc((68, 46), start: 48deg, stop: 312deg, radius: 22, stroke: 7.5pt + dk)
  pl(u, ((68, 46), (94, 46)), stroke: 7.5pt + dk)
})
