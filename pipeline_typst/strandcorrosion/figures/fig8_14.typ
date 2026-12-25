// 图 8.14 PD 组荷载—裂缝宽度曲线（PD1~PD8 与 D4 对比，标注锈蚀损失）
#set page(width: 15.0cm, height: 9.3cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 9.3)
  let m = mapper(1.1, 0.95, 13.6, 5.5, (0, 4), (0, 120))
  axes(1.1, 0.95, 13.6, 5.5, xr: (0, 4), yr: (0, 120), xt: (0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0), yt: (0, 20, 40, 60, 80, 100, 120),
       xl: [裂缝宽度（mm）], yl: [荷载（kN）], fs: 6.8pt, yl-pos: (0.35, 3.2))
  let data = (
    ("D4:0%", 118, 3.0, ink),
    ("PD8:1.28%", 120, 1.7, red),
    ("PD3:6.35%", 112, 2.5, blue),
    ("PD4:9.82%", 118, 2.3, green),
    ("PD7:35.89%", 86, 2.9, orange),
    ("PD6:48.04%", 84, 2.35, purple),
    ("PD5:55.10%", 68, 3.6, teal),
    ("PD1:77.9%", 46, 3.55, lblue),
    ("PD2:100%", 32, 3.1, gray),
  )
  for (nm, lim, xmax, col) in data {
    let pts = ()
    for k in range(26) {
      let x = k * xmax / 25
      let y = lim * (0.28 + 0.72 * calc.pow(x / xmax, 0.75))
      pts.push((x, y))
    }
    curry(m, pts, col: col, th: 0.95pt)
    let (ex, ey) = m(xmax, lim)
    content((ex + 0.05, ey + 0.08), anchor: "west", text(size: 5.6pt, fill: col, nm))
  }
})
