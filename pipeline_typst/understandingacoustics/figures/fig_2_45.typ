// =====================================================================
// 图 2.45 —— 差动变压器式位移传感器（LVDT）原理图（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_45.png（1118×516 px）
//
// 左上：LVDT 剖面结构（保护罩 Protective shield、绝缘骨架 Insulating form、
// 初级线圈 Primary coil、次级线圈 Secondary coils、可动铁芯 Core 及截面）；
// 右上：等效电路（初级激励 E1、次级输出 E0）与位移 Displacement 双向箭头；
// 下方：铁芯处于 A、0（零位）、B 三个位置的剖面示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1118
#let H = 516
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.2pt)
#let thin = stroke(paint: ink, thickness: 0.85pt)

// 斜线阴影矩形
#let hatch(x0, y0, x1, y1, step: 6) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: thin)
  let hh = y1 - y0
  let c = x0 - hh
  while c < x1 {
    let xa = calc.max(x0, c)
    let xb = calc.min(x1, c + hh)
    if xb > xa + 0.1 {
      draw.line(P(xa, y1 - (xa - c)), P(xb, y1 - (xb - c)), stroke: thin)
    }
    c += step
  }
}

// 圆角矩形折线
#let rrect(x0, y0, x1, y1, r) = {
  let pts = ()
  // 四角圆弧拼接（顺时针）
  let corners = (
    (x1 - r, y0 + r, -90, 0),
    (x1 - r, y1 - r, 0, 90),
    (x0 + r, y1 - r, 90, 180),
    (x0 + r, y0 + r, 180, 270),
  )
  for (cx, cy, a0, a1) in corners {
    for i in range(0, 7) {
      let a = (a0 + (a1 - a0) * i / 6) * 1deg
      pts.push(P(cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
  }
  draw.line(..pts, close: true, stroke: st, fill: white)
}

// LVDT 剖面（可复用）：x0 左上角，w 宽；core-x0/core-x1 铁芯左右端
#let lvdt(x0, y0, w: 270, core-x0: 0, core-x1: 0, mini: false) = {
  let h = 70
  // 保护罩（外框斜线带）
  draw.rect(P(x0, y0), P(x0 + w, y0 + h), stroke: st, fill: white)
  hatch(x0, y0, x0 + w, y0 + 10, step: 5)
  hatch(x0, y0 + h - 10, x0 + w, y0 + h, step: 5)
  // 骨架内腔（上下两排线圈窗）
  let wy1 = y0 + 12
  let wy2 = y0 + h - 12
  let mid = y0 + h / 2
  // 上排 3 个线圈窗（斜线阴影）
  let bx = (x0 + 26, x0 + 26 + 68, x0 + 26 + 136)
  for x in bx {
    hatch(x, wy1 + 4, x + 60, mid - 12, step: 6)
    hatch(x, mid + 12, x + 60, wy2 - 4, step: 6)
  }
  // 中央孔道（白色长圆角槽）
  rrect(x0 - 16, mid - 10, x0 + w + 16, mid + 10, 8)
  // 可动铁芯（细长圆角杆）
  rrect(core-x0, mid - 7, core-x1, mid + 7, 7)
  // 铁芯左端延伸杆
  draw.line(P(core-x0 - 12, mid), P(core-x0, mid), stroke: st)
  // 铁芯右端延伸杆
  draw.line(P(core-x1, mid), P(core-x1 + 12, mid), stroke: st)
}

// 电感线圈符号：水平放置，从 x0 到 x1，共 n 个半圆弧
#let coil-h(x0, x1, y, n: 4) = {
  let w = (x1 - x0) / n
  let pts = ()
  for i in range(0, n) {
    for k in range(0, 11) {
      let t = k / 10
      let a = 180deg - 180deg * t
      pts.push(P(x0 + w * (i + 0.5) + w * 0.5 * calc.cos(a), y - 8 * calc.sin(a)))
    }
  }
  draw.line(..pts, stroke: thin)
}

// 无衬线文字
#let atxt(x, y, s, size, ..rest) = {
  let anchor = if rest.pos().len() > 0 { rest.pos().at(0) } else { "center" }
  draw.content(P(x, y), text(s, size: size, fill: ink, font: ("Arial",)), anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：主剖面 =================
  lvdt(128, 38, w: 267, core-x0: 40, core-x1: 350)

  // 标注与引线
  atxt(52, 32, "保护屏蔽", 9pt, "west")
  draw.line(P(150, 40), P(168, 58), stroke: thin, mark: (end: "stealth", scale: 0.55))
  atxt(304, 32, "绝缘骨架", 9pt, "center")
  draw.line(P(300, 42), P(276, 62), stroke: thin, mark: (end: "stealth", scale: 0.55))
  atxt(462, 85, "铁芯", 9pt, "center")
  draw.line(P(448, 82), P(412, 98), P(360, 128), stroke: thin, mark: (end: "stealth", scale: 0.55))
  // 截面符号（带缺口的圆）
  draw.circle(P(462, 150), radius: 15 * u, stroke: st, fill: white)
  draw.line(P(452, 140), P(472, 140), stroke: st)
  draw.line(P(456, 140), P(456, 155), P(468, 155), stroke: st)
  atxt(462, 178, "截面", 8pt)
  // 左端标注 + -
  atxt(72, 128, "−", 10pt)
  atxt(100, 128, "+", 10pt)
  draw.line(P(62, 138), P(96, 138), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.55))
  // 底部线圈标注
  atxt(252, 238, "初级线圈", 9pt, "center")
  draw.line(P(238, 228), P(204, 210), stroke: thin, mark: (end: "stealth", scale: 0.55))
  draw.line(P(170, 210), P(190, 210), stroke: thin, mark: (end: "stealth", scale: 0.55))
  atxt(248, 266, "次级线圈", 9pt, "center")
  draw.line(P(206, 254), P(162, 236), stroke: thin, mark: (end: "stealth", scale: 0.55))
  draw.line(P(290, 254), P(342, 236), stroke: thin, mark: (end: "stealth", scale: 0.55))

  // ================= 位移标注 =================
  atxt(565, 98, "位移", 9.5pt)
  draw.line(P(530, 128), P(610, 128), stroke: st, mark: (start: "stealth", end: "stealth", scale: 0.8))

  // ================= 右上：等效电路 =================
  // 铁芯
  draw.rect(P(660, 122), P(950, 155), stroke: st, fill: white)
  atxt(975, 140, "铁芯", 9pt, "west")
  // 初级线圈与激励源
  draw.line(P(720, 122), P(720, 200), stroke: st)
  draw.line(P(800, 122), P(800, 200), stroke: st)
  coil-h(724, 796, 200, n: 4)
  atxt(918, 186, "初级线圈", 9pt, "west")
  draw.line(P(820, 186), P(884, 186), stroke: thin)
  draw.line(P(820, 186), P(800, 186), stroke: thin)
  // 交流源 E1
  draw.line(P(720, 212), P(740, 236), stroke: st)
  draw.line(P(800, 212), P(780, 236), stroke: st)
  draw.circle(P(760, 250), radius: 17 * u, stroke: st, fill: white)
  // 正弦波
  let sine = ()
  for i in range(0, 21) {
    let t = i / 20
    sine.push(P(745 + 30 * t, 250 - 10 * calc.sin(2 * calc.pi * t)))
  }
  draw.line(..sine, stroke: thin)
  draw.content(P(760, 272), text(size: 8.5pt, fill: ink, $E_1$), anchor: "center")
  atxt(760, 292, "输入电压", 9pt)
  // 次级线圈（两个，上方）
  coil-h(762, 834, 88, n: 4)
  coil-h(852, 924, 88, n: 4)
  draw.line(P(674, 88), P(762, 88), stroke: st)
  draw.line(P(834, 88), P(852, 88), stroke: st)
  draw.line(P(924, 88), P(924, 26), stroke: st)
  draw.line(P(674, 88), P(674, 50), P(760, 50), stroke: st)
  // 输出端子与标注
  draw.circle(P(924, 22), radius: 5 * u, stroke: st, fill: white)
  draw.line(P(929, 22), P(1020, 22), stroke: st)
  draw.circle(P(1025, 22), radius: 5 * u, stroke: st, fill: white)
  draw.content(P(994, 10), text(size: 8.5pt, fill: ink, $E_0$), anchor: "center")
  atxt(1070, 16, "输出", 9pt, "west")
  atxt(1070, 34, "电压", 9pt, "west")
  atxt(950, 105, "次级线圈", 9pt, "west")

  // ================= 下方：三个位置 =================
  // A 位置（铁芯左移）
  lvdt(128, 358, w: 270, core-x0: 86, core-x1: 330)
  atxt(258, 478, "铁芯位于 A", 9pt)
  // 0 位置（零位，铁芯居中）
  lvdt(434, 358, w: 270, core-x0: 480, core-x1: 660)
  atxt(568, 478, "铁芯位于 0", 9pt)
  atxt(568, 496, "（零位）", 9pt)
  // B 位置（铁芯右移）
  lvdt(738, 358, w: 270, core-x0: 806, core-x1: 1052)
  atxt(872, 478, "铁芯位于 B", 9pt)
})
