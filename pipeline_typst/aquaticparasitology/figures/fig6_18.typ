// ── 图 6.18 寄生甲壳类（Facetotecta 型）背面（左）与侧面（右）整体解剖：
// 口盘、头胸区、5 个胸节与胸足、腹部、尾叉，以及 Prosoma/Urosome 分区括号。
// 原图 1500×1302；坐标沿用原图像素（左上原点）。
#set page(width: 15.1cm, height: 13.186cm, margin: 0.3cm)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1500
#let H = 1302
#let u = 14.5cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 11pt, fill: black, anchor: "center", ang: 0deg, weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(ang, reflow: true, body)), anchor: anchor,
)

#context canvas({
  draw.rect((0pt, 0pt), (14.5cm, -12.586cm), fill: white, stroke: none)

  // ── 通用工具 ──────────────────────────────────────────────
  let cr(pts, closed: true, n: 8) = {
    let m = pts.len(); let out = ()
    let at(i) = if closed { pts.at(calc.rem(i, m)) } else { pts.at(calc.max(0, calc.min(m - 1, i))) }
    let segs = if closed { m } else { m - 1 }
    for i in range(segs) {
      let p0 = at(i - 1); let p1 = at(i); let p2 = at(i + 1); let p3 = at(i + 2)
      for k in range(n) {
        let t = k / n; let t2 = t * t; let t3 = t2 * t
        let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
        let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
        out.push(P(x, y))
      }
    }
    out
  }
  let C(c) = if type(c) == str { rgb(c) } else { c }
  let blob(pts, fill, sc, th, n: 8) = draw.line(close: true, fill: fill, stroke: (paint: C(sc), thickness: th), ..cr(pts, n: n))
  let curve(pts, th: 1.0pt, col: black, dash: none, n: 8) = draw.line(..cr(pts, closed: false, n: n), stroke: (paint: C(col), thickness: th, dash: dash))
  let line(x1, y1, x2, y2, th: 1.0pt, col: "#3a2e1e") = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: C(col), thickness: th))
  let oval(cx, cy, rx, ry, fill: none, sc: "#3a2e1e", th: 1.0pt) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: (paint: C(sc), thickness: th))
  let lead(x1, y1, x2, y2) = {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: black, thickness: 1.8pt))
    draw.circle(P(x2, y2), radius: 5 * u, fill: black, stroke: none)
  }
  let edge = rgb("#4a3a28"); let tan = rgb("#d8c4a2"); let tanL = rgb("#eee0c4"); let tanD = rgb("#b89e7a")

  // ══════════════ 左：背面观 ══════════════
  {
    // 头胸甲（倒泪滴形，上端尖细，下端宽）
    let headL = ((228, 62), (250, 56), (272, 72), (286, 130), (300, 220), (326, 320), (360, 400), (386, 444), (396, 470), (380, 484), (280, 486), (232, 484), (216, 470), (222, 420), (236, 350), (242, 270), (236, 180), (222, 110))
    blob(headL, tan, edge, 2.0pt, n: 12)
    // 头胸甲内纵向管道（虚线）与中轴亮带
    curve(((232, 80), (248, 200), (262, 330), (280, 450)), th: 1.6pt, col: "#7a6444", dash: (4pt, 3pt))
    curve(((254, 70), (268, 200), (286, 330), (306, 450)), th: 1.6pt, col: "#7a6444", dash: (4pt, 3pt))
    blob(((238, 110), (258, 100), (272, 240), (300, 400), (306, 462), (264, 464), (250, 340), (242, 220)), rgb("#ecdcba"), rgb("#ecdcba00"), 0.2pt, n: 8)
    // 口盘（顶端小圆盘）
    draw.circle(P(230, 62), radius: 15 * u, fill: rgb("#e8d8b8"), stroke: (paint: edge, thickness: 1.8pt))
    draw.circle(P(230, 62), radius: 7 * u, fill: rgb("#c8ae88"), stroke: (paint: edge, thickness: 0.9pt))
    // 头胸甲后缘中央的小颈节
    blob(((318, 482), (352, 478), (384, 486), (390, 512), (364, 530), (326, 526), (304, 508)), rgb("#d8b880"), edge, 1.8pt, n: 8)

    // 胸部 5 节（叠瓦状横甲板，逐节略变窄）
    for k in range(0, 5) {
      let yy = 510 + k * 50
      let hw = 138 - k * 7
      blob(((330 - hw, yy), (330 - hw * 0.5, yy - 14), (330 + hw * 0.5, yy - 14), (330 + hw, yy), (330 + hw - 6, yy + 42), (330 + hw * 0.45, yy + 54), (330, yy + 58), (330 - hw * 0.45, yy + 54), (330 - hw + 6, yy + 42)), if calc.rem(k, 2) == 0 { rgb("#d8c09a") } else { rgb("#ceb48c") }, edge, 1.9pt, n: 8)
      // 节中央亮带与两侧暗影
      blob(((330 - hw * 0.55, yy + 4), (330, yy - 6), (330 + hw * 0.55, yy + 4), (330 + hw * 0.45, yy + 38), (330, yy + 46), (330 - hw * 0.45, yy + 38)), rgb("#e8d6b4a0"), rgb("#e8d6b400"), 0.2pt, n: 6)
      // 侧缘叶（胸足基部的侧突）
      for sgn in (-1, 1) { blob(((330 + sgn * (hw - 2), yy + 8), (330 + sgn * (hw + 16), yy + 18), (330 + sgn * (hw + 10), yy + 44), (330 + sgn * (hw - 6), yy + 40)), rgb("#d2ba94"), edge, 1.6pt, n: 6) }
      // 节中虚线
      curve(((330 - hw * 0.4, yy + 28), (330, yy + 34), (330 + hw * 0.4, yy + 28)), th: 1.2pt, col: "#8a7454", dash: (3pt, 2.5pt))
    }

    // 腹部（3 节 + 尾节，向下渐窄）
    for k in range(0, 3) {
      let yy = 784 + k * 42
      let hw = 100 - k * 12
      blob(((330 - hw, yy), (330, yy - 12), (330 + hw, yy), (330 + hw - 6, yy + 34), (330, yy + 44), (330 - hw + 6, yy + 34)), rgb("#d2ba96"), edge, 1.8pt, n: 8)
      blob(((330 - hw * 0.5, yy + 6), (330, yy), (330 + hw * 0.5, yy + 6), (330 + hw * 0.4, yy + 30), (330, yy + 36), (330 - hw * 0.4, yy + 30)), rgb("#ecdcba"), rgb("#ecdcba00"), 0.2pt, n: 6)
    }
    // 尾节 + 尾叉（Caudal rami：两根尾肢，长刚毛束向下）
    blob(((286, 930), (312, 918), (330, 940), (348, 918), (374, 930), (366, 968), (330, 986), (294, 968)), rgb("#c8ae84"), edge, 1.8pt, n: 8)
    for j in range(0, 5) {
      let x0 = 306 + j * 12
      curve(((x0, 962), (x0 - 10 + j * 4, 1080), (x0 - 26 + j * 18, 1220), (x0 - 34 + j * 22, 1290)), th: 3.6pt, col: edge, n: 10)
      curve(((x0, 962), (x0 - 10 + j * 4, 1080), (x0 - 26 + j * 18, 1220), (x0 - 34 + j * 22, 1290)), th: 2.0pt, col: tanL, n: 10)
    }
    // 一对较短的侧生刚毛
    for sgn in (-1, 1) {
      curve(((330 + sgn * 30, 956), (330 + sgn * 52, 1040), (330 + sgn * 44, 1130)), th: 3.2pt, col: edge, n: 8)
    }
  }

  // ══════════════ 右：侧面观 ══════════════
  {
    // 头胸甲（侧视为不对称水滴形，前端尖向上，后下宽）
    let headR = ((1062, 92), (1098, 66), (1140, 74), (1184, 116), (1222, 190), (1252, 280), (1266, 372), (1258, 440), (1228, 482), (1178, 506), (1118, 506), (1060, 486), (1010, 454), (990, 420), (1000, 380), (1024, 340), (1028, 280), (1010, 210), (1000, 150), (1022, 110))
    blob(headR, tan, edge, 2.0pt, n: 12)
    // 头胸甲内侧亮带/纵线（侧视内部轮廓）
    curve(((1078, 100), (1100, 220), (1080, 340), (1040, 430), (1014, 452)), th: 1.8pt, col: "#7a6444", dash: (5pt, 3pt))
    curve(((1120, 90), (1170, 180), (1200, 300), (1200, 420), (1150, 484)), th: 1.8pt, col: "#7a6444", dash: (5pt, 3pt))
    blob(((1100, 110), (1146, 100), (1192, 170), (1218, 280), (1210, 380), (1170, 400), (1130, 320), (1104, 220)), rgb("#ecdcba"), rgb("#ecdcba00"), 0.2pt, n: 8)
    // 口盘（顶端偏前的小圆盘）
    draw.circle(P(1086, 66), radius: 16 * u, fill: rgb("#e8d8b8"), stroke: (paint: edge, thickness: 1.8pt))
    draw.circle(P(1086, 66), radius: 7.5 * u, fill: rgb("#c8ae88"), stroke: (paint: edge, thickness: 0.9pt))
    // 头前端小触角/刚毛
    for (ex, ey) in ((940, 50), (960, 92), (930, 120)) {
      curve(((1082, 90), (1040, 76), (990, ey + 10), (ex, ey)), th: 4.0pt, col: edge, n: 8)
      curve(((1082, 90), (1040, 76), (990, ey + 10), (ex, ey)), th: 2.2pt, col: tanL, n: 8)
    }
    // 头胸甲后下缘的一列小圆孔（腹侧腺体）
    for j in range(0, 4) { draw.circle(P(1030 + j * 20, 430 - j * 6), radius: 6 * u, fill: rgb("#c8ac84"), stroke: (paint: edge, thickness: 1.2pt)) }

    // 5 条胸足（Thoracopods）：基部球状叶 + 向左侧伸出的长弯刚毛/外肢
    for k in range(0, 5) {
      let by = 360 + k * 62
      let bx = 1000 + k * 6
      // 基节（椭圆叶）
      blob(((bx - 34, by), (bx, by - 22), (bx + 42, by - 16), (bx + 56, by + 10), (bx + 44, by + 34), (bx + 4, by + 38), (bx - 28, by + 26)), rgb("#e0c8a2"), edge, 1.9pt, n: 8)
      // 外肢/内肢长刚毛（向左弯）
      for j in range(0, 3) {
        let ex = 736 + k * 30 + j * 20; let ey = by - 66 - j * 42 + k * 6
        curve(((bx - 24, by - 8), (bx - 100 - j * 20, by - 24 - j * 18), (bx - 190 - j * 20, by - 40 - j * 26), (ex, ey)), th: 5.4pt, col: edge, n: 10)
        curve(((bx - 24, by - 8), (bx - 100 - j * 20, by - 24 - j * 18), (bx - 190 - j * 20, by - 40 - j * 26), (ex, ey)), th: 3.0pt, col: tanL, n: 10)
      }
    }

    // 胸部 5 节（侧面叠瓦甲板，略向后弯）
    for k in range(0, 5) {
      let yy = 470 + k * 64
      let cx = 1090 - k * 8
      blob(((cx - 90, yy), (cx - 40, yy - 24), (cx + 40, yy - 18), (cx + 86, yy + 4), (cx + 82, yy + 44), (cx + 32, yy + 60), (cx - 36, yy + 56), (cx - 86, yy + 38)), if calc.rem(k, 2) == 0 { rgb("#dcc49e") } else { rgb("#d0b690") }, edge, 1.9pt, n: 8)
      blob(((cx - 56, yy + 4), (cx - 10, yy - 10), (cx + 40, yy - 6), (cx + 54, yy + 18), (cx + 20, yy + 34), (cx - 30, yy + 30)), rgb("#f0e2c4a0"), rgb("#f0e2c400"), 0.2pt, n: 6)
    }

    // 腹部（4 节小甲板，向下收窄）
    for k in range(0, 4) {
      let yy = 812 + k * 36
      let cx = 1062 - k * 4
      let hw = 62 - k * 8
      blob(((cx - hw, yy), (cx, yy - 16), (cx + hw, yy), (cx + hw - 4, yy + 28), (cx, yy + 40), (cx - hw + 4, yy + 28)), rgb("#d0b690"), edge, 1.8pt, n: 8)
    }
    // 尾叉（Caudal rami：两根细长尾棘向右下弯出）
    for (dx, dy) in ((60, 300), (110, 280)) {
      curve(((1070, 960), (1070 + dx * 0.4, 1060), (1070 + dx * 0.9, 1180), (1070 + dx, 960 + dy)), th: 6pt, col: edge, n: 10)
      curve(((1070, 960), (1070 + dx * 0.4, 1060), (1070 + dx * 0.9, 1180), (1070 + dx, 960 + dy)), th: 3.4pt, col: tanL, n: 10)
    }
  }

  // ══════════════ 分区括号（左：Prosoma / Cephalon / Thorax / Urosome / Abdomen）══════════════
  {
    // 左侧实线大括号（Prosoma, Urosome）
    let brace(x, y0, y1, cap: 18, th: 3.0pt) = {
      line(x, y0, x, y1, th: th); line(x - cap, y0, x + cap, y0, th: th); line(x - cap, y1, x + cap, y1, th: th)
    }
    brace(45, 40, 760)
    T(34, 400, [前体], size: 15pt, weight: "bold", ang: -90deg)
    brace(45, 786, 960)
    T(34, 872, [后体], size: 15pt, weight: "bold", ang: -90deg)
    // 左侧虚线细分（Cephalon / Thorax / Abdomen）
    let dbrace(x, y0, y1, cap: 14) = {
      draw.line(P(x, y0), P(x, y1), stroke: (paint: black, thickness: 2.6pt, dash: (7pt, 5pt)))
      line(x - cap, y0, x + cap, y0, th: 2.6pt); line(x - cap, y1, x + cap, y1, th: 2.6pt)
    }
    dbrace(150, 46, 470)
    T(126, 258, [头节], size: 14pt, weight: "bold", ang: -90deg)
    dbrace(150, 482, 760)
    T(126, 620, [胸部], size: 14pt, weight: "bold", ang: -90deg)
    dbrace(150, 782, 956)
    T(126, 870, [腹部], size: 14pt, weight: "bold", ang: -90deg)
  }
  // ══════════════ 分区括号（右：同上）══════════════
  {
    let brace(x, y0, y1, cap: 18, th: 3.0pt) = {
      line(x, y0, x, y1, th: th); line(x - cap, y0, x + cap, y0, th: th); line(x - cap, y1, x + cap, y1, th: th)
    }
    brace(1470, 48, 800)
    T(1444, 424, [前体], size: 15pt, weight: "bold", ang: -90deg)
    brace(1470, 830, 992)
    T(1444, 910, [后体], size: 15pt, weight: "bold", ang: -90deg)
    let dbrace(x, y0, y1, cap: 14) = {
      draw.line(P(x, y0), P(x, y1), stroke: (paint: black, thickness: 2.6pt, dash: (7pt, 5pt)))
      line(x - cap, y0, x + cap, y0, th: 2.6pt); line(x - cap, y1, x + cap, y1, th: 2.6pt)
    }
    dbrace(1322, 56, 462)
    T(1300, 258, [头节], size: 14pt, weight: "bold", ang: -90deg)
    dbrace(1322, 486, 800)
    T(1300, 646, [胸部], size: 14pt, weight: "bold", ang: -90deg)
    dbrace(1322, 826, 986)
    T(1300, 906, [腹部], size: 14pt, weight: "bold", ang: -90deg)
  }

  // ══════════════ 中央标注与引线 ══════════════
  {
    T(660, 26, [口盘], size: 14pt)
    draw.line(P(560, 26), P(400, 34), stroke: (paint: black, thickness: 1.8pt)); draw.line(P(400, 34), P(234, 54), stroke: (paint: black, thickness: 1.8pt))
    draw.circle(P(234, 54), radius: 5 * u, fill: black, stroke: none)
    draw.line(P(760, 26), P(940, 30), stroke: (paint: black, thickness: 1.8pt)); draw.line(P(940, 30), P(1074, 56), stroke: (paint: black, thickness: 1.8pt))
    draw.circle(P(1074, 56), radius: 5 * u, fill: black, stroke: none)

  T(612, 375, [胸节], size: 14pt)
    lead(548, 384, 350, 552)
    lead(676, 384, 1062, 480)

  T(566, 640, [胸足], size: 14pt)
    lead(462, 640, 318, 742)
    lead(640, 632, 962, 600)

    T(650, 1002, [尾叉], size: 14pt)
    lead(530, 1004, 318, 966)
    lead(792, 1004, 1082, 986)
  }
})
