// 图 5.2 内禀增长率 r 与平衡丰度 K 的关系（(a)(b)(c) 三面板线性关系图）
// 原图 1377×1330 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1377
#let PH = 1330
#let W = 14cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

#let blue = rgb("#2B3C8C")
#let red = rgb("#C8281E")

// 绘制一个面板：ox, oy 原点；pw 宽；ph 高（y 范围 -4..4）
#let panel(ox, oy, pw, ph, lines, sym: "", label: "(a)") = {
  let yOf(v) = oy - ph * (v + 4) / 8
  let xOf(v) = ox + pw * v / 200
  // 坐标轴
  draw.line(P(ox, oy - ph), P(ox, oy), stroke: 2.2pt + rgb("#111111"))
  draw.line(P(ox, oy), P(ox + pw, oy), stroke: 2.2pt + rgb("#111111"))
  // y 刻度
  for v in (-4, -2, 0, 2, 4) {
    let y = yOf(v)
    if v != 0 {
      draw.line(P(ox - 10, y), P(ox, y), stroke: 1.4pt + rgb("#111111"))
    }
    draw.content(P(ox - 28, y), anchor: "east",
      text(size: 12.6pt)[#if v == -4 { "−4" } else if v == -2 { "−2" } else if v == 0 { "0" } else { str(v) }])
  }
  // y=0 虚线
  draw.line(P(ox, yOf(0)), P(ox + pw, yOf(0)),
    stroke: (paint: rgb("#111111"), thickness: 1.8pt, dash: "dashed"))
  // x 刻度 0..200
  for v in (0, 50, 100, 150, 200) {
    let x = xOf(v)
    draw.line(P(x, oy), P(x, oy + 8), stroke: 1.4pt + rgb("#111111"))
    draw.content(P(x, oy + 18), anchor: "north", text(size: 12.6pt)[#v])
  }
  // 每条线：(r, color, K)  r 为截距（正），线过 (K,0)
  for (r, col, K) in lines {
    // 从 (0, r) 到 (200, r - r*200/K)
    let y0 = yOf(r)
    let y1 = yOf(r - r * 200 / K)
    let x1 = xOf(200)
    // 裁剪到 y >= -4
    let slope = r / K
    let xEnd = 200
    let yEnd = r - slope * xEnd
    if yEnd < -4 {
      xEnd = (r + 4) / slope
      yEnd = -4
    }
    draw.line(P(ox, y0), P(xOf(xEnd), yOf(yEnd)), stroke: 2.4pt + col)
    // K 圆点（y=0）
    draw.circle(P(xOf(K), yOf(0)), radius: 9 * u, fill: rgb("#111111"), stroke: none)
    // K 竖直点线
    draw.line(P(xOf(K), yOf(0)), P(xOf(K), oy),
      stroke: (paint: rgb("#222222"), thickness: 1.4pt, dash: "dotted"))
  }
  // 面板标号
  draw.content(P(ox + pw - 20, oy - ph + 80), anchor: "east", text(size: 16.8pt)[#label])
  // 轴标题
  draw.content(P(ox - 64, (oy - ph + oy) / 2), anchor: "center", text(size: 15.6pt)[R#sub[t]])
  draw.content(P(ox + pw / 2, oy + 78), anchor: "north", text(size: 15.6pt)[N#sub[t]])
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ===== 面板 (a)：r 不同、K 不同 =====
  panel(240, 620, 480, 520, (
    (3.0, blue, 100),
    (1.5, red, 50),
  ), label: "(a)")
  // 左侧 r 标注
  draw.content(P(115, 90), anchor: "west", text(size: 13.8pt, fill: blue)[r#sub[2]=3.0])
  draw.content(P(115, 190), anchor: "west", text(size: 13.8pt, fill: red)[r#sub[1]=1.5])
  // K 标注与箭头
  draw.content(P(330, 480), anchor: "center", text(size: 14.4pt, fill: red)[K#sub[2]])
  draw.line(P(345, 505), P(370, 620), stroke: 2pt + red,
    mark: (end: "stealth", fill: red, scale: 0.8))
  draw.content(P(480, 480), anchor: "center", text(size: 14.4pt, fill: blue)[K#sub[1]])
  draw.line(P(495, 505), P(515, 620), stroke: 2pt + blue,
    mark: (end: "stealth", fill: blue, scale: 0.8))

  // ===== 面板 (b)：r 不同、K 相同 =====
  panel(1010, 620, 330, 520, (
    (3.0, blue, 100),
    (1.5, red, 100),
  ), label: "(b)")
  draw.content(P(900, 90), anchor: "west", text(size: 13.8pt, fill: blue)[r#sub[2]=3.0])
  draw.content(P(900, 190), anchor: "west", text(size: 13.8pt, fill: red)[r#sub[1]=1.5])
  draw.content(P(1085, 500), anchor: "center", text(size: 13.2pt, fill: blue)[K#sub[1], K#sub[2]])
  draw.line(P(1095, 525), P(1120, 620), stroke: 2pt + rgb("#222222"),
    mark: (end: "stealth", fill: rgb("#222222"), scale: 0.8))

  // ===== 面板 (c)：r 相同、K 不同 =====
  panel(240, 1200, 480, 500, (
    (3.0, blue, 100),
    (3.0, red, 50),
  ), label: "(c)")
  draw.content(P(150, 760), anchor: "west", text(size: 12.6pt, fill: blue)[r#sub[1],] )
  draw.content(P(215, 760), anchor: "west", text(size: 12.6pt, fill: red)[r#sub[2]=3.0])
  draw.content(P(330, 1075), anchor: "center", text(size: 14.4pt, fill: red)[K#sub[2]])
  draw.line(P(345, 1100), P(370, 1200), stroke: 2pt + red,
    mark: (end: "stealth", fill: red, scale: 0.8))
  draw.content(P(480, 1075), anchor: "center", text(size: 14.4pt, fill: blue)[K#sub[1]])
  draw.line(P(495, 1100), P(515, 1200), stroke: 2pt + blue,
    mark: (end: "stealth", fill: blue, scale: 0.8))

  // ===== 右下文字说明 =====
  let lines = (
    "注意 r 与 K 在",
    "若干重要方面相互关联。",
    "保持 K 不变改变 r",
    "（b）［或保持 r",
    "不变改变 K（c）］",
    "会改变密度依赖",
    "函数的斜率或",
    "强度（此处定义为",
    "r/K）。",
  )
  for (i, ln) in lines.enumerate() {
    draw.content(P(1120, 900 + i * 43), anchor: "center", text(size: 11.4pt)[#ln])
  }
})
