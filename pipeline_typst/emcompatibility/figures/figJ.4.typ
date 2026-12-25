// 图 J.4 中国强制性产品认证标志（CCC）
#import "./_kit.typ": *
#fig(143, 113, 7.0, u => {
  let dk = rgb("#1a1a1a")
  // 椭圆外框
  let oval = range(0, 49).map(i => {
    let t = i / 48.0 * 2 * calc.pi
    (71 + 46 * calc.cos(t), 56 + 31 * calc.sin(t))
  })
  pl(u, oval, stroke: 2.2pt + dk)
  // 三个 C 形弧（粗弧）
  for i in range(0, 3) {
    let cx = 52 + i * 18
    draw.arc(P(u, cx, 57), anchor: "origin", start: 45deg, stop: 315deg, radius: 17 * u, stroke: 5.0pt + dk)
  }
})
