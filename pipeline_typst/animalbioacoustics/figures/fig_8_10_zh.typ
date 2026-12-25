// 图 8.10 检测性能混淆矩阵（2×2 表）：真正例/假正例/假负例/真负例
#set page(width: 12cm, height: 5.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 560
#let H = 236
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 表格线
#let hline(x0, x1, y, th: 1.4pt) = draw.line(P(x0, y), P(x1, y), stroke: th + ink)
#let vline(x, y0, y1, th: 1.4pt) = draw.line(P(x, y0), P(x, y1), stroke: th + ink)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 外框列：左上留空区，右侧上两行标题
  // 坐标：x 列：0..15（留白）、15..128（报告输出标签）、128..238、238..400、400..560
  // y 行：0..28（检测器输入 标题）、28..74（信号存在/缺失）、74..120（报告输出行1）、120..166（行2）
  // 标题"检测器输入"跨两列（238..560）
  draw.rect(P(238, 0), P(560, 28), fill: none, stroke: 1.4pt + ink)
  draw.content(P(399, 14), anchor: "center", text(size: 14pt, fill: ink)[检测器输入])
  draw.rect(P(238, 28), P(399, 74), fill: none, stroke: 1.4pt + ink)
  draw.content(P(318, 51), anchor: "center", text(size: 14pt, fill: ink)[信号存在])
  draw.rect(P(399, 28), P(560, 74), fill: none, stroke: 1.4pt + ink)
  draw.content(P(479, 51), anchor: "center", text(size: 14pt, fill: ink)[信号缺席])
  // 左侧大框：报告输出（跨两行）
  draw.rect(P(0, 74), P(128, 166), fill: none, stroke: 1.4pt + ink)
  draw.content(P(64, 120), anchor: "center", text(size: 14pt, fill: ink)[报告输出])
  // 行标签
  draw.rect(P(128, 74), P(238, 120), fill: none, stroke: 1.4pt + ink)
  draw.content(P(183, 97), anchor: "center", text(size: 14pt, fill: ink)[信号存在])
  draw.rect(P(128, 120), P(238, 166), fill: none, stroke: 1.4pt + ink)
  draw.content(P(183, 143), anchor: "center", text(size: 14pt, fill: ink)[信号缺席])
  // 四个数据格
  draw.rect(P(238, 74), P(399, 120), fill: none, stroke: 1.4pt + ink)
  draw.content(P(318, 90), anchor: "center", text(size: 13pt, fill: ink)[真正例（TP）])
  draw.content(P(318, 110), anchor: "center", text(size: 13pt, fill: ink)[正确检测])
  draw.rect(P(399, 74), P(560, 120), fill: none, stroke: 1.4pt + ink)
  draw.content(P(479, 90), anchor: "center", text(size: 13pt, fill: ink)[假正例（FP）])
  draw.content(P(479, 110), anchor: "center", text(size: 13pt, fill: ink)[误报])
  draw.rect(P(238, 120), P(399, 166), fill: none, stroke: 1.4pt + ink)
  draw.content(P(318, 136), anchor: "center", text(size: 13pt, fill: ink)[假负例（FN）])
  draw.content(P(318, 156), anchor: "center", text(size: 13pt, fill: ink)[漏检])
  draw.rect(P(399, 120), P(560, 166), fill: none, stroke: 1.4pt + ink)
  draw.content(P(479, 136), anchor: "center", text(size: 13pt, fill: ink)[真负例（TN）])
  draw.content(P(479, 156), anchor: "center", text(size: 13pt, fill: ink)[正确拒判])
})
