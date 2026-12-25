// 图 8.15 PD 组荷载—挠度曲线（PD1~PD8 与 D4，标注锈蚀损失）
#set page(width: 15.0cm, height: 9.3cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 9.3)
  let m = mapper(1.1, 0.95, 13.4, 5.4, (0, 35), (0, 120))
  axes(1.1, 0.95, 13.4, 5.4, xr: (0, 35), yr: (0, 120), xt: (0, 5, 10, 15, 20, 25, 30, 35), yt: (0, 20, 40, 60, 80, 100, 120),
       xl: [挠度（mm）], yl: [荷载（kN）], fs: 6.8pt, yl-pos: (0.4, 3.2))
  let data = (
    ("D4:0%", 120, 12, 31, ink),
    ("PD8:1.28%", 122, 11, 27, red),
    ("PD3:6.35%", 114, 10.5, 30, blue),
    ("PD4:9.82%", 116, 12, 27, green),
    ("PD7:35.89%", 88, 13.5, 26, orange),
    ("PD6:48.04%", 86, 15, 29, purple),
    ("PD5:55.10%", 70, 18, 33, teal),
    ("PD1:77.9%", 48, 22, 34, lblue),
    ("PD2:100%", 34, 25, 35, gray),
  )
  for (nm, lim, xp, xend, col) in data {
    let pts = ()
    for k in range(31) {
      let x = k * xend / 30
      let y = if x <= xp { lim * (1 - calc.exp(-x / 5.5)) / (1 - calc.exp(-xp / 5.5)) } else { lim * (1 - 0.45 * (x - xp) / (xend - xp)) }
      pts.push((x, y))
    }
    curry(m, pts, col: col, th: 0.95pt)
    let (ex, ey) = m(xend - 2, lim * 0.62)
    content((ex + 0.05, ey), anchor: "west", text(size: 5.6pt, fill: col, nm))
  }
})
