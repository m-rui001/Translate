// 图 11.47a 气体放电管（GDT）的电路符号（两电极与三电极）
#import "./_kit.typ": *
#fig(143, 80, 8.0, u => {
  let gc = rgb("#333333")
  let t = 1.1pt
  let y = 42.0
  // 左：两电极 GDT
  let cx = 46.0
  circ(u, cx, y, 20, stroke: 1.2pt + gc)
  ln(u, (cx, y - 42), (cx, y - 20), stroke: t + gc)
  ln(u, (cx, y + 20), (cx, y + 42), stroke: t + gc)
  // 内部两个相对箭头
  arr(u, (cx, y - 42), (cx, y - 8), col: gc, t: t, scale: 0.45)
  arr(u, (cx, y + 42), (cx, y + 8), col: gc, t: t, scale: 0.45)
  circ(u, cx + 10, y + 8, 2.5, fill: gc)
  // 右：三电极 GDT
  let ex = 112.0
  circ(u, ex, y, 20, stroke: 1.2pt + gc)
  ln(u, (ex, y - 42), (ex, y - 20), stroke: t + gc)
  ln(u, (ex, y + 20), (ex, y + 42), stroke: t + gc)
  ln(u, (ex - 42, y), (ex - 20, y), stroke: t + gc)
  arr(u, (ex, y - 42), (ex, y - 8), col: gc, t: t, scale: 0.45)
  arr(u, (ex, y + 42), (ex, y + 8), col: gc, t: t, scale: 0.45)
  circ(u, ex + 10, y + 8, 2.5, fill: gc)
})
