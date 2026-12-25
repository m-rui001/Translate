// 图 6.8 不同腐蚀损失下的黏结强度（循环加载荷载—挠度滞回曲线）：a Group A；b Group B
#set page(width: 14.5cm, height: 8.8cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 8.8)
  let panel(x0, tag, names, cols) = {
    let m = mapper(x0, 0.9, 6.3, 6.0, (0, 30), (0, 50))
    axes(x0, 0.9, 6.3, 6.0, xr: (0, 30), yr: (0, 50), xt: (0, 5, 10, 15, 20, 25, 30), yt: (0, 10, 20, 30, 40, 50),
         xl: [挠度/mm], yl: [荷载/kN], fs: 6.2pt, yl-pos: (x0 - 0.55, 3.9))
    for (i, nm) in names.enumerate() {
      let lim = 44 - i * 5
      let xmax = 27 - i * 2.5
      let col = cols.at(i)
      // 外包骨架线
      let sk = ((0, 0), (xmax * 0.25, lim * 0.48), (xmax * 0.55, lim * 0.82), (xmax * 0.8, lim * 0.96), (xmax, lim))
      curry(m, sk, col: col, th: 0.9pt)
      // 内部滞回环（3 个）
      for r in range(3) {
        let f = 0.55 + r * 0.17
        let xm = xmax * f
        let ym = lim * f
        let up = ((0, 0), (xm * 0.4, ym * 0.76), (xm * 0.78, ym * 0.93), (xm, ym))
        let dn = ((xm, ym), (xm * 0.7, ym * 0.84), (xm * 0.35, ym * 0.52), (0.4, 0.6))
        curry(m, up, col: col, th: 0.7pt)
        curry(m, dn, col: col, th: 0.7pt, dash: "dashed")
      }
      // 数据点
      for k in range(6) {
        let xx = xmax * (0.18 + k * 0.15)
        let yy = lim * (0.36 + k * 0.12)
        circle(m(xx, yy), radius: 0.04, fill: col, stroke: none)
      }
      content((m(xmax * 0.82, lim * 0.86).at(0), m(xmax * 0.82, lim * 0.86).at(1)), anchor: "west", text(size: 6.2pt, fill: col, nm))
    }
    lbl(x0 + 3.15, 0.1, [（#tag）#if tag == "a" [A 组] else [B 组]], size: 9pt)
  }
  panel(0.95, "a", ("PA0", "PA1", "PA2", "PA3"), (orange, blue, red, ink))
  panel(8.15, "b", ("PB0", "PB1", "PB2", "PB3"), (orange, blue, red, ink))
})
