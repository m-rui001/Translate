// 原图 fig2-1.png：RStudio 界面（窗口与四个主面板的矢量重绘）
#set page(width: 15cm, height: 15 * 645 / 858 * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 5.8pt, fill: luma(40))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 858
#let H = 645
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let mono = ("Consolas", "Noto Sans SC")

#let pane-header(x0, y0, x1, w, tabs, active: 0) = {
  draw.rect(P(x0, y0), P(x1, y0 + 22), fill: rgb("#e8e8e8"), stroke: 0.4pt + luma(180))
  // 小图标
  for i in range(0, 4) { draw.rect(P(x0 + 8 + i * 12, y0 + 6), P(x0 + 16 + i * 12, y0 + 15), fill: luma(180), stroke: none) }
  for (i, t) in tabs.enumerate() {
    let tx = x0 + 62 + i * 58
    if i == active { draw.content(P(tx, y0 + 11.5), text(size: 5.8pt, weight: "bold", fill: luma(30), t), anchor: "west") }
    else { draw.content(P(tx, y0 + 11.5), text(size: 5.8pt, fill: luma(80), t), anchor: "west") }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f6f6f6"), stroke: none)
  // 主窗口
  draw.rect(P(22, 8), P(838, 630), radius: 6 * u, fill: rgb("#d9d9d9"), stroke: 0.6pt + luma(150))
  draw.rect(P(22, 8), P(838, 40), fill: rgb("#cfcfcf"), stroke: none)
  draw.circle(P(40, 24), radius: 5 * u, fill: rgb("#ec6a5e"), stroke: none)
  draw.circle(P(58, 24), radius: 5 * u, fill: rgb("#f4bf4f"), stroke: none)
  draw.circle(P(76, 24), radius: 5 * u, fill: rgb("#61c554"), stroke: none)
  draw.content(P(430, 24), text(size: 7pt, weight: "bold", fill: luma(30), "RStudio"), anchor: "center")

  // 顶部工具栏
  draw.rect(P(32, 44), P(828, 70), fill: white, stroke: 0.4pt + luma(190))
  draw.content(P(44, 57), text(size: 5.4pt, fill: luma(50), "文件编辑代码视图绘图会话构建调试分析工具帮助"), anchor: "west")
  draw.content(P(600, 57), text(size: 5.4pt, fill: luma(60), "转到文件/函数"), anchor: "west")
  draw.content(P(770, 57), text(size: 5.4pt, fill: luma(60), "项目：(无) ▾"), anchor: "west")

  // 左上面板：Source
  draw.rect(P(32, 78), P(572, 300), fill: white, stroke: 0.5pt + luma(170))
  pane-header(32, 78, 572, 540, ("未命名 1",), active: 0)
  draw.rect(P(32, 100), P(572, 124), fill: rgb("#f0f0f0"), stroke: none)
  draw.content(P(40, 112), text(size: 5.4pt, fill: luma(60), "保存时运行运行源代码"), anchor: "west")
  draw.content(P(44, 142), text(size: 6pt, fill: luma(150), "1"), anchor: "west")
  draw.line(P(60, 131), P(60, 131), stroke: 1pt + black)

  // 右上面板：Environment
  draw.rect(P(580, 78), P(828, 300), fill: white, stroke: 0.5pt + luma(170))
  pane-header(580, 78, 828, 240, ("环境", "历史", "连接", "教程"), active: 0)
  draw.content(P(590, 124), text(size: 5.4pt, fill: luma(80), "R ▾  全局环境 ▾"), anchor: "west")
  draw.content(P(604, 180), text(size: 5.6pt, fill: luma(120), "环境为空"), anchor: "center")

  // 左下面板：Console
  draw.rect(P(32, 310), P(572, 622), fill: white, stroke: 0.5pt + luma(170))
  pane-header(32, 310, 572, 540, ("控制台", "终端", "任务"), active: 0)
  draw.content(P(42, 346), text(size: 5.4pt, fill: luma(70), "R R 4.1.3 · ~/"), anchor: "west")
  let con = (
    "R 版本 4.1.3 (2022-03-10) -- \"One Push-Up\"",
    "版权所有 (C) 2022 该 R Foundation 用于 Statistical Computing",
    "Platform: aarch64-apple-darwin20 (64-bit)",
    "",
    "R 是 free software and comes with ABSOLUTELY NO WARRANTY.",
    "欢迎在特定条件下再分发。",
    "类型 '许可()' or 'licence()' 用于分发详情.",
    "",
    "  Natural language support but running 在 an English locale",
    "",
    "R 是一个由众多贡献者协作的项目。",
    "类型 '贡献者()' 用于更多信息 and",
    "'citation()' 在 how 到 cite R or R 包在 publications.",
    "",
    "类型 '演示()' 用于一些 demos, '帮助()' 用于在线帮助, or",
    "'帮助.start()' 用于 an HTML browser interface 到帮助.",
    "类型 'q()' 到退出 R.",
    "",
    "> ",
  )
  for (i, ln) in con.enumerate() {
    draw.content(P(42, 370 + i * 13.5), text(font: mono, size: 5.4pt, fill: luma(25), ln), anchor: "west")
  }

  // 右下面板：Files/Plots
  draw.rect(P(580, 310), P(828, 622), fill: white, stroke: 0.5pt + luma(170))
  pane-header(580, 310, 828, 240, ("文件", "绘图", "包", "帮助", "查看器"), active: 0)
  draw.content(P(590, 356), text(size: 5.4pt, fill: luma(70), "文件新建文件夹删除重命名"), anchor: "west")
  draw.content(P(592, 390), text(size: 5.2pt, fill: luma(70), "Home  >  Documents  >  数据"), anchor: "west")
})
