// =====================================================================
// 图 7.1 —— 简单节点矩阵示意（CeTZ 手工重绘）
// 原图：pipeline_typst/sparselinearsystems/figures/fig7.1.png（130×352 px）
//
// 内容：一个 L 形的矩阵块示意图。左上方为对角块 $L_"diag"$，其右边界
// 由一条斜线连接到下方的矩形块 $L_"rect"$；主体是一个竖向长方框。
// 主元候选被限制在对角线上的方阵块 $L_"diag"$ 中。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 130
#let H = 352
#let u = 5.5 / W          // 宽 5.5 cm，保持原图宽高比
#set page(width: 5.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1A1A1A")
#let st = 1.2pt + ink

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 对角块：补齐上边，避免原图裁切造成的开口
  draw.line(P(11, 0), P(55, 0), P(119, 75), P(11, 75), close: true, fill: rgb("#eef4fa"), stroke: st)
  // 矩形块
  draw.line(P(11, 75), P(11, 346), P(119, 346), P(119, 75), close: true, fill: rgb("#fafafa"), stroke: st)
  // 中间分隔横线
  draw.line(P(11, 75), P(119, 75), stroke: st)

  // 块标签（数学斜体）
  draw.content(P(47, 40), anchor: "center", text(size: 26pt, fill: ink)[$L_"diag"$])
  draw.content(P(62, 220), anchor: "center", text(size: 27pt, fill: ink)[$L_"rect"$])
})
