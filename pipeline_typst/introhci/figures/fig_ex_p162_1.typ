// ============================================================
// 练习题图(p162 第 1 题)-- 实验流程设计:2 轮个人任务 + 2 轮小组任务
// (含新身份),经 15 分钟校准后进入 Round 1~4 与 Final Survey;
// 绿色/紫色往返箭头表示配对的相关案例,下方配书本图标。
// 原图:figures/fig_ex_p162_1.png(1508×511 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1508
#let H = 511
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let green = rgb("#4f8f7a")
#let purple = rgb("#8f4f8f")
#let blue = rgb("#8ea9db")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 8pt)

#let L(pts, th: 1.6pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
// 小号居中文字
#let T(cx, cy, body, size: 9pt, bold: false, fill: ink) = {
  draw.content(P(cx, cy), anchor: "center",
    text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body))
}
// 人物小图标(头 + 身体 + 帽子),body 颜色可变
#let person(cx, cy, body: rgb("#7a7a7a"), hat: green, bubble: false) = {
  // 帽子
  draw.circle(P(cx, cy - 15), radius: 6 * u, fill: hat, stroke: none)
  // 头
  draw.circle(P(cx, cy - 7), radius: 6.5 * u, fill: rgb("#9a9a9a"), stroke: none)
  // 身体(梯形)
  L(((cx - 9, cy + 14), (cx - 5, cy - 2), (cx + 5, cy - 2), (cx + 9, cy + 14)),
    fill: body, th: 0pt, close: true)
  // 底部深色阴影
  L(((cx - 10, cy + 14), (cx + 10, cy + 14), (cx + 7, cy + 18), (cx - 7, cy + 18)),
    fill: rgb("#555555"), th: 0pt, close: true)
  if bubble {
    draw.circle(P(cx + 10, cy - 6), radius: 5.5 * u, fill: white,
      stroke: (paint: ink, thickness: 0.8pt))
    draw.content(P(cx + 10, cy - 6), anchor: "center", text(size: 4.4pt)[…])
  }
}
// 网格框 + 内部分格线
#let gridbox(x0, y0, x1, y1, cols, rows, col: green) = {
  let w = (x1 - x0) / cols
  let h = (y1 - y0) / rows
  for c in range(1, cols) {
    draw.line(P(x0 + c * w, y0), P(x0 + c * w, y1), stroke: (paint: col, thickness: 3.2pt))
  }
  for r in range(1, rows) {
    draw.line(P(x0, y0 + r * h), P(x1, y0 + r * h), stroke: (paint: col, thickness: 3.2pt))
  }
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: col, thickness: 4.2pt))
}
// 书本图标
#let book(cx, cy) = {
  L(((cx - 17, cy - 10), (cx - 16, cy + 10), (cx, cy + 12), (cx + 16, cy + 10), (cx + 17, cy - 10),
     (cx + 14, cy - 6), (cx, cy - 4), (cx - 14, cy - 6)), fill: white, th: 1.6pt, close: true)
  L(((cx, cy - 4), (cx, cy + 12)), th: 1.4pt)
  L(((cx - 11, cy - 3), (cx - 11, cy + 8), (cx - 2, cy + 9)), th: 1.0pt)
  L(((cx + 11, cy - 3), (cx + 11, cy + 8), (cx + 2, cy + 9)), th: 1.0pt)
}
// 阶段框(Round 1..4)
#let roundbox(x0, y0, x1, y1, label, col: purple) = {
  // 上下浅灰空区
  draw.rect(P(x0, y0), P(x1, (y0 + y1) / 2 - 28), fill: rgb("#f2f2f2"), stroke: none)
  draw.rect(P(x0, (y0 + y1) / 2 + 28), P(x1, y1), fill: rgb("#f2f2f2"), stroke: none)
  // 中间色带
  draw.rect(P(x0, (y0 + y1) / 2 - 28), P(x1, (y0 + y1) / 2 + 28), fill: col, stroke: none)
  // 外框
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: col, thickness: 4.6pt))
  T((x0 + x1) / 2, (y0 + y1) / 2, label, size: 10pt, fill: white)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧:2 轮个人 + 2 轮小组 =================
  T(10, 26, [2 Individual Rounds], size: 13pt, bold: true)
  // 个人 1(2×3 绿色)
  gridbox(12, 62, 152, 200, 3, 2, col: green)
  for r in range(0, 2) {
    for c in range(0, 3) {
      person(12 + 23.3 + c * 46.7, 62 + 34.5 + r * 69, body: rgb("#8a8a8a"), hat: green)
    }
  }
  T(82, 224, [Individual], size: 10pt, bold: true)
  // 个人 2
  gridbox(172, 62, 314, 200, 3, 2, col: green)
  for r in range(0, 2) {
    for c in range(0, 3) {
      person(172 + 23.7 + c * 47.3, 62 + 34.5 + r * 69, body: rgb("#8a8a8a"), hat: green)
    }
  }
  T(243, 224, [Individual], size: 10pt, bold: true)

  T(10, 268, [2 Group Rounds], size: 13pt, bold: true)
  // 小组 1(2×2 紫色,蓝帽 + 对话气泡)
  gridbox(12, 288, 152, 428, 2, 2, col: purple)
  for (px, py) in ((47, 322), (108, 322), (78, 386), (112, 392)) {
    person(px, py, body: rgb("#8f8f8f"), hat: rgb("#4f6fcf"), bubble: true)
  }
  T(82, 452, [Group], size: 10pt, bold: true)
  // 小组 2(2×2 紫色,黄帽 + 对话气泡)
  gridbox(172, 288, 314, 428, 2, 2, col: purple)
  for (px, py) in ((208, 322), (270, 322), (236, 386), (272, 392)) {
    person(px, py, body: rgb("#8f8f8f"), hat: rgb("#f0c23a"), bubble: true)
  }
  T(243, 452, [Group], size: 10pt, bold: true)
  T(243, 480, [(New Identities)], size: 10pt, bold: true)

  // ================= 蓝色分隔线 + 箭头 =================
  draw.line(P(372, 74), P(372, 388), stroke: (paint: blue, thickness: 6.0pt))
  L(((372, 256), (484, 256)), th: 6.0pt, paint: blue)
  L(((474, 234), (516, 256), (474, 278)), fill: blue, th: 0pt, close: true)

  // ================= 15-Min Calibration 框 =================
  draw.rect(P(548, 190), P(714, 308), fill: blue, stroke: none)
  T(631, 240, [15-Min], size: 10pt)
  T(631, 266, [Calibration], size: 10pt)

  // ================= 四个 Round 框 + Final Survey =================
  roundbox(740, 176, 832, 322, [Round 1], col: purple)
  roundbox(902, 176, 994, 322, [Round 2], col: green)
  roundbox(1070, 176, 1162, 322, [Round 3], col: green)
  roundbox(1240, 176, 1332, 322, [Round 4], col: purple)
  draw.rect(P(1376, 196), P(1496, 292), fill: blue, stroke: none)
  T(1436, 232, [Final], size: 10pt)
  T(1436, 258, [Survey], size: 10pt)

  // ================= 绿色往返括号箭头(Round2 ↔ Round3) =================
  L(((949, 322), (949, 368), (1116, 368), (1116, 322)), th: 2.2pt, paint: green)
  L(((941, 336), (949, 322), (957, 336)), fill: green, th: 0pt, close: true)
  L(((1108, 336), (1116, 322), (1124, 336)), fill: green, th: 0pt, close: true)
  // 紫色大括号箭头(Round4 ↔ Round1)
  L(((1286, 322), (1286, 414), (786, 414), (786, 322)), th: 2.2pt, paint: purple)
  L(((778, 336), (786, 322), (794, 336)), fill: purple, th: 0pt, close: true)
  L(((1278, 336), (1286, 322), (1294, 336)), fill: purple, th: 0pt, close: true)
  // 书本图标
  book(872, 420)
  book(1204, 420)

  // ================= 底部说明 =================
  T(956, 446, [Pairs Of], size: 15pt)
  T(956, 482, [Correlated Cases], size: 15pt)
}, length: 1cm)
