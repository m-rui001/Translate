// =====================================================================
// 图 8.30 —— Summary: 500 mlFlask(Plot).out 之参数扫描设置与结果概览窗口
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_30.png（1120×291 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 291
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "en")

#let ink = luma(20)
#let panelbg = rgb("#ecebe4")

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // 标题栏
  for i in range(0, 26) {
    let x = i * 44
    let t = i / 25
    let col = rgb(int(60 + (170 - 60) * t), int(110 + (205 - 110) * t), int(190 + (245 - 190) * t))
    draw.rect(P(x, 0), P(x + 44, 26), fill: col, stroke: none)
  }
  draw.content(P(70, 13), text(size: 8.6pt, fill: white)[Summary: 500 mlFlask(Plot).out], anchor: "west")
  // 窗口按钮
  draw.rect(P(1052, 2), P(1080, 24), fill: rgb("#4d86dc"), stroke: 0.5pt + rgb("#2b5cab"))
  draw.line(P(1060, 18), P(1072, 18), stroke: 1.2pt + white)
  draw.rect(P(1082, 2), P(1108, 24), fill: rgb("#4d86dc"), stroke: 0.5pt + rgb("#2b5cab"))
  draw.rect(P(1088, 7), P(1102, 18), stroke: 1.0pt + white)
  draw.rect(P(1100, 2), P(1118, 24), fill: rgb("#e05545"), stroke: 0.5pt + rgb("#a52a1c"))
  draw.line(P(1104, 7), P(1114, 19), stroke: 1.2pt + white)
  draw.line(P(1114, 7), P(1104, 19), stroke: 1.2pt + white)

  // 主体
  draw.rect(P(2, 26), P(1118, 290), fill: panelbg, stroke: 1pt + luma(120))

  // 顶部标题
  draw.content(P(250, 48), text(size: 8.4pt)[自变量：], anchor: "center")
  draw.content(P(600, 48), text(size: 8.4pt)[因变量：], anchor: "center")
  // Outer / Inner 标题
  draw.content(P(190, 68), text(size: 8pt)[外层：], anchor: "center")
  draw.content(P(420, 68), text(size: 8pt)[内层：], anchor: "center")

  // Outer 表
  draw.content(P(14, 92), text(size: 7.6pt)[地址         描述          单位], anchor: "west")
  draw.content(P(22, 114), text(size: 7.6pt)[0b           频率          Hz], anchor: "west")
  let rows = ("起点：230.0", "终点：250.0", "步长：0.25", "点数：81")
  for (i, s) in rows.enumerate() {
    draw.content(P(22, 138 + i * 22), text(size: 7.6pt)[#s], anchor: "west")
  }
  // Inner 空白列
  draw.content(P(330, 92), text(size: 7.6pt)[地址        描述          单位], anchor: "west")
  // Dependent 表
  draw.content(P(740, 92), text(size: 7.6pt)[地址     描述                        值           单位], anchor: "west")
  let deps = (
    ("0f", "|U|", "8.067573810", "m^3/s"),
    ("0g", "Ph(U)", "-78.4908432", "deg"),
    ("2A", "|p|", "14.24839938", "Pa"),
    ("2B", "Ph(p)", "-168.391958", "deg"),
  )
  for (i, (a, d, v, uu)) in deps.enumerate() {
    let yy = 112 + i * 20
    draw.content(P(740, yy), text(size: 7.6pt)[#a], anchor: "west")
    draw.content(P(800, yy), text(size: 7.6pt)[#d], anchor: "west")
    draw.content(P(920, yy), text(size: 7.6pt)[#v], anchor: "east")
    draw.content(P(1024, yy), text(size: 7.6pt)[#uu], anchor: "west")
  }

  // 水平滚动条
  draw.rect(P(10, 222), P(1110, 246), stroke: 0.6pt + luma(130), fill: luma(228))
  draw.rect(P(22, 226), P(594, 242), stroke: 0.5pt + luma(150), fill: luma(190))
  draw.rect(P(10, 224), P(24, 244), stroke: 0.6pt + luma(120), fill: luma(240))
  draw.rect(P(1096, 224), P(1110, 244), stroke: 0.6pt + luma(120), fill: luma(240))

  // 底部按钮
  for (bx0, bx1, s) in ((6, 100, "关闭"), (106, 218, "倒回...")) {
    draw.rect(P(bx0, 256), P(bx1, 284), stroke: 0.7pt + luma(130), fill: luma(244))
    draw.content(P((bx0 + bx1) / 2, 270), text(size: 8pt)[#s], anchor: "center")
  }
})
