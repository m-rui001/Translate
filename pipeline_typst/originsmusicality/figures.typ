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
    let bx = ox + (k % 3) * 1.18
    let by = 1.95 - (k // 3) * 1.05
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
