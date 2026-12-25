// =====================================================================
// 图 8.31 —— 记事本窗口：500 mlFlask(Plot).ip 数据文件（5 列 × 13 行）
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_31.png（1120×589 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 1120
#let Hp = 589
#let Wc = 14
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Consolas"), size: 8pt, lang: "en")

#let ink = luma(15)
#let grey = luma(225)

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: luma(236), stroke: none)

  // 标题栏
  for i in range(0, 26) {
    let t = i / 25
    let col = rgb(int(10 + (120 - 10) * t), int(60 + (170 - 60) * t), int(160 + (225 - 160) * t))
    draw.rect(P(i * 44, 0), P(i * 44 + 44, 30), fill: col, stroke: none)
  }
  draw.rect(P(8, 8), P(28, 24), fill: rgb("#4a90d9"), stroke: 0.5pt + white)
  draw.content(P(38, 15), text(size: 9.5pt, fill: white)[500 mlFlask(Plot).ip - Notepad], anchor: "west")
  // 窗口按钮
  draw.rect(P(1040, 3), P(1072, 27), fill: luma(230), stroke: 0.6pt + luma(120))
  draw.line(P(1050, 23), P(1062, 23), stroke: 1.4pt + ink)
  draw.rect(P(1074, 3), P(1100, 27), fill: luma(230), stroke: 0.6pt + luma(120))
  draw.rect(P(1080, 8), P(1094, 21), stroke: 1.0pt + ink)
  draw.rect(P(1102, 3), P(1120, 27), fill: luma(230), stroke: 0.6pt + luma(120))
  draw.line(P(1106, 8), P(1116, 22), stroke: 1.3pt + ink)
  draw.line(P(1116, 8), P(1106, 22), stroke: 1.3pt + ink)

  // 菜单栏
  draw.rect(P(0, 30), P(Wp, 56), fill: luma(240), stroke: 0.5pt + luma(160))
  for (mx, s) in ((10, "文件"), (60, "编辑"), (110, "格式"), (190, "视图"), (260, "帮助")) {
    draw.content(P(mx, 43), text(size: 9pt)[#s], anchor: "west")
  }
  // 文本区
  draw.rect(P(8, 62), P(1094, 548), fill: white, stroke: 1pt + luma(100))

  // 表头三行
  draw.content(P(60, 84), text(size: 7.8pt)[BEGIN:Freq   BEGIN:|U|    BEGIN:Ph(U)   COMPL:|p|   COMPL:Ph(p)], anchor: "west")
  draw.content(P(70, 106), text(size: 7.8pt)[Hz          mA3/s          deg          Pa            deg], anchor: "west")
  draw.content(P(80, 128), text(size: 7.8pt)[0b          0f             0g           2A            2B], anchor: "west")

  let data = (
    ("230.000", "5.5251E-05", "82.2980", "10.5660", "-7.5949"),
    ("230.250", "5.6461E-05", "82.1270", "10.7860", "-7.7664"),
    ("230.500", "5.7723E-05", "81.9480", "11.0150", "-7.9454"),
    ("230.750", "5.9040E-05", "81.7610", "11.2550", "-8.1324"),
    ("231.000", "6.0417E-05", "81.5660", "11.5060", "-8.3279"),
    ("231.250", "6.1857E-05", "81.3610", "11.7680", "-8.5325"),
    ("231.500", "6.3364E-05", "81.1470", "12.0420", "-8.7468"),
    ("231.750", "6.4945E-05", "80.9220", "12.3300", "-8.9716"),
    ("232.000", "6.6603E-05", "80.6860", "12.6320", "-9.2077"),
    ("232.250", "6.8345E-05", "80.4380", "12.9490", "-9.4559"),
    ("232.500", "7.0177E-05", "80.1770", "13.2820", "-9.7171"),
    ("232.750", "7.2107E-05", "79.9020", "13.6330", "-9.9923"),
    ("232.998", "7.4141E-05", "79.6110", "14.0030", "-10.283"),
  )
  let xs = (60, 230, 410, 560, 730)
  for (r, row) in data.enumerate() {
    let yy = 152 + r * 29.5
    for (c, val) in row.enumerate() {
      draw.content(P(xs.at(c), yy), text(size: 8pt)[#val], anchor: "west")
    }
  }

  // 滚动条（右 + 下）
  draw.rect(P(1098, 62), P(1116, 544), fill: grey, stroke: 0.5pt + luma(130))
  draw.rect(P(1100, 66), P(1114, 96), fill: luma(245), stroke: 0.5pt + luma(130))
  draw.line(P(1104, 88), P(1107, 72), P(1110, 88), stroke: 1.0pt + ink)
  draw.rect(P(1100, 510), P(1114, 540), fill: luma(245), stroke: 0.5pt + luma(130))
  draw.line(P(1104, 518), P(1107, 534), P(1110, 518), stroke: 1.0pt + ink)
  draw.rect(P(8, 552), P(1098, 580), fill: grey, stroke: 0.5pt + luma(130))
  draw.rect(P(12, 556), P(44, 576), fill: luma(245), stroke: 0.5pt + luma(130))
  draw.rect(P(1080, 556), P(1104, 576), fill: luma(245), stroke: 0.5pt + luma(130))
})
