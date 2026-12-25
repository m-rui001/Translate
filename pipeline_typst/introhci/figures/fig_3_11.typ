// ============================================================
// 图 3.11 —— 视觉注意与引导模型：长时记忆与识别、优先级图（Feature /
// Priority Map）、选择瓶颈（Selection Bottleneck）、视觉系统与外部世界，
// 以及编号 1–8 的信息/处理环节
// 原图：figures/fig_3_11.png（1522×922 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1522
#let H = 922
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1c1c1c")
#let purple = rgb("#5b3d8c")
#let redc = rgb("#d42818")
#let greenc = rgb("#2a9a50")
#let cyan = rgb("#3fb8ae")
#let peach = rgb("#f6c6b0")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 12.2pt)

#let ellpts(cx, cy, rx, ry, ang: 0deg, n: 48) = {
  range(n).map(i => {
    let a = i / n * 360deg
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    let ca = calc.cos(ang)
    let sa = calc.sin(ang)
    P(cx + x * ca - y * sa, cy + x * sa + y * ca)
  })
}
// 编号小方块
#let numbox(cx, cy, s, size: 11.5pt) = {
  draw.rect(P(cx - 23, cy - 23), P(cx + 23, cy + 23), fill: peach,
    stroke: (paint: ink, thickness: 2.2pt))
  draw.content(P(cx, cy), anchor: "center", text(size: size)[#s])
}
// 文字
#let t(x, y, body, fill: purple, size: 12.8pt, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, weight: weight, fill: fill)[#body])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 长时记忆与识别（左上紫色框） =================
  draw.rect(P(12, 12), P(285, 294), fill: white, stroke: (paint: purple, thickness: 5pt))
  t(148, 52, [Long-term])
  t(148, 88, [Memory &])
  t(148, 124, [Recognition])
  // 内层青色框
  draw.rect(P(42, 170), P(262, 282), fill: white, stroke: (paint: cyan, thickness: 5pt))
  t(158, 205, [Red])
  t(158, 240, [vertical])
  // 红色竖条
  draw.rect(P(224, 196), P(236, 250), fill: redc, stroke: none)

  // ================= 绿色回环路径：视觉系统 → 左侧 → 长时记忆 =================
  let gpath = ((505, 760), (300, 760), (215, 748), (160, 705), (128, 640), (128, 360))
  draw.line(..gpath.map(((x, y)) => P(x, y)),
    stroke: (paint: rgb("#4aa860"), thickness: 36pt, join: "round"))
  // 路径内部的浅色中心（表示梯度/高亮）
  draw.line(..gpath.map(((x, y)) => P(x, y)),
    stroke: (paint: rgb("#8fd09a"), thickness: 18pt, join: "round"))
  // 向上箭头的三角形头部
  draw.line(P(92, 365), P(128, 288), P(164, 365), fill: rgb("#3f9e55"), stroke: none, close: true)
  // 路径上的小色块（红/绿竖条）
  draw.rect(P(298, 750), P(344, 766), fill: redc, stroke: none)
  draw.rect(P(392, 742), P(406, 778), fill: rgb("#1c6a34"), stroke: none)
  draw.rect(P(462, 742), P(478, 778), fill: redc, stroke: none)
  draw.rect(P(123, 546), P(141, 586), fill: rgb("#1c6a34"), stroke: none)
  numbox(70, 340, [4])

  // ================= 渐变箭头 7：长时记忆 → Guidance =================
  draw.line(P(295, 232), P(536, 232), stroke: (paint: rgb("#6a4a9c"), thickness: 36pt))
  draw.line(P(335, 232), P(536, 232), stroke: (paint: rgb("#9a4a86"), thickness: 36pt))
  draw.line(P(400, 232), P(536, 232), stroke: (paint: rgb("#c84a66"), thickness: 36pt))
  draw.line(P(520, 208), P(568, 232), P(520, 256), fill: rgb("#d85a5a"), stroke: none, close: true)
  numbox(400, 255, [7])

  // ================= Guidance（红色框） =================
  draw.rect(P(568, 210), P(986, 484), fill: white, stroke: (paint: redc, thickness: 5pt))
  t(756, 188, [Guidance], fill: ink, size: 13.6pt, weight: "bold")
  t(756, 250, [Feature (top-down], fill: ink, size: 12.8pt)
  // 其中 “top-down” 为红色：用单独文字覆盖
  draw.rect(P(700, 232), P(820, 262), fill: white, stroke: none)
  draw.content(P(760, 250), anchor: "center",
    text(size: 12.8pt, fill: ink)[Feature (#text(fill: rgb("#d42818"))[top-down]])
  t(756, 286, [& bottom-up)], fill: ink, size: 12.8pt)

  // 优先级图的 3D 网格曲面（简化线框）
  let mx = 796
  let my = 346
  for i in range(11) {
    let u0 = i / 10
    let pts = ()
    for j in range(11) {
      let v0 = j / 10
      let xx = mx + (u0 - 0.5) * 190 + (v0 - 0.5) * 30
      let yy = my + (v0 - 0.5) * 78 + 26 * calc.sin(u0 * 6.283) * calc.cos(v0 * 5.0) - 36 * calc.exp(-((u0 - 0.55) * (u0 - 0.55) + (v0 - 0.45) * (v0 - 0.45)) * 9)
      pts.push(P(xx, yy))
    }
    draw.line(..pts, stroke: (paint: rgb("#3a3a3a"), thickness: 0.9pt))
  }
  for j in range(11) {
    let v0 = j / 10
    let pts = ()
    for i in range(11) {
      let u0 = i / 10
      let xx = mx + (u0 - 0.5) * 190 + (v0 - 0.5) * 30
      let yy = my + (v0 - 0.5) * 78 + 26 * calc.sin(u0 * 6.283) * calc.cos(v0 * 5.0) - 36 * calc.exp(-((u0 - 0.55) * (u0 - 0.55) + (v0 - 0.45) * (v0 - 0.45)) * 9)
      pts.push(P(xx, yy))
    }
    draw.line(..pts, stroke: (paint: rgb("#3a3a3a"), thickness: 0.9pt))
  }
  // 顶部与右侧的椭圆轮廓
  draw.line(..ellpts(776, 318, 78, 18, ang: -4deg), stroke: (paint: ink, thickness: 1.6pt), close: true)
  draw.line(..ellpts(872, 336, 44, 15, ang: 12deg), stroke: (paint: ink, thickness: 1.6pt), close: true)

  t(830, 438, [Priority Map], fill: ink, size: 12.8pt)
  numbox(700, 446, [5])
  numbox(892, 400, [8])

  // ================= 向下的红色渐变箭头（→ 选择瓶颈） =================
  draw.line(P(668, 486), P(668, 650), stroke: (paint: rgb("#d84030"), thickness: 44pt))
  draw.line(P(700, 486), P(700, 650), stroke: (paint: rgb("#e06850"), thickness: 22pt))
  draw.line(P(700, 560), P(700, 650), stroke: (paint: rgb("#eeb0a0"), thickness: 22pt))
  draw.line(P(652, 646), P(748, 646), P(748, 686), P(766, 686), P(700, 724), P(634, 686), P(652, 686),
    fill: rgb("#f0c4b8"), stroke: none, close: true)

  // ================= 选择瓶颈（双向大箭头） =================
  draw.line(
    P(520, 738), P(838, 738), P(838, 720), P(872, 760), P(838, 800), P(838, 782),
    P(520, 782), P(520, 800), P(486, 760), P(520, 720),
    fill: white, stroke: (paint: ink, thickness: 3.4pt), close: true,
  )
  t(676, 762, [Selection Bottleneck], fill: ink, size: 12.8pt)
  numbox(700, 812, [3])

  // ================= 视觉系统（绿色圆） =================
  draw.circle(P(1002, 760), radius: 158 * u, fill: white, stroke: (paint: greenc, thickness: 5pt))
  // 圆内的小红/绿矩形（简化排列）
  let bars = (
    (772, 786, 96, false, true),   // 水平绿? none
  )
  // 红色条
  for (x0, y0, w, h) in ((1030, 672, 46, 15), (916, 738, 15, 52), (1038, 756, 44, 15),
      (942, 818, 50, 15), (1076, 792, 15, 50), (1000, 842, 46, 15)) {
    draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#e02424"), stroke: none)
  }
  // 绿色条
  for (x0, y0, w, h) in ((980, 690, 15, 50), (996, 736, 15, 50), (968, 792, 15, 50),
      (1082, 712, 15, 50), (1052, 806, 15, 46)) {
    draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#35b45c"), stroke: none)
  }
  t(1002, 900, [Visual System], fill: greenc, size: 14pt)
  numbox(1058, 892, [2])

  // ================= 绿色向上再向左的箭头 6 =================
  let gp2 = ((1140, 640), (1140, 390), (1030, 390))
  draw.line(..gp2.map(((x, y)) => P(x, y)),
    stroke: (paint: rgb("#92cca0"), thickness: 34pt, join: "round"))
  draw.line(..gp2.map(((x, y)) => P(x, y)),
    stroke: (paint: rgb("#58b46e"), thickness: 16pt, join: "round"))
  draw.line(P(1048, 356), P(1048, 424), P(1000, 390), fill: rgb("#58b46e"), stroke: none, close: true)
  numbox(1052, 346, [6])

  // ================= The World（右下紫色框） =================
  t(1424, 624, [The World], fill: ink, size: 13.6pt)
  draw.rect(P(1310, 660), P(1498, 862), fill: white, stroke: (paint: purple, thickness: 5pt))
  for (x0, y0, w, h) in ((1352, 690, 46, 15), (1384, 748, 15, 50), (1420, 676, 44, 15),
      (1340, 792, 48, 15), (1444, 758, 15, 50), (1410, 822, 44, 15)) {
    draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#e02424"), stroke: none)
  }
  for (x0, y0, w, h) in ((1360, 716, 15, 48), (1400, 728, 15, 48), (1356, 834, 15, 42),
      (1448, 700, 15, 46), (1418, 784, 15, 44)) {
    draw.rect(P(x0, y0), P(x0 + w, y0 + h), fill: rgb("#35b45c"), stroke: none)
  }
  numbox(1425, 916, [1])

  // 蓝色粗箭头：世界 → 视觉系统
  draw.line(P(1310, 742), P(1186, 742), P(1186, 716), P(1142, 762), P(1186, 808),
    P(1186, 782), P(1310, 782),
    fill: rgb("#4a6fc0"), stroke: none, close: true)
}, length: 1cm)
