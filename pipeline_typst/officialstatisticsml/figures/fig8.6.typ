// 图 8.6　一个项目，多个实例：UI 可适应组织的图形标识
// 三块屏幕并排展示同一 Onyxia 服务目录界面在三种配色/标识下的外观（矢量示意）。
#set page(width: 15cm, height: 15cm * 415 / 1382, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 415
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

// 一块屏幕内的示意服务目录
#let screen(x1, y1, x2, y2, topbar, accent, title) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: rgb("#e9ecef"), stroke: 1.2pt + luma(60), radius: 2pt)
  // 顶栏
  draw.rect(P(x1 + 8, y1 + 8), P(x2 - 8, y1 + 34), fill: topbar, stroke: none)
  draw.content(P(x1 + 20, y1 + 21), anchor: "west", text(size: 5.2pt, fill: white)[#title])
  // 标题与下拉
  draw.content(P(x1 + 22, y1 + 55), anchor: "west", text(size: 8pt, weight: "bold", fill: luma(35))[Catalogue de services])
  // 卡片网格（3 列）
  for r in range(2) {
    for c in range(3) {
      let bx = x1 + 20 + c * ((x2 - x1 - 40) / 3)
      let bw = (x2 - x1 - 50) / 3
      let by = y1 + 72 + r * 84
      draw.rect(P(bx, by), P(bx + bw, by + 66), fill: white, stroke: 0.5pt + luma(200), radius: 3pt)
      draw.rect(P(bx + 8, by + 8), P(bx + 26, by + 26), fill: accent, stroke: none, radius: 2pt)
      draw.line(P(bx + 8, by + 38), P(bx + bw - 12, by + 38), stroke: 1.6pt + luma(190))
      draw.line(P(bx + 8, by + 46), P(bx + bw - 24, by + 46), stroke: 1.4pt + luma(215))
      draw.rect(P(bx + bw - 38, by + 52), P(bx + bw - 8, by + 61), fill: accent, stroke: none, radius: 2pt)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 三块倾斜排列的屏幕（示意不同机构主题）
  screen(70, 25, 470, 360, rgb("#3a3f47"), rgb("#e07b39"), [Onyxia])
  screen(430, 25, 860, 360, rgb("#4a3a63"), rgb("#9b7bbf"), [Onyxia])
  screen(820, 25, 1250, 360, rgb("#f5f5f5"), rgb("#2b7bd6"), [Onyxia])
  // 右侧第三块浅色主题的标题为深色
  draw.rect(P(828, 33), P(1242, 59), fill: rgb("#ffffff"), stroke: none)
  draw.content(P(840, 46), anchor: "west", text(size: 5.2pt, fill: luma(50))[Onyxia])

  // 笔记本电脑底座与键盘示意
  draw.line(P(40, 362), P(1290, 362), P(1320, 392), P(10, 392), close: true, fill: luma(220), stroke: 1.2pt + luma(90))
  draw.line(P(48, 366), P(1284, 366), stroke: 0.6pt + luma(160))
  for k in range(30) {
    draw.line(P(90 + k * 39, 374), P(90 + k * 39, 388), stroke: 0.4pt + luma(175))
  }
})
