#import "../template.typ": *
#import "@preview/cetz:0.5.3": canvas, draw

= 第 9 章　分子束方法百年：奥托·斯特恩原子束速度测量的重现

#byline([Axel Gruppe#footnote[法兰克福大学物理教学研究所，德国法兰克福 60438；里德贝格文理中学，弗里德里希-德绍街 2 号，德国法兰克福 60438。]、Simon Cerny、Kurt Ernst Stiebing#footnote[法兰克福大学核物理研究所，德国法兰克福 60438。]、Cedric George、Jakob Hoffmann、Maximilian Ilg、Nils Müller、Alienza Satar、Vincent Schobert、Leander Weimer、Markus Dworak、Stefan Engel、Gustav Rüschmann、Viorica Zimmer、Erich Zanger 与 Horst Schmidt-Böcking#footnote[法兰克福大学核物理研究所，德国法兰克福 60438。电子邮箱：hsb\@atom.uni-frankfurt.de；schmidtb\@atom.uni-frankfurt.de。]])

#abstract[本文记述奥托·斯特恩 1919 年在法兰克福首次测量银原子束麦克斯韦-玻尔兹曼速度分布的开创性工作，并说明阿尔伯特·爱因斯坦如何影响了斯特恩的研究。当年的实验装置已不复存在，因此我们在法兰克福歌德大学物理系的车间里对其进行了重建。斯特恩结果的实验验证最终由法兰克福里德贝格文理中学（Gymnasium Riedberg）的一群高中生完成，指导他们的是阿克塞尔·格鲁佩（Axel Gruppe）和西蒙·切尔尼（Simon Cerny）两位教师。他们克服了重重困难，成功让重建的装置运转起来，并重现了斯特恩早期实验的结果。]

// ===================== 插图（CeTZ 重绘）定义 =====================

// 图 6：横向束准直原理
#let fig6 = canvas({
  import draw: *
  let cbeam = rgb("#6d9fca")
  let cbox = rgb("#f4f4f4")
  // 真空腔体
  rect((-2.4, -1.55), (7.2, 1.1), fill: white, stroke: 1.4pt + black)
  // 炉体与出口小孔
  rect((-4.7, -1.22), (-2.9, -0.08), fill: cbeam, stroke: 1.4pt + black)
  rect((-2.9, -0.58), (-2.4, -0.36), fill: white, stroke: none)
  // 第一段发散束
  line((-2.9, -0.58), (-2.9, -0.36), (-2.4, 0.28), (-2.4, -1.22), close: true, fill: cbeam, stroke: none)
  // 第一狭缝
  rect((-2.47, 0.28), (-2.33, 1.1), fill: black, stroke: none)
  rect((-2.47, -1.55), (-2.33, -1.22), fill: black, stroke: none)
  // 第二段会聚束
  line((-2.4, 0.28), (-2.4, -1.22), (0.25, -0.54), (0.25, -0.40), close: true, fill: cbeam, stroke: none)
  // 第二狭缝
  rect((0.18, -0.40), (0.32, 1.1), fill: black, stroke: none)
  rect((0.18, -1.55), (0.32, -0.54), fill: black, stroke: none)
  // 准直后的原子束
  line((0.25, -0.47), (6.4, -0.47), stroke: 1.6pt + cbeam)
  // 狭缝间距 d
  line((-2.4, -1.35), (0.25, -1.35), stroke: 0.9pt + black, mark: (start: "stealth", end: "stealth", fill: black, scale: 0.7))
  content((-1.075, -1.2), anchor: "center", text(size: 8.5pt, style: "italic")[d])
  // 标注框
  let callout(x0, y0, x1, y1, body, tip) = {
    rect((x0, y0), (x1, y1), radius: 0.12, fill: white, stroke: 1.1pt + black)
    content(((x0 + x1) / 2, (y0 + y1) / 2), anchor: "center", text(size: 8pt, font: ("Times New Roman", "Noto Sans SC"))[#body])
    line(((x0 + x1) / 2, y0), tip, stroke: 0.9pt + black, mark: (end: "stealth", fill: black, scale: 0.65))
  }
  callout(-4.55, 1.25, -2.65, 1.85, [炉（蒸发源）], (-3.75, -0.55))
  callout(-2.05, 1.35, -0.45, 1.95, [狭缝], (-2.32, 0.55))
  callout(0.15, 1.45, 1.75, 2.05, [真空], (1.05, 1.1))
  callout(3.35, 1.35, 5.55, 1.95, [原子束], (4.2, -0.44))
  // 狭缝宽度 b：右下标注框
  rect((0.75, -2.05), (3.15, -1.42), radius: 0.12, fill: white, stroke: 1.1pt + black)
  content((1.95, -1.735), anchor: "center", text(size: 8pt, font: ("Times New Roman", "Noto Sans SC"))[狭缝宽度 b])
  line((1.1, -1.42), (0.22, -0.62), stroke: 0.9pt + black, mark: (end: "stealth", fill: black, scale: 0.65))
  line((2.1, -1.42), (0.32, -0.58), stroke: 0.9pt + black, mark: (end: "stealth", fill: black, scale: 0.65))
})

// 图 7：斯特恩的“条纹相机”装置
#let fig7 = canvas({
  import draw: *
  let red = rgb("#d62728")
  let gray = luma(225)
  // ---- 上半部分：装置剖面 ----
  // 玻璃容器 G（钟罩与顶部管颈）
  let bell = (
    (-2.4, 0), (-2.4, 4.6), (-2.25, 5.25), (-1.75, 5.8), (-1.05, 6.08), (-0.48, 6.16),
  )
  line(..bell, stroke: 1.1pt + black)
  line((-0.48, 6.16), (0.48, 6.16), stroke: 1.1pt + black)
  line((0.48, 6.16), (1.05, 6.08), (1.75, 5.8), (2.25, 5.25), (2.4, 4.6), (2.4, 0), stroke: 1.1pt + black)
  // 顶部管颈与通往泵的管道
  line((-0.48, 6.16), (-0.48, 6.85), (-3.1, 6.85), (-3.1, 6.1), stroke: 1.0pt + black)
  line((0.48, 6.16), (0.48, 6.85), (1.55, 6.85), (1.55, 6.35), stroke: 1.0pt + black)
  rect((-3.25, 5.35), (-2.95, 6.1), fill: white, stroke: 0.8pt + black)
  rect((1.4, 6.35), (1.7, 6.55), fill: white, stroke: 0.8pt + black)
  content((2.62, 5.05), anchor: "west", text(size: 8.5pt, style: "italic")[G])
  // 铁底板 E
  rect((-3.0, -0.3), (3.0, 0), fill: gray, stroke: 0.9pt + black)
  content((2.75, -0.52), anchor: "center", text(size: 8.5pt, style: "italic")[E])
  // 固定框架 D 与螺钉 s
  rect((-2.02, 0), (-1.88, 4.85), fill: gray, stroke: 0.6pt + black)
  rect((1.88, 0), (2.02, 4.85), fill: gray, stroke: 0.6pt + black)
  rect((-2.02, 4.85), (2.02, 5.0), fill: gray, stroke: 0.6pt + black)
  rect((-0.08, 5.0), (0.08, 5.16), fill: white, stroke: 0.7pt + black)
  line((-0.26, 5.28), (0.26, 5.28), stroke: 1.4pt + black)
  line((0, 5.16), (0, 5.28), stroke: 0.8pt + black)
  content((0.42, 5.28), anchor: "west", text(size: 8.5pt, style: "italic")[s])
  content((-1.7, 4.72), anchor: "center", text(size: 8.5pt, style: "italic")[D])
  // 旋转框架 R（红色虚线框）
  rect((-1.58, 2.32), (1.58, 4.56), fill: none, stroke: (paint: red, thickness: 1.1pt, dash: "dashed"))
  content((-1.32, 4.36), anchor: "center", text(size: 8.5pt, style: "italic")[R])
  // R 内部旋转架
  rect((-1.45, 2.58), (1.45, 4.32), fill: none, stroke: 0.5pt + luma(140))
  rect((-1.45, 2.58), (1.45, 2.66), fill: gray, stroke: 0.5pt + luma(120))
  rect((-1.45, 4.24), (1.45, 4.32), fill: gray, stroke: 0.5pt + luma(120))
  // 铂丝 L
  line((0, 2.9), (0, 4.05), stroke: 1.8pt + black)
  content((0.14, 4.14), anchor: "west", text(size: 8pt, style: "italic")[L])
  // 狭缝 S1、S2 与探测板 P
  for sx in (-0.34, 0.34) {
    line((sx, 2.72), (sx, 4.15), stroke: 1.1pt + black)
  }
  for sx in (-0.68, 0.68) {
    line((sx, 2.72), (sx, 4.15), stroke: 1.1pt + black)
  }
  for sx in (-1.3, 1.3) {
    rect((sx - 0.045, 2.6), (sx + 0.045, 4.22), fill: gray, stroke: 0.6pt + black)
  }
  content((0.34, 4.39), anchor: "center", text(size: 6.2pt)[#chem("S1")])
  content((0.72, 4.39), anchor: "center", text(size: 6.2pt)[#chem("S2")])
  content((1.3, 4.39), anchor: "center", text(size: 7pt)[P])
  // F（引线/电源接头）
  line((0.18, 2.5), (0.42, 2.38), (0.55, 2.5), stroke: 1.1pt + black)
  content((0.85, 2.3), anchor: "center", text(size: 8pt, style: "italic")[F])
  // 主轴 A 及轴管 M1/M2
  rect((-0.2, -0.95), (0.2, 0.72), fill: luma(238), stroke: 0.6pt + luma(110))
  line((0, 2.32), (0, -1.9), stroke: 1.5pt + luma(90))
  content((0.25, 2.18), anchor: "west", text(size: 8.5pt, style: "italic")[A])
  content((0.45, -0.62), anchor: "west", text(size: 8pt, style: "italic")[#chem("M1")])
  content((0.45, 0.22), anchor: "west", text(size: 8pt, style: "italic")[#chem("M2")])
  content((-0.42, -0.42), anchor: "east", text(size: 8pt, style: "italic")[r])
  content((-0.42, -0.95), anchor: "east", text(size: 8pt, style: "italic")[d])
  // 密封 St
  rect((-0.62, -1.62), (0.62, -0.98), fill: luma(210), stroke: 0.7pt + black)
  for k in range(0, 4) {
    for j in range(0, 2) {
      circle((-0.45 + j * 0.9, -1.52 + k * 0.15), radius: 0.02, fill: luma(60), stroke: none)
    }
  }
  content((0.78, -1.32), anchor: "west", text(size: 8pt, style: "italic")[St])
  // 抽气支管 a
  rect((-1.95, -0.82), (-1.7, -0.56), fill: white, stroke: 0.8pt + black)
  rect((-1.7, -0.76), (-0.2, -0.62), fill: white, stroke: 0.8pt + black)
  content((-1.5, -1.02), anchor: "center", text(size: 8.5pt, style: "italic")[a])
  // 底部 A 与转盘
  rect((-0.42, -1.95), (0.42, -1.7), fill: luma(235), stroke: 0.7pt + black)
  content((-0.62, -1.86), anchor: "east", text(size: 8.5pt, style: "italic")[A])
  // ---- 下半部分：狭缝与探测板布局（顺时针旋转由箭头指示） ----
  let yb = -3.35
  line((-3.5, yb), (3.5, yb), stroke: 0.6pt + black)
  for px in (-3.5, 3.5) {
    rect((px - 0.04, yb - 0.6), (px + 0.04, yb + 0.55), fill: gray, stroke: 0.7pt + black)
    content((px, yb - 0.85), anchor: "center", text(size: 8.5pt, style: "italic")[P])
  }
  for sx in (-2.25, 2.25) {
    rect((sx - 0.035, yb - 0.42), (sx + 0.035, yb + 0.42), fill: gray, stroke: 0.7pt + black)
    content((sx, yb - 0.68), anchor: "center", text(size: 8pt)[#chem("S2")])
  }
  for sx in (-0.78, 0.78) {
    rect((sx - 0.035, yb - 0.42), (sx + 0.035, yb + 0.42), fill: gray, stroke: 0.7pt + black)
    content((sx, yb - 0.68), anchor: "center", text(size: 8pt)[#chem("S1")])
  }
  line((0, yb - 0.32), (0, yb + 0.32), stroke: 1.8pt + black)
  content((0, yb - 0.68), anchor: "center", text(size: 8.5pt, style: "italic")[L])
  // 偏转的虚线轨迹
  let pts_r = ()
  for k in range(0, 25) {
    let x = k * 3.5 / 24
    pts_r.push((x, yb + 0.5 * (x / 3.5) * (x / 3.5)))
  }
  line(..pts_r, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  let pts_l = ()
  for k in range(0, 25) {
    let x = -k * 3.5 / 24
    pts_l.push((x, yb + 0.5 * (x / 3.5) * (x / 3.5)))
  }
  line(..pts_l, stroke: (paint: black, thickness: 0.6pt, dash: "dashed"))
  // 旋转方向箭头（顺时针）
  arc((-3.95, yb + 0.1), start: 110deg, stop: -100deg, radius: 0.32, stroke: 1pt + black, mark: (end: "stealth", fill: black, scale: 0.6))
  arc((3.95, yb + 0.1), start: 110deg, stop: -100deg, radius: 0.32, stroke: 1pt + black, mark: (end: "stealth", fill: black, scale: 0.6))
})

// 图 10：斯特恩“条纹相机”系统的复原设计图（三维示意图的平面化重绘）
#let fig10 = canvas({
  import draw: *
  let teal = rgb("#8fc9c9")
  let teall = rgb("#d6ecec")
  let green = rgb("#3f9a3f")
  let lgreen = rgb("#b7dfb7")
  let yellow = rgb("#e8cf2f")
  let red = rgb("#c0392b")
  let purple = rgb("#7d3c98")
  let orange = rgb("#e08a2e")
  // 玻璃容器（剖面）
  rect((-1.7, 0), (2.3, 4.9), fill: teall, stroke: 1.2pt + teal)
  line((-1.7, 4.9), (2.3, 4.9), stroke: 2.6pt + teal)
  // 铁底板
  line((-2.8, -0.35), (3.4, -0.35), (3.4, 0.0), (-2.8, 0.0), close: true, fill: red, stroke: none)
  // 固定框架（橙色立柱 + 黄色顶环）
  rect((-1.35, 0.35), (-1.2, 4.3), fill: orange, stroke: none)
  rect((-1.55, 4.25), (1.85, 4.62), fill: yellow, stroke: 0.5pt + luma(150), radius: 0.04)
  // 旋转框架（绿色）
  rect((-0.45, 1.25), (1.65, 3.75), fill: lgreen, stroke: 1.4pt + green)
  // 黄铜狭缝光阑（两片）
  for sx in (0.15, 0.95) {
    rect((sx - 0.2, 1.55), (sx + 0.2, 3.45), fill: yellow, stroke: 0.6pt + green)
  }
  // 收集板（绿色）
  for sx in (-0.42, 1.62) {
    rect((sx - 0.07, 1.45), (sx + 0.07, 3.55), fill: rgb("#2e7d32"), stroke: 0.4pt + green)
  }
  // 铂丝与夹具
  line((0.55, 4.1), (0.55, 1.05), stroke: 1.6pt + purple)
  rect((0.36, 3.9), (0.74, 4.12), fill: purple, stroke: none)
  rect((0.36, 1.25), (0.74, 1.46), fill: purple, stroke: none)
  // 轴
  line((0.55, 4.02), (0.55, -1.35), stroke: 1.8pt + luma(120))
  // 张紧器与电源
  rect((-0.25, 0.32), (0.12, 0.78), fill: yellow, stroke: 0.5pt + luma(150))
  rect((0.95, 0.32), (1.32, 0.78), fill: yellow, stroke: 0.5pt + luma(150))
  // 滑动触点
  rect((0.42, -0.85), (0.82, -0.62), fill: rgb("#d4ac0d"), stroke: 0.5pt + luma(120))
  // 前置腔
  rect((-0.1, -1.55), (1.65, -0.3), fill: teal, stroke: 0.8pt + rgb("#4a9a9a"))
  // 直流电机
  rect((0.2, -3.85), (1.25, -1.55), fill: rgb("#2f3640"), stroke: none, radius: 0.04)
  line((0.72, -3.85), (0.72, -4.35), stroke: 1.2pt + rgb("#2f3640"))
  // 红色高亮圈（原图中的重点部位）
  circle((0.55, 4.02), radius: 0.42, fill: none, stroke: 1pt + red)
  circle((0.55, 1.35), radius: 0.42, fill: none, stroke: 1pt + red)
  circle((0.6, -0.72), radius: 0.62, fill: none, stroke: 1pt + red)
  // 标注
  let lab(x, y, tx, ty, body, anchor: "center") = {
    content((x, y), anchor: anchor, text(size: 7.2pt, font: ("Times New Roman", "Noto Sans SC"))[#body])
    line((x, y), (tx, ty), stroke: 0.6pt + red, mark: (end: "stealth", fill: red, scale: 0.55))
  }
  lab(-3.1, 3.1, -1.72, 3.0, [玻璃容器])
  lab(2.95, 4.78, 1.4, 4.5, [固定框架])
  lab(3.1, 3.62, 1.66, 3.2, [收集板])
  lab(3.15, 2.85, 1.05, 2.75, [狭缝光阑])
  lab(3.15, 2.45, 0.3, 2.55, [])
  lab(-3.05, 1.7, 0.55, 2.3, [铂丝])
  lab(-1.4, 0.9, 0.45, 0.8, [轴])
  lab(3.0, 1.55, 1.68, 1.45, [旋转框架])
  lab(-2.0, -1.0, -1.2, -0.35, [铁板])
  lab(3.15, 0.1, 1.32, 0.55, [张紧器与电源])
  lab(3.15, -0.85, 0.86, -0.74, [滑动触点])
  lab(3.15, -1.55, 1.66, -1.1, [前置腔])
  lab(2.75, -2.85, 1.28, -2.5, [直流电机])
})

// 图 12：旋转情况下银原子的轨迹（f = 25 Hz），上下两个面板
#let fig12 = canvas({
  import draw: *
  let red = rgb("#c0392b")
  let blue = rgb("#2e86c1")
  let gridc = rgb("#cfd8dc")
  let panel(y0, dy_mm, alpha_txt, show_dy: false) = {
    let xcm(x) = 0.7 + x * 150
    let ycm(y) = y0 + y * 3200
    // 网格
    for i in range(0, 13) {
      let x = i * 0.005
      line((xcm(x), ycm(-0.00025)), (xcm(x), ycm(0.001)), stroke: 0.35pt + gridc)
    }
    for j in range(0, 6) {
      let y = -0.00025 + j * 0.00025
      line((xcm(0), ycm(y)), (xcm(0.06), ycm(y)), stroke: 0.35pt + gridc)
    }
    // 坐标轴
    line((xcm(0), ycm(0)), (xcm(0.0635), ycm(0)), stroke: 0.9pt + black, mark: (end: "stealth", fill: black, scale: 0.6))
    line((xcm(0), ycm(-0.00025)), (xcm(0), ycm(0.00108)), stroke: 0.9pt + black, mark: (end: "stealth", fill: black, scale: 0.6))
    // 横轴刻度
    for i in range(1, 6) {
      let x = i * 0.01
      content((xcm(x), ycm(-0.00025) - 0.17), anchor: "center", text(size: 6.3pt, fill: luma(60))[#(x * 1000 / 1000)])
    }
    content((xcm(0.056), ycm(-0.00025) - 0.17), anchor: "center", text(size: 6.3pt, fill: luma(60))[0.06])
    // 纵轴刻度
    content((xcm(0) - 0.1, ycm(0)), anchor: "east", text(size: 6.3pt, fill: luma(60))[0])
    content((xcm(0) - 0.1, ycm(0.001)), anchor: "east", text(size: 6.3pt, fill: luma(60))[0.001])
    content((xcm(0) - 0.14, ycm(0.00055)), anchor: "east", text(size: 6.5pt, style: "italic")[Y′])
    content((xcm(0.062), ycm(0) - 0.4), anchor: "center", text(size: 6.8pt, style: "italic")[X′])
    // 狭缝 S1、S2 与探测板 P
    for (sx, name) in ((0.008, [#chem("S1")]), (0.031, [#chem("S2")])) {
      line((xcm(sx), ycm(-0.00018)), (xcm(sx), ycm(0.00024)), stroke: 1.0pt + red, mark: (start: "stealth", end: "stealth", fill: red, scale: 0.55))
      content((xcm(sx), ycm(0.00024) + 0.2), anchor: "center", text(size: 7pt)[#name])
    }
    line((xcm(0.06), ycm(-0.00025)), (xcm(0.06), ycm(0.001)), stroke: 0.9pt + red)
    line((xcm(0.06), ycm(0.001)), (xcm(0.06) + 0.25, ycm(0.001)), stroke: 0.9pt + red)
    content((xcm(0.06) + 0.32, ycm(0.001)), anchor: "west", text(size: 7.5pt, style: "italic")[P])
    // 轨迹（横向抛掷抛物线）
    let pts = ()
    for k in range(0, 61) {
      let x = k * 0.001
      let y = 0.374 * x * (x - 0.031) + dy_mm * 0.001
      pts.push((xcm(x), ycm(y)))
    }
    line(..pts, stroke: 1.1pt + blue)
    if show_dy {
      content((xcm(0) - 0.06, ycm(0.00007) + 0.36), anchor: "east", text(size: 7pt, style: "italic")[dy′])
      line((xcm(0) - 0.04, ycm(0.00007) + 0.34), (xcm(0) + 0.14, ycm(0.00007) + 0.06), stroke: 0.6pt + black, mark: (end: "stealth", fill: black, scale: 0.5))
    } else {
      content((xcm(0) - 0.08, ycm(0) + 0.34), anchor: "east", text(size: 7.5pt, style: "italic")[L])
      line((xcm(0) - 0.06, ycm(0) + 0.3), (xcm(0) + 0.1, ycm(0) + 0.03), stroke: 0.6pt + black, mark: (end: "stealth", fill: black, scale: 0.5))
    }
    // 图下参数
    content((xcm(0.03), y0 - 1.62), anchor: "center", text(size: 7.3pt)[d#h(0.05em)y′ = #dy_mm mm #h(0.6em) v = 500 m/s #h(0.6em) α = #alpha_txt #h(0.6em) f = 25 r/s])
  }
  panel(4.75, 0, [−0.55°])
  panel(-0.85, 0.07, [−0.68°], show_dy: true)
})

// ===================== 正文 =====================

== 1　奥托·斯特恩具有历史意义的原子束速度测量

奥托·斯特恩最初接受的是理论物理化学家的教育。他最终竟成为现代量子物理学中最具天才的实验家之一，这确实令人惊叹。1912 年，他以《论浓溶液渗透压的动力学理论及亨利定律对低温下有机溶剂中二氧化碳浓溶液的适用性》为题完成了博士论文 [1]，该工作部分为实验、部分为理论。此后，他开始了理论物理学的职业生涯，在布拉格与 A. 爱因斯坦共事。

同年，他随爱因斯坦前往苏黎世。1914 年，爱因斯坦受聘为柏林大学教授。斯特恩接受了马克斯·冯·劳厄的邀请，到新成立的法兰克福大学担任劳厄的理论物理学“编外讲师”（Privatdozent）。从 1914 年到 1918 年底，斯特恩在第一次世界大战中当兵，担任气象观测员（图 1）。1918 年下半年，斯特恩被派往柏林的瓦尔特·能斯特研究所，在那里他与马克斯·福尔默（Max Volmer，图 2）一起完成了几项实验研究 [2]，在其中斯特恩已经显露出设计精巧物理实验的非凡才能。

#figimg("1", "ch09_f01.png", [奥托·斯特恩与弟弟库尔特（Kurt）身着军装 [3]], width: 68%)

因此，1919 年 2 月回到法兰克福后，最初受理论物理化学训练的斯特恩继续从事物理学实验，也就不足为奇了。由马克斯·玻恩领导的法兰克福大学理论物理研究所（研究所成员见图 3）拥有一间车间，唯一的精密机械师是年轻的阿道夫·施密特（Adolf Schmidt）。

#figimg("2", "ch09_f02.png", [马克斯·福尔默与妻子莉泽洛特（娘家姓普施）[4]], width: 42%)

#figimg("3", "ch09_f03.png", [1920 年法兰克福大学物理系成员。从右起：坐者依次为奥托·斯特恩、身份不详者、马克斯·玻恩、海迪·玻恩和理查德·瓦克斯穆特（Richard Wachsmuth）；站立者：右起第 3 人为阿尔弗雷德·朗德（Alfred Landé），右起第 4 人为瓦尔特·格拉赫，紧邻格拉赫者可能是伊丽莎白·博尔曼 [3]], width: 84%)

奥托·斯特恩 1919 年在法兰克福进行的第一个实验，是测量从固体蒸发出的银原子在熔点温度（$T_"m" = 962 °"C"$）下的麦克斯韦-玻尔兹曼速度分布 [5, 6]。他解释说，他对这个实验感兴趣，是因为受“零点能”的影响，他预期在很低的束速度下会出现对麦克斯韦定律的偏离。1913 年他曾与爱因斯坦合作发表了一篇关于此问题的理论论文 [7]。

这项开创性实验是斯特恩著名的分子束方法（MBM）的基石，该方法首次实现了对真空中运动原子或分子动量的超高精度测量。借助这一实验，斯特恩建立了一种能以空前分辨率观测原子内部乃至原子核内部基态性质的方法，这在 1919 年至少是能量谱学所无法企及的（参见 1922 年的斯特恩-格拉赫实验 SGE [8]）。

乍看起来，测量麦克斯韦-玻尔兹曼速度分布 [6] 似乎很简单。然而，本文作者在尝试重复这一实验时，不得不认识到它实际上有多么困难，尤其是考虑到这项开创性实验进行的 1919 年经济状况极为窘迫。

发展 MBM 的先决条件是真空技术的革命性进步。扩散泵问世，能够在低至 $10^(-5) "torr"$ 量级产生真空。在这样的真空中，运动原子的自由程可达数米，之后才会发生第二次碰撞。斯特恩受益于他与马克斯·福尔默的友谊：福尔默开发了一种玻璃制汞扩散泵，于 1918 年获得专利（图 4 和图 5）。福尔默汞扩散泵由柏林的 Hanff 和 Buest 制造。粗真空则由沃尔夫冈·马克斯·保罗·盖德（Wolfgang Max Paul Gaede，1878–1945）发明的旋转汞泵产生 [9]。

#figimg("4", "ch09_f04.svg", [福尔默扩散泵（德国专利第 340446 号）], width: 84%)

#figimg("5", "ch09_f05.png", [最初斯特恩-格拉赫实验（SGE）所用的历史泵。左：福尔默汞扩散泵；右：盖德扩散粗抽泵 [HSB 摄]], width: 46%)

奥托·斯特恩的实验受 L. 迪努瓦耶（L. Dunoyer）1911 年原子束实验 [10] 的启发。迪努瓦耶在实验中观察到，束中的粒子在真空中像光子一样沿直线运动。只要粒子不被外力偏转、也不被真空腔中的气体分子散射，这就是意料之中的。反过来，也可以利用外加电磁力使粒子在 $x$ 和 $y$ 方向发生横向偏转（$z$ 为速度矢量的方向），从而确定运动粒子的电学或磁学性质。

要进行偏转测量并获得关于原子内部性质的定量信息，必须测量横向动量变化的绝对值。因此，必须非常精确地知道粒子的运动方向、质量以及速度的绝对值。为此，必须通过一套对准良好、精密制造的狭缝系统仔细制备原子束或分子束。横向束准直的原理如图 6 所示。

#figcetz("6", [横向束准直原理], fig6)

运动方向由狭缝系统的几何结构确定。由温度为 $T$ 的源蒸发原子所产生的束中，原子的速度分布在 1919 年只有理论预言，从未在实验上测量过。因此，为了日后将 MBM 用于绝对动量测量，斯特恩必须通过测量在足够好的真空中蒸发的原子的麦克斯韦-玻尔兹曼速度分布来验证麦克斯韦理论 [5]。

为了进行这些测量，斯特恩发明了一种“条纹相机”（streak camera），它是一套构思巧妙、结构简单但极难投入运行的装置 [6]。因此，这项实验能够完成实在令人惊叹并值得高度赞扬，尤其是考虑到从开始到得出最终结果只有短短一年时间。人们当然必须承认，26 岁的机械师阿道夫·施密特的帮助对实验的成功至关重要。

斯特恩的“条纹相机”如图 7 所示。玻璃容器的内径为 24 cm，高 30 cm。借助盖德旋转汞泵和福尔默单级汞扩散泵，容器可被抽至 $10^(-4) "torr"$ 以下的压强。真空质量用盖斯勒管测量。两台泵的抽速都相当低（每秒几升）。玻璃容器以真空密封方式安装在 $40 times 40 thin "cm"^2$ 的铁板上。容器内的固定框架（D）用螺钉固定在铁板上。条纹相机（R）安装在 D 内，可由一台小电机（图 7 中未画出）以 25 至 45 Hz 的频率旋转。电机轴通过一小段真空软管与装置主轴（A）的下端相连。电机轴的另一端通过柔性轴与转数计数器相连。在 R 的中心安装有一根铂丝（L），其表面覆盖着一薄层（约 20 $μ"m"$ 厚）的银。它可以通电加热到银的熔化温度，从表面蒸发银蒸气。加热时铂丝必须保持张紧，这一点非常重要。由安装在铂丝两侧对称位置的狭缝（$S_2$）进行准直，形成两束几何上非常细的束。这两束束流凝结在距离铂丝 6 cm 处的两块抛光黄铜板（P）上。狭缝（$S_2$）位于 L 与 P 的正中间。此外还安装了一组两个狭缝（$S_1$）（距铂丝 8 mm），以确保银束源的位置明确且在测量期间不发生改变。

#figcetz("7", [斯特恩的“条纹相机”装置。G = 玻璃容器，R = “旋转条纹相机”（红色虚线框内），D = 固定框架，相机在其中旋转，L = 铂丝，银原子从此蒸发，$S_1$ 和 $S_2$ = 狭缝，P = 探测板。连接到玻璃管的泵和电机未画出 [6]], fig7)

为了测量原子速度，条纹相机（R）必须绕轴 A 旋转（见图 7 下半部分，其中顺时针旋转由箭头标出）。不旋转时，狭缝与铂丝排列在一条直线上，在 P 的中央形成一条细条纹。旋转时，探测板上的条纹会沿与旋转相反的方向移动约 0.4 mm（在 25 Hz 的旋转频率下）。原因是原子从狭缝飞到探测板 P 需要一段时间，这段时间的长短取决于它们的速度，而在此期间探测板已向前转过一个角度。为了获得更好的分离，装置向两个方向旋转，从而得到约 0.8 mm 的间距。

虽然装置的工作原理相当简单，但要成功运行它，需要在不同实验领域具备多项技能：精密工程、抽气与密封以获得良好真空、频率与温度测量等等。可以想见，年轻机械师阿道夫·施密特的帮助对奥托·斯特恩让装置运转起来至关重要。为获得良好的速度分辨率，整个 R 段必须以恒定频率旋转。据斯特恩所说，旋转部分的平衡以及在旋转轴穿出处所需的真空密封是最困难的问题。为了密封轴，他们使用浸油的石棉绳（见图 7 中的 St）。由于这种密封漏气太厉害，他们还必须对空间 $M_1 \/ M_2$ 抽真空，轴 A 在其中一根紧密配合但不接触的黄铜管中旋转（见图 7）。由于频繁加热和冷却，铂丝会被拉伸，必须频繁调节，以免灼热时弯曲。

在两块探测板（P）上，斯特恩都观察到两条清晰分离的线，一条对应系统顺时针旋转，另一条对应逆时针旋转（见图 8）。根据测得的间距、条纹相机的几何结构和旋转频率，他推算出束的平均速度约为 600 m/s。然而，麦克斯韦理论对 962 °C 的银熔点温度只预言了 534 m/s。斯特恩将这一差异归因于铂丝处测量温度与实际温度之间可能存在的偏差。

#figimg("8", "ch09_f08.png", [探测图像（见正文）。左、右探测板 [11]], width: 44%)

然而，在柏林的爱因斯坦意识到斯特恩的分析中有一个错误。他忽略了这样一个事实：束穿过狭缝的透射通量取决于原子速度的三次方，而不是平方。瓦尔特·格罗特里安（Walter Grotrian）曾在柏林的一次研讨会上报告斯特恩的实验，当时爱因斯坦、普朗克、劳厄和能斯特 [12] 都在场；他在 1920 年 7 月 30 日写给斯特恩的信中向他通报了柏林研讨会上的讨论 [12]：

#notebox[亲爱的斯特恩！

……您的实验对所有在场聆听的人——包括弗兰克和赖歇——来说都令人惊叹且令人信服。经过长时间的讨论，我们确信，即使对于固体（例如煤）的升华，逸出的原子或分子的平均动能也是 $3\/2 k T$。于是问题就此了结。

接下来是讨论，我将详细叙述。讨论由能斯特开始。他的话涉及实验细节。首先他提到了伸入真空的旋转电接触（“Öhse”），称其为杰作。在几句无关紧要的话之后，劳厄问道，蒸发的分子是否真的具有 $3\/2 k T$ 的平均能量。我起初按照您的信念，试图打消与蒸发能量有关的疑虑。然后爱因斯坦站起身，走到黑板前。他解释说，必须区分按体积计的速度分布与撞击表面或从表面逸出的那些分子的速度分布。后者的分布会向更高速度移动。

从他所说的话以及他后来与普朗克的讨论中，并不清楚他是否在反对您的结果。

我们昨天再次详细讨论了这个问题，并得出结论：……问题在于：穿过狭缝沿一个方向射入每 $1 "cm"^2$ 的分子束，其速度分布的均方是否等于每 $1 "cm"^3$ 体积内速度分布的均方？……

我们希望您能尽快告诉我们这个问题的答案。您若能来柏林看我们，那就最好不过了。

您的 瓦尔特·格罗特里安]

爱因斯坦的担忧被证明是正确的。1920 年 10 月 20 日，斯特恩向《物理学杂志》（Z. Physik）提交了一份补遗，根据爱因斯坦的论点对其数据作了重新分析 [13]：

#notebox[在最近发表的通讯 [6] 中，我报告了测量从熔融银表面蒸发到真空中的银原子速度的实验，结果为 600 m/s。这个值在误差范围内与根据气体动理论在熔点温度下计算出的平均值一致。这一结果似乎证实了如下假设：从表面逸出的银原子具有与熔融银原子相同的速度。但现在已有若干人对这一假设提出批评，其中爱因斯坦先生的反对是有道理的。问题如下：1. 我们有一个装有给定温度下处于平衡态气体的容器。现在考虑通过小孔逸入真空的原子。与黑体辐射的类似情形不同，这些原子并不具有容器内平衡态的麦克斯韦速度分布。快原子逸出的概率更大。根据已知的气体理论考虑，单位时间内通过小孔逸出的速度为 $c$ 的分子数 $dif n'_c$ 等于单位体积内原子数 $dif n_c$ 乘以长度为 $c$ 的圆柱体积。因此 $dif n'_c$ 并不正比于 $dif n_c$，而是正比于 $c dif n_c$。]

通过这个实验，奥托·斯特恩首次证实了关于温度 $T$ 下气体速度分布的麦克斯韦-玻尔兹曼理论与实验结果高度一致。通过测量蒸发气体的温度 $T$，斯特恩借助麦克斯韦理论就能推知运动原子或分子的速度，进而推知其动量。这个实验是斯特恩分子束方法（MBM）的基础，使其能够进行高分辨率的动量测量。在接下来的几十年里，直至今日，基于这一方法完成了众多量子力学的里程碑式实验。

在直到 1945 年退休为止的所有论文中，斯特恩从未提到他的新方法提供了一种前所未有的高分辨率动量谱仪。他总是以偏转角度的函数形式给出数据。因此，他的论文读者并不容易看出那极高的动量分辨率。值得注意的是，斯特恩在这第一个实验中测得的线宽已经对应于亚原子尺度的横向动量宽度。这一优异的动量分辨率可由图 9 估算如下：设银原子的速度为 540 m/s，对应于约 $p = 50 "au"$ 的动量。图 9 中的两条线相距 0.8 mm（在探测板上），探测板距铂丝 60 mm。换算到动量空间，这一距离对应于动量差 $Delta p = (0.8 : 60) times 50 "au" = 0.67 "au"$（见图 9）。于是左侧谱线的宽度小于 0.2 au，表明该实验达到了优异的动量分辨率。若减小狭缝宽度，动量分辨率还可以进一步提高。

#figimg("9", "ch09_f09.png", [谱线分裂随横向动量的变化], width: 46%)

在论文 [6] 的结论中，斯特恩揭示了他测量麦克斯韦速度分布的动机：

#notebox[对麦克斯韦速度分布律作极精确的检验将特别有意义。根据量子理论，在分子量小、压强高、温度低的气体中会出现微小的偏差；据估计，在大气压下沸腾温度时的氢气中，这种偏差约为 1%。遗憾的是，对于这些预期偏差的类型和大小，无法给出更精确的信息——只能举例说，若假设零点能，低速将比按麦克斯韦分布更为罕见——因为平移运动的量子理论遇到了此前无法逾越的困难。因此，对这些偏差的实验研究将更为重要，而正是这个问题促使我进行了本项研究。遗憾的是，这里的实验条件也非常不利，但或许重力能为低速的分析提供足够的色散。

最后应当指出，上述方法首次能够产生速度均匀的分子，例如可用于研究凝结是否只在高于或低于某一速度时才发生。]

斯特恩原子束方法的首次应用是由马克斯·玻恩和伊丽莎白·博尔曼 [14] 完成的。1920 年，他们在法兰克福成功利用银束测定了银原子在空气中的自由程 $λ$。银束由一系列圆形铜屏准直，每个铜屏中央都钻有一个供束穿过的小孔。当容器中的空气压强逐渐升高时，越来越多的银原子被空气分子散射，并沉积在按明确间距安装的铜膜片上。沉积量经仔细测量，随后便可采用让斯 [15] 的理论散射模型，确定给定压强下银原子的“自由程” $λ$。

斯特恩本人首次将原子束方法用于著名的斯特恩-格拉赫实验（SGE）[8]，该实验于 1920 年至 1922 年在法兰克福进行。SGE 令人印象深刻地展示了 MBM 作为动量测量手段所能达到的成就。

1928 年，伊西多·拉比（Isidor Rabi）在汉堡斯特恩实验室做研究员，后来在纽约哥伦比亚大学和波士顿麻省理工学院任教授，他发展出一种应用 MBM 的全新且极其强大的方案：首先用 SGE 方法制备处于确定量子态的原子束。在第二个相互作用区，制备好的态可通过共振光子吸收被激发到具有不同磁量子数的另一个量子态。这些经共振吸收激发的态以不同的轨迹进入第三个相互作用区，并可被分别探测。他和他的研究组非常成功地运用这一方法，利用光子吸收极窄的线宽对跃迁能量进行高精度测量，例如诺贝尔奖得主 [16] 威利斯·兰姆（Willis Lamb）和波利卡普·库施（Polykarp Kusch）测量所谓的兰姆移位，诺曼·拉姆齐（Norman Ramsey）研制铯原子钟（精度 $10^(-9)$），费利克斯·布洛赫（Felix Bloch）和亨利·珀塞尔（Henry Purcell）发展核磁共振技术等等。

自 2002 年法兰克福纪念 SGE 80 周年以来，本文作者之一（HSB）就在寻找斯特恩和格拉赫曾工作过的各处所留下的历史实验装置遗物。他找到的唯一部件，是斯特恩 1919 年从韦茨拉尔（Wetzlar）的赛伯特（Seibert）公司购买的显微镜（在伯克利找到），以及福尔默扩散泵（在法兰克福找到）。显然，历史装置已不复存在。于是萌生了重建斯特恩两套实验装置的想法：测量麦克斯韦-玻尔兹曼速度分布的装置和著名的斯特恩-格拉赫实验装置。斯特恩-格拉赫实验的装置仍在等待重建，而前一套现在已重建并投入运行。下面介绍第一套装置的重建与成功调试。

== 2　奥托·斯特恩原子束速度测量的重现

=== 2.1　装置的重建

值斯特恩受聘法兰克福 100 周年之际，人们发起倡议，重建这座已不复存在的历史装置，并重现斯特恩著名的原子束中银原子速度测量。根据斯特恩论文 [6] 中的图纸和详细描述，并在 Roentdek Handels GmbH 的赞助下，在法兰克福核物理研究所的车间里制作了若干相同的复制品。

其中一件复制品交给了法兰克福里德贝格文理中学，要求他们重复奥托·斯特恩的测量，并在可能的情况下验证他的结果。这一任务由一群十年级的高中生承担，他们成立了“奥托-斯特恩工作组”（Otto-Stern-Arbeitsgemeinschaft，OSAG），并在物理教师阿克塞尔·格鲁佩的指导下，于 2015 年夏天开始着手这个项目。他们的工作曾在 2015 年 VDI 学生论坛上展示 [17]。

首先，学生们阅读了奥托·斯特恩的传记，以便对他的科学成就有所了解。随后，他们开始考察这件外观非常漂亮的复制品（图 10 和图 11），看它是否适合用于真实的实验——奥托·斯特恩在其 1920 年的著作 [6] 中对此作了非常详细的描述。他们详细研究了以下几点：银原子的轨迹、旋转频率的测量、银原子的平均自由程以及铂丝温度的测量。

#figcetz("10", [斯特恩“条纹相机”系统的复原设计图], fig10)

=== 2.2　轨迹

假定旋转框架处于静止，那么毫无疑问，从铂丝发射的银原子将穿过与发射铂丝排成一条直线的狭缝光阑 $S_1$ 和 $S_2$，并精确打在直线与收集板 P 的交点处。但当框架旋转时，轨迹会如何变化呢？

#figimg("11", "ch09_f11.png", [重建的麦克斯韦速度分布测量装置（不含真空泵和诊断设备）], width: 44%)

为了理解这一点，必须把银原子在实验室系中作匀速直线运动的路径，转换到与光阑和收集板固连的相机框架（R）的旋转坐标系中。

在文献 [6] 中，斯特恩把原子在共转系中的轨迹描述为一条“水平抛掷抛物线”（“……忽略离心加速度以及科里奥利加速度的变化。”）。

为了了解这条抛物线的参数，学生们编写了一份 EXCEL 工作表，把匀速直线运动原子的坐标变换到旋转的光阑系统中，从而深入研究了斯特恩实验的精妙之处。在图 12 的上半部分，可以看到位于旋转坐标系 $X′ \/ Y′$ 原点处的铂丝 L，以及狭缝光阑 $S_1$、$S_2$ 和收集板 P。

#figcetz("12", [旋转情况下银原子的轨迹（$f = 25 "Hz"$）。上图：原子从穿过光阑 $S_1$ 和 $S_2$ 的直线上的 L 出发。由于轨迹呈抛物线形，没有银原子能到达收集板 P。下图：银原子必须从旋转中心沿 $Y′$ 方向偏移 $dif y′$ 的点 L 出发，才能穿过两个光阑到达收集板 P], fig12)

从 L 出发、速度为 500 m/s 的银原子必须以相对于 $X′$ 轴 $α = -0.55°$ 的角度发射，才能穿过狭缝光阑 $S_2$。显然，在这种情况下束的轨迹不经过 $S_1$，结果是银原子不会打在探测板 P 上。要使轨迹同时穿过 $S_1$ 和 $S_2$，发射点的位置必须沿 $Y′$ 方向移动（图 12 下半部分）。

这就是奥托·斯特恩把原本圆形的铂丝（直径 0.4 mm）沿 $Y′$ 方向压扁到 0.6 mm 宽的原因 [6]。他借此确保银原子的发射位置能够产生同时穿过 $S_1$ 和 $S_2$ 的轨迹。通过这些计算，学生们也认识到预期的偏移实际上有多小：在 25 Hz 的旋转频率下，$v = 500 "m/s"$ 的银原子撞击点的位移在 $Y′$ 方向上仅约 0.5 mm！

=== 2.3　旋转频率的测量

由于狭缝光阑的宽度为 0.2 mm，在收集板上预期会得到一条 0.4 mm 宽的银线。在最有利的条件下，条纹相机静止时与旋转时形成的银线也只会相距 0.15 mm。学生们计算得出，在 25 r/s 的转速下，±2 r/s 的波动会导致撞击点移动 ±0.1 mm。因此，若要能够分开两条银线，转速的波动不得超过这个值，并且必须足够精确地控制转速。

为此，学生们设计并制作了一台数字转速计数器 [18]。在这一设计中，一个开槽圆盘（安装在所装直流电机的轴上）切割光障产生的信号被读出，并通过一个巧妙的电路以频率的形式显示在 4 位 7 段数码管上。

=== 2.4　平均自由程与真空质量

考虑到原始装置的尺寸，人们可能会问，为什么不把它造得更大一些，因为源（L）与屏（P）之间的距离越长，偏移量以及效应就会越大。这时真空质量就起作用了。只有当银原子在飞行过程中不与空气分子碰撞时，银的沉积线才能在收集板（P）上清晰成像。因此，装置内的真空必须足够好，以尽可能避免这种碰撞。为了估算这一影响，学生们研究了“平均自由程”（MFP）的物理。MFP 是分子在气体中发生碰撞前平均行进的距离。（按定义，原子束中尚未与残余气体原子碰撞的分子平均数，在束行进一个 MFP 长度后仅为 1/3 [19]。）除温度外，MFP 主要取决于容器中的气压。

对于 20 °C 的空气，学生们得到 MFP $= 6.8 times 10^(-3) thin "mbar" thin "cm" \/ p$ [19]。奥托·斯特恩提到所需的真空为 1/10,000 mm（$= 1 times 10^(-4) "torr" = 1.33 times 10^(-4) "mbar"$）。这对应于斯特恩装置中约 50 cm 的 MFP。按照真空技术的命名法，这样的压强已经被称为“高真空”。这意味着在斯特恩的实验中，银原子在飞向屏的 6 cm 路程中，只有约 8% 与空气分子发生了碰撞。

=== 2.5　灯丝温度的测量

另一个困难是测量镀银铂丝的温度。斯特恩在 [6] 中写道：“此时蒸发的银的温度肯定高于 962°，因为熔融的银收缩成液滴，而且铂丝上脱离银的部分因电阻较高而温度升高，而由于向银液滴的热传导，电阻还会进一步增大。根据亮度判断，温度应在 1200° 左右……”。斯特恩提到铂丝的亮度，这暗示他使用了高温计来测量温度。幸运的是，在应用物理研究所物理实习的收藏中，找到了一台功能完好的哈特曼-布劳恩（Hartmann and Braun）高温计（“Pyropto”，1951 年制造 [21]），并慷慨地捐赠给了 OSAG。

=== 2.6　改进后的实验装置与决定性测量

在里德贝格文理中学这第一个 OSAG 完成了主要是理论和准备性的工作之后，工作又转回了歌德大学。在与核物理研究所（IKF）的物理学家和机械师的讨论中，大家认识到，为了成功迈出下一步，即重现 1920 年的测量，现有的斯特恩装置复制品必须在若干细节上加以修改：

- 用于玻璃钟罩的底板密封面重新加工。
- 底板上的泵开口横截面被加大。
- 底板上的轴穿通处被重建。如同斯特恩的原始装置 [6] 一样，它还被额外封装起来，以便该区域可由前级泵单独抽真空。
- 铂丝的电源被重新设计，以便在转速高达 45 Hz 时能够不间断地提供相对较高的电流（最高 8 A）。
- 铂丝的夹紧装置被改进，以承受高温（最高约 1200 °C），并在加热伸长的过程中保持铂丝的机械张力。
- 在装配过程中，以极大的机械努力将旋转系统的不平衡降到最低。

2018/19 学年，里德贝格文理中学新的 OSAG 开始用改进后的设备进行测量。在最初的试运行中，大家清楚地认识到，只有借助对直流电机的速度控制，才能达到所需的转速恒定度。学生们先用 Arduino® 微控制器搭建了一个简单的线性控制回路，可惜其控制振荡仍然太大。然而，将 Arduino 重新编程为更复杂的比例-积分-微分（PID）控制器后，取得了预期的成功（图 13）。

#figimg("13", "ch09_f13.svg", [转速的比例-积分-微分（PID）控制。上图：操纵变量（脉冲宽度调制）的时间历程。下图：受控旋转频率的时间历程。在此情况下，PID 控制器在 20 s 后稳定下来，并将转速恒定保持在 $45 plus.minus 0.5 "r/s"$], width: 84%)

随着 PID 控制的成功建立，重复斯特恩实验的各项准备工作于 2019 年夏天全部完成。最终实验装置如图 14、15、16、17、18 和 19 所示。

#figimg("14", "ch09_f14.png", [2019 年奥托·斯特恩实验的最终实验装置：中央：铁板上的玻璃容器，带压力表。内部可见装有旋转狭缝系统的固定框架。右侧：真空系统的组件，包括前级泵（红色，在前）和涡轮分子泵（在后）。玻璃钟罩前方的前景中放着一台用于测量温度的高温计（“Pyropto”，Hartmann & Braun®）。右前方：装在面包板上的转速控制 PID 控制器，带一台 ARDUINO® 控制器。右后方：用于电机和加热丝的可控直流电源。下方是带真空显示器的真空测量仪。皮拉尼（Pirani）和潘宁（Penning）传感器（Balzers®）位于底板下方，不可见。左侧：用于在测量过程中设定和记录转速的笔记本电脑], width: 84%)

#figimg("15", "ch09_f15.png", [通过高温计看到的景象。弯曲的高温计丝被调节到与竖直铂丝相同的亮度（左：室温下；右：1050 °C 时）], width: 58%)

决定性的测量于 2019 年 8 月 30 日进行。起初，OSAG 成员在 45 r/s 的转速下记录到一条微弱但清晰可见的银线。在随后的第二次照射、相机静止时，探测板的下半部分被覆盖上一层塑料薄膜，以便于分辨两条线。图 20 显示了经过对比度处理的黄铜板扫描图。图像评估得出谱线中心间距为 0.62 mm，估计精度为 10% 至 15%。这一结果必须与奥托·斯特恩在其论文 [13] 中给出的数值相比较：“在 2700 转（即转/分钟）时，向右和向左旋转产生的两条谱线中心之间的距离为 1.26 mm”。斯特恩的数值除以 2 得到 0.63 mm，与 OSAG 测得的值（45 r/s = 2700 转时 0.62 mm，所有其他实验参数尽可能保持相同）吻合得极好。测量几次之后，铂丝就必须定期重新调节（图 21）。

#figimg("16", "ch09_f16.png", [测量中的奥托-斯特恩工作组成员（从左到右：Leander Weimer、Nils Müller、Simon Cerny、Jakob Hoffmann）], width: 80%)

#figimg("17", "ch09_f17.png", [旋转狭缝系统中心灼热的铂丝，转速为 45 r/s], width: 42%)

#figimg("18", "ch09_f18.png", [实验后的狭缝系统与探测板。右侧是铂丝；其左侧紧邻的是第一个狭缝光阑，上面完全覆盖着银。再往左是第二个狭缝光阑，其上可以清楚地看到第一个狭缝光阑的“影子”。最左边是探测板，上面隐约可见一条淡棕色的银线], width: 44%)

#figimg("19", "ch09_f19.png", [据传说，奥托·斯特恩用雪茄烟“显现”黄铜板上微弱的银痕迹；Leander Weimer 和 Nils Müller 也在实验后尝试了这一做法], width: 66%)

#figimg("20", "ch09_f20.png", [经对比度增强的收集板扫描图。左侧较长的细线是在 45 r/s 的转速下记录的。右侧较短的线是在相机静止时拍摄的。两条线中心之间的距离为 0.62 mm], width: 58%)

#figimg("21", "ch09_f21.png", [机械师 Stefan Engel 正在对设备进行平衡], width: 80%)

在奥托·斯特恩原始测量 100 年后能有如此出色的一致性，OSAG 团队深受感动。参与者们非常自豪，他们成功完成了这个易于理解但技术上难以实施的实验。

从教师的角度来看，这个项目是一个理想的范例，说明如何借助一个有挑战性的课题和真实的材料，让学生深入理解理论与实验物理之间的相互作用。

== 致谢

感谢所有为该项目作出贡献的人。我们尤其要感谢 IKF 车间和加速器组成员的投入。我们还要感谢 Pfeiffer Vacuum 公司 [20] 为我们提供了一套强大的高真空抽气系统，由一台涡轮分子泵与一台前级泵组合而成。测量铂丝温度的高温计由应用物理研究所捐赠。实验在法兰克福歌德大学歌德实验室-学生实验室“放射性与辐射”的框架和场地内进行。没有德国凯尔克海姆（Kelkheim）的 Roentdek Handels GmbH 的慷慨资助，该项目将无法实现。

== 参考文献

#refs[
  #ref(1, [O. Stern, Zur kinetischen Theorie des osmotischen Druckes konzentrierter Lösungen und über die Gültigkeit des Henryschen Gesetzes für konzentrierte Lösungen von Kohlendioxyd in organischen Lösungsmitteln bei tiefen Temperaturen. Z. Physik. Chem. 81, 441–474 (1913)])
  #ref(2, [O. Stern, M. Volmer, Über die Abklingungszeit der Fluoreszenz. Physik. Z., 20, 183–188 (1919); O. Stern, M. Volmer, Sind die Abweichungen der Atomgewichte von der Ganzzahligkeit durch Isotopie erklärbar. Ann. Physik, 59, 225–238 (1919); O. Stern, M. Volmer. Bemerkungen zum photochemischen Äquivalentgesetz vom Standpunkt der Bohr-Einsteinschen Auffassung der Lichtabsorption. Zeitschrift für wissenschaftliche Photographie, Photophysik und Photochemie, 19, 275–287 (1920)])
  #ref(3, [The Bancroft Library, University of California, Berkeley, Berkeley, Heritage Otto Stern, Picture collection])
  #ref(4, [M. Volmer: Eine Biographie zum 100. Geburtstag 1985, ISBN, 37983 1053 x Univ. Bibliothek der TU-Berlin, Seite 20])
  #ref(5, [https://de.wikipedia.org/wiki/Maxwell-Boltzmann-Verteilung])
  #ref(6, [O. Stern, Eine direkte Messung der thermischen Molekulargeschwindigkeit. Physikal. Z., 2, 49–56 (1920); O. Stern, Eine direkte Messung der thermischen Molekulargeschwindigkeit, Physik. Z., 21, 582 (1920)])
  #ref(7, [A. Einstein, O. Stern, Einige Argumente für die Annahme einer Molekularen Agitation beim absoluten Nullpunkt. Ann. Physik 40, 551–560 (1913)])
  #ref(8, [W. Gerlach, O. Stern, Der experimentelle Nachweis der Richtungsquantelung im Magnetfeld. Z. Physik, 9, 349–352 (1922); W. Gerlach, O. Stern, Über die Richtungsquantelung im Magnetfeld. Ann. Physik, 74, 673–699 (1924)])
  #ref(9, [https://de.wikipedia.org/wiki/Wolfgang_Gaede; https://de.wikipedia.org/wiki/Vakuumpumpe])
  #ref(10, [L. Dunoyer, Le Radium 8, 142 (1911)])
  #ref(11, [Universitäts-Bibliothek, Goethe Universität Frankfurt, Otto Stern slide collection])
  #ref(12, [H. Schmidt-Böcking, A. Templeton, W. Trageser; Otto Sterns gesammelte Briefe—Band 1: Hochschullaufbahn und die Zeit des Nationalsozialismus (2018) ISBN 978-3-662-55734-1 and Band 2: Sterns wissenschaftliche Arbeiten und zur Geschichte der Nobelpreisvergabe (2019)])
  #ref(13, [O. Stern, Nachtrag zu meiner Arbeit: „Eine direkte Messung der thermischen Molekulargeschwindigkeit. Z. Physik 3, 417–421 (1920)])
  #ref(14, [M. Born, E. Bormann, Eine direkte Messung der freien Weglänge neutraler Atome. Phys. Zeitschr. 2, 578–582 (1920). http://de.wikipedia.org/wiki/Mittlere_freie_Weglänge])
  #ref(15, [J. H. Jeans, The Dynamical Theory of Gases, Ch. XI. § 284, 233 (Cambridge, 1904)])
  #ref(16, [https://www.nobelprize.org/prizes/physics/1952/bloch/facts/; https://www.nobelprize.org/prizes/physics/1952/purcell/facts/; https://www.nobelprize.org/prizes/physics/1955/lamb/facts/; https://www.nobelprize.org/prizes/physics/1955/kusch/facts/; https://www.nobelprize.org/prizes/physics/1964/townes/facts/; https://www.nobelprize.org/prizes/physics/1989/ramsey/facts/])
  #ref(17, [C. George, M. Ilg, A. Satar, V. Schobert, Das Otto-Stern-Experiment von 1920 – Ein Projekt am Gymnasium Riedberg in Zusammenarbeit mit der Universität Frankfurt. Tagungsband VDI-Schülerforum, 172–179 (2015)])
  #ref(18, [G. Rüschmann, Drehzahlzähler für Stern-Versucheeinrichtung am Gymnasium Riedberg, PPP am Gymnasium Riedberg (2015)])
  #ref(19, [https://physik.cosmos-indirekt.de/Physik-Schule/Mittlere_freie_Wegl%C3%A4nge])
  #ref(20, [https://www.pfeiffer-vacuum.com/de/know-how/einfuehrung-in-die-vakuumtechnik/grundlagen/mittlere-freie-wegaenge/])
  #ref(21, [https://www.alte-messgeraete.de/elektrotechnik/hartmann-braun-frankfurt-a-m/pyroptometer-bis-3500-c/])
]

#block(width: 92%, above: 1em, below: 0.5em)[
  #set par(first-line-indent: 0em, leading: 0.72em)
  #text(size: 8.8pt)[*开放获取*　本章依据知识共享署名 4.0 国际许可协议（http://creativecommons.org/licenses/by/4.0/）授权，允许以任何媒介或格式使用、共享、改编、分发和复制，前提是注明原作者和来源、提供该知识共享许可协议的链接，并说明是否作了修改。本章中的图片或其他第三方材料均包含在本章的知识共享许可协议之内，除非在材料的致谢中另有说明。若某材料未包含在本章的知识共享许可协议之内，且您的预期用途不被法定条例允许或超出许可范围，则需另行取得版权持有人的许可。
]]
