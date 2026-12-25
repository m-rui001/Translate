// 图 8.5　通过 Onyxia 的 UI 启动服务
// 界面示意：顶部深色命令行横幅，下方“Create your personal services”表单（Vscode-python），
// 含 Friendly name / Version 字段、Cancel / Launch 按钮以及底部折叠配置栏。
#set page(width: 15cm, height: 15cm * 434 / 1375, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1375
#let H = 434
#let u = 15.0 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部深色横幅
  draw.rect(P(0, 0), P(W, 42), fill: rgb("#2f3136"), stroke: none)
  draw.content(P(42, 21), anchor: "west", text(fill: rgb("#8bc34a"), size: 9.5pt)[\$ helm install vscode-python-225142 ide/vscode-python -f values.yaml])
  draw.content(P(1270, 21), text(fill: rgb("#7cb342"), size: 11pt)[?])
  // 下载/收起小图标
  draw.line(P(1315, 15), P(1315, 26), stroke: 1.4pt + rgb("#7cb342"), mark: (end: "stealth"))
  draw.line(P(1312, 22), P(1318, 22), stroke: 1.2pt + rgb("#7cb342"))
  draw.line(P(1350, 15), P(1350, 27), stroke: 1.4pt + rgb("#7cb342"))
  draw.line(P(1355, 15), P(1355, 27), stroke: 1.4pt + rgb("#7cb342"))
  draw.line(P(1355, 27), P(1360, 23), stroke: 1.4pt + rgb("#7cb342"))

  // 主卡片
  draw.rect(P(0, 42), P(W, 310), fill: rgb("#f7f7f7"), stroke: 0.5pt + luma(210))
  // 标题行与保存图标
  draw.content(P(34, 86), anchor: "west", text(size: 11.5pt, weight: "bold", fill: luma(35))[Create your personal services])
  draw.rect(P(1292, 68), P(1322, 95), fill: rgb("#2b6a94"), stroke: none, radius: 3pt)
  draw.rect(P(1297, 73), P(1317, 90), fill: white, stroke: none)
  draw.line(P(1301, 78), P(1313, 78), stroke: 1.2pt + rgb("#2b6a94"))
  draw.line(P(1301, 84), P(1313, 84), stroke: 1.2pt + rgb("#2b6a94"))

  // 细横线
  draw.line(P(20, 116), P(W - 20, 116), stroke: 0.5pt + luma(200))

  // Vscode-python 标题与图标（蓝色 VS Code 样式）
  draw.rect(P(38, 132), P(62, 160), fill: rgb("#2b7bd6"), stroke: none)
  draw.line(P(46, 136), P(62, 146), P(46, 156), stroke: 1.8pt + white)
  draw.content(P(80, 146), anchor: "west", text(size: 9.6pt, weight: "bold", fill: luma(45))[Vscode-python])

  // 表单字段
  draw.content(P(40, 198), anchor: "west", text(size: 7.2pt, fill: luma(120))[Friendly name])
  draw.line(P(40, 228), P(248, 228), stroke: 0.6pt + luma(130))
  draw.content(P(40, 216), anchor: "west", text(size: 8.4pt, fill: luma(55))[vscode-python])
  draw.content(P(292, 198), anchor: "west", text(size: 7.2pt, fill: luma(120))[Version])
  draw.content(P(292, 198), anchor: "west", text(size: 0pt)[])
  draw.circle(P(352, 192), radius: 7 * u, fill: luma(160), stroke: none)
  draw.content(P(352, 192), text(size: 6pt, fill: white)[?])
  draw.line(P(292, 228), P(625, 228), stroke: 0.6pt + luma(130))
  draw.content(P(292, 216), anchor: "west", text(size: 8.4pt, fill: luma(55))[1.11.27])
  draw.line(P(292, 238), P(620, 238), stroke: 1.2pt + rgb("#e07b39"))
  draw.line(P(600, 230), P(610, 240), stroke: 1.4pt + rgb("#e07b39"), mark: (end: "stealth"))

  // 按钮
  draw.rect(P(1085, 208), P(1210, 252), fill: white, stroke: 1.0pt + luma(140), radius: 8pt)
  draw.content(P(1147, 230), text(size: 8.8pt, fill: luma(70))[Cancel])
  draw.rect(P(1230, 208), P(1355, 252), fill: white, stroke: 1.0pt + rgb("#d9534f"), radius: 8pt)
  draw.content(P(1292, 230), text(size: 8.8pt, fill: rgb("#d9534f"))[Launch])

  // 底部分隔线与可折叠栏
  draw.line(P(20, 308), P(W - 20, 308), stroke: 0.6pt + luma(200))
  draw.content(P(34, 362), anchor: "west", text(size: 10.8pt, weight: "bold", fill: luma(40))[Vscode-python configurations])
  draw.line(P(1318, 352), P(1330, 364), P(1342, 352), stroke: 1.4pt + luma(80))
})
