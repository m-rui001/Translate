// ch03_01：RStudio 用户界面示意图（四窗格与编号 1–7 标注）
// 原图 926×581 px；按原图布局重绘窗口、工具栏、编辑器、控制台、环境与文件窗格。
#set page(width: 14cm, height: 14cm * 581 / 926, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, fill: rgb("#333333"))
#import "@preview/cetz:0.5.3": canvas, draw
#let u = 14cm / 926
#let P(x, y) = (x * u, -y * u)
#let pink = rgb("#d6246e")
#let bg = rgb("#f3f3f3")
#let ln = rgb("#c8c8c8")
#let num(x, y, n) = {
  draw.circle(P(x, y), radius: 10.5 * u, fill: pink, stroke: none)
  draw.content(P(x, y), anchor: "center", text(size: 8.5pt, fill: white, str(n)))
}
#context canvas({
  draw.rect(P(0, 0), P(926, 581), fill: white, stroke: none)
  // 窗口顶部工具栏与标签
  draw.rect(P(0, 0), P(926, 14), fill: rgb("#eef4fb"), stroke: 0.4pt + ln)
  for (i, x) in (10, 26, 42, 58, 74, 90).enumerate() {
    draw.circle(P(x, 7), radius: 3.2 * u, fill: rgb("#7fa8d4"), stroke: 0.4pt + luma(120))
  }
  draw.content(P(110, 7), anchor: "west", text(size: 6pt, "Go to file/function"))
  draw.content(P(250, 7), anchor: "west", text(size: 6pt, "Addins ▾"))
  draw.content(P(915, 7), anchor: "east", text(size: 6pt, fill: rgb("#1a73c9"), "Downloads"))
  // 窗格边框与标题栏
  let pane(x0, y0, x1, y1) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.5pt + rgb("#b8b8b8"))
    draw.rect(P(x0, y0), P(x1, y0 + 18), fill: bg, stroke: 0.5pt + rgb("#b8b8b8"))
  }
  pane(10, 20, 638, 352)         // 1 编辑器
  pane(10, 360, 638, 575)        // 2 控制台
  pane(644, 20, 922, 206)        // 3 环境
  pane(644, 240, 922, 575)       // 4 文件
  // 编辑器窗格
  draw.content(P(32, 29), anchor: "west", text(size: 6.4pt, "Untitled1 ×"))
  draw.content(P(30, 52), anchor: "west", text(size: 6.2pt, "Source on Save"))
  draw.rect(P(30, 58), P(40, 68), fill: white, stroke: 0.5pt + luma(120))
  draw.content(P(200, 54), anchor: "west", text(size: 6.2pt, fill: rgb("#2a8a3a"), "▶ Run"))
  draw.content(P(470, 54), anchor: "west", text(size: 6.2pt, "来源"))
  draw.content(P(16, 80), anchor: "west", text(size: 6.2pt, fill: rgb("#666666"), "1"))
  draw.line(P(26, 70), P(26, 350), stroke: 0.4pt + ln)
  draw.content(P(16, 342), anchor: "west", text(size: 5.8pt, "1:1"))
  draw.content(P(630, 342), anchor: "east", text(size: 5.8pt, "R Script"))
  num(76, 96, 1)
  // 控制台窗格
  draw.content(P(30, 372), anchor: "west", text(size: 6.4pt, "Console"))
  draw.content(P(80, 372), anchor: "west", text(size: 6.2pt, "Terminal ×"))
  draw.content(P(170, 372), anchor: "west", text(size: 6.2pt, "Background Jobs ×"))
  draw.content(P(32, 392), anchor: "west", text(size: 6.4pt, fill: rgb("#2a6ab0"), "⊗ R 4.2.1 · ~/Downloads/"))
  for k in range(1, 8) {
    draw.content(P(16, 405 + k * 9), anchor: "west", text(size: 6pt, ">"))
  }
  draw.content(P(16, 492), anchor: "west", text(size: 6pt, "> 2+2"))
  draw.content(P(16, 504), anchor: "west", text(size: 6pt, "[1] 4"))
  draw.content(P(16, 516), anchor: "west", text(size: 6pt, ">"))
  num(424, 505, 2)
  // 环境窗格
  draw.content(P(654, 30), anchor: "west", text(size: 6.2pt, "Environment"))
  draw.content(P(735, 30), anchor: "west", text(size: 6.2pt, "History"))
  draw.content(P(792, 30), anchor: "west", text(size: 6.2pt, "Connections"))
  draw.content(P(870, 30), anchor: "west", text(size: 6.2pt, "Tutorial"))
  draw.content(P(654, 50), anchor: "west", text(size: 6pt, "R ▾"))
  draw.content(P(690, 50), anchor: "west", text(size: 6pt, "Global Environment ▾"))
  draw.content(P(654, 66), anchor: "west", text(size: 6pt, "Values"))
  draw.rect(P(654, 72), P(920, 78), fill: rgb("#eef4fb"), stroke: 0.3pt + ln)
  draw.content(P(662, 75), anchor: "west", text(size: 6pt, weight: "bold", "variable1"))
  draw.content(P(760, 75), anchor: "west", text(size: 6pt, weight: "bold", "\"hello\""))
  draw.content(P(662, 88), anchor: "west", text(size: 6pt, "variable2"))
  draw.content(P(760, 88), anchor: "west", text(size: 6pt, "2"))
  num(812, 105, 3)
  // 文件窗格
  draw.content(P(654, 250), anchor: "west", text(size: 6.2pt, "Files"))
  draw.content(P(694, 250), anchor: "west", text(size: 6.2pt, "Plots"))
  draw.content(P(740, 250), anchor: "west", text(size: 6.2pt, "Packages"))
  draw.content(P(792, 250), anchor: "west", text(size: 6.2pt, "Help"))
  draw.content(P(830, 250), anchor: "west", text(size: 6.2pt, "Viewer"))
  num(696, 225, 5)
  num(738, 225, 6)
  num(780, 225, 7)
  draw.rect(P(648, 262), P(920, 290), fill: rgb("#fafafa"), stroke: 0.3pt + ln)
  draw.content(P(660, 272), anchor: "west", text(size: 6pt, "⌂ Home"))
  draw.content(P(720, 272), anchor: "west", text(size: 6pt, fill: rgb("#1a73c9"), "Downloads"))
  draw.content(P(800, 272), anchor: "west", text(size: 6pt, "Project"))
  draw.content(P(658, 303), anchor: "west", text(size: 6pt, "Name"))
  draw.content(P(905, 303), anchor: "east", text(size: 6pt, "Size"))
  draw.content(P(660, 324), anchor: "west", text(size: 6pt, "data.csv"))
  draw.content(P(905, 324), anchor: "east", text(size: 6pt, "0 B"))
  draw.content(P(660, 344), anchor: "west", text(size: 6pt, "MyScript.R"))
  draw.content(P(905, 344), anchor: "east", text(size: 6pt, "0 B"))
  num(696, 383, 4)
})
