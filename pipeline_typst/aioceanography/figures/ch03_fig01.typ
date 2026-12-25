// =====================================================================
// 图 ch03_fig01 —— 多层 ConvLSTM 时空展开结构（预测模型整体框架）
// 原图 925×536：3 层（n=1,2,4）× 3 时间步（t-1,t,t+1）的 ConvLSTM 单元网格，
// 红色箭头为细胞状态 C，紫色为隐藏状态 H，蓝色为预测输出
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 536
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let red = rgb("#e04040")
#let purple = rgb("#8060c0")
#let blue = rgb("#3a7ac0")
#let green = rgb("#c8e0b0")

// 单元格尺寸与坐标
#let cw = 142
#let ch = 96
#let cols = (206, 376, 546)
#let rows = (64, 214, 376)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 每层（行）的蓝色外框信号区
  // 行标签 n=1,2,4
  txt(172, rows.at(0) + ch / 2, [$n=1$], size: 9pt, anchor: "east")
  txt(172, rows.at(1) + ch / 2, [$n=2$], size: 9pt, anchor: "east")
  txt(172, rows.at(2) + ch / 2, [$n=4$], size: 9pt, anchor: "east")

  // 列时间标签
  for c in range(3) {
  }
  txt(cols.at(0) + cw / 2, 34, [$t-1$], size: 10pt)
  txt(cols.at(1) + cw / 2, 34, [$t$], size: 10pt)
  txt(cols.at(2) + cw / 2, 34, [$t+1$], size: 10pt)
  txt(640, 34, [预测], size: 10pt)

  // 画 3×3 单元（绿色圆角）与层间/时间连接
  for r in range(3) {
    for c in range(3) {
      let x = cols.at(c)
      let y = rows.at(r)
      rect(x, y, x + cw, y + ch, fill: green, stroke: rgb("#6a9a4a"), radius: 6pt)
      txt(x + cw / 2, y + ch / 2 - 8, [ConvLSTM], size: 8pt, weight: "bold")
      txt(x + cw / 2, y + ch / 2 + 8, [单元], size: 8pt)
      // 水平：细胞状态（红）与隐藏状态（紫）
      if c < 2 {
        arr((x + cw - 4, y + ch / 2 - 10), (cols.at(c + 1) - 4, y + ch / 2 - 10), stroke: 1.6pt, fill: red, scale: 0.7)
        arr((x + cw - 4, y + ch / 2 + 12), (cols.at(c + 1) - 4, y + ch / 2 + 12), stroke: 1.6pt, fill: purple, scale: 0.7)
      }
      // 竖直：上层隐藏状态向下传（紫），下层预测向上（蓝）
      if r < 2 {
        arr((x + cw / 2 - 18, y + ch), (x + cw / 2 - 18, rows.at(r + 1)), stroke: 1.4pt, fill: purple, scale: 0.65)
        arr((x + cw / 2 + 18, rows.at(r + 1)), (x + cw / 2 + 18, y + ch), stroke: 1.4pt, fill: blue, scale: 0.65)
      }
      // 最右列 → 预测输出（蓝）
      if c == 2 {
        arr((x + cw - 2, y + ch / 2 + 16), (x + cw + 44, y + ch / 2 + 16), stroke: 1.4pt, fill: blue, scale: 0.7)
      }
    }
    // 行末预测标签
    txt(cols.at(2) + cw + 70, rows.at(r) + ch / 2 + 16, [预测], size: 9pt, fill: blue)
  }
  // 第一列输入标签
  txt(196, rows.at(0) + ch / 2 + 4, [$C^(n)$], size: 9pt, anchor: "east")
  txt(196, rows.at(1) + ch / 2 + 4, [$H^(n)$], size: 9pt, anchor: "east")
  txt(196, rows.at(2) + ch / 2 + 4, [$X$], size: 9pt, anchor: "east")

  // 底部图例
  let ly = 514
  arr((88, ly), (140, ly), stroke: 1.6pt, fill: red, scale: 0.7)
  txt(150, ly, [细胞状态], size: 9pt, anchor: "west")
  arr((332, ly), (384, ly), stroke: 1.6pt, fill: purple, scale: 0.7)
  txt(394, ly, [隐藏状态], size: 9pt, anchor: "west")
  arr((548, ly), (600, ly), stroke: 1.6pt, fill: blue, scale: 0.7)
  txt(610, ly, [预测], size: 9pt, anchor: "west")
})
