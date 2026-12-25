// 原图 fig7-1.png：民主国家与专制国家平均不平等随时间的变化（1990–2017）
#set page(width: 15cm, height: 15 * 726 / 1144 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1144
#let H = 726
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)

#let X0 = 148.0; #let X1 = 1114.0
#let Y0 = 42.0; #let Y1 = 606.0
#let xp(yr) = X0 + (yr - 1990) / 27 * (X1 - X0)
#let yp(v) = Y1 - (v - 0.30) / 0.30 * (Y1 - Y0)

// 年度数据（29 个年份）
#let dem = (0.400, 0.402, 0.404, 0.406, 0.408, 0.410, 0.412, 0.414, 0.416, 0.418, 0.420, 0.422, 0.424, 0.428, 0.434, 0.440, 0.446, 0.452, 0.458, 0.464, 0.470, 0.477, 0.485, 0.494, 0.502, 0.510, 0.518, 0.524, 0.530)
#let aut = (0.531, 0.530, 0.529, 0.528, 0.527, 0.526, 0.525, 0.524, 0.523, 0.522, 0.521, 0.520, 0.519, 0.518, 0.517, 0.516, 0.515, 0.514, 0.513, 0.512, 0.511, 0.510, 0.509, 0.508, 0.507, 0.506, 0.505, 0.504, 0.503)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.line(P(X0, Y0), P(X1, Y0), P(X1, Y1), P(X0, Y1), close: true, stroke: 0.8pt + black)

  // 纵轴
  for v in range(0, 7) {
    let val = 0.30 + v * 0.05
    draw.line(P(X0 - 8, yp(val)), P(X0, yp(val)), stroke: 0.6pt + black)
    draw.content(P(X0 - 12, yp(val)), text(size: 8.4pt, fill: black, str(calc.round(val, digits: 2))), anchor: "east")
  }
  // 横轴
  for yr in (1990, 2000, 2010) {
    draw.line(P(xp(yr), Y1), P(xp(yr), Y1 + 8), stroke: 0.6pt + black)
    draw.content(P(xp(yr), Y1 + 22), text(size: 8.4pt, fill: black, str(yr)), anchor: "center")
  }
  draw.content(P((X0 + X1) / 2, 672), text(size: 9.5pt, fill: black, "年份"), anchor: "center")
  draw.content(P(52, 325), text(size: 9.5pt, fill: black, rotate(-90deg, reflow: true)[不平等（均值）]), anchor: "center")

  // 专制（灰色虚线 + 方块）
  let p-aut = range(0, 29).map(i => P(xp(1990 + i), yp(aut.at(i))))
  draw.line(..p-aut, stroke: (paint: luma(120), thickness: 1.1pt, dash: (4pt, 3pt)))
  for i in range(0, 29) {
    let x = xp(1990 + i); let y = yp(aut.at(i))
    if calc.rem(i, 2) == 0 {
      draw.line(P(x - 3.6, y - 3.6), P(x + 3.6, y - 3.6), P(x + 3.6, y + 3.6), P(x - 3.6, y + 3.6), close: true, fill: luma(120), stroke: none)
    }
  }
  // 民主（黑色实线 + 圆点）
  let p-dem = range(0, 29).map(i => P(xp(1990 + i), yp(dem.at(i))))
  draw.line(..p-dem, stroke: 1.3pt + black)
  for i in range(0, 29) {
    draw.circle(P(xp(1990 + i), yp(dem.at(i))), radius: 3.8 * u, fill: black, stroke: none)
  }

  // 图例
  draw.content(P(1010, 68), text(size: 8.6pt, fill: black, "政体类型"), anchor: "center")
  draw.line(P(990, 102), P(1042, 102), stroke: 1.3pt + black)
  draw.circle(P(1016, 102), radius: 3.8 * u, fill: black, stroke: none)
  draw.content(P(1054, 102), text(size: 8.6pt, fill: black, "民主"), anchor: "west")
  draw.line(P(990, 140), P(1042, 140), stroke: (paint: luma(120), thickness: 1.1pt, dash: (4pt, 3pt)))
  draw.line(P(1013, 136.5), P(1019, 136.5), P(1019, 143.5), P(1013, 143.5), close: true, fill: luma(120), stroke: none)
  draw.content(P(1054, 140), text(size: 8.6pt, fill: black, "专制"), anchor: "west")
})
