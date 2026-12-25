// =====================================================================
// 图 ch10_fig01 —— 基于 ResNet 编码器-解码器的涡旋分割网络
// 原图 923×857：SSH 图 输入 → 4 级 ResNet 模块 下采样（最大池化）→
// 3 级 ResNet 模块 上采样（反卷积）→ Eddy 分割 map；
// 同级之间 拼接；下方为 ResNet 模块 内部结构（Conv/BN/ReLU + 捷径）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 923
#let H = 857
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let edge-fill = rgb("#ecefe0")
#let edge-dark = rgb("#8a8a80")

// 立体块：正面 (x0,y0)-(x1,y1)，向右上偏移 d 画顶面和右侧面
#let cube(x0, y0, x1, y1, facefill, d: 10, fill2: none) = {
  let f2 = if fill2 == none { facefill } else { fill2 }
  // 顶面
  poly(((x0, y0), (x0 + d, y0 - d), (x1 + d, y0 - d), (x1, y0)), fill: rgb("#b0b0a8"), stroke: none)
  // 右侧
  poly(((x1, y0), (x1 + d, y0 - d), (x1 + d, y1 - d), (x1, y1)), fill: facefill, stroke: none, )
  // 正面
  rect(x0, y0, x1, y1, fill: f2, stroke: none)
}

// 网络结构块（带 3D 阴影的方块）
#let 模块(x, y, 标签) = {
  cube(x, y, x + 92, y + 54, edge-fill, d: 11)
  txt(x + 46, y + 27, 标签, size: 8.5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部输入/输出标签 =================
  rect(22, 6, 200, 66, fill: rgb("#b05ac0"), stroke: none)
  txt(111, 26, [SSH 图], size: 10pt, fill: white)
  rect(650, 6, 812, 66, fill: rgb("#e8662a"), stroke: none)
  txt(731, 24, [涡旋], size: 10pt, fill: white)
  txt(731, 44, [分割], size: 10pt, fill: white)
  txt(731, 60, [map], size: 10pt, fill: white)
  // 双线箭头 输入→编码器 / 解码器→输出
  arr((111, 70), (111, 126), stroke: 2.5pt, fill: black, scale: 0.8)
  arr((731, 126), (731, 70), stroke: 2.5pt, fill: black, scale: 0.8)

  // ================= 编码器（左，逐级下移） =================
  let enc = ((44, 136), (98, 272), (196, 392), (316, 486))
  for b in enc { 模块(b.at(0), b.at(1), "") }
  txt(90, 158, [ResNet], size: 9pt)
  txt(90, 176, [模块], size: 9pt)
  txt(144, 294, [ResNet], size: 9pt)
  txt(144, 312, [模块], size: 9pt)
  txt(242, 414, [ResNet], size: 9pt)
  txt(242, 432, [模块], size: 9pt)
  txt(362, 508, [ResNet], size: 9pt)
  txt(362, 526, [模块], size: 9pt)
  // 红色粗箭头（最大池化）：相邻编码块
  let red = rgb("#b02020")
  arr((130, 192), (146, 270), stroke: 5pt, fill: red, scale: 0.9)
  arr((190, 326), (232, 392), stroke: 5pt, fill: red, scale: 0.9)
  arr((290, 444), (320, 486), stroke: 5pt, fill: red, scale: 0.9)

  // ================= 解码器（右，逐级上移） =================
  let dec = ((606, 136), (530, 262), (442, 390), (352, 486))
  for b in dec { 模块(b.at(0), b.at(1), "") }
  txt(652, 158, [ResNet], size: 9pt)
  txt(652, 176, [模块], size: 9pt)
  txt(576, 284, [ResNet], size: 9pt)
  txt(576, 302, [模块], size: 9pt)
  txt(488, 412, [ResNet], size: 9pt)
  txt(488, 430, [模块], size: 9pt)
  txt(398, 508, [ResNet], size: 9pt)
  txt(398, 526, [模块], size: 9pt)
  // 蓝色粗箭头（De卷积）：解码块之间
  let blue = rgb("#2a6fb0")
  arr((470, 490), (536, 432), stroke: 5pt, fill: blue, scale: 0.9)
  arr((584, 394), (612, 320), stroke: 5pt, fill: blue, scale: 0.9)
  arr((660, 262), (682, 192), stroke: 5pt, fill: blue, scale: 0.9)
  // 底部编码器→解码器（同一级）
  arr((408, 540), (440, 510), stroke: 5pt, fill: blue, scale: 0.9)

  // 黄色 拼接 箭头（编码器→解码器同层）
  let yel = rgb("#f0d040")
  arr((274, 150), (610, 150), stroke: 6pt, fill: yel, scale: 0.95)
  arr((312, 292), (534, 292), stroke: 6pt, fill: yel, scale: 0.95)
  arr((416, 412), (572, 412), stroke: 6pt, fill: yel, scale: 0.95)
  // 第四级横向连接
  arr((408, 510), (392, 510), stroke: 6pt, fill: yel, scale: 0.95)

  // 图例
  let lx = 678
  let items = ((red, [最大池化]), (blue, [反卷积]), (yel, [拼接]))
  for i in range(3) {
    arr((lx, 398 + i * 34), (lx + 44, 398 + i * 34), stroke: 5pt, fill: items.at(i).at(0), scale: 0.85)
    txt(lx + 56, 398 + i * 34, items.at(i).at(1), size: 9.5pt, anchor: "west")
  }

  // ================= 下方 ResNet 模块 细节 =================
  txt(8, 596, [ResNet 模块], size: 12pt, weight: "bold")
  txt(488, 600, [捷径], size: 9.5pt)
  // 立方体序列：紫(输入) 蓝 蓝 蓝 蓝 蓝 紫(输出) 橙
  let cubes = (
    (18, 668, 74, 728, rgb("#c8a8dc")),
    (146, 668, 208, 728, rgb("#8fc4e8")),
    (258, 668, 320, 728, rgb("#8fc4e8")),
    (372, 668, 434, 728, rgb("#8fc4e8")),
    (486, 668, 548, 728, rgb("#8fc4e8")),
    (602, 668, 664, 728, rgb("#8fc4e8")),
    (682, 668, 738, 728, rgb("#b8a8d8")),
    (828, 668, 890, 728, rgb("#e8783a")),
  )
  for c in cubes { cube(c.at(0), c.at(1), c.at(2), c.at(3), c.at(4), d: 12) }
  // 箭头：卷积（浅粉）→ 批归一化（绿）→ ReLU（橙）
  let pink = rgb("#e8c4c4")
  let green = rgb("#80c040")
  let orange = rgb("#e07020")
  let arrows = (
    (74, 698, 146, pink), (208, 698, 258, green), (320, 698, 372, orange),
    (434, 698, 486, pink), (548, 698, 602, green), (664, 698, 682, pink),
    (738, 698, 828, orange),
  )
  for a in arrows {
    arr((a.at(0), a.at(1)), (a.at(2), a.at(1)), stroke: 5pt, fill: a.at(3), scale: 0.85)
  }
  // 捷径 曲线（深紫）
  let short = ()
  for i in range(30) {
    let t = i / 29
    let x = 46 + t * (710 - 46)
    let y = 652 - 42 * calc.sin(t * 180deg)
    short.push((x, y))
  }
  poly(short, fill: none, stroke: (paint: rgb("#602080"), thickness: 2.2pt))
  arr((690, 652), (714, 660), stroke: 2.2pt, fill: rgb("#602080"), scale: 0.7)

  // 底部图例
  let leg = ((pink, [卷积]), (green, [批归一化]), (orange, [ReLU]))
  for i in range(3) {
    arr((36 + i * 200, 786), (116 + i * 200, 786), stroke: 5pt, fill: leg.at(i).at(0), scale: 0.85)
    txt(36 + i * 200, 820, leg.at(i).at(1), size: 11pt, anchor: "west")
  }
})
