// =====================================================================
//  图 ch01_fig11 —— 时空材料网络：外部刺激（听觉/视觉/触觉）→ 振荡系综与峰间期 →
//  材料网络 → 结构与拓扑监测 → 功能/结构网络矩阵表示
//  原图：figures/ch01_fig11.png（685×480），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 480, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 480 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let blue = rgb("#1a9bb5")
#let dblue = rgb("#1f6f8c")
#let cyan = rgb("#7ec8d8")

#context canvas({
  draw.rect(P(0, 0), P(W, 480), fill: white, stroke: none)

  // ============ (b) 左上：振荡系综与外部刺激 ============
  txt(8, 10, [(b) 振荡神经元群与外部刺激], size: 8.5pt)
  // 耳（Hearing）
  draw.arc(P(44, 52), start: 120deg, stop: 380deg, radius: 13 * u, stroke: st(ink, 0.9pt))
  draw.arc(P(44, 52), start: 150deg, stop: 360deg, radius: 7 * u, stroke: st(ink, 0.7pt))
  txt(44, 78, [听觉], size: 7.5pt)
  // 眼（Vision）
  draw.catmull(P(86, 52), P(98, 38), P(114, 38), P(126, 52), P(114, 66), P(98, 66), P(86, 52), close: true, stroke: st(ink, 0.9pt), fill: white)
  circle(106, 52, 7, stroke: st(ink, 0.9pt))
  circle(106, 52, 2.5, fill: ink)
  txt(106, 78, [视觉], size: 7.5pt)
  // 手（Touch）
  draw.catmull(P(150, 70), P(146, 56), P(148, 42), P(152, 38), P(156, 36), P(158, 46), P(158, 34),
    P(162, 32), P(164, 44), P(164, 36), P(168, 38), P(168, 52), P(170, 44), P(174, 48), P(172, 68),
    P(160, 76), P(150, 70), close: true, stroke: st(ink, 0.9pt), fill: white)
  txt(162, 86, [触觉], size: 7.5pt)

  // 向下蓝色箭头
  let barrow(cx, y0, y1, w: 22) = {
    draw.line(P(cx - w / 2, y0), P(cx + w / 2, y0), P(cx + w / 2, y1 - 12), P(cx + w, y1 - 12), P(cx, y1),
      P(cx - w, y1 - 12), P(cx - w / 2, y1 - 12), close: true, fill: blue, stroke: none)
  }
  barrow(104, 96, 136, w: 12)

  // 8 个圆形脉冲图标
  let osc(cx, cy) = {
    circle(cx, cy, 13, stroke: st(ink, 0.8pt), fill: white)
    let pts = ((cx - 9, cy + 1), (cx - 5, cy + 1), (cx - 3, cy - 7), (cx, cy + 5), (cx + 2, cy - 3), (cx + 5, cy + 1), (cx + 9, cy + 1))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 0.7pt))
  }
  for (i, (cx, cy)) in ((64, 164), (108, 152), (150, 168), (68, 202), (112, 198), (152, 212), (72, 242), (112, 238)).enumerate() { osc(cx, cy) }

  barrow(100, 262, 302, w: 12)
  txt(90, 322, [ISI：峰间期], size: 7.5pt)
  // 脉冲串栅格图
  draw.rect(P(32, 330), P(200, 388), stroke: st(ink, 0.6pt), fill: white)
  for row in range(12) {
    let y = 336 + row * 4.4
    for k in range(14) {
      let x = 38 + k * 11.5 + calc.rem(row * 7 + k * 3, 4) * 1.5
      if calc.rem(k * 5 + row * 3, 7) < 3 { draw.line(P(x, y), P(x + 3.5, y), stroke: st(ink, 0.8pt)) }
    }
  }
  txt(14, 352, [脉冲], size: 7.5pt)
  txt(14, 364, [序列], size: 7.5pt)
  txt(116, 404, [时间], size: 7.5pt)

  // ============ (a) 中上：时空材料网络 ============
  txt(220, 40, [(a) 时空材料网络], size: 8.5pt)
  txt(254, 100, [功能化及/或], size: 7.5pt, style: "italic")
  txt(254, 112, [图案表面], size: 7.5pt, style: "italic")
  // 蓝色图案表面（三维斜置平板 + 柱状阵列）
  pl(((200, 128), (268, 118), (292, 146), (224, 160)), stroke: st(dblue, 0.7pt), fill: cyan, close: true)
  for r in range(3) {
    for c in range(5) {
      let x = 222 + c * 12 + r * 4
      let y = 134 + r * 8 - c * 1.2
      draw.line(P(x, y), P(x, y - 7), stroke: st(dblue, 0.7pt))
    }
  }
  // 深色方块（材料）
  pl(((292, 106), (330, 100), (342, 130), (304, 140)), stroke: st(ink, 0.6pt), fill: rgb("#2b4250"), close: true)

  // Material 箭头与标本框
  txt(370, 88, [材料], size: 8pt, style: "italic")
  arr((372, 104), (376, 166), t: 0.6pt, scale: 0.35)
  arr((392, 110), (398, 166), t: 0.6pt, scale: 0.35)
  // 方框中的哑铃形试样
  rect(358, 170, 408, 218, stroke: st(ink, 0.8pt))
  draw.catmull(P(374, 182), P(382, 180), P(384, 192), P(383, 200), P(392, 200), P(392, 188), P(390, 180),
    P(398, 182), P(398, 208), P(392, 208), P(384, 208), P(374, 210), P(374, 182), close: true, fill: blue, stroke: st(dblue, 0.7pt))

  // 外部刺激
  txt(470, 88, [外部刺激], size: 7.5pt, style: "italic")
  txt(470, 100, [（光子、温度等）], size: 7.5pt, style: "italic")
  // 蓝色箭头
  pl(((450, 130), (468, 124), (468, 118), (482, 134), (462, 144), (462, 138), (444, 142)), close: true, fill: blue, stroke: none)
  // 波浪线（光子）
  draw.catmull(P(504, 124), P(510, 112), P(516, 126), P(522, 114), P(528, 128), P(534, 116), P(540, 130), stroke: st(ink, 0.8pt))
  // 温度计
  draw.line(P(590, 118), P(590, 146), stroke: st(ink, 0.8pt))
  draw.line(P(597, 118), P(597, 146), stroke: st(ink, 0.8pt))
  circle(593.5, 150, 5, stroke: st(ink, 0.8pt), fill: white)
  draw.line(P(590, 126), P(597, 126), stroke: st(ink, 0.5pt))
  draw.line(P(590, 132), P(597, 132), stroke: st(ink, 0.5pt))
  draw.line(P(590, 138), P(597, 138), stroke: st(ink, 0.5pt))

  // 蓝色人头（材料样品/受试者）
  draw.catmull(P(430, 176), P(440, 156), P(464, 150), P(486, 156), P(502, 166), P(510, 186), P(500, 204),
    P(492, 214), P(474, 212), P(466, 198), P(450, 204), P(436, 194), P(430, 176), close: true,
    fill: rgb("#7ea8c2"), stroke: st(dblue, 0.8pt))
  // 头部上的弧线圈（测量）
  draw.arc(P(478, 168), start: 60deg, stop: 260deg, radius: 22 * u, stroke: st(ink, 0.7pt))
  draw.arc(P(480, 170), start: 70deg, stop: 250deg, radius: 28 * u, stroke: st(ink, 0.6pt))

  // ============ 中间：功能网络图 ============
  let nodes = ()
  for k in range(26) {
    let rx = calc.fract(calc.sin((k + 1) * 12.9898) * 43758.5453)
    let ry = calc.fract(calc.sin((k + 1) * 78.233) * 43758.5453)
    nodes.push((252 + rx * 132, 218 + ry * 108))
  }
  for i in range(nodes.len()) {
    for j in range(i + 1, nodes.len()) {
      let a = nodes.at(i)
      let b = nodes.at(j)
      if calc.abs(a.at(0) - b.at(0)) + calc.abs(a.at(1) - b.at(1)) < 44 {
        ln(a, b, stroke: st(rgb("#8a8a8a"), 0.45pt))
      }
    }
  }
  // 网络图下方的芯片
  rect(292, 342, 332, 364, stroke: st(ink, 0.8pt), fill: white)
  for i in range(6) { ln((298 + i * 5.5, 342), (298 + i * 5.5, 336), stroke: st(ink, 0.6pt)) }
  for i in range(6) { ln((298 + i * 5.5, 364), (298 + i * 5.5, 370), stroke: st(ink, 0.6pt)) }
  draw.line(P(300, 356), P(304, 356), P(306, 348), P(308, 360), P(311, 350), P(314, 356), P(324, 356), stroke: st(ink, 0.7pt))

  // ============ (c) 右侧：结构与拓扑监测 ============
  txt(516, 196, [(c) 结构与], size: 8.5pt)
  txt(516, 208, [拓扑监测], size: 8.5pt)
  // 蓝色叶片状传感器
  draw.catmull(P(548, 248), P(566, 240), P(588, 262), P(598, 286), P(574, 286), P(552, 270), P(548, 248),
    close: true, fill: rgb("#dce8e8"), stroke: st(ink, 0.8pt))
  // 头部→传感器、网络→传感器箭头
  arr((502, 194), (540, 240), t: 0.7pt, scale: 0.4)
  arr((486, 276), (548, 282), t: 0.7pt, scale: 0.4)

  // ============ (d) 下方：矩阵表示 ============
  txt(206, 388, [(d) 矩阵表示], size: 8pt)
  txt(226, 400, [功能网络（左）与结构网络（右）], size: 8pt)
  // 左矩阵（彩色：绿/紫）
  rect(238, 410, 320, 476, stroke: st(ink, 0.5pt))
  for r in range(16) {
    for c in range(16) {
      let v = calc.fract(calc.sin(r * 12.7 + c * 7.1) * 43758.5453)
      let col = if v > 0.7 { rgb("#5a9e6f") } else if v < 0.3 { rgb("#6b4f8f") } else { rgb("#8a8a8a") }
      draw.rect(P(239 + c * 5, 411 + r * 4), P(239 + c * 5 + 4.6, 411 + r * 4 + 3.7), fill: col, stroke: none)
    }
  }
  // 右矩阵（紫色散点）
  rect(392, 410, 474, 476, stroke: st(ink, 0.5pt), fill: rgb("#3f2f5e"))
  for k in range(170) {
    let x = 394 + calc.fract(calc.sin(k * 12.9898) * 43758.5453) * 78
    let y = 412 + calc.fract(calc.sin(k * 78.233) * 43758.5453) * 62
    draw.rect(P(x, y), P(x + 2.4, y + 2.4), fill: rgb("#b9a8d8"), stroke: none)
  }
  // 蓝色指示箭头
  pl(((206, 420), (224, 412), (226, 404), (238, 422), (222, 434), (222, 426), (204, 432)), close: true, fill: blue, stroke: none)
  pl(((500, 420), (482, 412), (480, 404), (468, 422), (484, 434), (484, 426), (502, 432)), close: true, fill: blue, stroke: none)
})
