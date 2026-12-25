// 图 4.26 水听器阵列几何：(a)(b) 三阵元线列阵截面；(c)(d) 鱼体周围四水听器接收几何
#set page(width: 14cm, height: 8.50cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1054
#let H = 640
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let red = rgb("#d02020")
#let purple = rgb("#6a2a8a")
#let blue = rgb("#1f3fa8")

// 鱼体（椭圆 + 尾鳍 + 背鳍）
#let fish(cx, cy, s: 1.0, flip: false) = {
  let ell = ()
  for i in range(36) {
    let a = i * 10deg
    ell.push(P(cx + calc.cos(a) * 55 * s, cy + calc.sin(a) * 22 * s))
  }
  draw.line(..ell, close: true, fill: luma(205), stroke: 1.0pt + ink)
  // 眼
  draw.circle(P(cx + 36 * s, cy - 6 * s), radius: 3.5 * s * u, fill: ink, stroke: none)
  // 尾鳍
  draw.line(..(P(cx - 52 * s, cy), P(cx - 84 * s, cy - 20 * s), P(cx - 76 * s, cy), P(cx - 84 * s, cy + 20 * s)), close: true, fill: luma(190), stroke: 0.9pt + ink)
  // 背鳍
  draw.line(..(P(cx - 16 * s, cy - 21 * s), P(cx + 4 * s, cy - 36 * s), P(cx + 18 * s, cy - 20 * s)), close: true, fill: luma(190), stroke: 0.9pt + ink)
}

// 四水听器场景面板
#let scene(x0, y0, x1, y1, label, hydro-labels, fish-y: 0.68) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  draw.content(P(x0 + 18, y0 + 22), anchor: "west", text(size: 11pt, fill: ink)[#label])
  // 海面虚线与海底
  let ysea = y0 + 40
  let ybot = y1 - 34
  draw.line(P(x0 + 6, ysea), P(x1 - 6, ysea), stroke: (paint: blue, thickness: 0.8pt, dash: (5pt, 4pt)))
  draw.content(P(x0 + 30, ysea - 12), anchor: "west", text(size: 9.4pt, fill: ink)[海面])
  draw.line(P(x0 + 6, ybot), P(x1 - 6, ybot), stroke: 1.6pt + rgb("#7a5a3a"))
  draw.content(P(x0 + 30, ybot + 14), anchor: "west", text(size: 9.4pt, fill: ink)[海底])
  // 鱼（在中央偏上）
  let fx = (x0 + x1) / 2
  let fy = y0 + (y1 - y0) * fish-y
  fish(fx, fy, s: 0.82)
  // 四个水听器：左上 h1、右上 h2、左下 h3、右下 h4
  let hpos = ((fx - 130, fy - 55), (fx + 130, fy - 60), (fx - 105, fy + 62), (fx + 105, fy + 58))
  for (i, (hx, hy)) in hpos.enumerate() {
    draw.circle(P(hx, hy), radius: 9 * u, fill: ink, stroke: none)
    // 水听器到鱼中心的虚线
    draw.line(P(hx, hy), P(fx + (if calc.rem(i, 2) == 0 { -20 } else { 20 }), fy), stroke: (paint: purple, thickness: 0.6pt, dash: (3pt, 3pt)))
    draw.content(P(hx + (if calc.rem(i, 2) == 0 { -16 } else { 16 }), hy - 14), anchor: "center", text(size: 10pt, fill: ink)[#hydro-labels.at(i)])
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 左列 a) b)：三阵元线列阵 =====
  // a) 水平/竖直剖面（x-y 轴）
  draw.rect(P(20, 10), P(520, 310), fill: white, stroke: 0.8pt + ink)
  draw.content(P(40, 32), anchor: "west", text(size: 12pt, fill: ink)[a)])
  // 坐标轴
  draw.line(P(90, 280), P(90, 50), stroke: 0.8pt + ink)
  draw.line(P(90, 280), P(430, 280), stroke: 0.8pt + ink)
  draw.content(P(70, 50), anchor: "east", text(size: 9pt, fill: ink)[y])
  draw.content(P(430, 296), anchor: "center", text(size: 9pt, fill: ink)[x])
  // 阵元 m1,m2,m3：水平排布
  for (i, x) in (160, 260, 360).enumerate() {
    draw.circle(P(x, 250), radius: 10 * u, fill: ink, stroke: none)
    draw.content(P(x, 274), anchor: "center", text(size: 9.4pt, fill: ink)[m#(i + 1)])
  }
  // 与水平方向夹角 θ
  draw.line(P(160, 250), P(430, 250), stroke: (paint: luma(130), thickness: 0.6pt, dash: (4pt, 3pt)))
  draw.line(P(160, 250), P(400, 140), stroke: 0.8pt + purple)
  let arc = range(11).map(i => {
    let a = i * 4deg
    P(160 + calc.cos(a) * 70, 250 - calc.sin(a) * 70)
  })
  draw.line(..arc, stroke: 0.7pt + ink)
  draw.content(P(250, 200), anchor: "west", text(size: 10pt, fill: ink)[θ])

  // b) 倾斜线列阵
  draw.rect(P(535, 10), P(1035, 310), fill: white, stroke: 0.8pt + ink)
  draw.content(P(555, 32), anchor: "west", text(size: 12pt, fill: ink)[b)])
  draw.line(P(605, 280), P(605, 50), stroke: 0.8pt + ink)
  draw.line(P(605, 280), P(945, 280), stroke: 0.8pt + ink)
  draw.content(P(585, 50), anchor: "east", text(size: 9pt, fill: ink)[y])
  draw.content(P(945, 296), anchor: "center", text(size: 9pt, fill: ink)[x])
  let mpts = ((680, 235), (770, 200), (860, 165))
  for (i, (x, y)) in mpts.enumerate() {
    draw.circle(P(x, y), radius: 10 * u, fill: ink, stroke: none)
    draw.content(P(x + 16, y + 6), anchor: "west", text(size: 9.4pt, fill: ink)[m#(i + 1)])
  }
  // 阵线
  draw.line(P(635, 252), P(905, 148), stroke: 0.9pt + ink)
  // 仰角/方位角弧
  draw.line(P(680, 235), P(940, 235), stroke: (paint: luma(130), thickness: 0.6pt, dash: (4pt, 3pt)))
  draw.line(P(680, 235), P(900, 175), stroke: 0.8pt + purple)
  draw.content(P(820, 226), anchor: "west", text(size: 10pt, fill: ink)[α])

  // ===== 右列 c) d) =====
  scene(20, 325, 520, 630, "c)", ("h1", "h2", "h3", "h4"))
  scene(535, 325, 1035, 630, "d)", ("h5", "h6", "h7", "h8"), fish-y: 0.40)
})
