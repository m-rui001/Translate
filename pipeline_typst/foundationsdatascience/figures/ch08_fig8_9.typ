// 图 8.9：广度优先搜索中的未访问集合 U、frontier F 与已完全探索顶点集 E
#set page(width: 15cm, height: 6.48cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1198.0
#let PH = 518.0
#let u = 15cm / PW
#let P(x, y) = (x * u, -y * u)

// 采样绘制椭圆
#let ell(cx, cy, rx, ry) = {
  let pts = range(0, 65).map(i => {
    let t = i / 64 * 2 * calc.pi
    P(cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  draw.line(..pts, close: true, stroke: 1.2pt, fill: white)
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 上方椭圆 U：unvisited vertices
  ell(435, 75, 325, 85)
  draw.content(P(450, 75), anchor: "center", text(size: 16pt)[未访问顶点])
  draw.content(P(45, 75), anchor: "center", text(size: 17pt)[$U$])

  // 下方 frontier 椭圆 F
  ell(730, 330, 125, 48)
  draw.content(P(730, 330), anchor: "center", text(size: 15pt)[前沿])
  draw.content(P(875, 330), anchor: "center", text(size: 17pt)[$F$])

  // 从 U 到 F 的多条灰线
  let from-u = ((340, 135), (390, 150), (450, 160), (520, 160), (580, 150), (610, 140))
  let to-f = ((700, 288), (720, 288), (730, 288), (745, 288), (760, 288), (780, 288))
  for i in range(from-u.len()) {
    draw.line(P(..from-u.at(i)), P(..to-f.at(i)), stroke: 0.8pt + rgb("#999999"))
  }
  for p in ((380, 148), (490, 160), (560, 155), (620, 132)) {
    draw.line(P(..p), P(775, 288), stroke: 0.8pt + rgb("#999999"))
  }

  // 左侧 E 与 4 个已探索顶点圆
  draw.content(P(45, 330), anchor: "center", text(size: 17pt)[$E$])
  let e-circles = ((140, 320), (245, 320), (355, 320), (480, 320))
  for c in e-circles {
    draw.circle(P(..c), radius: 38 * u, fill: white, stroke: 1.2pt)
  }
  // 圆到 frontier 的灰线
  for c in e-circles {
    draw.line(P(c.at(0) + 38, c.at(1)), P(708, 322), stroke: 0.8pt + rgb("#999999"))
  }

  // 花括号与说明
  draw.line(P(95, 415), P(105, 435), P(280, 435), P(290, 420), P(300, 435), P(500, 435), P(520, 415), stroke: 2.2pt)
  draw.content(P(300, 475), anchor: "center", text(size: 13pt)[
    已完全探索的 \
    顶点集
  ])

  // 斜箭头与右侧说明
  draw.line(P(760, 440), P(535, 360), stroke: 1.4pt, mark: (end: "stealth", fill: black, scale: 0.7))
  draw.content(P(975, 450), anchor: "center", text(size: 14pt)[
    正在探索的连通分量中 \
    已完全探索的顶点
  ])
})
