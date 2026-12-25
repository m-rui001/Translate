// ============================================================
// 图 1.10 天文台主楼正面（历史照片矢量示意近似）
// 原图：figures/fig-1.10.jpg（1229×938 px）
// 灰调建筑立面：中央穹顶与旗杆、两翼砖石楼体、烟囱、成排窗格，
// 前景为露台、台阶、路灯与灌木。细节作示意性简化。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1229
#let PH = 938
#let W = 14.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let R(x0, y0, x1, y1, fill: none, stroke: none, r: 0) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: r * u)
#let S(col, t) = (paint: col, thickness: t)

#let ink = rgb("#2a2a2a")
// 窗格组：左上角 (x,y)，列数 n，行数 m，单格宽 w、高 h，间隙 g
#let gridwin(x, y, n, m, w, h, g, frame: rgb("#c9c9c6"), glass: rgb("#3a3a3a")) = {
  R(x - 2, y - 2, x + n * w + (n - 1) * g + 2, y + m * h + (m - 1) * g + 2, fill: frame, stroke: none)
  for i in range(n) {
    for j in range(m) {
      R(x + i * (w + g), y + j * (h + g), x + i * (w + g) + w, y + j * (h + g) + h, fill: glass, stroke: none)
    }
  }
}

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: rgb("#e9e9e8"), stroke: none)

  // ================= 两侧树木 =================
  let treeL = ((0, 360), (90, 350), (150, 400), (175, 480), (160, 560), (130, 640), (120, 740), (0, 760))
  draw.line(..treeL.map(p => P(p.at(0), p.at(1))), fill: rgb("#4f534c"), stroke: none, close: true)
  draw.circle(P(60, 470), radius: (95 * u, 90 * u), fill: rgb("#5b5f57"), stroke: none)
  let treeR = ((1229, 400), (1140, 390), (1090, 430), (1075, 510), (1090, 590), (1120, 680), (1150, 760), (1229, 760))
  draw.line(..treeR.map(p => P(p.at(0), p.at(1))), fill: rgb("#545850"), stroke: none, close: true)
  draw.circle(P(1170, 500), radius: (85 * u, 85 * u), fill: rgb("#60645c"), stroke: none)

  // ================= 后部屋顶与烟囱 =================
  // 左屋顶
  draw.line(P(150, 500), P(200, 345), P(360, 345), P(470, 460), P(470, 520), P(150, 520),
    fill: rgb("#9a9a96"), stroke: S(rgb("#6a6a66"), 1.5pt), close: true)
  // 左双烟囱
  R(180, 305, 245, 460, fill: rgb("#7c7c78"), stroke: S(rgb("#555552"), 1.5pt))
  R(262, 295, 330, 455, fill: rgb("#7c7c78"), stroke: S(rgb("#555552"), 1.5pt))
  for k in range(5) {
    R(186, 318 + k * 22, 239, 324 + k * 22, fill: rgb("#5c5c58"), stroke: none)
    R(268, 308 + k * 22, 324, 314 + k * 22, fill: rgb("#5c5c58"), stroke: none)
  }
  // 右烟囱
  R(950, 330, 1025, 570, fill: rgb("#858581"), stroke: S(rgb("#555552"), 1.5pt))
  for k in range(9) {
    R(956, 345 + k * 24, 1019, 352 + k * 24, fill: rgb("#5c5c58"), stroke: none)
  }
  // 右侧山墙
  draw.line(P(1060, 560), P(1100, 445), P(1150, 440), P(1180, 480), P(1180, 600), P(1060, 600),
    fill: rgb("#8e8e8a"), stroke: S(rgb("#5a5a57"), 1.5pt), close: true)

  // ================= 中央穹顶 =================
  // 鼓座
  R(456, 290, 770, 365, fill: rgb("#96968f"), stroke: S(rgb("#5f5f5b"), 1.8pt))
  for k in range(8) {
    let xx = 472 + k * 38
    draw.circle(P(xx, 320), radius: 11 * u, fill: rgb("#6a6a66"), stroke: S(rgb("#4a4a46"), 1.2pt))
  }
  for k in range(10) {
    R(462 + k * 31, 342, 465 + k * 31, 362, fill: rgb("#77776f"), stroke: none)
  }
  // 穹顶球面
  draw.circle(P(612, 275), radius: (152 * u, 140 * u), fill: rgb("#b9b9b4"), stroke: S(rgb("#6a6a66"), 1.8pt))
  // 穹顶肋条
  for k in range(9) {
    let t = -0.9 + k * 0.225
    let xx = 612 + t * 150
    let yy = 275 - calc.sqrt(calc.max(0, 1 - t * t)) * 135
    draw.catmull(P(608 + t * 18, yy + 2), P(xx, yy + 60), P(xx, 340), stroke: S(rgb("#8a8a85"), 2.2pt))
  }
  // 穹顶天窗开口与望远镜
  draw.line(P(585, 160), P(628, 152), P(655, 175), P(660, 290), P(590, 290),
    fill: rgb("#5c5c58"), stroke: S(rgb("#4a4a46"), 1.5pt), close: true)
  draw.line(P(603, 190), P(636, 190), P(650, 258), P(618, 262),
    fill: rgb("#a3a39e"), stroke: S(rgb("#3a3a36"), 1.5pt), close: true)
  draw.line(P(612, 195), P(640, 250), stroke: S(rgb("#d0d0cc"), 2pt))
  // 灯笼与旗杆
  R(596, 128, 632, 155, fill: rgb("#8f8f8a"), stroke: S(rgb("#555552"), 1.5pt))
  draw.line(P(614, 8), P(614, 128), stroke: S(rgb("#5a5a57"), 2pt))
  draw.line(P(614, 14), P(630, 34), P(614, 44), fill: rgb("#8a8a86"), stroke: none, close: true)
  draw.circle(P(614, 148), radius: 12 * u, fill: rgb("#b5b5b0"), stroke: S(rgb("#555552"), 1.5pt))

  // ================= 主体建筑 =================
  // 中央高层主体
  R(440, 360, 785, 800, fill: rgb("#8d8d87"), stroke: S(rgb("#5a5a56"), 1.5pt))
  // 中央小塔楼（凸出）
  R(590, 395, 762, 830, fill: rgb("#9a9a94"), stroke: S(rgb("#5a5a56"), 1.5pt))
  // 小塔楼弧形顶
  draw.line(P(598, 395), P(612, 360), P(676, 345), P(742, 360), P(756, 395),
    fill: rgb("#b2b2ad"), stroke: S(rgb("#5a5a56"), 1.5pt), close: true)
  draw.circle(P(676, 380), radius: 17 * u, fill: rgb("#6a6a66"), stroke: S(rgb("#4a4a46"), 1.5pt))
  draw.circle(P(676, 380), radius: 9 * u, fill: rgb("#b0b0aa"), stroke: none)
  // 小塔楼顶层三窗与栏杆
  gridwin(618, 440, 3, 1, 30, 46, 10)
  R(596, 498, 758, 520, fill: rgb("#7d7d78"), stroke: S(rgb("#555552"), 1.2pt))
  for k in range(12) {
    R(602 + k * 13, 498, 608 + k * 13, 520, fill: rgb("#a8a8a2"), stroke: none)
  }
  // 中央大竖窗（多格）
  gridwin(652, 560, 4, 7, 18, 22, 5, frame: rgb("#bcbcb6"), glass: rgb("#3c3c3a"))
  // 大窗上方装饰
  draw.line(P(640, 545), P(720, 536), P(730, 560), P(650, 560), fill: rgb("#7d7d78"), stroke: none, close: true)
  // 左右翼楼
  R(72, 520, 445, 860, fill: rgb("#8a8a84"), stroke: S(rgb("#5a5a56"), 1.5pt))
  R(775, 545, 1130, 860, fill: rgb("#8a8a84"), stroke: S(rgb("#5a5a56"), 1.5pt))
  // 腰线与檐口
  for (x0, x1, y) in ((72, 445, 640), (440, 785, 620), (775, 1130, 650), (72, 1130, 760)) {
    R(x0, y, x1, y + 14, fill: rgb("#a2a29c"), stroke: S(rgb("#63635f"), 1.2pt))
  }
  // 砖石水平分层带
  for k in range(5) {
    R(72, 690 + k * 30, 445, 694 + k * 30, fill: rgb("#74746f"), stroke: none)
    R(775, 700 + k * 30, 1130, 704 + k * 30, fill: rgb("#74746f"), stroke: none)
  }
  // 翼楼窗（成对高窗）
  gridwin(122, 660, 2, 2, 30, 58, 12)
  gridwin(240, 650, 2, 2, 30, 58, 12)
  gridwin(318, 645, 2, 2, 30, 58, 12)
  gridwin(846, 680, 2, 2, 32, 60, 12)
  gridwin(950, 685, 2, 2, 30, 58, 12)
  gridwin(1040, 690, 2, 2, 28, 56, 10)
  // 左侧门廊与台阶
  R(72, 680, 160, 860, fill: rgb("#9a9a94"), stroke: S(rgb("#5a5a56"), 1.5pt))
  draw.line(P(84, 700), P(110, 668), P(136, 700), P(136, 800), P(84, 800),
    fill: rgb("#3a3a38"), stroke: S(rgb("#c2c2bc"), 2pt), close: true)
  R(60, 845, 200, 860, fill: rgb("#c2c2bd"), stroke: S(rgb("#77776f"), 1pt))
  R(44, 858, 214, 874, fill: rgb("#cbcbc6"), stroke: S(rgb("#77776f"), 1pt))
  R(28, 872, 228, 888, fill: rgb("#d4d4cf"), stroke: S(rgb("#77776f"), 1pt))
  // 左翼屋顶山花与栏杆
  draw.line(P(168, 470), P(215, 410), P(300, 410), P(345, 470), P(345, 520), P(168, 520),
    fill: rgb("#a8a8a2"), stroke: S(rgb("#62625e"), 1.5pt), close: true)
  draw.line(P(180, 470), P(222, 422), P(292, 422), P(334, 470),
    fill: rgb("#8f8f89"), stroke: S(rgb("#62625e"), 1.2pt), close: true)
  R(78, 500, 150, 525, fill: rgb("#7c7c77"), stroke: S(rgb("#555552"), 1.2pt))
  for k in range(8) { R(82 + k * 8, 500, 87 + k * 8, 525, fill: rgb("#b0b0aa"), stroke: none) }

  // ================= 前景露台、路灯与灌木 =================
  draw.line(P(0, 860), P(420, 840), P(800, 855), P(1229, 870), P(1229, 938), P(0, 938),
    fill: rgb("#cfcfca"), stroke: none, close: true)
  draw.line(P(0, 880), P(400, 856), P(830, 870), P(1229, 890), stroke: S(rgb("#b4b4ae"), 1.2pt))
  // 台阶（左下）
  for k in range(6) {
    R(100 - k * 7, 870 + k * 10, 300 + k * 5, 878 + k * 10, fill: rgb("#c4c4be"), stroke: S(rgb("#8a8a84"), 1pt))
  }
  // 路灯
  draw.line(P(178, 700), P(178, 900), stroke: S(rgb("#3a3a38"), 4pt))
  draw.circle(P(178, 712), radius: 14 * u, fill: rgb("#d4d4cf"), stroke: S(rgb("#3a3a38"), 2pt))
  draw.line(P(166, 712), P(190, 712), stroke: S(rgb("#3a3a38"), 1.2pt))
  // 中央灌木
  let bush = ((380, 938), (400, 880), (450, 840), (520, 830), (580, 845), (620, 885), (660, 850),
    (720, 840), (770, 870), (800, 938))
  draw.catmull(..bush.map(p => P(p.at(0), p.at(1))), fill: rgb("#4b5048"), stroke: none, close: true)
  for k in range(40) {
    let xx = 405 + k * 9
    let yy = 860 + calc.rem(k * 37, 60)
    draw.circle(P(xx, yy), radius: (7 + calc.rem(k, 4) * 2) * u, fill: if calc.rem(k, 2) == 0 { rgb("#5c6158") } else { rgb("#3f443d") }, stroke: none)
  }
  // 右侧灌木
  let bush2 = ((960, 938), (980, 890), (1030, 860), (1090, 850), (1150, 860), (1200, 885), (1229, 920), (1229, 938))
  draw.catmull(..bush2.map(p => P(p.at(0), p.at(1))), fill: rgb("#4b5048"), stroke: none, close: true)
  // 地下入口/小门
  draw.line(P(660, 938), P(700, 885), P(790, 878), P(830, 938), fill: rgb("#77776f"), stroke: S(rgb("#4a4a46"), 1.5pt), close: true)
  R(706, 890, 786, 910, fill: rgb("#5c5c56"), stroke: S(rgb("#3f3f3b"), 1.2pt))
  // 栏杆细线
  draw.line(P(360, 850), P(620, 855), stroke: S(rgb("#6a6a66"), 1.2pt))
  for k in range(10) { draw.line(P(380 + k * 26, 850), P(380 + k * 26, 870), stroke: S(rgb("#6a6a66"), 1pt)) }
})
