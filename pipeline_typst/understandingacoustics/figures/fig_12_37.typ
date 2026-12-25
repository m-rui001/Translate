// 图 12.37 圆形活塞轴线上声压幅值随 z/a 变化：精确解（实线）与远场近似（光滑曲线），ka=2π, 4π, 8π
#set page(width: 14cm, height: 11.18cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1018
#let H = 813
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let gridc = luma(130)

// 面板参数：顶行、底行、ka/π
#let panels = ((6, 227, 2), (295, 517, 4), (583, 807, 8))
// 坐标映射：x 0..10 → 左 8，右 1008；y 0..2 每面板独立
#let gx(v) = 8 + 1000 * v / 10

// 精确轴上声压：|sin((ka/2)(sqrt(z²+1)-z))|
#let exact(z, kap) = {
  let ka = kap * calc.pi
  calc.abs(calc.sin((ka / 2) * (calc.sqrt(z * z + 1) - z)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  for pi in range(3) {
    let (yt, yb, kap) = panels.at(pi)
    let gy(v) = yb - (yb - yt) * v / 2
    // 边框
    draw.rect(P(8, yt), P(1008, yb), stroke: 0.8pt + ink)
    // 水平虚线网格（每 0.5）
    for k in range(1, 4) {
      let yy = gy(k * 0.5)
      // 用分段线实现虚线
      for j in range(50) {
        let x0 = 8 + j * 20
        draw.line(P(x0, yy), P(x0 + 12, yy), stroke: 0.7pt + gridc)
      }
    }
    // 竖直虚线网格（每 1）
    for k in range(1, 10) {
      let xx = gx(k)
      for j in range(11) {
        let y0 = yt + j * 20
        if y0 < yb { draw.line(P(xx, y0), P(xx, calc.min(yb, y0 + 12)), stroke: 0.7pt + gridc) }
      }
    }
    // x 刻度数字
    for k in range(11) {
      draw.content(P(gx(k), yb + 12), anchor: "center", text(size: 8pt)[#k])
    }
    // 远场近似曲线：ka/(4z)
    let ff = range(240).map(i => {
      let z = 0.25 + 9.75 * i / 239
      let v = (kap * calc.pi) / (4 * z)
      P(gx(z), gy(calc.min(2.0, v)))
    })
    draw.line(..ff, stroke: 1.4pt + ink)
    // 精确曲线
    let ex = range(800).map(i => {
      let z = 10 * i / 799
      P(gx(z), gy(exact(z, kap)))
    })
    draw.line(..ex, stroke: 1.4pt + ink)
    // ka 标注
    draw.content(P(930, yt + 26), anchor: "center", text(size: 11pt)[$k a = #kap pi$])
  }
  // 说明文字与箭头（第一面板）
  draw.content(P(265, 78), anchor: "center", text(size: 10.5pt)[远场近似])
  draw.line(P(178, 100), P(118, 125), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
})
