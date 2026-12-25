// =====================================================================
// 图 5.17  线虫（Nematoda）解剖构造图：纵切面（Longitudinal section）
// 与横切面（Cross section）
// 原图 2234 x 1550 px；坐标沿用原图像素（左上原点，y 向下）。
// 纵切面：口、咽（咽球）、神经环、肠、生殖系统（卵巢/输卵管/子宫）、
// 生殖孔、肛门、尾端黏腺。横切面：角质层、皮层（hypodermis）、
// 背/腹神经索、侧索排泄管（H 系）、纵肌细胞、假体腔、肠、卵巢、子宫。
// 四周 6 个浅蓝说明框 + 蓝灰引线；全部为手写 CeTZ 矢量。
// =====================================================================
#set page(width: 20cm, height: 13.8765cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 2234
#let H = 1550
#let u = 20cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 6.4pt, fill: black, anchor: "center", ang: 0deg, bold: false) = draw.content(
  P(x, y), text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" },
    rotate(ang, reflow: true, body)), anchor: anchor)
#let circ(cx, cy, r, fill: none, stroke: none, sw: 1pt) = draw.circle(
  P(cx, cy), radius: r * u, fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, sw: 1pt, ang: 0deg) = draw.circle(
  P(cx, cy), radius: (rx * u, ry * u), angle: ang, fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let smooth(pts, closed: true, n: 10) = {
  let m = pts.len()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  let out = ()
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
#let blob(pts, fill: none, stroke: none, sw: 1pt, n: 10) = {
  let s = smooth(pts, closed: true, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), close: true, fill: fill,
    stroke: if stroke == none { none } else { sw + stroke })
}
#let curve(pts, stroke: 1pt, n: 10) = {
  let s = smooth(pts, closed: false, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}
// 粗管状器官（外深内浅）
#let tube(pts, w: 12pt, outer: rgb("#6f5c30"), inner: rgb("#a68c44")) = {
  let s = smooth(pts, closed: false, n: 12)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: outer, thickness: w + 2.5pt), line-cap: "round")
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: inner, thickness: w), line-cap: "round")
}
// 蓝灰色引线（说明框 → 结构）
#let leader(pts) = {
  let s = smooth(pts, closed: false, n: 12)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#7a8cba"), thickness: 2.2pt))
}
// 黑色指示箭头
#let ptr(a, b, c, d) = draw.line(P(a, b), P(c, d), stroke: (paint: rgb("#1a1a1a"), thickness: 2.6pt),
  mark: (end: "stealth", fill: rgb("#1a1a1a"), scale: 1.25))
// 说明框
#let callout(x0, y0, x1, y1, body, size: 6.2pt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 16pt, fill: rgb("#e9eff6"), stroke: rgb("#9aa9bb"), sw: 1.4pt)
  draw.content(P(x0 + 22, y0 + 18), text(size: size, fill: rgb("#1c1c1c"), body), anchor: "north-west")
}
// 蓝白色生殖细胞（卵巢/子宫内）
#let germCell(cx, cy, rx: 16, ry: 13, ang: 0deg) = {
  ell(cx, cy, rx, ry, fill: rgb("#cfe3ea"), stroke: rgb("#5a6f78"), sw: 1.4pt, ang: ang)
  ell(cx, cy, rx * 0.55, ry * 0.55, fill: rgb("#eef6f8"), stroke: none, ang: ang)
  circ(cx - rx * 0.18, cy - ry * 0.1, 3.2, fill: rgb("#22282c"), stroke: none)
}

// 旋转的圆角矩形（用于侧索等）
#let rrect(cx, cy, L, Wd, ang, fill, stroke, sw: 1pt, n: 8) = {
  let a = ang * calc.pi / 180
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  let hl = L / 2
  let hw = Wd / 2
  let rc = calc.min(hl, hw) * 0.32
  let loc = ((-(hl - rc), -hw), ((hl - rc), -hw), (hl, -(hw - rc)), (hl, (hw - rc)),
             ((hl - rc), hw), (-(hl - rc), hw), (-hl, (hw - rc)), (-hl, -(hw - rc)))
  let pts = ()
  for p in loc {
    pts.push((cx + p.at(0) * ca - p.at(1) * sa, cy + p.at(0) * sa + p.at(1) * ca))
  }
  let s = smooth(pts, closed: true, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: sw + stroke)
}

#context canvas({
  draw.rect((0pt, 0pt), (W * u, -H * u), fill: white, stroke: none)

  // ==================================================================
  // 一、纵切面（Longitudinal section）
  // ==================================================================
  // 虫体外轮廓（角质层，tan 色）
  let body = (
    (136, 438), (146, 420), (176, 404), (232, 392), (330, 380), (470, 368), (650, 360),
    (860, 356), (1080, 355), (1320, 357), (1560, 363), (1760, 375), (1900, 390), (2010, 408),
    (2080, 422), (2118, 434), (2118, 444), (2070, 458), (1980, 472), (1860, 488), (1700, 508),
    (1500, 528), (1280, 543), (1060, 551), (860, 550), (650, 542), (470, 530), (330, 516),
    (232, 506), (176, 494), (146, 476), (136, 458),
  )
  blob(body, fill: rgb("#d6bf95"), stroke: rgb("#7a6438"), sw: 2.4pt)
  // 内部体腔（浅米色），比外轮廓缩进约 18px
  let inner = (
    (160, 438), (170, 424), (200, 412), (250, 402), (340, 392), (475, 380), (655, 372),
    (865, 368), (1080, 367), (1320, 369), (1556, 375), (1752, 387), (1892, 402), (2000, 418),
    (2070, 430), (2096, 438), (2060, 448), (1976, 460), (1856, 476), (1700, 496), (1500, 514),
    (1280, 528), (1060, 535), (862, 534), (652, 527), (475, 516), (340, 502), (250, 494),
    (200, 484), (170, 468), (160, 452),
  )
  blob(inner, fill: rgb("#efe1bf"), stroke: rgb("#b39b6a"), sw: 1.2pt)

  // 头部口孔与唇瓣
  ell(138, 442, 14, 20, fill: rgb("#b07a72"), stroke: rgb("#6f4440"), sw: 1.8pt)
  ell(142, 444, 7, 10, fill: rgb("#5a4038"), stroke: none)
  // 口唇小突起（背唇、腹唇、侧唇）
  blob(((136, 428), (124, 414), (116, 418), (122, 434)), fill: rgb("#d6bf95"), stroke: rgb("#7a6438"), sw: 1.4pt)
  blob(((136, 468), (122, 484), (114, 478), (122, 458)), fill: rgb("#d6bf95"), stroke: rgb("#7a6438"), sw: 1.4pt)
  blob(((150, 412), (146, 390), (158, 386), (164, 408)), fill: rgb("#d6bf95"), stroke: rgb("#7a6438"), sw: 1.4pt)
  blob(((150, 494), (156, 516), (168, 512), (164, 492)), fill: rgb("#d6bf95"), stroke: rgb("#7a6438"), sw: 1.4pt)

  // 咽（红色肌肉质，前段细、后段膨大为咽球，带放射状肌纹）
  blob(((196, 418), (270, 410), (330, 406), (400, 400), (470, 398), (540, 402), (584, 418),
        (592, 446), (580, 478), (540, 508), (470, 520), (400, 520), (330, 516), (270, 516),
        (220, 504), (196, 470)), fill: rgb("#c05a5a"), stroke: rgb("#6f2a2a"), sw: 2pt)
  // 咽腔（中央浅色纵缝）
  curve(((204, 442), (300, 436), (400, 440), (480, 440), (560, 444), (588, 448)),
        stroke: (paint: rgb("#f0c8b8"), thickness: 6pt))
  curve(((204, 452), (300, 452), (400, 466), (480, 478), (560, 468), (586, 450)),
        stroke: (paint: rgb("#8f3a3a"), thickness: 5pt))
  // 放射状咽肌纹
  for k in range(16) {
    let x = 232 + k * 22
    let h = 12 + 34 * calc.sin(calc.pi * (x - 210) / 380)
    draw.line(P(x, 444 - h), P(x + 5, 444 + h), stroke: (paint: rgb("#8f3a3a"), thickness: 1.4pt))
  }
  // 神经环（深灰褐色环带，环绕咽部）
  draw.line(P(352, 386), P(356, 444), P(352, 532), stroke: (paint: rgb("#4a4038"), thickness: 11pt), line-cap: "round")
  circ(356, 442, 14, fill: rgb("#5f5348"), stroke: rgb("#3a3028"), sw: 1.6pt)
  circ(356, 442, 6, fill: rgb("#d6bf95"), stroke: rgb("#3a3028"), sw: 1pt)

  // 肠（橄榄褐色长管，自咽后至肛门）
  let gutTop = ((592, 408), (700, 400), (900, 398), (1150, 398), (1400, 402), (1580, 412), (1668, 438), (1700, 468))
  let gutBot = ((592, 442), (700, 452), (900, 456), (1150, 456), (1400, 452), (1580, 446), (1668, 470), (1700, 492))
  blob((gutTop + gutBot.rev()), fill: rgb("#a68a44"), stroke: rgb("#5e4c22"), sw: 2pt)
  // 肠腔高光与阴影
  curve(((620, 418), (760, 412), (950, 410), (1180, 410), (1420, 414), (1590, 426), (1680, 452)),
        stroke: (paint: rgb("#c2a85e"), thickness: 8pt))
  curve(((620, 440), (760, 442), (950, 444), (1180, 444), (1420, 440), (1590, 438), (1680, 466)),
        stroke: (paint: rgb("#7d6528"), thickness: 8pt))
  // 肛门（腹侧小凹陷）
  ell(1712, 506, 12, 10, fill: rgb("#5e4c22"), stroke: rgb("#3a2f14"), sw: 1.4pt)

  // 生殖系统：卵巢（右侧细胞团）
  for p in ((1268, 446), (1302, 442), (1336, 444), (1370, 448), (1402, 458),
            (1262, 478), (1298, 474), (1334, 474), (1370, 472), (1404, 480),
            (1280, 502), (1318, 500)) {
    germCell(p.at(0), p.at(1), rx: 15, ry: 12, ang: -8deg)
  }
  // 卵巢向后延伸的细管（盲端）
  curve(((1416, 466), (1490, 460), (1580, 462)), stroke: (paint: rgb("#b8a88a"), thickness: 6pt))
  // 子宫（左侧细胞团）
  for p in ((818, 476), (852, 470), (888, 470), (924, 470), (960, 474), (998, 480),
            (812, 506), (850, 502), (888, 502), (926, 502), (966, 506)) {
    germCell(p.at(0), p.at(1), rx: 15, ry: 12, ang: 6deg)
  }
  // 输卵管：连接卵巢与子宫（灰色粗管，向下弯至生殖孔）
  tube(((1244, 492), (1170, 504), (1094, 502), (1062, 492)), w: 16pt, outer: rgb("#8a8a80"), inner: rgb("#d2d2c4"))
  tube(((1058, 490), (1078, 512), (1096, 536), (1098, 552)), w: 14pt, outer: rgb("#8a8a80"), inner: rgb("#d2d2c4"))
  // 生殖孔（腹侧开口）
  ell(1096, 546, 10, 9, fill: rgb("#6f5c30"), stroke: rgb("#3a2f14"), sw: 1.4pt)

  // 尾端黏腺（adhesive glands，灰白色分叶小体，带点纹）
  let gland(cx, cy, rx, ry, ang) = {
    ell(cx, cy, rx, ry, fill: rgb("#cdd2c4"), stroke: rgb("#6f7468"), sw: 1.6pt, ang: ang)
    for k in range(9) {
      let a = k * 2.4
      let rr = 0.55 + 0.3 * calc.rem(k * 3, 5) / 5
      circ(cx + rx * rr * calc.cos(a), cy + ry * rr * calc.sin(a), 2.2, fill: rgb("#5a5f54"), stroke: none)
    }
  }
  gland(1800, 430, 44, 15, -8deg)
  gland(1816, 456, 46, 14, 6deg)
  gland(1870, 438, 42, 12, -4deg)
  gland(1868, 462, 44, 12, 8deg)
  // 黏腺导管通向尾尖
  curve(((1908, 444), (1990, 440), (2070, 438), (2108, 438)), stroke: (paint: rgb("#b8a88a"), thickness: 4pt))

  // 纵切面标注与箭头
  T(64, 440, [口], size: 7.6pt, bold: true)
  ptr(98, 440, 128, 440)
  T(405, 280, [咽], size: 7.6pt, bold: true)
  ptr(405, 312, 405, 392)
  T(735, 270, [肠], size: 7.6pt, bold: true)
  ptr(735, 300, 735, 372)
  T(400, 578, [神经环], size: 7.6pt, bold: true)
  ptr(400, 548, 366, 516)
  T(885, 582, [生殖孔], size: 7.6pt, bold: true)
  ptr(1002, 562, 1080, 536)
  T(1215, 582, [子宫], size: 7.6pt, bold: true)
  ptr(1215, 548, 1200, 506)
  T(1395, 582, [卵巢], size: 7.6pt, bold: true)
  ptr(1395, 548, 1362, 502)
  T(1735, 582, [肛门], size: 7.6pt, bold: true)
  ptr(1735, 548, 1722, 514)
  T(1905, 272, [黏腺], size: 7.6pt, bold: true)
  ptr(1905, 302, 1905, 412)
  T(2020, 612, [纵切面], size: 8.6pt, bold: true)
  T(2020, 630, [], size: 8.6pt, bold: true)

  // ==================================================================
  // 二、横切面（Cross section）：圆心 (1143,1127)
  // ==================================================================
  let cx = 1143
  let cy = 1127
  // 角质层（最外圈，tan 色）
  circ(cx, cy, 248, fill: rgb("#d6bf95"), stroke: rgb("#7a6438"), sw: 2.6pt)
  // 皮层（hypodermis，鲑粉色环）
  circ(cx, cy, 234, fill: rgb("#e08a80"), stroke: rgb("#9a544c"), sw: 1.6pt)
  // 纵肌层 + 假体腔底色（浅 tan）
  circ(cx, cy, 208, fill: rgb("#e6d2a8"), stroke: rgb("#9a7e48"), sw: 1.4pt)
  // 侧索（左右两侧增厚的皮层组织 + 排泄管小孔）
  rrect(cx - 226, cy, 62, 122, 0, rgb("#e08a80"), rgb("#9a544c"), sw: 1.6pt, n: 10)
  rrect(cx + 226, cy, 62, 122, 0, rgb("#e08a80"), rgb("#9a544c"), sw: 1.6pt, n: 10)
  // 侧索内的排泄管（H 系）小孔
  circ(cx - 222, cy - 34, 7, fill: rgb("#5a4038"))
  circ(cx - 222, cy + 34, 7, fill: rgb("#5a4038"))
  circ(cx + 222, cy - 34, 7, fill: rgb("#5a4038"))
  circ(cx + 222, cy + 34, 7, fill: rgb("#5a4038"))
  // 背、腹神经索（顶部/底部深褐色小体）
  blob(((cx - 26, cy - 248), (cx + 26, cy - 248), (cx + 12, cy - 214), (cx, cy - 196), (cx - 12, cy - 214)),
       fill: rgb("#4a322c"), stroke: rgb("#2c1c18"), sw: 1.4pt)
  blob(((cx - 26, cy + 248), (cx + 26, cy + 248), (cx + 12, cy + 214), (cx, cy + 196), (cx - 12, cy + 214)),
       fill: rgb("#4a322c"), stroke: rgb("#2c1c18"), sw: 1.4pt)
  // 纵肌细胞（围绕体壁放射排列的 28 个花瓣状细胞）
  for k in range(28) {
    let t = k * 2 * calc.pi / 28
    let px = cx + 178 * calc.cos(t)
    let py = cy + 178 * calc.sin(t)
    ell(px, py, 13, 31, fill: rgb("#eab4ae"), stroke: rgb("#8a544c"), sw: 1.3pt, ang: -(t * 180deg / calc.pi))
  }
  // 假体腔（中央浅色）
  circ(cx, cy, 150, fill: rgb("#f0e2c0"), stroke: none)
  // 肠（中央偏上的褐色椭圆环）
  ell(cx - 4, cy - 76, 66, 48, fill: rgb("#9a8038"), stroke: rgb("#5e4c22"), sw: 2pt)
  ell(cx - 4, cy - 76, 42, 26, fill: rgb("#efe1bf"), stroke: rgb("#5e4c22"), sw: 1.6pt)
  // 卵巢（中上部，灰环 + 浅蓝白腔）
  ell(cx - 6, cy + 42, 48, 25, fill: rgb("#efe1bf"), stroke: rgb("#6f7a80"), sw: 6pt)
  ell(cx - 6, cy + 42, 36, 16, fill: rgb("#d8e8ee"), stroke: rgb("#8fa0a8"), sw: 1pt)
  // 子宫（中下部，灰环 + 浅蓝白腔）
  ell(cx - 6, cy + 96, 50, 27, fill: rgb("#efe1bf"), stroke: rgb("#6f7a80"), sw: 6pt)
  ell(cx - 6, cy + 96, 38, 17, fill: rgb("#d8e8ee"), stroke: rgb("#8fa0a8"), sw: 1pt)

  // 横切面标注与箭头
  T(1105, 766, [角皮], size: 7.6pt, bold: true)
  ptr(1110, 792, 1128, 884)
  T(1380, 770, [皮下层], size: 7.6pt, bold: true)
  ptr(1352, 800, 1282, 936)
  T(820, 824, [背神经索], size: 7.4pt, bold: true)
  T(820, 842, [], size: 7.4pt, bold: true)
  ptr(905, 866, 1092, 920)
  T(755, 922, [肌细胞], size: 7.4pt, bold: true)
  ptr(880, 954, 1030, 1042)
  T(1098, 966, [肠], size: 7.4pt, bold: true)
  ptr(1102, 992, 1114, 1010)
  T(1222, 1168, [卵巢], size: 7.6pt, bold: true)
  ptr(1186, 1170, 1108, 1170)
  T(856, 1338, [子宫], size: 7.6pt, bold: true)
  ptr(938, 1322, 1088, 1226)
  T(968, 1414, [腹神经索], size: 7.4pt, bold: true)
  T(968, 1434, [], size: 7.4pt, bold: true)
  ptr(1048, 1376, 1124, 1344)
  T(2030, 1196, [横切面], size: 8.6pt, bold: true)

  // ==================================================================
  // 三、说明框（6 个）与引线
  // ==================================================================
  // 1 左上：消化道
  callout(12, 20, 495, 160,
    [所有线虫都有完整的消化道，具口和 \
     肛门，以及连续的肠道。])
  leader(((438, 160), (360, 250), (250, 340)))

  // 2 右上：生殖系统
  callout(1040, 2, 2190, 184,
    [生殖系统为连续的管状系统：雄性形成睾丸；雌性由卵巢、输卵管和子宫依次组成。 \
     雌性生殖孔约位于体中部；雄性在肛门出口处形成泄殖腔，是雄性生殖系统与 \
     肠道的共同开口。])
  leader(((1468, 184), (1392, 300), (1308, 420)))

  // 3 左中：侧索排泄管 H 系
  callout(12, 925, 675, 1190,
    [侧索内有通过连合相互连接的排泄管（因此也称 \
     H 系统），并开口于体前部的排泄孔。])
  leader(((675, 976), (820, 1040), (956, 1084)))

  // 4 右中：神经索
  callout(1695, 915, 2178, 1060,
    [主要神经沿背索和腹索走行，在头部区域 \
     形成环状中枢结构。])
  leader(((1695, 988), (1480, 962), (1280, 944)))

  // 5 左下：假体腔
  callout(12, 1310, 515, 1480,
    [肠道与体壁之间为充满液体的假体腔。])
  leader(((515, 1336), (760, 1282), (1040, 1196)))

  // 6 右下：肌肉收缩与蠕动
  callout(1652, 1320, 2178, 1500,
    [蛇形运动由背侧和腹侧纵肌细胞交替收缩实现。])
  leader(((1652, 1352), (1500, 1318), (1348, 1284)))
})
