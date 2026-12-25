// =====================================================================
// 图 11 —— Model Diffing 与 Crosscoders 概念示意
// 原图：images/11_ModelDiffing.png（2021×1168）
// 结构：左右两列分别为 MODEL 1 / MODEL 2 的 Transformer 堆叠，
//       中间为 Crosscoders 模块与 MODEL DIFF 差异直方图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_mk.typ": *

#let W = 2021
#let H = 1168
#let wcm = 18.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial",), size: 5pt, lang: "zh", region: "cn")

#let c-purp = rgb("#cbb6f2")
#let c-purp2 = rgb("#b79cf0")
#let c-green = rgb("#c8f4cf")
#let c-green2 = rgb("#a9e8b4")
#let c-red = rgb("#f8c3b0")
#let c-red2 = rgb("#f4a48c")
#let c-yel = rgb("#ffd66b")
#let c-yel2 = rgb("#ffe6a0")

// 单个注意力/MLP 模块
#let block(P, x, y, w, h, label, fill, stroke) = {
  rrect(P, u: u, x, y, w, h, fill: fill, stroke: (paint: stroke, thickness: 1.4pt), r: 2)
  txt(P, x + w/2, y + h/2, label, size: 6.4pt, fill: ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：MODEL 1 =================
  let lx = 150; let lw = 225
  txt(P, lx + lw/2, 22, [输出 logits], size: 7pt)
  trap(P, lx + lw/2, 105, 185, 130, 75, c-purp2, scol: rgb("#6a4fa8"), sw: 1.5pt)
  txt(P, lx + lw/2, 105, [反嵌入], size: 6.2pt)
  plusnode(P, u: u, lx + lw/2, 185, 21)
  block(P, lx, 220, lw, 65, [MLP], c-green, rgb("#4aa860"))
  plusnode(P, u: u, lx + lw/2, 305, 21)
  block(P, lx, 340, lw, 65, [注意力], c-red, rgb("#c0563a"))
  plusnode(P, u: u, lx + lw/2, 425, 21)
  block(P, lx, 460, lw, 65, [MLP], c-green, rgb("#4aa860"))
  plusnode(P, u: u, lx + lw/2, 545, 21)
  block(P, lx, 580, lw, 65, [注意力], c-red, rgb("#c0563a"))
  plusnode(P, u: u, lx + lw/2, 665, 21)
  block(P, lx, 700, lw, 65, [MLP], c-green, rgb("#4aa860"))
  plusnode(P, u: u, lx + lw/2, 785, 21)
  block(P, lx, 820, lw, 65, [注意力], c-red, rgb("#c0563a"))
  trap(P, lx + lw/2, 952, 185, 130, 75, c-purp2, scol: rgb("#6a4fa8"), sw: 1.5pt)
  txt(P, lx + lw/2, 952, [嵌入], size: 6.2pt)
  txt(P, lx + lw/2, 1022, [词元], size: 7pt)
  rrect(P, u: u, lx + 30, 1048, 165, 62, fill: rgb("#e8f4ff"), stroke: (paint: rgb("#4a90d0"), thickness: 1.4pt), r: 3)
  txt(P, lx + lw/2, 1079, [模型 1], size: 7pt)
  // 残差流连线
  draw.line(P(lx + lw/2, 1050), P(lx + lw/2, 995), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(lx + lw/2, 66), P(lx + lw/2, 26), stroke: (paint: ink, thickness: 1.6pt))
  for yy in (185, 305, 425, 545, 665, 785) {
    draw.line(P(lx + 20, yy), P(lx - 60, yy), stroke: (paint: ink, thickness: 1.4pt))
  }
  draw.line(P(lx - 60, 185), P(lx - 60, 785), stroke: (paint: ink, thickness: 1.4pt))
  // 残差流标签
  draw.content(P(lx - 130, 485), anchor: "center", rotate(-90deg, reflow: true, text(size: 6.2pt, fill: ink, "RESIDUAL STREAM")))

  // ================= 右：MODEL 2 =================
  let rx = 1680
  txt(P, rx + lw/2, 22, [输出 logits], size: 7pt)
  trap(P, rx + lw/2, 105, 185, 130, 75, c-purp2, scol: rgb("#6a4fa8"), sw: 1.5pt)
  txt(P, rx + lw/2, 105, [反嵌入], size: 6.2pt)
  plusnode(P, u: u, rx + lw/2, 185, 21)
  block(P, rx, 220, lw, 65, [MLP], c-green, rgb("#4aa860"))
  plusnode(P, u: u, rx + lw/2, 305, 21)
  block(P, rx, 340, lw, 65, [注意力], c-red, rgb("#c0563a"))
  plusnode(P, u: u, rx + lw/2, 425, 21)
  block(P, rx, 460, lw, 65, [MLP], c-green, rgb("#4aa860"))
  plusnode(P, u: u, rx + lw/2, 545, 21)
  block(P, rx, 580, lw, 65, [注意力], c-red, rgb("#c0563a"))
  plusnode(P, u: u, rx + lw/2, 665, 21)
  block(P, rx, 700, lw, 65, [MLP], c-green, rgb("#4aa860"))
  plusnode(P, u: u, rx + lw/2, 785, 21)
  block(P, rx, 820, lw, 65, [注意力], c-red, rgb("#c0563a"))
  trap(P, rx + lw/2, 952, 185, 130, 75, c-purp2, scol: rgb("#6a4fa8"), sw: 1.5pt)
  txt(P, rx + lw/2, 952, [嵌入], size: 6.2pt)
  txt(P, rx + lw/2, 1022, [词元], size: 7pt)
  rrect(P, u: u, rx + 30, 1048, 165, 62, fill: rgb("#e8f4ff"), stroke: (paint: rgb("#4a90d0"), thickness: 1.4pt), r: 3)
  txt(P, rx + lw/2, 1079, [模型 2], size: 7pt)
  draw.line(P(rx + lw/2, 1050), P(rx + lw/2, 995), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(rx + lw/2, 66), P(rx + lw/2, 26), stroke: (paint: ink, thickness: 1.6pt))
  for yy in (185, 305, 425, 545, 665, 785) {
    draw.line(P(rx + lw - 20, yy), P(rx + lw + 60, yy), stroke: (paint: ink, thickness: 1.4pt))
  }
  draw.line(P(rx + lw + 60, 185), P(rx + lw + 60, 785), stroke: (paint: ink, thickness: 1.4pt))

  // ================= 中左：MODEL DIFF =================
  rrect(P, u: u, 480, 210, 420, 405, fill: white, stroke: (paint: ink, thickness: 3.2pt), r: 18)
  txt(P, 512, 262, [模型差异], size: 11pt, anchor: "west", weight: "bold")
  draw.line(P(510, 300), P(870, 300), stroke: (paint: rgb("#aaaaaa"), thickness: 1.5pt, dash: (6pt, 5pt)))
  // 两个小柱状图
  rrect(P, u: u, 590, 355, 28, 62, fill: rgb("#ffcf4d"), r: 1)
  rrect(P, u: u, 625, 310, 28, 107, fill: rgb("#49b6e8"), r: 1)
  txt(P, 620, 448, [模型 1], size: 6.5pt)
  rrect(P, u: u, 720, 350, 28, 62, fill: rgb("#ffcf4d"), r: 1)
  rrect(P, u: u, 755, 383, 28, 29, fill: rgb("#49b6e8"), r: 1)
  txt(P, 750, 448, [模型 2], size: 6.5pt)
  txt(P, 838, 358, [$z$], size: 8pt)
  draw.line(P(510, 478), P(870, 478), stroke: (paint: rgb("#aaaaaa"), thickness: 1.5pt, dash: (6pt, 5pt)))
  txt(P, 502, 522, [大 Δ = 变化的特征], size: 5.6pt, anchor: "west", weight: "bold")
  // 右侧黑色指示三角
  draw.line(P(918, 410), P(955, 438), P(918, 466), close: true, fill: ink, stroke: none)

  // ================= 中间：CROSSCODERS =================
  let cx0 = 945; let cw = 620; let cx1 = cx0 + cw
  rrect(P, u: u, cx0, 120, cw, 680, fill: rgb("#fff7dc"), stroke: (paint: rgb("#f2c94c"), thickness: 2.2pt), r: 16)
  rrect(P, u: u, cx0 + 135, 100, 350, 42, fill: c-yel, stroke: none, r: 10)
  txt(P, cx0 + cw/2, 121, [交叉编码器], size: 9pt, weight: "bold")
  rrect(P, u: u, cx0 + 215, 790, 190, 60, fill: rgb("#fff7dc"), stroke: (paint: rgb("#f2c94c"), thickness: 1.6pt), r: 4)
  txt(P, cx0 + cw/2, 820, [交叉编码器], size: 7pt)
  // 顶部特征向量
  draw.line(P(1080, 215), P(1160, 215), stroke: (paint: rgb("#cbe85a"), thickness: 12pt, cap: "round"))
  txt(P, 1190, 215, [$h_"M1"$], size: 7.5pt)
  draw.line(P(1280, 215), P(1360, 215), stroke: (paint: rgb("#3fb0e0"), thickness: 12pt, cap: "round"))
  txt(P, 1390, 215, [$h_"M2"$], size: 7.5pt)
  // 解码权重梯形（两片交叉）
  draw.line(P(1045, 270), P(1150, 270), P(1125, 360), P(1020, 330), close: true, fill: rgb("#f2f2f2"), stroke: (paint: rgb("#888888"), thickness: 1pt))
  draw.line(P(1045, 270), P(1150, 270), P(1400, 330), P(1290, 360), close: true, fill: rgb("#f2f2f2"), stroke: (paint: rgb("#888888"), thickness: 1pt))
  txt(P, 1100, 305, [$W_"out"^"M1"$], size: 7pt)
  txt(P, 1310, 305, [$W_"out"^"M2"$], size: 7pt)
  // 中间潜变量条 z
  rrect(P, u: u, 1015, 375, 480, 46, fill: white, stroke: (paint: ink, thickness: 1.8pt), r: 4)
  let cols = (rgb("#f6d44a"), rgb("#8ecae6"), rgb("#ffffff"), rgb("#e8a0a8"), rgb("#ffffff"), rgb("#f6d44a"), rgb("#8ecae6"), rgb("#ffffff"), rgb("#e8a0a8"), rgb("#8ecae6"), rgb("#ffffff"), rgb("#f6d44a"), rgb("#e8a0a8"))
  for i in range(13) {
    let xx = 1042 + i * 35
    draw.circle(P(xx, 398), radius: 12 * u, fill: cols.at(i), stroke: (paint: ink, thickness: 1pt))
  }
  txt(P, 1515, 398, [$z$], size: 8pt)
  // 输入权重梯形
  draw.line(P(1045, 470), P(1150, 470), P(1125, 555), P(1020, 525), close: true, fill: rgb("#f2f2f2"), stroke: (paint: rgb("#888888"), thickness: 1pt))
  draw.line(P(1045, 470), P(1150, 470), P(1400, 525), P(1290, 555), close: true, fill: rgb("#f2f2f2"), stroke: (paint: rgb("#888888"), thickness: 1pt))
  txt(P, 1100, 505, [$W_"in"^"M1"$], size: 7pt)
  txt(P, 1310, 505, [$W_"in"^"M2"$], size: 7pt)
  // 下方特征向量
  draw.line(P(1080, 645), P(1160, 645), stroke: (paint: rgb("#cbe85a"), thickness: 12pt, cap: "round"))
  txt(P, 1190, 645, [$h_"M1"$], size: 7.5pt)
  draw.line(P(1280, 645), P(1360, 645), stroke: (paint: rgb("#3fb0e0"), thickness: 12pt, cap: "round"))
  txt(P, 1390, 645, [$h_"M2"$], size: 7.5pt)
  // 箭头
  arrow(P, 1255, 610, 1255, 440, w: 1.8pt, head: 9)
  arrow(P, 1255, 350, 1255, 240, w: 1.8pt, head: 9)
  txt(P, 1210, 475, [$ξ$], size: 8pt)
  txt(P, 1275, 550, [$Σ$], size: 10pt)

  // 连接箭头
  arrow(P, 920, 610, 560, 760, w: 1.6pt, head: 8)
  arrow(P, 1560, 630, 1660, 780, w: 1.6pt, head: 8)
})
