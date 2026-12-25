// 图 2.54 —— 四位受试者的代码行比例与代码量（断轴横轴）
// 原图：figures/2.54.png（755×773）
// 说明：横轴前半为“千”（0—1000），后半为“百万”（0—1000），中间断开；
// 红色“+”为观测，蓝线为拟合曲线，绿线为前半段拟合。
#import "hug13_kit.typ": *

#fig(755, 773, wcm: 11.0, (u, P) => {
  // 单面板：ox 为面板左边界，ytop 为 1.0 刻度 y，ybot 为 0 刻度 y
  let panel(ox, ytop, ybot, title, curve-pts, scatter-n, scatter-seed, weak-left: true) = {
    let Y(v) = ybot - v * (ybot - ytop)
    let XL(v) = ox + 18 + v / 1000 * 112
    let XR(v) = ox + 172 + v / 1000 * 112
    // 坐标轴
    line(u, ((ox + 18, ytop - 10), (ox + 18, ybot)), color: ink, w: 1.4pt)
    line(u, ((ox + 18, ybot), (ox + 130, ybot)), color: ink, w: 1.4pt)
    line(u, ((ox + 160, ybot), (ox + 290, ybot)), color: ink, w: 1.4pt)
    // 断轴斜线
    line(u, ((ox + 126, ybot + 5), (ox + 132, ybot - 5)), color: ink, w: 1.2pt)
    line(u, ((ox + 130, ybot + 5), (ox + 136, ybot - 5)), color: ink, w: 1.2pt)
    line(u, ((ox + 156, ybot + 5), (ox + 162, ybot - 5)), color: ink, w: 1.2pt)
    line(u, ((ox + 160, ybot + 5), (ox + 166, ybot - 5)), color: ink, w: 1.2pt)
    // 刻度与标签
    txt(u, ox + 18, ybot + 38, [0], size: 8.5pt)
    txt(u, ox + 18 + 56, ybot + 38, [500], size: 8.5pt)
    txt(u, ox + 18 + 72, ybot + 38, [千], size: 9.75pt)
    txt(u, ox + 172, ybot + 38, [0], size: 8.5pt)
    txt(u, ox + 172 + 56, ybot + 38, [500], size: 8.5pt)
    txt(u, ox + 172 + 88, ybot + 38, [百万], size: 9.75pt)
    for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
      line(u, ((ox + 18, Y(v)), (ox + 26, Y(v))), color: ink, w: 1.2pt)
      txt(u, ox + 12, Y(v), if v == 0.0 { "0.0" } else { str(v) }, size: 9.12pt, anchor: "east")
    }
    txt(u, ox + 95, ytop - 18, title, size: 10.38pt)
    // 弱拟合绿线（前半段）
    if weak-left {
      curve(u, t => (XL(t), Y(0.04 + 0.26 * t / 1000 + 0.035 * calc.sin(t / 90))), 0, 1000, n: 60, color: rgb("#00e000"), w: 1.6pt)
    }
    // 蓝色拟合曲线（后半段为主，前段接近 0）
    let pts = curve-pts
    line(u, pts.map(p => (XR(p.at(0)), Y(p.at(1)))), color: blue, w: 1.8pt)
    line(u, ((XL(0), Y(pts.at(0).at(1))), (XR(pts.at(0).at(0)), Y(pts.at(0).at(1)))), color: blue, w: 1.6pt)
    // 红色散点（左段与右段）
    for i in range(scatter-n) {
      let t = i / (scatter-n - 1)
      let a = calc.sin(i * 1.37 + scatter-seed * 1.9)
      let b = calc.cos(i * 0.71 + scatter-seed * 0.7)
      // 左段
      let lx = t * 1000
      let ly = 0.03 + 0.25 * t + 0.04 * a
      if ly > 0.02 and ly < 0.38 {
        mark(u, "plus", XL(lx), Y(ly), s: 5.5, color: rgb("#d04040"), w: 1.5pt)
      }
      // 右段：围绕蓝色曲线
      let rx = t * 1000
      let ry = 0.10 + 0.78 * calc.pow(rx / 1000, 0.75) + 0.11 * a * (1 - 0.4 * t) + 0.05 * b
      if ry > 0.02 and ry < 0.92 {
        mark(u, "plus", XR(rx), Y(ry), s: 5.5, color: rgb("#d04040"), w: 1.5pt)
      }
    }
  }

  // 各受试者蓝色曲线锚点（右段 0—1000 百万，对应纵值）
  panel(55, 35, 350, [受试者 5], ((0, 0.01), (80, 0.08), (200, 0.26), (400, 0.52), (600, 0.68), (1000, 0.88)), 46, 1)
  panel(420, 35, 350, [受试者 147], ((0, 0.16), (100, 0.20), (300, 0.26), (500, 0.42), (1000, 0.88)), 52, 2)
  panel(55, 425, 735, [受试者 45], ((0, 0.32), (80, 0.55), (250, 0.64), (500, 0.74), (1000, 0.88)), 50, 3, weak-left: true)
  panel(420, 425, 735, [受试者 155], ((0, 0.22), (80, 0.62), (300, 0.78), (600, 0.82), (1000, 0.86)), 50, 4, weak-left: true)

  // 左侧纵轴标题
  txt(u, 24, 390, [代码行比例], size: 11pt, rot: -90deg)
})
