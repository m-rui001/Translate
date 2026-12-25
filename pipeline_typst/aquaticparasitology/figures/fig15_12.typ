// =====================================================================
// 图 15.12 —— 海豹虱（Echinophthirius horridus）成虫背面观（显微照片）
// 原图：figures/fig15_12.jpg（810 × 880 px）
// 结构：头部中央具一对分节触角；胸部具 3 对粗壮分节附肢，
//       末端为深褐色弯爪；腹部愈合成盾形，边缘密生尖刺，
//       背面从中央向四周辐射排列多行深褐色小刺（spines/spinules），
//       体中部偏淡（奶油色高光），周缘及后缘呈深褐色。
// 左下角有一根竖直黑色比例尺（原图无文字标注）。
// 照片以矢量轮廓、辐射刺列与附肢结构示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 810
#let H = 880
#let u = 10.0 / W
#let S(x) = x * u * 1cm
#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: S(28), lang: "en")
#let P(x, y) = (x * u, -y * u)

// 平滑闭合轮廓（Catmull-Rom → 三次贝塞尔）
#let blob(pts) = {
  let n = pts.len()
  let cmds = (("M", P(pts.at(0).at(0), pts.at(0).at(1))),)
  for i in range(0, n) {
    let p0 = pts.at(calc.rem(i - 1 + n, n))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, n))
    let p3 = pts.at(calc.rem(i + 2, n))
    let c1 = (p1.at(0) + (p2.at(0) - p0.at(0)) / 6, p1.at(1) + (p2.at(1) - p0.at(1)) / 6)
    let c2 = (p2.at(0) - (p3.at(0) - p1.at(0)) / 6, p2.at(1) - (p3.at(1) - p1.at(1)) / 6)
    cmds.push(("C", P(c1.at(0), c1.at(1)), P(c2.at(0), c2.at(1)), P(p2.at(0), p2.at(1))))
  }
  cmds.push(("Z",))
  cmds
}
#let shape(pts, fill: none, stroke: none) = draw.svg-path(..blob(pts), fill: fill, stroke: stroke)

// 以 (cx, cy) 为椭圆中心画弧（CeTZ 的 arc 参数 position 是弧起点，需换算）
#let arc-at(cx, cy, rx, ry, a0, a1, th: 2, col: black) = {
  let p0 = (cx + rx * calc.cos(a0 * 1deg), cy - ry * calc.sin(a0 * 1deg))
  draw.arc(P(p0.at(0), p0.at(1)), start: a0 * 1deg, stop: a1 * 1deg,
           radius: (S(rx), S(ry)), stroke: (paint: col, thickness: th))
}

// 腹盾轮廓（顺时针，从顶部中点出发）
#let shield = (
  (410, 236), (462, 242), (510, 266), (552, 300), (600, 330), (650, 352),
  (700, 386), (742, 432), (764, 482), (786, 540), (800, 600), (798, 660),
  (786, 716), (762, 770), (730, 812), (690, 840), (642, 854), (590, 862),
  (536, 872), (486, 868), (440, 852), (392, 840), (342, 830), (292, 818),
  (244, 798), (204, 766), (174, 724), (152, 676), (140, 624), (134, 574),
  (140, 520), (156, 470), (178, 420), (208, 382), (248, 356), (286, 330),
  (318, 300), (346, 270), (378, 248),
)
// 盾缘参数点（椭圆近似，用于生成边缘尖刺）：t 为屏幕角度（y 向下为正）
#let rim(t) = {
  let cx = 470; let cy = 588
  let rx = 334; let ry = 282
  (cx + rx * calc.cos(t * 1deg) * (1 - 0.10 * calc.max(0, -calc.sin(t * 1deg))),
   cy + ry * calc.sin(t * 1deg))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 胸部（头与腹盾之间的过渡，腿基部所在） ============
  shape(((360, 30), (400, 14), (440, 16), (470, 44), (486, 96), (512, 150),
         (548, 200), (576, 258), (600, 320), (320, 320), (338, 258), (352, 204),
         (362, 150), (356, 98)), fill: rgb("#b9704c"), stroke: S(1.6) + rgb("#7a3e28"))
  // 胸区中沟与两侧浅色区
  draw.line(P(448, 40), P(446, 130), P(450, 240), stroke: (paint: rgb("#8a4a30"), thickness: S(6)))
  draw.circle(P(412, 150), radius: (S(26), S(30)), fill: rgb("#cf9066"), stroke: none)
  draw.circle(P(492, 156), radius: (S(26), S(30)), fill: rgb("#cf9066"), stroke: none)

  // ============ 腹盾底色（边缘深褐，中央浅） ============
  shape(shield, fill: rgb("#b9704c"), stroke: S(1.6) + rgb("#7a3e28"))
  shape(((420, 268), (500, 286), (560, 330), (640, 372), (700, 424), (730, 482),
         (748, 550), (752, 620), (738, 680), (710, 730), (670, 770), (620, 796),
         (560, 810), (500, 812), (440, 800), (386, 782), (334, 758), (288, 726),
         (252, 686), (228, 640), (214, 590), (216, 536), (232, 486), (258, 444),
         (292, 408), (330, 376), (366, 340), (392, 300)), fill: rgb("#d59a70"), stroke: none)
  // 中央奶油色高光
  shape(((430, 470), (500, 470), (560, 500), (590, 560), (596, 630), (570, 700),
         (520, 748), (466, 760), (416, 748), (372, 714), (346, 660), (344, 590),
         (368, 524), (396, 486)), fill: rgb("#e9c6a2"), stroke: none)
  // 周缘深褐色带（沿轮廓内侧的宽弧：左、右、底部）
  arc-at(470, 588, 306, 260, 150, 250, th: S(30), col: rgb("#8a4a30"))
  arc-at(470, 588, 308, 264, 250, 290, th: S(34), col: rgb("#7c4028"))
  arc-at(470, 588, 308, 264, 290, 390, th: S(30), col: rgb("#8a4a30"))
  // 后缘更深的褐色褶
  shape(((330, 768), (400, 792), (470, 802), (540, 796), (606, 774), (650, 748),
         (642, 786), (590, 818), (530, 838), (466, 842), (404, 828), (352, 806)), fill: rgb("#6e3622"), stroke: none)

  // ============ 背部辐射排列的小刺列 ============
  let sp = rgb("#7a3a22")
  for a in range(8, 173, step: 7) {
    for r in range(46, 300, step: 16) {
      let ar = a * 1deg
      let sx = 448 + r * 1.14 * calc.cos(ar)
      let sy = 404 + r * 1.34 * calc.sin(ar)
      let inside = (sx - 470) * (sx - 470) / (304 * 304) + (sy - 588) * (sy - 588) / (264 * 264) < 1.0 and sy > 300
      if inside {
        let dx = 7.0 * calc.cos(ar)
        let dy = 9.0 * calc.sin(ar)
        draw.line(P(sx - dx * 0.4, sy - dy * 0.4), P(sx + dx, sy + dy),
                  stroke: (paint: sp, thickness: S(3.2)))
      }
    }
  }
  // 胸区（腿基部之间）的横向小刺列
  for k in range(0, 6) {
    let yy = 166 + k * 14
    for j in range(0, 9) {
      let xx = 350 + j * 15 + calc.rem(k, 2) * 7
      draw.line(P(xx, yy), P(xx + 3, yy + 8), stroke: (paint: rgb("#7a3a22"), thickness: S(2.8)))
    }
  }
  // 后缘附近的深色短刺群
  for k in range(0, 14) {
    let xx = 320 + k * 22
    for j in range(0, 3) {
      let yy = 780 + j * 12 + 4 * calc.sin(k * 2deg)
      draw.line(P(xx, yy), P(xx + 2, yy + 9), stroke: (paint: rgb("#5a2a18"), thickness: S(3)))
    }
  }

  // ============ 盾缘尖刺（沿体缘向外伸出的小三角刺） ============
  for t in range(300, 600, step: 3) {
    let a = rim(t)
    let a2 = rim(t + 1)
    let dx = a2.at(0) - a.at(0)
    let dy = a2.at(1) - a.at(1)
    let L = calc.sqrt(dx * dx + dy * dy)
    let nx = dy / L
    let ny = -dx / L
    let base1 = (a.at(0) - dx / L * 8, a.at(1) - dy / L * 8)
    let base2 = (a.at(0) + dx / L * 8, a.at(1) + dy / L * 8)
    let tip = (a.at(0) + nx * 24, a.at(1) + ny * 24)
    draw.line(P(base1.at(0), base1.at(1)), P(tip.at(0), tip.at(1)), P(base2.at(0), base2.at(1)),
              close: true, fill: rgb("#9a4e30"), stroke: (paint: rgb("#6e3622"), thickness: S(1.2)))
  }
  // 底缘细短尖刺
  for k in range(0, 30) {
    let xx = 300 + k * 11
    let yy = 815 + 22 * calc.sin((xx - 300) / 330 * 180deg)
    draw.line(P(xx, yy - 6), P(xx + 3, yy + 10), stroke: (paint: rgb("#7a3a22"), thickness: S(4)))
  }

  // ============ 头部与触角 ============
  // 头部中央隆起（与胸部相连）
  shape(((378, 2), (420, 4), (448, 16), (464, 42), (468, 76), (458, 102),
         (432, 114), (400, 110), (374, 96), (358, 70), (356, 40), (364, 14)),
        fill: rgb("#b76f4a"), stroke: S(1.6) + rgb("#7a3e28"))
  // 头顶中央深色纵沟
  draw.line(P(410, 6), P(408, 52), P(414, 98), stroke: (paint: rgb("#7a3a22"), thickness: S(8)))
  // 左触角（由内向外 6 节，末端小）
  for k in range(0, 6) {
    let cx = 354 - k * 14
    let cy = 56 + 4 * calc.sin(k * 1.1)
    let r = 15 - k * 1.6
    draw.circle(P(cx, cy), radius: (S(r), S(r * 0.82)), fill: rgb("#a85e3c"), stroke: S(1.4) + rgb("#6e3622"))
    draw.circle(P(cx - 3, cy - 3), radius: (S(r * 0.35), S(r * 0.28)), fill: rgb("#d59a70"), stroke: none)
  }
  // 右触角
  for k in range(0, 6) {
    let cx = 470 + k * 22
    let cy = 58 + 6 * calc.sin(k * 1.3)
    let r = 15 - k * 1.4
    draw.circle(P(cx, cy), radius: (S(r), S(r * 0.82)), fill: rgb("#a85e3c"), stroke: S(1.4) + rgb("#6e3622"))
    draw.circle(P(cx - 3, cy - 3), radius: (S(r * 0.35), S(r * 0.28)), fill: rgb("#d59a70"), stroke: none)
  }

  // ============ 三对胸足（分节，末端深褐色弯爪） ============
  // 每足：基节（近体，圆鼓）→ 腿节（粗短）→ 浅色关节环 → 胫节 → 掌节 → 深褐弯爪
  let leg(baseX, baseY, dir, clawX, clawY, scale: 1.0) = {
    let seg(x0, y0, x1, y1, w) = {
      draw.line(P(x0, y0), P(x1, y1), stroke: (paint: rgb("#8a4a30"), thickness: S(w)))
      draw.line(P(x0, y0 - 4), P(x1, y1 - 4), stroke: (paint: rgb("#c9885e"), thickness: S(w * 0.40)))
    }
    // 基节（近体，圆鼓，位于胸区表面）
    draw.circle(P(baseX, baseY), radius: (S(28 * scale), S(24 * scale)), fill: rgb("#b56a44"), stroke: S(1.6) + rgb("#6e3622"))
    draw.circle(P(baseX - 3, baseY - 4), radius: (S(13 * scale), S(10 * scale)), fill: rgb("#d59a70"), stroke: none)
    // 腿节（内段，粗壮）
    let mx = baseX + dir * 40 * scale
    seg(baseX, baseY, mx, baseY - 2, 42 * scale)
    // 关节环（浅色）
    draw.circle(P(mx, baseY - 2), radius: (S(11 * scale), S(20 * scale)), fill: rgb("#e3b792"), stroke: S(1.2) + rgb("#8a4a30"))
    // 胫节（外段，略收窄）
    let nx = baseX + dir * 82 * scale
    seg(mx, baseY - 2, nx, baseY + 2, 32 * scale)
    // 掌节（浅色环）
    draw.circle(P(nx, baseY + 2), radius: (S(12 * scale), S(18 * scale)), fill: rgb("#e3b792"), stroke: S(1.2) + rgb("#8a4a30"))
    // 末端弯爪：深褐近黑，扁长，尖端略向下弯
    let p = ((nx, baseY - 12 * scale), (nx + dir * 22 * scale, baseY - 14 * scale),
             (clawX - dir * 18 * scale, clawY - 14 * scale), (clawX, clawY - 8 * scale),
             (clawX + dir * 2 * scale, clawY + 4 * scale), (clawX - dir * 10 * scale, clawY + 12 * scale),
             (clawX - dir * 44 * scale, clawY + 16 * scale), (nx + dir * 16 * scale, baseY + 16 * scale))
    shape(p, fill: rgb("#2e1a12"), stroke: S(1.2) + rgb("#1a0e08"))
    draw.line(P(nx + dir * 26 * scale, baseY + 2), P(clawX - dir * 22 * scale, clawY),
              stroke: (paint: rgb("#7a4a36"), thickness: S(4 * scale)))
    draw.circle(P(clawX - dir * 26 * scale, clawY - 4 * scale), radius: (S(5 * scale), S(4 * scale)), fill: rgb("#b97850"), stroke: none)
  }
  // 第一对足（前，较短）
  leg(336, 150, -1, 190, 128, scale: 0.95)
  leg(548, 150, 1, 748, 130, scale: 1.05)
  // 第二对足（中）
  leg(320, 232, -1, 158, 220, scale: 1.05)
  leg(560, 232, 1, 776, 218, scale: 1.08)
  // 第三对足（后，最长）
  leg(304, 326, -1, 134, 334, scale: 1.0)
  leg(582, 324, 1, 790, 336, scale: 1.05)

  // ============ 比例尺（左下角竖直黑条） ============
  draw.rect(P(2, 656), P(14, 862), fill: black, stroke: none)
  draw.rect(P(0, 650), P(2, 866), fill: rgb("#f2f2f2"), stroke: none)
})
