// ============================================================
//  《音乐性的起源》示意图（CeTZ 重绘，中文标注）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-ink = rgb("#1b2430")
#let c-navy = rgb("#1d3a5f")
#let c-teal = rgb("#2c6e7f")
#let c-gold = rgb("#b5772e")
#let c-grey = rgb("#d5dbe2")
#let c-fill = rgb("#eef2f6")

#let cline(a, b, paint: c-ink, thickness: 1pt, dash: none) = {
  if dash == none {
    draw.line(a, b, stroke: (paint: paint, thickness: thickness))
  } else {
    draw.line(a, b, stroke: (paint: paint, thickness: thickness, dash: "dashed"))
  }
}

#let carrow(a, b, both: false, scale: 0.55, paint: c-ink, thickness: 0.9pt) = {
  let mk = if both { (both: "stealth", scale: scale) } else { (end: "stealth", scale: scale) }
  draw.line(a, b, stroke: (paint: paint, thickness: thickness), mark: mk)
}

#let ccurve(pts, both: false, scale: 0.55, paint: c-ink, thickness: 0.9pt) = {
  let mk = if both { (both: "stealth", scale: scale) } else { (end: "stealth", scale: scale) }
  if pts.len() == 4 {
    draw.bezier(pts.at(0), pts.at(3), pts.at(1), pts.at(2), stroke: (paint: paint, thickness: thickness), mark: mk)
  } else {
    draw.bezier(pts.at(0), pts.at(2), pts.at(1), stroke: (paint: paint, thickness: thickness), mark: mk)
  }
}

#let cdot(x, y, r: 0.11, fill: c-ink, stroke: none) = {
  draw.circle((x, y), radius: r, fill: fill, stroke: stroke)
}

#let clabel(x, y, body, size: 8.4pt, fill: c-ink, weight: "regular") = {
  draw.content((x, y), text(size: size, fill: fill, weight: weight, body), anchor: "center")
}

#let clabel_l(x, y, body, size: 8.4pt, fill: c-ink, weight: "regular") = {
  draw.content((x, y), text(size: size, fill: fill, weight: weight, body), anchor: "west")
}

#let cbox(x1, y1, x2, y2, body, fill: white, stroke: c-ink, dashed: false, size: 8.2pt, bold: false, radius: 0.03) = {
  if dashed {
    draw.rect((x1, y1), (x2, y2), radius: radius, fill: fill,
      stroke: (paint: stroke, thickness: 0.75pt, dash: "dashed"))
  } else {
    draw.rect((x1, y1), (x2, y2), radius: radius, fill: fill,
      stroke: (paint: stroke, thickness: 0.9pt))
  }
  draw.content(((x1 + x2) / 2, (y1 + y2) / 2), block(width: ((x2 - x1) * 1cm) - 0.16cm, {
    set par(first-line-indent: 0pt, justify: false, leading: 0.62em, spacing: 0.1em)
    set text(font: ("Times New Roman", "Noto Sans SC"), size: size, fill: c-ink, weight: if bold { "bold" } else { "regular" })
    align(center, body)
  }), anchor: "center")
}

// ------------------------------------------------------------
// 图 1.1 音乐性演化的新达尔文主义视角
// ------------------------------------------------------------
#let fig1_1() = canvas({
  import draw: *
  // 主树枝干
  cline((0.25, 2.35), (1.55, 2.35), thickness: 1.1pt)
  // 树干上的双斜线（表示更远古）
  cline((0.48, 2.22), (0.64, 2.48), thickness: 0.8pt)
  cline((0.60, 2.22), (0.76, 2.48), thickness: 0.8pt)
  // 分叉：上支（A/B 支系）与下支（C）
  cline((1.55, 2.35), (1.55, 3.72), thickness: 1.1pt)
  cline((1.55, 2.35), (1.55, 1.12), thickness: 1.1pt)
  // A/B 支系：共同祖先 CA
  cline((1.55, 3.72), (3.55, 3.72), thickness: 1.1pt)
  cdot(3.62, 3.72, r: 0.135)
  clabel(3.45, 3.25, [CA], size: 9pt)
  cline((3.62, 3.72), (3.62, 4.38), thickness: 1.1pt)
  cline((3.62, 3.72), (3.62, 3.05), thickness: 1.1pt)
  cline((3.62, 4.38), (5.4, 4.38), thickness: 1.1pt)
  cline((3.62, 3.05), (5.4, 3.05), thickness: 1.1pt)
  // 物种框 A（实心圆）、B（实心圆）、C（空心圆）
  draw.rect((5.4, 4.02), (6.35, 4.74), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  cdot(5.875, 4.38, r: 0.13)
  draw.rect((5.4, 2.69), (6.35, 3.41), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  cdot(5.875, 3.05, r: 0.13)
  cline((1.55, 1.12), (5.4, 1.12), thickness: 1.1pt)
  draw.rect((5.4, 0.76), (6.35, 1.48), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  cdot(5.875, 1.12, r: 0.13, fill: white, stroke: (paint: c-ink, thickness: 1pt))
  clabel(7.15, 4.38, [物种 A], size: 9pt)
  clabel(7.15, 3.05, [物种 B], size: 9pt)
  clabel(7.15, 1.12, [物种 C], size: 9pt)
  // 时间轴
  draw.line((7.7, 0.32), (0.9, 0.32), stroke: (paint: c-ink, thickness: 0.9pt), mark: (end: "stealth", scale: 0.55))
  cline((7.7, 0.24), (7.7, 0.40), thickness: 0.9pt)
  clabel(0.55, 0.05, [过去], size: 8pt)
  clabel(4.3, 0.05, [百万年], size: 8pt)
  clabel(7.55, 0.05, [现在], size: 8pt)
})

// ------------------------------------------------------------
// 图 1.2 音乐性的趋同演化
// ------------------------------------------------------------
#let fig1_2() = canvas({
  import draw: *
  cline((0.25, 2.35), (1.55, 2.35), thickness: 1.1pt)
  cline((0.48, 2.22), (0.64, 2.48), thickness: 0.8pt)
  cline((0.60, 2.22), (0.76, 2.48), thickness: 0.8pt)
  cline((1.55, 2.35), (1.55, 3.72), thickness: 1.1pt)
  cline((1.55, 2.35), (1.55, 1.12), thickness: 1.1pt)
  // A/B 共同祖先：空心圆（无该性状）
  cline((1.55, 3.72), (3.55, 3.72), thickness: 1.1pt)
  cdot(3.62, 3.72, r: 0.135, fill: white, stroke: (paint: c-ink, thickness: 1pt))
  clabel(3.45, 3.25, [CA], size: 9pt)
  cline((3.62, 3.72), (3.62, 4.38), thickness: 1.1pt)
  cline((3.62, 3.72), (3.62, 3.05), thickness: 1.1pt)
  cline((3.62, 4.38), (5.4, 4.38), thickness: 1.1pt)
  cline((3.62, 3.05), (5.4, 3.05), thickness: 1.1pt)
  draw.rect((5.4, 4.02), (6.35, 4.74), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  cdot(5.875, 4.38, r: 0.13)
  draw.rect((5.4, 2.69), (6.35, 3.41), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  cdot(5.875, 3.05, r: 0.13, fill: white, stroke: (paint: c-ink, thickness: 1pt))
  cline((1.55, 1.12), (5.4, 1.12), thickness: 1.1pt)
  draw.rect((5.4, 0.76), (6.35, 1.48), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  cdot(5.875, 1.12, r: 0.13)
  clabel(7.15, 4.38, [物种 A], size: 9pt)
  clabel(7.15, 3.05, [物种 B], size: 9pt)
  clabel(7.15, 1.12, [物种 C], size: 9pt)
  // 独立起源标记（C 支上的实心圆，表示同功）
  cdot(4.55, 1.12, r: 0.135)
  draw.line((7.7, 0.32), (0.9, 0.32), stroke: (paint: c-ink, thickness: 0.9pt), mark: (end: "stealth", scale: 0.55))
  cline((7.7, 0.24), (7.7, 0.40), thickness: 0.9pt)
  clabel(0.55, 0.05, [过去], size: 8pt)
  clabel(4.3, 0.05, [百万年], size: 8pt)
  clabel(7.55, 0.05, [现在], size: 8pt)
})

// 五角星辅助函数
#let star-mark(x, y, r: 0.15, fill: c-ink, stroke: none) = {
  let pts = range(10).map(i => {
    let ang = 90deg + i * 36deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * 0.42 }
    (x + rr * calc.cos(ang), y + rr * calc.sin(ang))
  })
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}

// ------------------------------------------------------------
// 图 1.3 音乐性的多成分视角
// ------------------------------------------------------------
#let fig1_3() = canvas({
  import draw: *
  // 树干与分叉
  cline((0.25, 3.15), (1.45, 3.15), thickness: 1.1pt)
  cline((0.45, 3.03), (0.60, 3.27), thickness: 0.8pt)
  cline((0.56, 3.03), (0.71, 3.27), thickness: 0.8pt)
  cline((1.45, 3.15), (1.45, 4.45), thickness: 1.1pt)
  cline((1.45, 3.15), (1.45, 1.15), thickness: 1.1pt)
  // C 支：带方形起源标记
  draw.rect((1.55, 1.02), (1.93, 1.36), fill: c-ink, stroke: none)
  cline((1.45, 1.15), (5.0, 1.15), thickness: 1.1pt)
  draw.rect((5.0, 0.72), (6.35, 1.98), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  cdot(5.675, 1.62, r: 0.125, fill: white, stroke: (paint: c-ink, thickness: 1pt))
  draw.rect((5.56, 1.20), (5.80, 1.44), fill: c-ink, stroke: none)
  star-mark(5.675, 0.99)
  // AB 支：共同祖先处实心圆
  cline((1.45, 4.45), (3.0, 4.45), thickness: 1.1pt)
  cdot(3.08, 4.45, r: 0.14)
  cline((3.08, 4.45), (3.08, 5.05), thickness: 1.1pt)
  cline((3.08, 4.45), (3.08, 3.45), thickness: 1.1pt)
  // A 支：方形 + 星形起源标记
  draw.rect((3.30, 4.91), (3.68, 5.25), fill: c-ink, stroke: none)
  star-mark(4.05, 5.08, r: 0.18)
  cline((3.08, 5.05), (5.0, 5.05), thickness: 1.1pt)
  draw.rect((5.0, 4.62), (6.35, 5.88), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  cdot(5.675, 5.52, r: 0.125)
  draw.rect((5.56, 5.10), (5.80, 5.34), fill: c-ink, stroke: none)
  star-mark(5.675, 4.89)
  cline((3.08, 3.45), (5.0, 3.45), thickness: 1.1pt)
  draw.rect((5.0, 3.02), (6.35, 4.28), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  cdot(5.675, 3.92, r: 0.125)
  draw.rect((5.56, 3.50), (5.80, 3.74), fill: white, stroke: (paint: c-ink, thickness: 0.9pt))
  star-mark(5.675, 3.29, fill: white)
  // 物种标签
  clabel_l(6.55, 5.34, [物种 A], size: 9pt, weight: "bold")
  clabel_l(6.55, 5.04, [（如人 _Homo sapiens_）], size: 7.6pt)
  clabel_l(6.55, 3.74, [物种 B], size: 9pt, weight: "bold")
  clabel_l(6.55, 3.44, [（如恒河猴 _Macaca mulatta_）], size: 7.6pt)
  clabel_l(6.55, 1.44, [物种 C], size: 9pt, weight: "bold")
  clabel_l(6.55, 1.14, [（如斑胸草雀 _Taeniopygia guttata_）], size: 7.6pt)
  // 时间轴
  draw.line((10.9, 0.30), (0.9, 0.30), stroke: (paint: c-ink, thickness: 0.9pt), mark: (end: "stealth", scale: 0.55))
  cline((10.9, 0.22), (10.9, 0.38), thickness: 0.9pt)
  clabel(0.55, 0.04, [过去], size: 8pt)
  clabel(5.9, 0.04, [百万年], size: 8pt)
  clabel(10.75, 0.04, [现在], size: 8pt)
})

// ------------------------------------------------------------
// 图 1.4 音乐性的神经认知模型
// ------------------------------------------------------------
#let fig1_4() = canvas({
  import draw: *
  // 外框（三个假定的成分组）
  draw.rect((0.05, 1.35), (1.35, 5.55), fill: none, stroke: (paint: c-ink, thickness: 0.7pt, dash: "dashed"), radius: 0.04)
  clabel(0.70, 3.45, [?], size: 13pt)
  draw.rect((1.65, 1.35), (5.15, 5.55), fill: none, stroke: (paint: c-ink, thickness: 0.7pt, dash: "dashed"), radius: 0.04)
  clabel(3.40, 5.85, [旋律认知], size: 9.5pt, weight: "bold")
  draw.rect((5.45, 1.35), (8.95, 5.55), fill: none, stroke: (paint: c-ink, thickness: 0.7pt, dash: "dashed"), radius: 0.04)
  clabel(7.20, 5.85, [节奏认知], size: 9.5pt, weight: "bold")
  draw.rect((9.25, 1.35), (10.55, 5.55), fill: none, stroke: (paint: c-ink, thickness: 0.7pt, dash: "dashed"), radius: 0.04)
  clabel(9.90, 3.45, [?], size: 13pt)

  // 旋律认知内部
  cbox(1.85, 1.72, 3.25, 2.95, [轮廓感知], size: 8.0pt)
  cbox(3.45, 1.72, 4.90, 2.95, [?], size: 10pt, dashed: true)
  cbox(2.55, 3.15, 4.15, 4.35, [相对音高], fill: c-grey, size: 8.4pt)
  cbox(2.55, 4.55, 4.15, 5.40, [音高的\ 调性编码], size: 8.0pt)
  carrow((2.95, 2.95), (3.15, 3.15), paint: c-ink, thickness: 0.8pt)
  carrow((4.05, 2.95), (3.65, 3.15), paint: c-ink, thickness: 0.8pt)
  carrow((3.35, 4.35), (3.35, 4.55), paint: c-ink, thickness: 0.8pt)

  // 节奏认知内部
  cbox(5.30, 1.72, 7.10, 2.95, [规律性感知], size: 7.8pt)
  cbox(7.25, 1.72, 8.70, 2.95, [?], size: 10pt, dashed: true)
  cbox(6.20, 3.15, 7.80, 4.35, [节拍感知], fill: c-grey, size: 8.4pt)
  cbox(6.20, 4.55, 7.80, 5.40, [节奏的\ 节律编码], size: 8.0pt)
  carrow((6.55, 2.95), (6.80, 3.15), paint: c-ink, thickness: 0.8pt)
  carrow((7.70, 2.95), (7.30, 3.15), paint: c-ink, thickness: 0.8pt)
  carrow((7.00, 4.35), (7.00, 4.55), paint: c-ink, thickness: 0.8pt)

  // 底部输入
  clabel(5.3, 0.62, [声学和/或触觉输入], size: 9pt)
  carrow((0.70, 1.05), (0.70, 1.35), paint: c-ink, thickness: 0.8pt)
  carrow((2.10, 1.05), (2.10, 1.35), paint: c-ink, thickness: 0.8pt)
  carrow((4.25, 1.05), (4.25, 1.35), paint: c-ink, thickness: 0.8pt)
  carrow((5.95, 1.05), (5.95, 1.35), paint: c-ink, thickness: 0.8pt)
  carrow((8.15, 1.05), (8.15, 1.35), paint: c-ink, thickness: 0.8pt)
  carrow((9.90, 1.05), (9.90, 1.35), paint: c-ink, thickness: 0.8pt)
  // 输入标签两侧的短引导线
  cline((0.70, 0.92), (3.45, 0.92), paint: c-ink, thickness: 0.45pt)
  cline((7.15, 0.92), (9.90, 0.92), paint: c-ink, thickness: 0.45pt)
})

// ------------------------------------------------------------
// 图 1.5 听觉运动逐渐演化（GAE）假说
// ------------------------------------------------------------
#let _brain(x0, y0, label) = {
  // 简化的脑侧面轮廓（额叶朝左，颞叶朝下）
  draw.bezier((x0 - 1.00, y0 + 0.05), (x0 + 0.98, y0 - 0.05), (x0 - 1.28, y0 + 1.05), (x0 + 1.22, y0 + 1.00), fill: rgb("#f4f6f8"), stroke: (paint: c-ink, thickness: 1.0pt))
  draw.bezier((x0 + 0.98, y0 - 0.05), (x0 + 0.50, y0 - 0.30), (x0 + 1.12, y0 - 0.42), (x0 + 0.82, y0 - 0.40), stroke: (paint: c-ink, thickness: 0.9pt))
  draw.bezier((x0 + 0.50, y0 - 0.30), (x0 - 1.00, y0 + 0.05), (x0 + 0.02, y0 - 0.78), (x0 - 1.12, y0 - 0.48), stroke: (paint: c-ink, thickness: 0.9pt))
  // 三个区域
  cdot(x0 - 0.28, y0 + 0.42, r: 0.16, fill: c-grey)
  cdot(x0 + 0.18, y0 + 0.28, r: 0.16, fill: c-grey)
  cdot(x0 + 0.08, y0 - 0.08, r: 0.16, fill: c-grey)
  clabel(x0 - 0.42, y0 + 0.72, [MPC], size: 7.0pt)
  clabel(x0 + 0.56, y0 + 0.56, [IPL], size: 7.0pt)
  clabel(x0 + 0.50, y0 - 0.42, [A1], size: 7.0pt)
  clabel(x0, y0 - 1.02, label, size: 9.5pt, weight: "bold")
}

#let _conn(x0, y0, w) = {
  ccurve(((x0 - 0.13, y0 + 0.42), (x0 - 0.02, y0 + 0.44), (x0 + 0.02, y0 + 0.36), (x0 + 0.04, y0 + 0.31)), both: true, thickness: w)
  ccurve(((x0 + 0.15, y0 + 0.14), (x0 + 0.12, y0 + 0.11), (x0 + 0.12, y0 + 0.08), (x0 + 0.10, y0 + 0.05)), both: true, thickness: w)
}

#let fig1_5() = canvas({
  import draw: *
  // 左：猕猴（连接较弱）
  _brain(1.4, 1.55, [猕猴])
  _conn(1.4, 1.55, 0.65pt)
  // 中：黑猩猩（连接中等）
  _brain(4.1, 1.55, [黑猩猩])
  _conn(4.1, 1.55, 1.3pt)
  clabel(4.55, 2.20, [?], size: 10pt)
  // 右：人类（连接最强）
  _brain(6.8, 1.55, [人类])
  _conn(6.8, 1.55, 2.2pt)
  // 图例
  cline((0.45, 0.05), (1.15, 0.05), thickness: 2.0pt)
  clabel_l(1.30, 0.05, [较粗线条表示假定更强的连接], size: 7.2pt, fill: luma(60))
  clabel_l(5.25, 0.05, [? 表示缺乏证据；MPC = 内侧前运动皮层，IPL = 顶下小叶，A1 = 初级听觉区], size: 7.2pt, fill: luma(60))
})



// ------------------------------------------------------------
// 图 3.1 自多样化系统的颗粒原理（示意）
// ------------------------------------------------------------
#let _part_square(x, y, s: 0.34, fill: white, stroke: c-ink) = {
  draw.rect((x, y), (x + s, y + s), fill: fill, stroke: (paint: stroke, thickness: 0.9pt))
}
#let _part_tri(x, y, s: 0.4, fill: white, stroke: c-ink) = {
  draw.line((x, y), (x + s / 2, y + s * 0.82), (x + s, y), close: true, fill: fill, stroke: (paint: stroke, thickness: 0.9pt))
}

#let fig3_1() = canvas({
  import draw: *
  // (a) 混合系统：空心圆 + 实心圆 = 灰圆
  cdot(0.55, 1.75, r: 0.42, fill: white, stroke: (paint: c-ink, thickness: 1.0pt))
  clabel(0.95, 1.75, [+], size: 12pt)
  cdot(1.45, 1.75, r: 0.42, fill: c-navy)
  clabel(1.85, 1.75, [=], size: 12pt)
  cdot(2.35, 1.75, r: 0.42, fill: luma(150))
  clabel(1.45, 0.55, [(a) 混合系统：成分相互平均，不产生新实体], size: 7.6pt)
  // (b) 颗粒系统：正方形 + 三角形 = 组合体（各自保持个体性）
  _part_square(3.55, 1.35, s: 0.62)
  clabel(4.40, 1.66, [+], size: 12pt)
  _part_tri(4.62, 1.35, s: 0.66)
  clabel(5.50, 1.66, [=], size: 12pt)
  _part_square(5.78, 1.35, s: 0.62)
  _part_tri(6.08, 1.35, s: 0.66, fill: c-grey)
  clabel(5.25, 0.55, [(b) 颗粒系统：成分保持个体性，组合产生新实体], size: 7.6pt)
  // (c) 由一两个离散元素生成的无穷组合之极小样本
  let shapes = (
    ((0.0, 0.0, 0.32, 0.0), (0.0, 1.0, 0.32, 0.0), (1.0, 0.0, 0.32, 0.0)),
    ((0.0, 0.0, 0.32, 0.0), (1.0, 0.0, 0.32, 0.0), (2.0, 0.0, 0.32, 0.0), (2.0, 0.0, 0.32, 1.0)),
    ((0.0, 0.0, 0.32, 0.0), (1.0, 0.0, 0.32, 0.0), (0.0, 0.0, 0.32, 1.0), (1.0, 0.0, 0.32, 1.0)),
    ((0.0, 0.0, 0.32, 0.0), (1.0, 0.0, 0.32, 0.0), (0.5, 0.0, 0.32, 1.0)),
    ((0.0, 0.0, 0.32, 0.0), (1.0, 0.0, 0.32, 0.0), (0.0, 0.0, 0.32, 1.0), (0.0, 0.0, 0.32, 2.0)),
  )
  let ox = 7.35
  for (k, pts) in shapes.enumerate() {
    let bx = ox + (calc.rem(k, 3)) * 1.18
    let by = 1.95 - (calc.quo(k, 3)) * 1.05
    for (j, (dx, dy, s, _)) in pts.enumerate() {
      draw.rect((bx + dx * 0.34, by + dy * 0.34), (bx + dx * 0.34 + s, by + dy * 0.34 + s), fill: if calc.rem(k + j, 2) == 0 { c-navy } else { c-teal }, stroke: none, radius: 0.03)
    }
  }
  clabel(8.85, 0.55, [(c) 离散非平均元素组合的无穷生成力之样本], size: 7.6pt)
})

// ------------------------------------------------------------
// 图 4.1 谐波结构与同时呈现声音时听觉客体数量的判定
// ------------------------------------------------------------
#let _freq_y(f) = 0.45 + (f - 100) / 1500 * 3.05
#let _freq_bar(x0, x1, f, paint: c-navy, w: 1.6pt) = {
  let y = _freq_y(f)
  draw.line((x0, y), (x1, y), stroke: (paint: paint, thickness: w))
}

#let fig4_1() = canvas({
  import draw: *
  let pw = 1.55
  let xs = (0.95, 3.50, 6.05, 8.60)
  // 坐标轴与面板标签
  for (k, x0) in xs.enumerate() {
    draw.line((x0, 0.45), (x0, 3.55), stroke: (paint: c-ink, thickness: 0.8pt))
    draw.line((x0, 0.45), (x0 + pw, 0.45), stroke: (paint: c-ink, thickness: 0.8pt))
    clabel(x0 + pw / 2, 3.80, [(#("ABCD".at(k)))], size: 9.5pt, weight: "bold")
  }
  // 频率轴标签（仅第一面板标刻度）
  clabel(0.55, 3.78, [频率 (Hz)], size: 7.8pt)
  for f in (200, 400, 800, 1200, 1600) {
    let y = _freq_y(f)
    cline((0.90, y), (0.95, y), thickness: 0.6pt)
    clabel(0.62, y, str(f), size: 6.8pt)
  }
  // A：单一复合音
  for f in (200, 400, 600, 800, 1000, 1200, 1400, 1600) {
    _freq_bar(xs.at(0) + 0.10, xs.at(0) + pw - 0.10, f)
  }
  // B：两个复合音（f0 = 200 与 260），谐波交错
  for f in (200, 400, 600, 800, 1000, 1200, 1400, 1600) {
    _freq_bar(xs.at(1) + 0.10, xs.at(1) + pw - 0.10, f, paint: c-navy, w: 1.5pt)
  }
  for f in (260, 520, 780, 1040, 1300, 1560) {
    _freq_bar(xs.at(1) + 0.10, xs.at(1) + pw - 0.10, f, paint: c-teal, w: 1.5pt)
  }
  // C：200 Hz 复合音中一个谐波失谐（1200 → 1235）
  for f in (200, 400, 600, 800, 1000, 1400, 1600) {
    _freq_bar(xs.at(2) + 0.10, xs.at(2) + pw - 0.10, f)
  }
  _freq_bar(xs.at(2) + 0.62, xs.at(2) + pw - 0.10, 1235, paint: c-gold, w: 1.8pt)
  // 失谐标注
  cline((xs.at(2) + 0.30, _freq_y(1235)), (xs.at(2) + 0.62, _freq_y(1235)), paint: c-gold, thickness: 0.6pt, dash: "dashed")
  clabel(xs.at(2) + 0.48, 2.78, [失谐], size: 6.8pt, fill: c-gold)
  // D：缺失基频（f0 = 200 缺失）
  for f in (400, 600, 800, 1000, 1200, 1400, 1600) {
    _freq_bar(xs.at(3) + 0.10, xs.at(3) + pw - 0.10, f)
  }
  cline((xs.at(3) + 0.10, _freq_y(200)), (xs.at(3) + pw - 0.10, _freq_y(200)), paint: luma(120), thickness: 0.7pt, dash: "dashed")
  clabel(xs.at(3) + pw / 2 + 0.12, _freq_y(200) - 0.20, [f0 缺失，仍闻 200 Hz], size: 6.6pt, fill: luma(70))
})

// ------------------------------------------------------------
// 图 4.2 音高接近性与速度对顺序声音流中听觉客体数量的影响
// ------------------------------------------------------------
#let fig4_2() = canvas({
  import draw: *
  let pw = 2.55
  let xs = (0.95, 4.05, 7.15)
  for (k, x0) in xs.enumerate() {
    draw.line((x0, 0.65), (x0, 3.65), stroke: (paint: c-ink, thickness: 0.7pt))
    draw.line((x0, 0.65), (x0 + pw, 0.65), stroke: (paint: c-ink, thickness: 0.7pt))
    clabel(x0 + pw / 2, 3.92, [(#("ABC".at(k)))], size: 9.5pt, weight: "bold")
  }
  clabel(0.45, 3.88, [频率], size: 7.8pt)
  clabel(9.55, 0.35, [时间], size: 7.8pt)
  // 共用三行高度：高、低
  let yh = 2.75
  let yl = 1.45
  let seg(x0, t0, t1, y) = {
    draw.line((x0 + t0, y), (x0 + t1, y), stroke: (paint: c-navy, thickness: 2.0pt))
  }
  let dlink(x0, t0, y0, t1, y1) = {
    draw.line((x0 + t0, y0), (x0 + t1, y1), stroke: (paint: c-ink, thickness: 0.6pt, dash: "dashed"))
  }
  // A：快节拍、音高接近 → 单一听觉客体，听到“奔马”节奏
  let a = xs.at(0)
  for (t0, t1, y) in (
    (0.12, 0.30, yh), (0.44, 0.62, yl), (0.76, 0.94, yh),
    (1.16, 1.34, yh), (1.48, 1.66, yl), (1.80, 1.98, yh),
    (2.20, 2.38, yh), (2.52, 2.70, yl), (2.84, 3.02, yh),
  ) { seg(a, t0, t1, y) }
  dlink(a, 0.30, yh, 0.44, yl); dlink(a, 0.62, yl, 0.76, yh)
  dlink(a, 0.94, yh, 1.16, yh); dlink(a, 1.34, yh, 1.48, yl)
  dlink(a, 1.66, yl, 1.80, yh); dlink(a, 1.98, yh, 2.20, yh)
  dlink(a, 2.38, yh, 2.52, yl); dlink(a, 2.70, yl, 2.84, yh)
  clabel(a + pw / 2, 0.22, [单一听觉客体（奔马节奏）], size: 7.6pt)
  // B：频率相隔远 → 两个听觉客体
  let b = xs.at(1)
  let bh = 3.05
  let bl = 1.10
  for t in (0.15, 0.95, 1.75) { draw.line((b + t, bh), (b + t + 0.18, bh), stroke: (paint: c-navy, thickness: 2.0pt)) }
  for t in (0.55, 1.35, 2.15) { draw.line((b + t, bl), (b + t + 0.18, bl), stroke: (paint: c-navy, thickness: 2.0pt)) }
  clabel(b + pw / 2, 0.22, [两个听觉客体：高声部与低声部], size: 7.6pt)
  // C：慢速 → 再次整合为单一听觉客体
  let c = xs.at(2)
  for (t0, t1, y) in (
    (0.15, 0.38, yh), (0.55, 0.78, yl), (0.95, 1.18, yh),
    (1.50, 1.73, yh), (1.90, 2.13, yl), (2.30, 2.53, yh),
  ) { seg(c, t0, t1, y) }
  dlink(c, 0.38, yh, 0.55, yl); dlink(c, 0.78, yl, 0.95, yh)
  dlink(c, 1.18, yh, 1.50, yh); dlink(c, 1.73, yh, 1.90, yl)
  dlink(c, 2.13, yl, 2.30, yh)
  clabel(c + pw / 2, 0.22, [慢速：重新整合为单一听觉客体], size: 7.6pt)
})

// ------------------------------------------------------------
// 图 7.1 具有发声学习与同步能力的物种及其系统发生关系
// ------------------------------------------------------------
#let _tick(x, y) = {
  draw.line((x - 0.09, y), (x - 0.02, y - 0.08), (x + 0.11, y + 0.10), stroke: (paint: c-teal, thickness: 1.4pt))
}

#let fig7_1() = canvas({
  import draw: *
  // 左侧系统发生树：叶标签与行坐标
  let rows = (
    ("鸣禽", 6.00), ("鹦鹉", 5.52), ("蜂鸟", 5.04),
    ("海狮", 4.30), ("鲸类", 3.82), ("蝙蝠", 3.34), ("大象", 2.86),
    ("新世界猴", 2.08), ("旧世界猴", 1.60), ("非人猿类", 1.12), ("人类", 0.64),
  )
  let ymap = rows.map(r => r.at(1))
  // 树根与主干
  cline((0.25, 3.30), (0.80, 3.30), thickness: 1.0pt)
  cline((0.80, 0.64), (0.80, 6.00), thickness: 1.0pt)
  // 分到鸟类（上三行）与哺乳类其余
  cline((0.80, 6.00), (1.35, 6.00), thickness: 1.0pt)
  cline((1.35, 5.04), (1.35, 6.00), thickness: 1.0pt)
  for y in (6.00, 5.52, 5.04) { cline((1.35, y), (2.20, y), thickness: 0.9pt) }
  cline((0.80, 0.64), (1.35, 0.64), thickness: 1.0pt)
  // 哺乳类分支
  cline((1.35, 0.64), (1.35, 4.30), thickness: 1.0pt)
  cline((1.35, 4.30), (2.20, 4.30), thickness: 0.9pt)
  cline((1.35, 3.82), (2.20, 3.82), thickness: 0.9pt)
  cline((1.35, 3.34), (2.20, 3.34), thickness: 0.9pt)
  cline((1.35, 2.86), (2.20, 2.86), thickness: 0.9pt)
  // 灵长类分支
  cline((1.35, 2.08), (1.90, 2.08), thickness: 0.9pt)
  cline((1.90, 0.64), (1.90, 2.08), thickness: 0.9pt)
  for y in (2.08, 1.60, 1.12, 0.64) { cline((1.90, y), (2.20, y), thickness: 0.9pt) }
  // 叶标签
  for (name, y) in rows {
    clabel_l(2.30, y, name, size: 8.2pt)
  }
  // 右侧能力表
  let tx = 5.15
  clabel(tx + 0.72, 6.62, [发声学习], size: 8.2pt, weight: "bold")
  clabel(tx + 1.62, 6.62, [同步], size: 8.2pt, weight: "bold")
  cline((tx, 6.42), (tx + 2.35, 6.42), thickness: 0.8pt)
  let checks = (
    (true, true), (true, true), (true, none),
    (none, true), (true, none), (true, none), (true, true),
    (none, none), (none, none), (none, none), (true, true),
  )
  for (k, (c1, c2)) in checks.enumerate() {
    let y = rows.at(k).at(1)
    if c1 == true { _tick(tx + 0.72, y) }
    if c1 == none and k == 3 { clabel(tx + 0.72, y, [?], size: 9.5pt) }
    if c2 == true { _tick(tx + 1.62, y) }
  }
  // 顶部类群标注
  clabel_l(0.25, 6.80, [系统发生树（脊椎动物）], size: 8.4pt, weight: "bold")
  cline((0.25, 6.70), (4.90, 6.70), thickness: 0.6pt)
  clabel_l(3.62, 6.15, [鸟类], size: 7.6pt, fill: luma(70))
  clabel_l(3.62, 3.95, [非灵长类哺乳动物], size: 7.6pt, fill: luma(70))
  clabel_l(3.62, 1.60, [灵长类], size: 7.6pt, fill: luma(70))
})

// ------------------------------------------------------------
// 图 10.1 基因与音乐性的联系（染色体示意图）
// ------------------------------------------------------------
#let _chr_bar(x0, x1, yc, h, bands, cent_x) = {
  // bands: list of (start,end,dark)
  let n = bands.len()
  for (i, b) in bands.enumerate() {
    let (s, e, dark) = b
    let xs = x0 + (x1 - x0) * s
    let xe = x0 + (x1 - x0) * e
    draw.rect((xs, yc - h / 2), (xe, yc + h / 2),
      fill: if dark { rgb("#1a1a1a") } else { white },
      stroke: none)
  }
  draw.rect((x0, yc - h / 2), (x1, yc + h / 2), stroke: 0.6pt + luma(40), fill: none)
  // centromere
  draw.rect((cent_x - 0.16, yc - h / 2), (cent_x + 0.16, yc + h / 2), fill: white, stroke: none)
  let zz = ((cent_x - 0.16, yc - h / 2), (cent_x - 0.08, yc - h / 4),
    (cent_x - 0.16, yc), (cent_x - 0.08, yc + h / 4), (cent_x - 0.16, yc + h / 2))
  draw.line(..zz, stroke: 0.6pt + luma(40))
  draw.line((cent_x + 0.16, yc - h / 2), (cent_x + 0.08, yc - h / 4),
    (cent_x + 0.16, yc), (cent_x + 0.08, yc + h / 4), (cent_x + 0.16, yc + h / 2), stroke: 0.6pt + luma(40))
}

#let _fig10_row(x, yc, chrname, bands, cent_x, p, q, marker, mlabel, sublabel) = {
  clabel_l(x, yc, chrname, size: 8.2pt)
  _chr_bar(x + 2.1, x + 9.6, yc, 0.62, bands, cent_x)
  clabel((x + 4.0), yc + 0.95, p, size: 8.4pt)
  clabel((x + 7.8), yc + 0.95, q, size: 8.4pt)
  draw.line((cent_x, yc + 0.42), (cent_x, yc + 0.78), stroke: 0.5pt + luma(40))
  if marker != none {
    let (ms, me) = marker
    let mx0 = x + 2.1 + (x + 9.6 - x - 2.1) * ms
    let mx1 = x + 2.1 + (x + 9.6 - x - 2.1) * me
    draw.rect((mx0, yc - 0.55), (mx1, yc - 0.40), fill: luma(120), stroke: none)
    draw.line(((mx0 + mx1) / 2, yc - 0.55), ((mx0 + mx1) / 2, yc - 1.05), stroke: 0.5pt + luma(40), mark: (end: "stealth", scale: 0.35))
    clabel((mx0 + mx1) / 2, yc - 1.35, mlabel, size: 7.6pt)
    if sublabel != none { clabel((mx0 + mx1) / 2, yc - 1.85, sublabel, size: 7.4pt) }
  }
  draw.line((x - 0.3, yc - 2.35), (x + 12.6, yc - 2.35), stroke: 0.4pt + luma(70))
}

#let fig10_1() = canvas({
  import draw: *
  let dark = rgb("#1a1a1a")
  // A: Chr 8, 8q24.2
  _fig10_row(0, 10.6, [Chr 8],
    ((0.0,0.09,true),(0.09,0.14,false),(0.14,0.21,true),(0.21,0.27,false),(0.27,0.34,true),(0.34,0.40,false),(0.40,0.47,true),(0.47,0.52,false),(0.52,0.58,true),(0.58,0.64,false),(0.64,0.71,true),(0.71,0.78,false),(0.78,0.86,true),(0.86,0.92,false),(0.92,0.97,true),(0.97,1.0,false)),
    4.25, [p], [q], (0.86, 0.97), [8q24.2], none)
  // B: Chr 7, WBS region and FOXP2
  _fig10_row(0, 7.6, [Chr 7],
    ((0.0,0.07,true),(0.07,0.13,false),(0.13,0.21,true),(0.21,0.27,false),(0.27,0.35,true),(0.35,0.40,false),(0.40,0.47,true),(0.47,0.52,false),(0.52,0.59,true),(0.59,0.65,false),(0.65,0.72,true),(0.72,0.78,false),(0.78,0.86,true),(0.86,0.93,false),(0.93,0.98,true),(0.98,1.0,false)),
    4.25, [p], [q], (0.48, 0.60), [7q11.23], none)
  draw.rect((2.1 + 7.5 * 0.52, 7.6 - 0.55), (2.1 + 7.5 * 0.60, 7.6 - 0.40), fill: luma(120), stroke: none)
  draw.line((2.1 + 7.5 * 0.67, 7.6 - 0.55), (2.1 + 7.5 * 0.67, 7.6 - 1.05), stroke: 0.5pt + luma(40), mark: (end: "stealth", scale: 0.35))
  clabel(2.1 + 7.5 * 0.67, 7.6 - 1.35, [7q31.2], size: 7.6pt)
  clabel(2.1 + 7.5 * 0.54, 7.6 - 1.85, [WBS 区域], size: 7.4pt)
  clabel(2.1 + 7.5 * 0.67, 7.6 - 1.85, [FOXP2], size: 7.4pt)
  // C: Chr 12, 12q14 AVPR1A
  _fig10_row(0, 4.6, [Chr 12],
    ((0.0,0.08,true),(0.08,0.15,false),(0.15,0.23,true),(0.23,0.29,false),(0.29,0.36,true),(0.36,0.41,false),(0.41,0.48,true),(0.48,0.53,false),(0.53,0.60,true),(0.60,0.66,false),(0.66,0.73,true),(0.73,0.79,false),(0.79,0.87,true),(0.87,0.93,false),(0.93,0.99,true)),
    4.25, [p], [q], (0.52, 0.60), [12q14], [AVPR1A])
  // D: Chr 5, 5q31.1 PCDHalpha
  _fig10_row(0, 1.6, [Chr 5],
    ((0.0,0.07,true),(0.07,0.14,false),(0.14,0.22,true),(0.22,0.28,false),(0.28,0.35,true),(0.35,0.40,false),(0.40,0.47,true),(0.47,0.52,false),(0.52,0.59,true),(0.59,0.65,false),(0.65,0.72,true),(0.72,0.78,false),(0.78,0.85,true),(0.85,0.91,false),(0.91,0.97,true),(0.97,1.0,false)),
    4.25, [p], [q], (0.60, 0.70), [5q31.1], [PCDHα])
  // 右侧竖直类别标签
  let cats = ([连锁], [已知综合征], [候选基因], [CNV 检索], [综合方法])
  let ys = (10.6, 7.6, 4.6, 1.6, -1.2)
  let tops = (12.9, 9.2, 6.2, 3.2, 0.2)
  let bots = (9.0, 6.0, 3.0, 0.0, -3.2)
  draw.line((12.7, 12.9), (12.7, -3.2), stroke: 0.5pt + luma(40))
  draw.line((14.4, 12.9), (14.4, -3.2), stroke: 0.5pt + luma(40))
  for (c, y, t, b) in cats.zip(ys, tops, bots) {
    draw.line((12.7, t), (14.4, t), stroke: 0.4pt + luma(70))
    draw.line((12.7, b), (14.4, b), stroke: 0.4pt + luma(70))
    clabel(13.55, y, c, size: 7.2pt)
  }
  // A-E 标记
  clabel_l(0.1, 11.75, [A], size: 10pt, weight: "bold")
  clabel_l(0.1, 8.5, [B], size: 10pt, weight: "bold")
  clabel_l(0.1, 5.5, [C], size: 10pt, weight: "bold")
  clabel_l(0.1, 2.5, [D], size: 10pt, weight: "bold")
  clabel_l(0.1, -0.4, [E], size: 10pt, weight: "bold")
})

// ------------------------------------------------------------
// 图 11.2 英语中的中心嵌套
// ------------------------------------------------------------
#let fig11_2() = canvas({
  import draw: *
  let node(x, y, t, w: 0.55) = {
    draw.circle((x, y), radius: 0.26, stroke: 0.7pt + luma(30), fill: white)
    clabel(x, y, t, size: 8.4pt)
  }
  // 两棵树：左短句，右中心嵌套句
  // 左树（The song the bird sang was beautiful）
  let lx = 2.3
  node(lx, 5.0, [S])
  node(lx - 1.1, 4.2, [NP])
  node(lx + 1.1, 4.2, [VP])
  node(lx - 1.65, 3.4, [NP])
  node(lx - 0.55, 3.4, [SBAR])
  node(lx + 0.55, 3.4, [V])
  node(lx + 1.55, 3.4, [ADJ])
  node(lx - 0.9, 2.6, [S])
  node(lx - 1.85, 1.8, [NP])
  node(lx - 0.55, 1.8, [VP])
  node(lx - 1.85, 1.0, [V])
  node(lx - 0.55, 1.0, [V])
  for (a, b) in (
    ((lx, 4.74), (lx - 1.1, 4.46)), ((lx, 4.74), (lx + 1.1, 4.46)),
    ((lx - 1.1, 3.94), (lx - 1.65, 3.66)), ((lx - 1.1, 3.94), (lx - 0.55, 3.66)),
    ((lx + 1.1, 3.94), (lx + 0.55, 3.66)), ((lx + 1.1, 3.94), (lx + 1.55, 3.66)),
    ((lx - 0.55, 3.14), (lx - 0.9, 2.86)),
    ((lx - 0.9, 2.34), (lx - 1.85, 2.06)), ((lx - 0.9, 2.34), (lx - 0.55, 2.06)),
    ((lx - 1.85, 1.54), (lx - 1.85, 1.26)), ((lx - 0.55, 1.54), (lx - 0.55, 1.26)),
  ) { draw.line(a, b, stroke: 0.6pt + luma(30)) }
  clabel(lx - 1.85, 0.68, [The], size: 7.2pt); clabel(lx - 1.15, 0.68, [song], size: 7.2pt)
  clabel(lx - 0.55, 0.68, [sang], size: 7.2pt)
  clabel(lx - 1.65, 3.0, [the bird], size: 7.0pt, fill: luma(50))
  clabel(lx + 0.55, 3.0, [was], size: 7.0pt)
  clabel(lx + 1.55, 3.0, [beautiful], size: 7.0pt)
  // 右树（The song the bird the linguists observed sang was beautiful）
  let rx = 8.2
  node(rx, 5.0, [S])
  node(rx - 1.2, 4.2, [NP])
  node(rx + 1.2, 4.2, [VP])
  node(rx - 1.9, 3.4, [NP])
  node(rx - 0.7, 3.4, [SBAR])
  node(rx + 0.55, 3.4, [V])
  node(rx + 1.65, 3.4, [ADJ])
  node(rx - 1.05, 2.6, [S])
  node(rx - 1.75, 1.8, [NP])
  node(rx - 0.5, 1.8, [VP])
  node(rx - 2.35, 1.0, [NP])
  node(rx - 1.25, 1.0, [SBAR])
  node(rx - 0.45, 1.0, [V])
  node(rx - 1.72, 0.18, [S])
  node(rx - 2.45, -0.62, [NP])
  node(rx - 1.35, -0.62, [VP])
  node(rx - 2.45, -1.42, [V])
  node(rx - 1.35, -1.42, [V])
  for (a, b) in (
    ((rx, 4.74), (rx - 1.2, 4.46)), ((rx, 4.74), (rx + 1.2, 4.46)),
    ((rx - 1.2, 3.94), (rx - 1.9, 3.66)), ((rx - 1.2, 3.94), (rx - 0.7, 3.66)),
    ((rx + 1.2, 3.94), (rx + 0.55, 3.66)), ((rx + 1.2, 3.94), (rx + 1.65, 3.66)),
    ((rx - 0.7, 3.14), (rx - 1.05, 2.86)),
    ((rx - 1.05, 2.34), (rx - 1.75, 2.06)), ((rx - 1.05, 2.34), (rx - 0.5, 2.06)),
    ((rx - 1.75, 1.54), (rx - 2.35, 1.26)), ((rx - 1.75, 1.54), (rx - 1.25, 1.26)),
    ((rx - 0.5, 1.54), (rx - 0.45, 1.26)),
    ((rx - 1.25, 0.74), (rx - 1.72, 0.44)),
    ((rx - 1.72, -0.08), (rx - 2.45, -0.36)), ((rx - 1.72, -0.08), (rx - 1.35, -0.36)),
    ((rx - 2.45, -0.88), (rx - 2.45, -1.16)), ((rx - 1.35, -0.88), (rx - 1.35, -1.16)),
  ) { draw.line(a, b, stroke: 0.6pt + luma(30)) }
  clabel(rx - 2.45, -1.84, [The], size: 7.2pt); clabel(rx - 1.8, -1.84, [song], size: 7.2pt)
  clabel(rx - 1.35, -1.84, [sang], size: 7.2pt)
  clabel(rx + 0.55, 3.0, [was], size: 7.0pt); clabel(rx + 1.65, 3.0, [beautiful], size: 7.0pt)
  clabel(rx - 1.9, 3.0, [the bird], size: 7.0pt, fill: luma(50))
  clabel(rx - 2.35, 0.6, [the], size: 7.0pt); clabel(rx - 2.35, 0.28, [linguists], size: 7.0pt)
  clabel(rx - 0.45, 0.6, [observed], size: 7.0pt)
  // 底部分隔与图例
  draw.line((0.2, 5.55), (11.2, 5.55), stroke: 0.4pt + luma(70))
  clabel(0.3, 5.9, [（A）], size: 9pt, weight: "bold")
  clabel(6.0, 5.9, [（B）], size: 9pt, weight: "bold")
  clabel(0.4, -2.4, [NP＝名词短语；VP＝动词短语；S＝陈述句；SBAR＝由（可能为空的）从属连词引导的从句。], size: 7.4pt, fill: luma(50))
})

// ------------------------------------------------------------
// 图 11.4 扩展乔姆斯基层级
// ------------------------------------------------------------
#let fig11_4() = canvas({
  import draw: *
  let cx = 3.2
  let cy = 3.3
  let ell(rx, ry, label, yoff: 0, dash: none, size: 8.0pt) = {
    let pts = ()
    for k in range(48) {
      let a = k * 360deg / 48
      pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
    }
    if dash == none { draw.line(..pts, close: true, stroke: 0.7pt + luma(20)) }
    else { draw.line(..pts, close: true, stroke: (paint: luma(20), thickness: 0.7pt, dash: "dashed")) }
    clabel(cx, cy + yoff, label, size: size)
  }
  ell(3.0, 4.6, [递归可枚举], yoff: 3.9)
  ell(2.7, 4.15, [语境敏感], yoff: 3.15)
  ell(2.45, 3.62, [轻度语境敏感], yoff: 2.45, dash: 1, size: 7.6pt)
  ell(2.2, 2.95, [语境无关], yoff: 1.5)
  ell(1.95, 2.2, [正则/有限状态], yoff: 0.7)
  ell(1.7, 1.55, [严格局部可检验], yoff: -0.2, size: 7.6pt)
  ell(1.1, 0.95, [有限语言], yoff: -1.65)
})

// ------------------------------------------------------------
// 图 11.5 生成 ABnC 与 DBnE 的有限状态自动机与 CFG
// ------------------------------------------------------------
#let fig11_5() = canvas({
  import draw: *
  let st(x, y, t) = {
    draw.circle((x, y), radius: 0.36, stroke: 0.8pt + luma(20), fill: white)
    clabel(x, y, t, size: 8.0pt)
  }
  let arr(a, b, lab, dx: 0, dy: 0) = {
    draw.line(a, b, stroke: 0.7pt + luma(20), mark: (end: "stealth", scale: 0.5))
    let mx = (a.at(0) + b.at(0)) / 2 + dx
    let my = (a.at(1) + b.at(1)) / 2 + dy
    clabel(mx, my, lab, size: 8.0pt)
  }
  // 椭圆起止状态
  draw.rect((0.1, 1.5), (1.7, 2.1), radius: 0.25, stroke: 0.8pt + luma(20), fill: white)
  clabel(0.9, 1.8, [1（开始）], size: 8.0pt)
  st(3.2, 3.0, [2a]); st(5.0, 3.0, [3a])
  st(3.2, 0.6, [2b]); st(5.0, 0.6, [3b])
  draw.rect((6.8, 1.5), (8.4, 2.1), radius: 0.25, stroke: 0.8pt + luma(20), fill: white)
  clabel(7.6, 1.8, [4（结束）], size: 8.0pt)
  arr((1.55, 2.05), (2.88, 2.78), [A], dy: 0.18)
  arr((1.55, 1.55), (2.88, 0.82), [D], dy: -0.18)
  arr((3.55, 3.0), (4.65, 3.0), [B], dy: 0.16)
  arr((3.55, 0.6), (4.65, 0.6), [B], dy: 0.16)
  arr((5.35, 2.8), (7.0, 2.0), [C], dy: 0.18)
  arr((5.35, 0.8), (7.0, 1.6), [E], dy: -0.18)
  // 自环 B
  draw.line((3.05, 3.35), (2.86, 3.85), (3.2, 4.05), (3.54, 3.85), (3.35, 3.35),
    stroke: 0.7pt + luma(20), mark: (end: "stealth", scale: 0.5))
  clabel(3.2, 4.22, [B], size: 8.0pt)
  draw.line((3.05, 0.25), (2.86, -0.25), (3.2, -0.45), (3.54, -0.25), (3.35, 0.25),
    stroke: 0.7pt + luma(20), mark: (end: "stealth", scale: 0.5))
  clabel(3.2, -0.62, [B], size: 8.0pt)
  // CFG 规则
  let rx = 9.0
  clabel_l(rx, 2.65, [S → AXC], size: 9.2pt)
  clabel_l(rx, 2.05, [S → DXE], size: 9.2pt)
  clabel_l(rx, 1.45, [X → BX], size: 9.2pt)
  clabel_l(rx, 0.85, [X → B], size: 9.2pt)
  clabel(rx + 0.65, 3.2, [CFG], size: 8.2pt, weight: "bold")
})

// ------------------------------------------------------------
// 图 11.6 简单循环网络（SRN）
// ------------------------------------------------------------
#let fig11_6() = canvas({
  import draw: *
  let layer(x, y, w: 1.5, h: 0.42) = {
    draw.rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
      radius: 0.08, stroke: 0.6pt + luma(20), fill: luma(235))
    for k in range(5) {
      let cx = x - w * 0.32 + k * w * 0.16
      draw.circle((cx, y), radius: 0.055, stroke: 0.5pt + luma(20), fill: white)
    }
  }
  // A
  clabel(0.3, 5.0, [A], size: 10pt, weight: "bold")
  layer(1.8, 2.6)
  clabel(1.8, 4.2, [+/−], size: 8.4pt)
  draw.line((1.8, 2.81), (1.8, 3.95), stroke: 0.8pt + luma(20), mark: (end: "stealth", scale: 0.5))
  clabel(1.8, 0.55, [a], size: 8.0pt)
  clabel(1.8, 0.15, [a], size: 8.0pt)
  clabel(1.8, -0.25, [a], size: 8.0pt)
  clabel(1.8, -0.65, [b], size: 8.0pt)
  clabel(1.8, -1.05, [b], size: 8.0pt)
  clabel(1.8, -1.45, [b], size: 8.0pt)
  draw.line((1.8, -1.25), (1.8, 2.38), stroke: 0.8pt + luma(20), mark: (end: "stealth", scale: 0.5))
  // 循环弧
  draw.line((2.05, 2.83), (2.85, 3.1), (2.95, 2.55), (2.6, 2.32), (2.3, 2.36),
    stroke: 0.8pt + luma(20), mark: (end: "stealth", scale: 0.5))
  // B：展开
  clabel(4.2, 5.0, [B], size: 10pt, weight: "bold")
  let ys = (3.85, 3.1, 2.35, 1.6, 0.85, 0.1)
  let ins = ([b], [b], [b], [a], [a], [a])
  for (k, y) in ys.enumerate() {
    layer(5.9, y, w: 1.65, h: 0.38)
    clabel(4.85, y, ins.at(k), size: 8.0pt)
    draw.line((5.25, y), (5.05, y), stroke: 0.7pt + luma(20), mark: (end: "stealth", scale: 0.45))
    clabel(7.15, y, [+/−], size: 7.8pt)
    draw.line((6.73, y), (6.95, y), stroke: 0.7pt + luma(20), mark: (end: "stealth", scale: 0.45))
    if k < 5 {
      draw.line((5.9, y - 0.19), (5.9, ys.at(k + 1) + 0.19), stroke: 0.7pt + luma(20), mark: (end: "stealth", scale: 0.45))
    }
  }
})

// ------------------------------------------------------------
// 图 12.1 座头鲸歌曲的层级结构
// ------------------------------------------------------------
#let fig12_1() = canvas({
  import draw: *
  // 各层级横线（粗线代表声音事件范围）
  let bar(x0, x1, y, th: 1.6pt) = draw.line((x0, y), (x1, y), stroke: th + luma(20))
  // 歌曲场（数小时）
  bar(0.3, 13.2, 5.2, th: 2.2pt)
  draw.line((0.3, 4.9), (0.3, 5.5), stroke: 1.8pt + luma(20))
  draw.line((13.2, 4.9), (13.2, 5.5), stroke: 1.8pt + luma(20))
  clabel(6.6, 5.65, [歌曲场（数小时）], size: 8.6pt)
  // 歌曲（约12分钟）
  bar(0.3, 13.2, 4.45, th: 1.8pt)
  draw.line((0.3, 4.15), (0.3, 4.75), stroke: 1.4pt + luma(20))
  draw.line((13.2, 4.15), (13.2, 4.75), stroke: 1.4pt + luma(20))
  clabel(6.6, 4.9, [歌曲（约 12 分钟）], size: 8.6pt)
  // 主题 4、5、6（约2分钟）
  let themes = ((0.3, 2.6, [主题 4]), (2.6, 10.6, [主题 5]), (10.6, 13.2, [主题 6]))
  for (a, b, t) in themes {
    bar(a, b, 3.65, th: 1.3pt)
    draw.line((a, 3.35), (a, 3.75), stroke: 1.0pt + luma(20))
    draw.line((b, 3.35), (b, 3.75), stroke: 1.0pt + luma(20))
    clabel((a + b) / 2, 3.85, t, size: 8.4pt)
  }
  clabel(13.85, 3.65, [约 2 分钟], size: 7.6pt, fill: luma(55))
  // 乐句（约15秒）
  let phrases = ((0.3, 1.9), (1.9, 3.7), (3.7, 5.7), (5.7, 7.6), (7.6, 9.1), (9.1, 10.6), (10.6, 12.0), (12.0, 13.2))
  for (a, b) in phrases {
    bar(a, b, 2.95, th: 1.0pt)
    draw.line((a, 2.72), (a, 3.02), stroke: 0.8pt + luma(20))
    draw.line((b, 2.72), (b, 3.02), stroke: 0.8pt + luma(20))
  }
  clabel(1.1, 3.15, [乐句], size: 8.2pt)
  clabel(7.9, 3.15, [乐句], size: 8.2pt)
  clabel(13.85, 2.95, [约 15 秒], size: 7.6pt, fill: luma(55))
  // 子乐句（约7秒，以单元计）
  let subs = ((0.3, 0.75), (0.75, 1.9), (1.9, 2.35), (2.35, 2.95), (2.95, 3.7), (3.7, 4.15), (4.15, 5.7), (5.7, 6.15), (6.15, 7.6), (7.6, 8.05), (8.05, 9.1), (9.1, 9.55), (9.55, 10.6), (10.6, 11.05), (11.05, 12.0), (12.0, 13.2))
  for (a, b) in subs {
    bar(a, b, 2.35, th: 0.7pt)
    draw.line((a, 2.18), (a, 2.38), stroke: 0.6pt + luma(20))
    draw.line((b, 2.18), (b, 2.38), stroke: 0.6pt + luma(20))
  }
  // 每个子乐句内的单元数标签
  let units = ([3 单元], [6 单元], [4 单元], [3 单元], [4 单元], [4 单元], [4 单元], [4 单元], [4 单元], [2 单元], [9+ 单元], [4 单元])
  let xs = (0.525, 1.325, 2.125, 2.65, 3.325, 3.925, 4.925, 5.925, 6.875, 7.825, 8.575, 9.325, 10.075, 10.825, 11.525, 12.6)
  for (k, x) in xs.enumerate() {
    let u = units.at(calc.min(k, units.len() - 1))
    clabel(x, 2.62, u, size: 5.6pt)
  }
  clabel(13.85, 2.35, [约 7 秒], size: 7.6pt, fill: luma(55))
  // 时间轴
  draw.line((0.3, 0.75), (13.2, 0.75), stroke: 0.6pt + luma(30), mark: (end: "stealth", scale: 0.4))
  for k in range(9) {
    let x = 0.3 + k * 1.6125
    draw.line((x, 0.75), (x, 0.55), stroke: 0.5pt + luma(30))
    clabel(x, 0.3, str(k * 15), size: 7.0pt)
  }
  clabel(6.6, 0.02, [秒], size: 7.6pt)
})

// ------------------------------------------------------------
// 图 12.2 冯特曲线
// ------------------------------------------------------------
#let fig12_2() = canvas({
  import draw: *
  // 坐标轴
  draw.line((0, 0), (5.2, 0), stroke: 0.9pt + luma(20), mark: (end: "stealth", scale: 0.45))
  draw.line((0, 0), (0, 3.6), stroke: 0.9pt + luma(20), mark: (end: "stealth", scale: 0.45))
  clabel(2.6, -0.35, [可能性/信息内容], size: 8.6pt)
  clabel(-0.32, 1.8, [偏好], size: 8.6pt)
  // 倒 U 形冯特曲线
  let n = 60
  let pts = ()
  for k in range(n + 1) {
    let t = k / n
    let x = 4.9 * t
    let y = 2.55 * (1 - (2 * t - 1) * (2 * t - 1))
    pts.push((x, y))
  }
  draw.line(..pts, stroke: 1.0pt + luma(20))
  // 两条对角直线：递增的复杂度/新颖性与递减的可理解性
  draw.line((0.15, 0.25), (5.0, 3.35), stroke: (paint: luma(20), thickness: 0.6pt, dash: "dashed"))
  draw.line((1.1, 3.35), (4.75, 0.35), stroke: (paint: luma(20), thickness: 0.6pt, dash: "dotted"))
})
