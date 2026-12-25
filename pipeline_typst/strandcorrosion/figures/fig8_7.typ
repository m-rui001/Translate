// 图 8.7 D 组荷载—挠度曲线（D1~D5，含开裂点与屈服点）
#set page(width: 15.0cm, height: 10.1cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 10.1)
  let m = mapper(1.1, 0.95, 9.4, 5.7, (0, 35), (0, 140))
  axes(1.1, 0.95, 9.4, 5.7, xr: (0, 35), yr: (0, 140), xt: (0, 5, 10, 15, 20, 25, 30, 35), yt: (0, 20, 40, 60, 80, 100, 120, 140),
       xl: [挠度（mm）], yl: [荷载（kN）], fs: 6.8pt, yl-pos: (0.4, 3.35))
  // D1~D5 曲线：加载—峰值—卸载/下降段
  let curves = (
    ("D1", 125, 19, 34, ink),
    ("D2", 90, 22, 33, blue),
    ("D3", 120, 18, 29, red),
    ("D4", 118, 22, 30, orange),
    ("D5", 128, 17, 32, green),
  )
  for (nm, lim, xp, xend, col) in curves {
    let pts = ()
    for k in range(30) {
      let x = k * xend / 29
      let y = if x <= xp { lim * (1 - calc.exp(-x / 6.0)) / (1 - calc.exp(-xp / 6.0)) } else { lim * (1 - 0.55 * (x - xp) / (xend - xp)) }
      pts.push((x, y))
    }
    curry(m, pts, col: col, th: 1.0pt)
    let (ex, ey) = m(xend, lim * 0.45)
    content((ex + 0.05, ey), anchor: "west", text(size: 6.2pt, fill: col, nm))
  }
  // 屈服点与开裂点注释
  let (px, py) = m(11.5, 92)
  circle((px, py), radius: 0.06, fill: ink)
  arrow((px + 0.9, py + 0.5), (px + 0.15, py + 0.1), th: 0.55pt)
  content((px + 0.95, py + 0.55), anchor: "west", text(size: 6.4pt, [屈服点]))
  let (qx, qy) = m(3.8, 58)
  circle((qx, qy), radius: 0.06, fill: ink)
  arrow((qx - 0.15, qy - 0.55), (qx - 0.03, qy - 0.12), th: 0.55pt)
  content((qx - 0.2, qy - 0.62), anchor: "east", text(size: 6.4pt, [开裂点]))
})
