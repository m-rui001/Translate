// =====================================================================
// 图 8.32 —— 后处理绘图窗口 500 mlFlask(Plot)1.ip：|p| 与相位的频率扫描曲线
// 原图：pipeline_typst/understandingacoustics/figures/fig_8_32.png（953×872 px）
// 说明：Windows 风格界面（菜单、控制面板、复选框）与曲线均以矢量重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let Wp = 953
#let Hp = 872
#let Wc = 13
#let u = Wc / Wp
#let P(x, y) = (x * u, -y * u)
#set page(width: Wc * 1cm, height: Hp * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")

#let ink = luma(15)
#let blue = rgb("#1a2a9a")
#let red = rgb("#d02020")
#let panel = rgb("#f0f0f0")

// 模拟复选框/单选框
#let cbox(x, y, label, checked: true) = {
  draw.rect(P(x, y), P(x + 13, y + 13), stroke: 0.6pt + luma(120), fill: white)
  if checked {
    draw.line(P(x + 2, y + 7), P(x + 6, y + 11), P(x + 12, y + 2), stroke: 1.2pt + ink)
  }
  draw.content(P(x + 18, y + 7), text(size: 8.4pt)[#label], anchor: "west")
}
#let rbox(x, y, label, checked: true) = {
  draw.circle(P(x + 7, y + 7), radius: 6.5 * u, stroke: 0.6pt + luma(120), fill: white)
  if checked {
    draw.circle(P(x + 7, y + 7), radius: 3.2 * u, fill: ink, stroke: none)
  }
  draw.content(P(x + 18, y + 7), text(size: 8.4pt)[#label], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(Wp, Hp), fill: white, stroke: none)

  // ------- 标题栏 -------
  draw.rect(P(0, 0), P(Wp, 34), fill: luma(242), stroke: none)
  draw.rect(P(8, 5), P(26, 26), fill: rgb("#3c7a4a"), stroke: 0.5pt + luma(80))
  draw.content(P(410, 17), text(size: 11pt)[500 mlFlask(Plot)1.ip], anchor: "center")
  // 最小化/最大化/关闭
  draw.line(P(824, 22), P(840, 22), stroke: 1.4pt + ink)
  draw.rect(P(856, 10), P(872, 22), stroke: 1.2pt + ink)
  draw.rect(P(884, 2), P(952, 34), fill: rgb("#e6e6e6"), stroke: none)
  draw.line(P(908, 11), P(926, 26), stroke: 1.6pt + luma(70))
  draw.line(P(926, 11), P(908, 26), stroke: 1.6pt + luma(70))

  // ------- 菜单栏 -------
  draw.rect(P(0, 34), P(Wp, 66), fill: luma(246), stroke: 0.5pt + luma(170))
  for (mx, s) in ((16, "文件"), (82, "选项"), (162, "视图"), (240, "外层"), (320, "帮助")) {
    draw.content(P(mx, 50), text(size: 9.5pt)[#s], anchor: "west")
  }
  // 图标占位
  draw.rect(P(8, 38), P(48, 62), fill: luma(225), stroke: 0.5pt + luma(150))

  // ------- 控制面板 -------
  draw.rect(P(4, 68), P(948, 190), fill: panel, stroke: 0.6pt + luma(140))
  // 5 个分组标题
  let groups = (
    (8, 190, "BEGIN:Freq @0b"),
    (200, 92, "0f"),
    (296, 92, "0g"),
    (392, 200, "COMPL:|p| @2A"),
    (596, 200, "COMPL:Ph(p) @2B"),
    (800, 140, "可疑项"),
  )
  for (gx, gw, title) in groups {
    draw.rect(P(gx, 76), P(gx + gw, 100), fill: white, stroke: 0.5pt + luma(150))
    draw.content(P(gx + 6, 88), text(size: 8.6pt)[#title], anchor: "west")
  }
  // 每组的 Y/X 单选框、下拉框和示意小图
  for (gx, gw) in ((8, 190), (392, 200), (596, 200)) {
    cbox(gx + 8, 112, "Y", checked: true)
    rbox(gx + 8, 140, "X", checked: false)
    // 下拉框
    draw.rect(P(gx + 44, 108), P(gx + gw - 30, 134), fill: white, stroke: 0.5pt + luma(120))
    draw.line(P(gx + 28, 121), P(gx + 34, 126), P(gx + 40, 121), stroke: 0.8pt + ink)
    draw.line(P(gx + 40, 116), P(gx + 34, 111), P(gx + 28, 116), stroke: 0.8pt + ink)
    // 小曲线框
    draw.rect(P(gx + 94, 142), P(gx + gw - 30, 168), fill: white, stroke: 0.5pt + luma(120))
  }
  // 0f/0g 的 Y/X 复选框
  for gx in (200, 296) {
    cbox(gx + 6, 114, "Y", checked: false)
    rbox(gx + 6, 142, "X", checked: false)
    draw.rect(P(gx + 40, 112), P(gx + 76, 138), fill: white, stroke: 0.5pt + luma(120))
  }
  // 小曲线（红色 |p| 与蓝色 Ph）
  draw.line(P(484, 162), P(490, 158), P(496, 152), P(502, 146), P(510, 155), P(518, 160), P(528, 163), stroke: 1.2pt + red)
  draw.circle(P(496, 154), radius: 2.2 * u, fill: red, stroke: none)
  draw.circle(P(510, 156), radius: 2.2 * u, fill: red, stroke: none)
  draw.line(P(690, 158), P(704, 157), P(718, 160), P(728, 152), P(742, 146), P(756, 160), P(770, 163), stroke: 1.2pt + blue)
  for xx in (704, 718, 728, 742, 756) {
    draw.line(P(xx - 3, 172), P(xx + 3, 178), stroke: 1pt + blue)
    draw.line(P(xx + 3, 172), P(xx - 3, 178), stroke: 1pt + blue)
  }
  // Suspects 组
  cbox(806, 114, "Y", checked: true)
  rbox(806, 142, "X", checked: false)

  // ------- 绘图区 -------
  draw.rect(P(4, 194), P(948, 868), fill: white, stroke: 0.6pt + luma(150))
  draw.content(P(470, 226), text(size: 15pt)[500 mlFlask(Plot).ip], anchor: "center")

  let x0 = 66
  let x1 = 748
  let y0 = 258
  let y1 = 792
  let X(f) = x0 + (f - 230) / 20 * (x1 - x0)
  let Y(v) = y1 - (v + 200) / 300 * (y1 - y0)
  // 坐标框
  draw.rect(P(x0, y0), P(x1, y1), stroke: 1.2pt + ink, fill: white)
  // 零线
  draw.line(P(x0, Y(0)), P(x1, Y(0)), stroke: 0.5pt + luma(120))
  // x 刻度
  for ii in range(0, 11) {
    let i = 230 + ii * 2
    draw.line(P(X(i), y1), P(X(i), y1 + 6), stroke: 0.8pt + ink)
    draw.content(P(X(i), y1 + 22), text(size: 10pt)[#i], anchor: "center")
  }
  for ii in range(0, 10) {
    let i = 231 + ii * 2
    draw.line(P(X(i), y1), P(X(i), y1 + 3), stroke: 0.5pt + ink)
  }
  // y 刻度
  for v in (100, 50, 0, -50, -100, -150, -200) {
    draw.line(P(x0, Y(v)), P(x0 + 6, Y(v)), stroke: 0.8pt + ink)
    let lab = if v == 0 { "0.0" } else { str(v) }
    draw.content(P(x0 - 8, Y(v)), text(size: 10pt)[#lab], anchor: "east")
  }
  for ii in range(0, 29) {
    let v = -190 + ii * 10
    draw.line(P(x0, Y(v)), P(x0 + 3, Y(v)), stroke: 0.4pt + luma(120))
  }
  draw.content(P((x0 + x1) / 2, 850), text(size: 11pt, "BEGIN:Freq @0b(-Hz)"), anchor: "center")

  // 曲线 1：|p|（红色圆点标记）
  let fp(f) = 9.0 + 66 * calc.exp(-calc.pow((f - 242.05) / 3.0, 2))
  let N = 72
  for i in range(0, N) {
    let f = 230 + 20 * i / N
    draw.circle(P(X(f), Y(fp(f))), radius: 2.2 * u, fill: red, stroke: none)
  }
  // 曲线 2：Ph(p)（蓝色 × 标记）
  let fph(f) = -89 - 79 * calc.tanh((f - 241.2) / 1.9)
  for i in range(0, N) {
    let f = 230 + 20 * i / N
    let px = X(f)
    let py = Y(fph(f))
    draw.line(P(px - 4, py - 4), P(px + 4, py + 4), stroke: 1.1pt + blue)
    draw.line(P(px - 4, py + 4), P(px + 4, py - 4), stroke: 1.1pt + blue)
  }

  // 图例
  draw.line(P(752, 292), P(768, 292), stroke: 1.4pt + red)
  draw.circle(P(760, 292), radius: 2.2 * u, fill: red, stroke: none)
  draw.content(P(772, 292), text(size: 7pt, "COMPL:|p| @2A(-Pa)"), anchor: "west")
  draw.line(P(752, 310), P(768, 310), stroke: 1.2pt + blue)
  draw.line(P(756, 306), P(764, 314), stroke: 0.9pt + blue)
  draw.line(P(756, 314), P(764, 306), stroke: 0.9pt + blue)
  draw.content(P(772, 310), text(size: 7pt, "COMPL:Ph(p) @2B(-deg)"), anchor: "west")
})
