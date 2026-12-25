// =====================================================================
// 图 2.16  顶复门（Apicomplexa）及相关类群的生态生活方式谱系图
// 原图 1675 x 1633 px；坐标沿用原图像素（左上原点，y 向下）。
// 左半（青绿）：自由生活/捕食/共生/珊瑚共生；右半（珊瑚红）：偏利/寄生
// 外环为生活方式标注，内环为各代表属，圆槽内为形态示意。
// =====================================================================
#set page(width: 16cm, height: 15.597cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1675
#let H = 1633
#let u = 16cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 7.5pt, fill: black, bold: false, ang: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, rotate(ang, reflow: true, body)), anchor: "center")
#let circ(x, y, r, fill: none, stroke: none, sw: 0.9pt) = draw.circle(
  P(x, y), radius: r * u, fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(x, y, rx, ry, fill: none, stroke: none, sw: 0.9pt, angle: 0deg) = draw.circle(
  P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke }, angle: angle)

// Catmull-Rom 平滑采样
#let smooth(pts, closed: true, n: 8) = {
  let m = pts.len()
  let out = ()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
#let blob(pts, fill: none, stroke: 1pt + rgb("#333333"), n: 8) = draw.line(
  ..smooth(pts, n: n).map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: stroke)
#let curve(pts, stroke: 1pt + rgb("#333333")) = draw.line(
  ..smooth(pts, closed: false, n: 8).map(p => P(p.at(0), p.at(1))), stroke: stroke)

// 背景圆环（中心、内外半径）
#let cx = 838
#let cy = 828
#let R = 796
#let r = 452

// 圆环槽位 + 内部 Gregarina 样虫体（三个槽共用）
#let greg-slot(sx, sy) = {
  circ(sx, sy, 142, fill: white)
  // 金黄虫体：头帽 + 体
  let body = ((sx + 4, sy - 108), (sx + 44, sy - 102), (sx + 62, sy - 72), (sx + 54, sy + 16), (sx + 40, sy + 82), (sx + 12, sy + 104), (sx - 18, sy + 98), (sx - 30, sy + 62), (sx - 42, sy - 6), (sx - 36, sy - 52), (sx - 22, sy - 84), (sx - 14, sy - 104))
  blob(body, fill: rgb("#c9a63a"), stroke: 1.2pt + rgb("#7a5e1c"))
  // 头帽
  blob(((sx - 40, sy - 84), (sx - 30, sy - 116), (sx + 6, sy - 126), (sx + 42, sy - 118), (sx + 56, sy - 92), (sx + 36, sy - 78), (sx, sy - 74), (sx - 24, sy - 76)),
    fill: rgb("#d4b244"), stroke: 1.2pt + rgb("#7a5e1c"))
  // 体表高光
  ell(sx + 6, sy - 6, 20, 62, fill: rgb("#d9ba52"), stroke: none, angle: 6deg)
  // 核（白圆内三叉标记）
  circ(sx - 2, sy + 12, 17, fill: rgb("#f2f2ee"), stroke: rgb("#4a4a44"), sw: 1pt)
  draw.line(P(sx - 8, sy + 16), P(sx - 2, sy + 8), stroke: 1.2pt + rgb("#333333"))
  draw.line(P(sx - 2, sy + 8), P(sx + 8, sy + 14), stroke: 1.2pt + rgb("#333333"))
  draw.line(P(sx - 2, sy + 8), P(sx + 2, sy + 22), stroke: 1.2pt + rgb("#333333"))
}

#context canvas({
  draw.rect((0pt, 0pt), (16cm, -15.597cm), fill: white, stroke: none)

  // ===================== 1. 大圆环：右半珊瑚红，左半青绿 =====================
  draw.circle(P(cx, cy), radius: R * u, fill: rgb("#e87c70"), stroke: none)
  // 左半环（多边形：外弧 90°→270°，内弧反向）
  let half = ()
  for k in range(49) {
    let t = (90 + k * 180 / 48) * 1deg
    half.push(P(cx + calc.cos(t) * R, cy + calc.sin(t) * R))
  }
  for k in range(49) {
    let t = (270 - k * 180 / 48) * 1deg
    half.push(P(cx + calc.cos(t) * r, cy + calc.sin(t) * r))
  }
  draw.line(..half, close: true, fill: rgb("#5cc4bd"), stroke: none)
  // 顶部中央灰褐过渡（模拟渐变）
  for k in range(6) {
    let w = 78 - k * 10
    draw.circle(P(cx, cy - R + 86 + k * 14), radius: (w * 3.4 * u, 52 * u), fill: rgb(150, 148, 142, 40%), stroke: none)
  }
  // 内圆白色
  circ(cx, cy, r, fill: white)

  // 圆环分界虚线（右上 / 左下）
  for k in range(5) {
    draw.line(P(1262 + k * 12, 170 - k * 7), P(1270 + k * 12, 165 - k * 7), stroke: 3pt + rgb("#2a2a2a"))
    draw.line(P(150 + k * 17, 1378 + k * 12), P(158 + k * 17, 1384 + k * 12), stroke: 3pt + rgb("#2a2a2a"))
  }

  // ===================== 2. 8 个白色槽位与内部生物 =====================
  // (1) mutualist：左上
  greg-slot(552, 248)
  // (2) commensal：右上
  greg-slot(1012, 250)
  // (3) extracellular parasite：右侧上
  greg-slot(1332, 588)

  // (4) intracellular parasite：右侧下（Chromera 样细胞内寄生）
  let s4x = 1348
  let s4y = 1022
  circ(s4x, s4y, 142, fill: white)
  circ(s4x, s4y, 118, fill: rgb("#e6dcae"), stroke: rgb("#8a7a4a"), sw: 1.4pt)
  circ(s4x, s4y, 106, fill: rgb("#f0e8c2"), stroke: rgb("#8a7a4a"), sw: 1.2pt)
  // 蓝色细胞核
  ell(s4x - 2, s4y - 6, 34, 40, fill: rgb("#9ab8c8"), stroke: rgb("#557a8a"), sw: 1pt, angle: -18deg)
  ell(s4x - 10, s4y - 16, 18, 20, fill: rgb("#b8d2de"), stroke: none, angle: -18deg)
  // 4 个绿色杆状细胞（围成一圈）+ 黄色叶绿体弯带
  for k in range(4) {
    let a = (-120 + k * 88) * 1deg
    let gx = s4x + calc.cos(a) * 74
    let gy = s4y + calc.sin(a) * 74
    ell(gx, gy, 30, 15, fill: rgb("#a8bc5a"), stroke: rgb("#5e6e24"), sw: 1pt, angle: (a / 1deg + 80) * 1deg)
    ell(gx, gy, 12, 7, fill: rgb("#6e8040"), stroke: none, angle: (a / 1deg + 80) * 1deg)
  }
  curve(((s4x - 96, s4y + 36), (s4x - 56, s4y + 74), (s4x + 6, s4y + 86), (s4x + 58, s4y + 62), (s4x + 86, s4y + 16)), stroke: 18pt + rgb("#e2d254"))
  curve(((s4x - 96, s4y + 36), (s4x - 56, s4y + 74), (s4x + 6, s4y + 86), (s4x + 58, s4y + 62), (s4x + 86, s4y + 16)), stroke: 8pt + rgb("#f2e880"))
  curve(((s4x + 58, s4y - 86), (s4x + 88, s4y - 44), (s4x + 94, s4y + 6), (s4x + 86, s4y + 16)), stroke: 14pt + rgb("#c9b83e"))

  // (5) intracellular parasite：底部右（红细胞内疟原虫）
  let s5x = 1010
  let s5y = 1328
  circ(s5x, s5y, 142, fill: white)
  ell(s5x, s5y - 6, 118, 76, fill: rgb("#e08a8a"), stroke: rgb("#a85050"), sw: 1.2pt)
  ell(s5x, s5y - 10, 94, 54, fill: rgb("#eaa0a0"), stroke: none)
  // 疟原虫（弯曲长条，紫色核 + 红色颗粒 + 空泡）
  blob(((s5x - 78, s5y + 10), (s5x - 40, s5y - 14), (s5x + 14, s5y - 6), (s5x + 60, s5y - 20), (s5x + 92, s5y - 18), (s5x + 90, s5y + 4), (s5x + 48, s5y + 12), (s5x - 6, s5y + 24), (s5x - 52, s5y + 30), (s5x - 80, s5y + 26)),
    fill: rgb("#d8c88a"), stroke: 1.2pt + rgb("#7a6a34"))
  ell(s5x - 10, s5y + 2, 18, 12, fill: rgb("#7a6ab8"), stroke: rgb("#4a3a84"), sw: 0.9pt, angle: 10deg)
  circ(s5x - 44, s5y + 14, 10, fill: rgb("#f2f0e8"), stroke: rgb("#7a6a34"), sw: 0.8pt)
  for p in ((s5x - 62, s5y + 10, 4), (s5x + 30, s5y - 6, 4), (s5x + 44, s5y + 2, 3), (s5x + 64, s5y - 10, 3), (s5x - 30, s5y - 2, 3)) {
    circ(p.at(0), p.at(1), p.at(2), fill: rgb("#d05a4a"))
  }

  // (6) predator：底部左（Colpodella 样鞭毛虫）
  let s6x = 566
  let s6y = 1310
  circ(s6x, s6y, 142, fill: white)
  // 两条鞭毛
  curve(((s6x - 10, s6y + 96), (s6x - 60, s6y + 70), (s6x - 96, s6y + 20), (s6x - 104, s6y - 40)), stroke: 2.4pt + rgb("#2a2a2a"))
  curve(((s6x + 26, s6y + 84), (s6x + 56, s6y + 36), (s6x + 88, s6y - 6), (s6x + 118, s6y - 68)), stroke: 2.4pt + rgb("#2a2a2a"))
  // 纤毛（左侧边缘的一排细短线）
  for k in range(15) {
    let t = k / 14
    let bx = s6x - 70 - t * 10 + t * t * 40
    let by = s6y + 30 - t * 86
    draw.line(P(bx, by), P(bx - 16, by - 6), stroke: 1.6pt + rgb("#333333"))
  }
  // 虫体（灰色水滴形，前端尖并带棒状体）
  blob(((s6x - 6, s6y + 106), (s6x - 56, s6y + 66), (s6x - 76, s6y + 16), (s6x - 60, s6y - 36), (s6x - 20, s6y - 66), (s6x + 26, s6y - 48), (s6x + 42, s6y - 4), (s6x + 26, s6y + 50), (s6x + 6, s6y + 92)),
    fill: rgb("#c4c4c4"), stroke: 1.6pt + rgb("#2e2e2e"))
  blob(((s6x - 4, s6y + 96), (s6x - 30, s6y + 50), (s6x - 22, s6y + 8), (s6x + 4, s6y - 4), (s6x + 22, s6y + 40), (s6x + 8, s6y + 86)),
    fill: rgb("#d9d9d9"), stroke: none)
  // 内部棒状体（roptries）与核
  for k in range(5) {
    draw.line(P(s6x - 4 + k * 8, s6y + 88 - k * 2), P(s6x - 18 + k * 12, s6y + 6 + k * 6), stroke: 2.2pt + rgb("#6a6a6a"))
  }
  ell(s6x + 2, s6y + 16, 13, 20, fill: rgb("#8a8a8a"), stroke: rgb("#4a4a4a"), sw: 1pt, angle: 36deg)
  ell(s6x + 2, s6y + 12, 6, 10, fill: rgb("#a8a8a8"), stroke: none, angle: 36deg)

  // (7) coral associate：左下（Vitrella 样藻细胞）
  let s7x = 306
  let s7y = 1030
  circ(s7x, s7y, 142, fill: white)
  circ(s7x, s7y, 120, fill: rgb("#5e5528"), stroke: none)
  circ(s7x, s7y, 112, fill: rgb("#7a6e38"), stroke: rgb("#3e3818"), sw: 1.2pt)
  // 细胞壁外弧（右上双层黑弧）
  curve(((s7x + 4, s7y - 128), (s7x + 62, s7y - 118), (s7x + 104, s7y - 76), (s7x + 120, s7y - 24)), stroke: 4pt + rgb("#1e1c14"))
  curve(((s7x + 12, s7y - 116), (s7x + 60, s7y - 104), (s7x + 94, s7y - 68), (s7x + 108, s7y - 26)), stroke: 2pt + rgb("#1e1c14"))
  // 3 个褐色椭圆裂片（上部）
  for p in ((s7x - 8, s7y - 56, 26, 16, -20deg), (s7x + 36, s7y - 76, 24, 14, 30deg), (s7x + 78, s7y - 48, 26, 15, 60deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#b89a6a"), stroke: rgb("#5e4a28"), sw: 1pt, angle: p.at(4))
  }
  // 黄色叶绿体（中央长椭圆）
  ell(s7x - 4, s7y + 14, 70, 24, fill: rgb("#c9bc4a"), stroke: rgb("#6e6420"), sw: 1.2pt, angle: -16deg)
  ell(s7x - 14, s7y + 8, 44, 12, fill: rgb("#ded46a"), stroke: none, angle: -16deg)
  // 五边形晶体
  let pent = ()
  for k in range(5) {
    let a = (-90 + k * 72) * 1deg
    pent.push(P(s7x + 40 + calc.cos(a) * 26, s7y + 62 + calc.sin(a) * 26))
  }
  draw.line(..pent, close: true, fill: none, stroke: 4pt + rgb("#3a3a3a"))

  // (8) coral associate：左上（Chromera 样藻细胞）
  let s8x = 300
  let s8y = 624
  circ(s8x, s8y, 142, fill: white)
  blob(((s8x - 88, s8y + 60), (s8x - 106, s8y + 6), (s8x - 88, s8y - 58), (s8x - 30, s8y - 96), (s8x + 42, s8y - 92), (s8x + 90, s8y - 44), (s8x + 92, s8y + 22), (s8x + 50, s8y + 76), (s8x - 24, s8y + 90)),
    fill: rgb("#f0e2a0"), stroke: 1.4pt + rgb("#8a7a3c"))
  blob(((s8x - 76, s8y + 44), (s8x - 88, s8y), (s8x - 72, s8y - 46), (s8x - 22, s8y - 78), (s8x + 36, s8y - 74), (s8x + 72, s8y - 34), (s8x + 74, s8y + 16), (s8x + 36, s8y + 60), (s8x - 24, s8y + 70)),
    fill: rgb("#f6ecb8"), stroke: none)
  // 灰色细胞核（同心圆）+ 红色棒状体
  circ(s8x - 46, s8y - 18, 34, fill: rgb("#6e6e78"), stroke: rgb("#3e3e48"), sw: 1.2pt)
  circ(s8x - 46, s8y - 18, 24, fill: rgb("#9a9aa4"), stroke: rgb("#4e4e58"), sw: 1pt)
  circ(s8x - 46, s8y - 18, 14, fill: rgb("#c4c4cc"), stroke: rgb("#5e5e68"), sw: 0.9pt)
  for p in ((s8x - 22, s8y - 58, 26, 10, -70deg), (s8x - 4, s8y - 38, 26, 9, -30deg), (s8x - 84, s8y - 6, 26, 9, -14deg), (s8x - 76, s8y + 24, 26, 9, 26deg), (s8x - 18, s8y - 84, 22, 8, -20deg)) {
    ell(p.at(0), p.at(1), p.at(2), p.at(3), fill: rgb("#d05a4a"), stroke: rgb("#7a2620"), sw: 0.8pt, angle: p.at(4))
  }
  // 蓝色波状叶绿体（右侧）与深灰长条
  curve(((s8x + 4, s8y - 80), (s8x + 36, s8y - 66), (s8x + 14, s8y - 40), (s8x + 52, s8y - 20), (s8x + 22, s8y + 6), (s8x + 58, s8y + 24), (s8x + 20, s8y + 46), (s8x + 4, s8y + 66)), stroke: 20pt + rgb("#8aa8bc"))
  curve(((s8x + 4, s8y - 80), (s8x + 36, s8y - 66), (s8x + 14, s8y - 40), (s8x + 52, s8y - 20), (s8x + 22, s8y + 6), (s8x + 58, s8y + 24), (s8x + 20, s8y + 46), (s8x + 4, s8y + 66)), stroke: 8pt + rgb("#b0c8d8"))
  curve(((s8x + 34, s8y - 76), (s8x + 76, s8y - 34), (s8x + 82, s8y + 10), (s8x + 56, s8y + 48), (s8x + 14, s8y + 76)), stroke: 16pt + rgb("#4e5a60"))
  curve(((s8x + 38, s8y - 70), (s8x + 70, s8y - 32), (s8x + 74, s8y + 8), (s8x + 52, s8y + 42), (s8x + 18, s8y + 66)), stroke: 6pt + rgb("#7a868c"))

  // ===================== 3. 外环生活方式文字（沿圆周切线方向） =====================
  T(432, 104, [互利共生], size: 8.5pt, ang: -36deg)
  T(1082, 62, [偏利共生], size: 8.5pt, ang: 18deg)
  T(1336, 62, [共生], size: 11.5pt, ang: 40deg)
  T(1528, 538, [胞外寄生], size: 8.5pt, ang: 74deg)
  T(1562, 1042, [胞内], size: 8.5pt, ang: -66deg)
  T(1612, 1086, [寄生], size: 8.5pt, ang: -66deg)
  T(1088, 1598, [胞内寄生], size: 8.5pt, ang: 182deg)
  T(516, 1522, [捕食], size: 8.5pt, ang: 158deg)
  T(286, 1462, [自由生活], size: 9.5pt, ang: -128deg)
  T(76, 1078, [珊瑚伴生], size: 8.5pt, ang: -76deg)
  T(62, 502, [珊瑚伴生], size: 8.5pt, ang: 74deg)

  // ===================== 4. 内环代表属名（沿内圆切线方向） =====================
  T(430, 604, [Chromera sp.], size: 8.5pt, ang: 76deg)
  T(414, 886, [Vitrella sp.], size: 8.5pt, ang: 84deg)
  T(628, 1124, [Colpodella sp.], size: 8.5pt, ang: -46deg)
  T(904, 1156, [Plasmodium sp.], size: 8.5pt, ang: 44deg)
  T(1104, 874, [Cryptosporidium sp.], size: 8.5pt, ang: -82deg)
  T(986, 458, [Gregarina spp.], size: 8.5pt, ang: -22deg)
})
