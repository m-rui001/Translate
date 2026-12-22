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


