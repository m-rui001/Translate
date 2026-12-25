// =====================================================================
// 图 7.3 —— 低剂量电离辐射暴露后的生物标志物时间轴与三类标志物
// 原图：fig_7.3.png（1248×710 px）
// 纯 CeTZ 手绘：上部三组人群圆（暴露→早期生物学效应→患病）、
// 中间灰色时间轴、下部四条带状标志物（暴露、易感性、晚期效应、持续效应）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 710
#let wcm = 17
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 小人图标（简化：头+身体）
#let person(cx, top, color, size: 1) = {
  draw.circle(P(cx, top + 5 * size), radius: 4 * size * u, fill: color, stroke: none)
  draw.line(P(cx, top + 10 * size), P(cx, top + 24 * size), stroke: (paint: color, thickness: 6pt * size, cap: "round"))
  draw.line(P(cx, top + 24 * size), P(cx - 6 * size, top + 36 * size), stroke: (paint: color, thickness: 3.4pt * size, cap: "round"))
  draw.line(P(cx, top + 24 * size), P(cx + 6 * size, top + 36 * size), stroke: (paint: color, thickness: 3.4pt * size, cap: "round"))
  draw.line(P(cx, top + 14 * size), P(cx - 7 * size, top + 20 * size), stroke: (paint: color, thickness: 3pt * size, cap: "round"))
  draw.line(P(cx, top + 14 * size), P(cx + 7 * size, top + 20 * size), stroke: (paint: color, thickness: 3pt * size, cap: "round"))
}

// 圆形人群组：中心发光 + 若干人形（坐标为相对圆心）
#let group(cx, cy, r, center-color, people, box-text, box-color, box-y) = {
  // 外圈
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: rgb("#8a3a8a"), thickness: 1.8pt))
  // 中央渐变光晕
  for k in range(6) {
    draw.circle(P(cx, cy - 20), radius: (52 - k * 7) * u, fill: rgb("#f2c8a8"), stroke: none)
  }
  // 中心人形
  person(cx, cy - 40, center-color, size: 1.2)
  // 外围人形
  for (dx, dy, col) in people {
    person(cx + dx, cy + dy, rgb(col), size: 0.95)
  }
  // 下方说明框
  if box-text != () {
    draw.rect(P(cx - 86, box-y), P(cx + 86, box-y + 84), fill: white, stroke: (paint: box-color, thickness: 3pt), radius: 8pt)
    if box-text.len() > 1 {
      T(cx - 62, box-y + 28, box-text.at(0), size: 12pt, anchor: "west")
      T(cx - 62, box-y + 56, box-text.at(1), size: 12pt, anchor: "west")
    } else {
      T(cx - 66, box-y + 48, box-text.at(0), size: 12pt, anchor: "west")
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：低剂量照射标签 =================
  draw.rect(P(48, 6), P(302, 62), fill: white, stroke: (paint: rgb("#d9a02a"), thickness: 2.4pt), radius: 4pt)
  T(175, 24, [低剂量电离辐射], size: 12pt, anchor: "west")
  T(175, 46, [暴露], size: 12pt, anchor: "west")
  // 黄色闪电
  draw.line(P(22, 8), P(20, 54), P(46, 54), P(28, 106), P(64, 44), P(42, 44), P(60, 8), close: true, fill: rgb("#f2d22a"), stroke: (paint: rgb("#c9a01a"), thickness: 1.6pt))

  // ================= 第一组（左）：暴露 =================
  let c1 = (170, 236)
  draw.circle(P(c1.at(0), c1.at(1)), radius: 152 * u, fill: white, stroke: (paint: rgb("#8a3a8a"), thickness: 1.8pt))
  for k in range(6) {
    draw.circle(P(170, 216), radius: (52 - k * 7) * u, fill: rgb("#f2c8a8"), stroke: none)
  }
  person(170, 198, rgb("#7a3a8a"), size: 1.2)
  for (dx, dy, col) in ((-100, -12, "#b8b8b8"), (-74, 60, "#b8b8b8"), (-20, 104, "#b8b8b8"), (48, 104, "#b8b8b8"), (96, 52, "#b8b8b8"), (104, -22, "#b8b8b8"), (-60, 16, "#7a3a8a"), (-18, 26, "#7a3a8a"), (30, 24, "#7a3a8a"), (-96, 44, "#b8b8b8"), (88, 86, "#b8b8b8")) {
    person(170 + dx, 236 + dy, rgb(col), size: 0.95)
  }
  // 左图例
  person(20, 358, rgb("#7a3a8a"), size: 1.1)
  T(40, 372, [暴露于低剂量辐射], size: 12pt, anchor: "west")
  person(20, 410, rgb("#b8b8b8"), size: 1.1)
  T(40, 424, [未暴露于低剂量辐射], size: 12pt, anchor: "west")

  // 箭头
  let harrow(x1, x2, y) = {
    draw.line(P(x1, y), P(x2, y), stroke: (paint: black, thickness: 2pt))
    draw.line(P(x2, y), P(x2 - 18, y - 9), stroke: 2pt)
    draw.line(P(x2, y), P(x2 - 18, y + 9), stroke: 2pt)
  }
  harrow(330, 462, 236)
  harrow(760, 892, 236)

  // ================= 第二组：早期生物学效应 =================
  group(606, 236, 152, rgb("#3a8a3a"), ((-100, -12, "#b8b8b8"), (-74, 60, "#b8b8b8"), (-20, 104, "#b8b8b8"), (48, 104, "#b8b8b8"), (96, 52, "#b8b8b8"), (104, -22, "#b8b8b8"), (-60, 16, "#7a3a8a"), (-18, 26, "#7a3a8a"), (30, 24, "#7a3a8a"), (0, 96, "#3a8a3a"), (-50, 80, "#3a8a3a"), (60, 78, "#3a8a3a")),   ([早期生物学], [效应人群]), rgb("#3a8a3a"), 396)

  // ================= 第三组：患病 =================
  group(1038, 236, 152, rgb("#d03030"), ((-100, -12, "#b8b8b8"), (-74, 60, "#b8b8b8"), (-20, 104, "#b8b8b8"), (48, 104, "#b8b8b8"), (96, 52, "#b8b8b8"), (104, -22, "#b8b8b8"), (-60, 16, "#7a3a8a"), (-18, 26, "#7a3a8a"), (30, 24, "#7a3a8a"), (0, 96, "#3a8a3a"), (-50, 80, "#d03030"), (60, 78, "#d03030")),   ([患病人群],), rgb("#d03030"), 396)

  // ================= 时间轴 =================
  draw.rect(P(16, 514), P(1232, 546), fill: rgb("#e2e2e2"), stroke: none, radius: 8pt)
  draw.line(P(1196, 530), P(1232, 530), stroke: (paint: rgb("#e2e2e2"), thickness: 18pt))
  draw.line(P(1232, 530), P(1214, 514), stroke: (paint: rgb("#e2e2e2"), thickness: 8pt))
  T(616, 530, [时 间 轴], size: 13pt)
  // 灰色箭头头部
  draw.line(P(1230, 530), P(1250, 530), stroke: (paint: rgb("#c8c8c8"), thickness: 24pt))

  // ================= 四条标志物带 =================
  // 1 Biomarker of exposure（浅蓝渐变，中央深两侧浅的楔形）
  draw.line(P(380, 604), P(1210, 604), stroke: (paint: rgb("#8dc0e8"), thickness: 2pt))
  let exp = (P(380, 604), P(1200, 566), P(1200, 642), P(380, 604))
  // 用色带分段渐变近似
  for k in range(30) {
    let t0 = k / 30
    let t1 = (k + 1) / 30
    let xa = 384 + t0 * 812
    let xb = 384 + t1 * 812
    let halfa = 38 * calc.sin(t0 * 180deg) + 2
    let halfb = 38 * calc.sin(t1 * 180deg) + 2
    let a = 0.25 + 0.6 * calc.sin(t0 * 180deg)
    draw.line(P(xa, 604 - halfa), P(xa, 604 + halfa), stroke: (paint: rgb("#1f6fb5"), thickness: (xb - xa) * u * 1cm + 0.2pt))
  }
  T(780, 604, [暴露生物标志物], size: 12.5pt, fill: white, weight: "bold")

  // 2 Biomarker of Susceptibility（深蓝，两端灰渐变）
  draw.rect(P(78, 654), P(1194, 690), fill: rgb("#1f4a9a"), stroke: none)
  // 两端灰色渐变覆盖
  for k in range(14) {
    draw.rect(P(78 + k * 6, 654), P(78 + k * 6 + 6, 690), fill: rgb("#e8e8e8"), stroke: none)
    draw.rect(P(1110 + k * 6, 654), P(1110 + k * 6 + 6, 690), fill: rgb("#e8e8e8"), stroke: none)
  }
  T(620, 672, [易感性生物标志物], size: 12.5pt, fill: white, weight: "bold")

  // 3 Biomarker of late effects（左蓝圆角 + 右灰蓝楔形）
  draw.rect(P(38, 716), P(418, 756), fill: rgb("#1f4a9a"), stroke: none, radius: 20pt)
  T(228, 736, [晚期效应生物标志物], size: 12pt, fill: white, weight: "bold")
  let late = (P(418, 736), P(1206, 708), P(1206, 764), P(418, 736))
  for k in range(26) {
    let t0 = k / 26
    let xa = 418 + t0 * 788
    let halfa = 2 + t0 * 26
    draw.line(P(xa, 736 - halfa), P(xa, 736 + halfa), stroke: (paint: rgb("#3a6aa8"), thickness: 16pt))
  }
  draw.circle(P(1190, 736), radius: 30 * u, fill: rgb("#1f4a9a"), stroke: none)

  // 4 Biomarker of persistent effect（左蓝圆角 + 三条虚线箭头）
  draw.rect(P(40, 776), P(330, 832), fill: rgb("#1f4a9a"), stroke: none, radius: 22pt)
  T(185, 796, [持续性效应], size: 12pt, fill: white, weight: "bold")
  T(185, 818, [生物标志物], size: 12pt, fill: white, weight: "bold")
  // 三条虚线箭头
  for (yy, x2) in ((776, 966), (806, 1192), (838, 1238)) {
    for j in range(int((x2 - 330) / 16)) {
      draw.line(P(334 + j * 16, yy), P(344 + j * 16, yy), stroke: (paint: rgb("#1f4a9a"), thickness: 2pt))
    }
    draw.line(P(x2, yy), P(x2 - 16, yy - 8), stroke: (paint: rgb("#1f4a9a"), thickness: 2pt))
    draw.line(P(x2, yy), P(x2 - 16, yy + 8), stroke: (paint: rgb("#1f4a9a"), thickness: 2pt))
  }
})
