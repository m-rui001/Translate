// 图 J.11 瑞士符合性（CH）标志：椭圆内 CH 字样
#import "./_kit.typ": *
#fig(126, 78, 7.0, u => {
  let dk = rgb("#1a1a1a")
  let oval = range(0, 49).map(i => {
    let t = i / 48.0 * 2 * calc.pi
    (63 + 54 * calc.cos(t), 39 + 30 * calc.sin(t))
  })
  pl(u, oval, stroke: 1.8pt + dk)
  txt(u, 63, 40, text(weight: "bold", size: 22pt, "CH"), fill: dk)
})
