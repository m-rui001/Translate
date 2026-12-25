// =====================================================================
// 图 19.10  TFLite Micro 基准测试分区：Open Division / Closed Division
//           与 Reference Implementation 的组成模块
// 原图：fig_19_10.png（1065×653 px）。绿色=Open Division 组件，
// 深蓝=Closed Division 组件；左右双向箭头表示提交与参考实现对比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let u = W / 1065
#let H = 653
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh")
#let bg = rgb("#d6e5ec")
#let green = rgb("#1f9a7a")
#let blue = rgb("#1f4e6e")
#let red = rgb("#9a1a1a")

#canvas({
  draw.rect(P(0, 0), P(1065, 653), fill: white, stroke: none)
  let box(x1, y1, x2, y2, t, fill, col: white, fs: 11pt) = {
    draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: none)
    draw.content(P((x1 + x2) / 2, (y1 + y2) / 2), text(size: fs, fill: col, t), anchor: "center")
  }
  // ---------- Open Division 底板 ----------
  draw.rect(P(80, 30), P(592, 272), fill: bg, stroke: none)
  draw.content(P(336, 48), text(size: 15pt)[开放组], anchor: "center")
  draw.content(P(470, 120), text(size: 11pt)[提交 A], anchor: "center")
  // 虚线框
  draw.rect(P(400, 110), P(580, 260), fill: none, stroke: (paint: green, thickness: 1.2pt, dash: "dashed"))
  box(420, 160, 560, 198, [训练脚本], green)
  box(420, 206, 560, 244, [模型架构], green)
  draw.content(P(150, 166), text(size: 8.5pt)[提交 A 比参考实现], anchor: "center")
  draw.content(P(150, 194), text(size: 8.5pt)[快 n 倍], anchor: "center")
  // ---------- Closed Division 底板 ----------
  draw.rect(P(80, 300), P(592, 592), fill: bg, stroke: none)
  draw.content(P(336, 318), text(size: 15pt)[封闭组], anchor: "center")
  // Submission B
  draw.content(P(204, 358), text(size: 11pt)[提交 B], anchor: "center")
  draw.rect(P(110, 372), P(298, 570), fill: none, stroke: (paint: blue, thickness: 1.2pt, dash: "dashed"))
  box(126, 384, 282, 420, [量化], blue)
  box(126, 432, 282, 490, [硬件相关组件], blue, fs: 10pt)
  box(126, 506, 282, 560, [部署相关组件], blue, fs: 10pt)
  // vs.
  draw.content(P(352, 468), text(size: 11pt)[对比], anchor: "center")
  // Submission C
  draw.content(P(488, 358), text(size: 11pt)[提交 C], anchor: "center")
  draw.rect(P(392, 372), P(580, 570), fill: none, stroke: (paint: blue, thickness: 1.2pt, dash: "dashed"))
  box(408, 384, 564, 420, [量化], blue)
  box(408, 432, 564, 490, [硬件相关组件], blue, fs: 10pt)
  box(408, 506, 564, 560, [部署相关组件], blue, fs: 10pt)
  // ---------- Reference Implementation ----------
  draw.rect(P(620, 30), P(968, 592), fill: bg, stroke: none)
  draw.content(P(794, 48), text(size: 15pt)[参考实现], anchor: "center")
  box(640, 66, 944, 104, [训练数据], green)
  box(640, 114, 944, 152, [训练脚本], green)
  box(640, 164, 944, 202, [模型架构], green)
  box(640, 214, 944, 252, [剪枝], green)
  box(640, 276, 944, 314, [量化], blue)
  box(640, 332, 944, 406, [硬件相关组件], blue)
  draw.content(P(792, 394), text(size: 8pt, fill: white)[如 CPU、SoC、硬件加速器], anchor: "center")
  box(640, 436, 944, 560, [部署相关组件], blue)
  draw.content(P(792, 524), text(size: 8pt, fill: white)[如编译器、推理框架、核函数], anchor: "center")
  // 双向箭头
  let darrow(x, y) = draw.line(P(x - 10, y), P(x + 10, y), stroke: 4pt + rgb("#1f7a8a"), mark: (both: ">", fill: rgb("#1f7a8a"), scale: 1.4))
  darrow(592, 160); darrow(592, 460)
  // 底部图例
  draw.rect(P(270, 610), P(300, 634), fill: green, stroke: none)
  draw.content(P(310, 622), text(size: 10pt)[开放组], anchor: "west")
  draw.rect(P(450, 610), P(480, 634), fill: blue, stroke: none)
  draw.content(P(490, 622), text(size: 10pt)[封闭组], anchor: "west")
})
