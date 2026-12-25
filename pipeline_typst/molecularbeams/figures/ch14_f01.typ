// 图 14.1：物质波芯片实验——三组 TOF 荧光像（上）与相应时序图（下）
// 原图 1082×1018 px；上排为三条金线芯片与蓝底荧光图，下排为 a、b、c 三组脉冲时序。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1082
#let H = 1018
#let w-cm = 13
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let bluebg = rgb("#2f2a86")
#let chipTop = rgb("#d9d9d9")
#let chipSide = rgb("#a8a8a8")
#let gold = rgb("#c9a01d")
#let cyan = rgb("#7fd4e8")
#let magenta = rgb("#b81d5a")
#let navy = rgb("#2e4a9e")

// 画一个荧光团（蓝底上的黄红亮斑）
#let blob(cx, cy, r: 5, col: rgb("#ffe24a")) = {
  draw.circle(P(cx, cy), radius: r * 1.8 * u, fill: rgb("#e2b93a"), stroke: none)
  draw.circle(P(cx, cy), radius: r * 1.1 * u, fill: rgb("#f6d94c"), stroke: none)
  draw.circle(P(cx, cy), radius: r * 0.55 * u, fill: rgb("#d6402a"), stroke: none)
}

// 顶部芯片示意图：斜视的金线阵列
#let chip(cx) = {
  let y = 34
  // 立体底座
  draw.line(P(cx - 85, y), P(cx + 70, y - 14), P(cx + 95, y - 4), P(cx - 60, y + 12), close: true, fill: chipTop, stroke: none)
  draw.line(P(cx - 60, y + 12), P(cx + 95, y - 4), P(cx + 95, y + 6), P(cx - 60, y + 22), close: true, fill: chipSide, stroke: none)
  draw.line(P(cx - 85, y), P(cx - 60, y + 12), P(cx - 60, y + 22), P(cx - 85, y + 10), close: true, fill: chipSide, stroke: none)
  // 表面金色三条电极线
  draw.line(P(cx - 72, y + 5), P(cx + 60, y - 9), stroke: 5pt + gold)
  draw.line(P(cx - 68, y + 10), P(cx + 68, y - 5), stroke: 5pt + gold)
  // 电极上的小点（等效导线）
  for k in range(0, 10) {
    draw.circle(P(cx - 60 + k * 13, y + 2 - k * 1.3), radius: 1.8 * u, fill: rgb("#3a3a3a"), stroke: none)
  }
  // 左侧引线与电流标注 I
  draw.line(P(cx - 120, y + 36), P(cx - 68, y + 24), stroke: 1.0pt + black)
  draw.line(P(cx - 112, y + 30), P(cx - 120, y + 36), stroke: 1.0pt + black)
  draw.content(P(cx - 140, y + 22), text(size: 9pt, style: "italic")[I])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排：三个芯片 + 荧光图 =================
  // --- a ---
  chip(160)
  // 面板 a 的蓝底图
  draw.rect(P(112, 166), P(318, 566), fill: bluebg, stroke: none)
  blob(186, 198, r: 2.5)
  draw.content(P(126, 186), text(size: 10pt, fill: white, weight: "bold")[a])
  draw.content(P(136, 540), text(size: 8.5pt, fill: white)[TOF = 0 ms])
  // a 的 z 坐标轴
  draw.content(P(44, 296), text(size: 8.5pt, rotate(-90deg, reflow: true)[z（mm）]))
  for (v, yy) in (("0.0", 168), ("0.2", 232), ("0.4", 298), ("0.6", 362), ("0.8", 428)) {
    draw.line(P(98, yy), P(106, yy), stroke: 0.8pt + black)
    draw.content(P(72, yy - 6), text(size: 8pt)[#v])
  }
  draw.line(P(100, 160), P(100, 500), stroke: 1.4pt + black)

  // --- b ---
  chip(480)
  draw.rect(P(432, 166), P(638, 566), fill: bluebg, stroke: none)
  blob(536, 440, r: 8)
  blob(536, 462, r: 8)
  // 微弱光晕
  draw.circle(P(536, 450), radius: 34 * u, fill: rgb("#3a3590"), stroke: none)
  blob(536, 440, r: 7)
  blob(536, 462, r: 7)
  draw.content(P(446, 186), text(size: 10pt, fill: white, weight: "bold")[b])
  draw.content(P(456, 540), text(size: 8.5pt, fill: white)[TOF = 14 ms])
  for (v, yy) in (("0.8", 186), ("1.0", 250), ("1.2", 314), ("1.4", 378), ("1.6", 442)) {
    draw.line(P(418, yy), P(426, yy), stroke: 0.8pt + black)
    draw.content(P(392, yy - 6), text(size: 8pt)[#v])
  }
  draw.line(P(420, 177), P(420, 512), stroke: 1.4pt + black)

  // --- c ---
  chip(800)
  draw.rect(P(752, 166), P(958, 566), fill: bluebg, stroke: none)
  blob(852, 258, r: 6)
  blob(852, 458, r: 4)
  draw.content(P(766, 186), text(size: 10pt, fill: white, weight: "bold")[c])
  draw.content(P(776, 540), text(size: 8.5pt, fill: white)[TOF = 2 ms])
  for (v, yy) in (("0.8", 186), ("1.0", 250), ("1.2", 314), ("1.4", 378), ("1.6", 442)) {
    draw.line(P(738, yy), P(746, yy), stroke: 0.8pt + black)
    draw.content(P(712, yy - 6), text(size: 8pt)[#v])
  }
  draw.line(P(740, 177), P(740, 512), stroke: 1.4pt + black)

  // 右侧 g 与 ∂B/∂z 箭头
  draw.content(P(1000, 330), text(size: 9pt, style: "italic")[g])
  draw.line(P(1016, 350), P(1016, 392), stroke: 1.1pt + black)
  draw.line(P(1010, 384), P(1016, 392), stroke: 1.1pt + black)
  draw.line(P(1022, 384), P(1016, 392), stroke: 1.1pt + black)
  draw.content(P(1026, 330), text(size: 8.5pt, style: "italic")[∂B/∂z])
  draw.line(P(1056, 350), P(1056, 392), stroke: 1.1pt + black)
  draw.line(P(1050, 384), P(1056, 392), stroke: 1.1pt + black)
  draw.line(P(1062, 384), P(1056, 392), stroke: 1.1pt + black)

  // ================= 下排：时序图 =================
  let rows = (
    (606, "a", 790, "Imaging", 160, 40),
    (750, "b", 930, "Trap release", 460, 40),
  )
  // --- 行 a ---
  draw.content(P(22, 586), text(size: 10pt, weight: "bold")[a])
  draw.line(P(78, 610), P(700, 610), stroke: 1.3pt + black)
  draw.line(P(690, 604), P(700, 610), stroke: 1.3pt + black)
  draw.line(P(690, 616), P(700, 610), stroke: 1.3pt + black)
  draw.content(P(704, 600), text(size: 9pt, style: "italic")[t])
  // 成像浅蓝脉冲
  draw.rect(P(138, 552), P(154, 610), fill: cyan, stroke: 0.8pt + black)
  draw.content(P(104, 534), text(size: 8.5pt)[成像])
  // 释放品红脉冲
  draw.rect(P(460, 552), P(476, 610), fill: magenta, stroke: 0.8pt + black)
  draw.content(P(416, 534), text(size: 8.5pt)[阱释放])

  // --- 行 b ---
  draw.content(P(22, 724), text(size: 10pt, weight: "bold")[b])
  draw.line(P(78, 748), P(1018, 748), stroke: 1.3pt + black)
  draw.line(P(1008, 742), P(1018, 748), stroke: 1.3pt + black)
  draw.line(P(1008, 754), P(1018, 748), stroke: 1.3pt + black)
  draw.content(P(1020, 738), text(size: 9pt, style: "italic")[t])
  draw.rect(P(90, 690), P(106, 748), fill: magenta, stroke: 0.8pt + black)
  // 断续符号
  let breaks = (158, 636, 908)
  for bx in breaks {
    draw.line(P(bx, 710), P(bx + 6, 730), P(bx - 6, 750), P(bx, 770), stroke: 1.1pt + black)
    draw.line(P(bx + 10, 710), P(bx + 16, 730), P(bx + 4, 750), P(bx + 10, 770), stroke: 1.1pt + black)
  }
  draw.rect(P(254, 690), P(270, 748), fill: navy, stroke: 0.8pt + black)
  draw.content(P(238, 668), text(size: 8.5pt)[π/2])
  // 灰色脉冲块 ∂B/∂z
  draw.line(P(338, 690), P(338, 712), P(410, 712), P(410, 690), close: true, fill: rgb("#d9d9d9"), stroke: 0.8pt + black)
  draw.content(P(344, 668), text(size: 8pt)[T=5 μs])
  draw.content(P(366, 696), text(size: 7.5pt, style: "italic")[∂B/∂z])
  draw.rect(P(454, 690), P(470, 748), fill: navy, stroke: 0.8pt + black)
  draw.content(P(438, 668), text(size: 8.5pt)[π/2])
  draw.rect(P(930, 690), P(946, 748), fill: cyan, stroke: 0.8pt + black)
  draw.content(P(780, 668), text(size: 8.5pt)[TOF = 14 ms])

  // --- 行 c ---
  draw.content(P(22, 872), text(size: 10pt, weight: "bold")[c])
  draw.line(P(78, 896), P(1018, 896), stroke: 1.3pt + black)
  draw.line(P(1008, 890), P(1018, 896), stroke: 1.3pt + black)
  draw.line(P(1008, 902), P(1018, 896), stroke: 1.3pt + black)
  draw.content(P(1020, 886), text(size: 9pt, style: "italic")[t])
  draw.rect(P(90, 838), P(106, 896), fill: magenta, stroke: 0.8pt + black)
  for bx in (158, 308, 406, 800, 878) {
    draw.line(P(bx, 860), P(bx + 6, 878), P(bx - 6, 896), P(bx, 914), stroke: 1.1pt + black)
    draw.line(P(bx + 10, 860), P(bx + 16, 878), P(bx + 4, 896), P(bx + 10, 914), stroke: 1.1pt + black)
  }
  draw.rect(P(254, 838), P(270, 896), fill: navy, stroke: 0.8pt + black)
  // 长灰色 ∂B/∂z 脉冲
  draw.line(P(300, 838), P(300, 862), P(700, 862), P(700, 838), close: true, fill: rgb("#d9d9d9"), stroke: 0.8pt + black)
  draw.content(P(440, 812), text(size: 8pt)[1 ms])
  draw.content(P(468, 846), text(size: 8pt, style: "italic")[∂B/∂z])
  draw.rect(P(760, 838), P(776, 896), fill: navy, stroke: 0.8pt + black)
  draw.rect(P(930, 838), P(946, 896), fill: cyan, stroke: 0.8pt + black)
  draw.content(P(780, 812), text(size: 8.5pt)[TOF = 2 ms])
})
