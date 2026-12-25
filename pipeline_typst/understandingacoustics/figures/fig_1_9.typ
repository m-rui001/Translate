// 图 1.9：无量纲声压级随无量纲频率 fD/V 的散点图与数据表（不同实验者符号）
#set page(width: 14cm, height: 10.15cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1100
#let H = 798
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)

// x 对数轴：10^-1 @ 120，每十倍频程 400 px；y 左轴：-110 @ 730，每 10 dB 对应 122 px
#let fx(e) = 120 + (e + 1) * 400
#let fy(v) = 730 - (v + 110) / 10 * 122

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 图框
  draw.rect(P(105, 15), P(1015, 730), stroke: 2pt + ink)
  // 竖直对数网格
  for k in range(-1, 2) {
    let e = k
    draw.line(P(fx(e), 15), P(fx(e), 730), stroke: 1.2pt + ink)
    let lab = if k == -1 { "0.1" } else if k == 0 { "1" } else { "10" }
    draw.content(P(fx(e), 760), anchor: "center", text(size: 13pt, fill: ink)[#lab])
  }
  draw.content(P(fx(calc.log(0.2, base: 10)), 760), anchor: "center", text(size: 13pt, fill: ink)[0.2])
  draw.content(P(fx(calc.log(0.5, base: 10)), 760), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(fx(calc.log(2, base: 10)), 760), anchor: "center", text(size: 13pt, fill: ink)[2])
  draw.content(P(fx(calc.log(5, base: 10)), 760), anchor: "center", text(size: 13pt, fill: ink)[5])
  draw.content(P(fx(calc.log(20, base: 10)), 760), anchor: "center", text(size: 13pt, fill: ink)[20])
  // 水平网格与左轴刻度
  for k in range(0, 7) {
    let v = -110 + k * 10
    let y = fy(v)
    draw.line(P(105, y), P(1015, y), stroke: 1.2pt + ink)
    draw.content(P(92, y), anchor: "east", text(size: 13pt, fill: ink)[#v])
  }
  // 顶部频率轴
  draw.line(P(125, 42), P(590, 42), stroke: 1.5pt + ink)
  draw.line(P(590, 42), P(574, 35), stroke: 1.5pt + ink)
  draw.line(P(590, 42), P(574, 49), stroke: 1.5pt + ink)
  draw.content(P(430, 22), anchor: "center", text(size: 14pt, fill: ink)[频率（Hz）])
  // 右轴声压级
  for (v, y) in ((75, 195), (65, 315), (55, 435), (45, 555), (35, 675)) {
    draw.line(P(1015, y), P(1024, y), stroke: 1.5pt + ink)
    draw.content(P(1032, y), anchor: "west", text(size: 13pt, fill: ink)[#v])
  }
  draw.content(P(1076, 370), anchor: "center", text(size: 14pt, fill: ink, rotate(90deg, reflow: true)[1/3 倍频程声压级（dB，参考 2×10⁻⁵ N/m²）]))
  // 左侧与底部标题
  draw.content(P(38, 370), anchor: "center", text(size: 14pt, fill: ink, rotate(-90deg, reflow: true)[无量纲声压级  20 log(p̄₃₅/p₀²)]))
  draw.content(P(560, 788), anchor: "center", text(size: 14pt, fill: ink)[无量纲频率  fD/V])

  // 下降直线
  draw.line(P(fx(calc.log(0.1, base: 10)), fy(-58.5)), P(fx(calc.log(14, base: 10)), fy(-103)), stroke: 2.4pt + ink)

  // 散点符号（沿直线分布的实验数据点）
  let pts = ((0.12, -58.5, "3"), (0.13, -59, "6"), (0.14, -60, "3"), (0.15, -60.5, "2"), (0.16, -61, "5"),
    (0.175, -61.5, "6"), (0.19, -62.5, "3"), (0.21, -64, "4"), (0.23, -64.5, "5"), (0.25, -65.5, "3"),
    (0.27, -67, "5"), (0.30, -68.5, "2"), (0.33, -69.5, "4"), (0.36, -68.5, "5"), (0.40, -70, "3"),
    (0.43, -71, "8"), (0.46, -71.5, "4"), (0.50, -73, "5"), (0.55, -73.5, "7"), (0.60, -75, "2"),
    (0.66, -75.5, "4"), (0.72, -76.5, "3"), (0.80, -78, "6"), (0.88, -79, "4"), (0.95, -79.5, "2"),
    (1.05, -80.5, "5"), (1.15, -82, "3"), (1.25, -83, "4"), (1.4, -84, "7"), (1.55, -85.5, "9"),
    (1.7, -87, "3"), (1.9, -88, "2"), (2.1, -89, "4"), (2.35, -90.5, "7"), (2.6, -92, "2"),
    (2.9, -93, "8"), (3.2, -94, "4"), (3.6, -95.5, "6"), (3.9, -96, "3"), (4.3, -97, "5"),
    (4.8, -98, "2"), (5.3, -99, "4"), (5.9, -100, "7"), (6.6, -101, "3"), (7.4, -101.5, "5"),
    (8.3, -102.5, "4"), (9.3, -103, "8"), (10.2, -104, "4"))
  for (f, v, sym) in pts {
    draw.content(P(fx(calc.log(f, base: 10)), fy(v)), anchor: "center", text(size: 10pt, weight: "bold", fill: ink)[#sym])
  }
  // 右上角符号表
  draw.content(P(655, 108), anchor: "west", text(size: 13pt, fill: ink)[符号  速度  直径  来源])
  draw.content(P(668, 138), anchor: "west", text(size: 11pt, fill: ink)[符号  m/s  cm])
  let rows = (("2", "6", "6.2"), ("3", "14", "6.2"), ("4", "6", "9.5"), ("5", "10", "9.5"), ("6", "14", "9.5"),
    ("7", "11.1", "10"), ("8", "11.1", "18"), ("9", "11.1", "25"))
  for (i, (s, v, d)) in rows.enumerate() {
    draw.content(P(672, 160 + i * 24), anchor: "west", text(size: 11pt, fill: ink)[#s])
    draw.content(P(724, 160 + i * 24), anchor: "west", text(size: 11pt, fill: ink)[#v])
    draw.content(P(768, 160 + i * 24), anchor: "west", text(size: 11pt, fill: ink)[#d])
    draw.content(P(822, 160 + i * 24), anchor: "west", text(size: 11pt, fill: ink)[#if i < 2 { "Hosier" } else if i < 5 { "Donavan" } else { "Blomquist" }])
  }
  let rows2 = (("A", "1 to 3", "~8", "van Leeuwen"), ("B", "7.6", "2.5", "Dyer"), ("C", "9.1", "2.5", "Dyer"),
    ("D", "22.9", "2.5", "Dyer"), ("E", "11.5", "5", "Dyer"), ("F", "21.3", "5", "Dyer"))
  for (i, (s, v, d, src)) in rows2.enumerate() {
    draw.content(P(672, 352 + i * 24), anchor: "west", text(size: 11pt, fill: ink)[#s])
    draw.content(P(714, 352 + i * 24), anchor: "west", text(size: 11pt, fill: ink)[#v])
    draw.content(P(768, 352 + i * 24), anchor: "west", text(size: 11pt, fill: ink)[#d])
    draw.content(P(822, 352 + i * 24), anchor: "west", text(size: 11pt, fill: ink)[#src])
  }
})
