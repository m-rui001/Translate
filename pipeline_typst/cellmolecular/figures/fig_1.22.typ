// =====================================================================
// 图 1.22 —— 细胞骨架元件的结构、极性与组装（CeTZ 手工重绘）
// 原图：fig_1.22.jpeg（1160×1079 px），含微管/微丝/中间丝三组示意图
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1160
#let H = 1079
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#E01515")
#let yel = rgb("#F0B400")
#let gray = rgb("#8C8C8C")
#let lgray = rgb("#B8B8B8")
#let dot(cx, cy, r, c) = draw.circle(P(cx, cy), radius: r * u, fill: c, stroke: 0.9pt)
#let heading(y, s) = draw.content(P(20, y), text(size: 12pt, weight: "bold", style: "italic", fill: ink, s), anchor: "west")
// 微丝双螺旋（两排交错灰球）
#let actin-strand(x0, x1, n) = {
  for i in range(n) {
    let t = i / (n - 1)
    let x = x0 + (x1 - x0) * t
    let y = 558 + 16 * calc.sin(t * 7)
    dot(x, y - 9, 9, gray)
    dot(x + 8, y + 9, 9, lgray)
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题
  draw.content(P(580, 42), text(size: 15pt, weight: "bold", fill: ink)[结构、极性和组装], anchor: "center")
  draw.content(P(580, 96), text(size: 15pt, weight: "bold", fill: ink)[细胞骨架元件的], anchor: "center")
  // ================= 微管 =================
  heading(160, [微管])
  // 图例
  draw.rect(P(100, 228), P(392, 372), stroke: 1pt)
  dot(128, 255, 11, white); draw.content(P(165, 255), text(size: 8.5pt, fill: ink)[一种微管蛋白], anchor: "west")
  dot(128, 302, 11, red); draw.content(P(165, 302), text(size: 8.5pt, fill: ink)[GTP结合微管蛋白], anchor: "west")
  dot(128, 347, 11, yel); draw.content(P(165, 347), text(size: 8.5pt, fill: ink)[GDP结合的微管蛋白], anchor: "west")
  // 组装反应
  dot(430, 288, 12, red)
  draw.content(P(465, 286), text(size: 17pt, weight: "bold", fill: ink)[+], anchor: "center")
  dot(500, 288, 12, white)
  draw.line(P(525, 288), P(610, 288), stroke: 1.6pt)
  draw.line(P(598, 281), P(612, 288), P(598, 295), stroke: 1.6pt)
  dot(660, 268, 12, white); dot(660, 302, 12, red)
  draw.content(P(660, 350), text(size: 9.5pt, weight: "bold", fill: ink)[异源二聚体], anchor: "center")
  draw.line(P(680, 288), P(782, 288), stroke: 1.6pt)
  draw.line(P(770, 281), P(784, 288), P(770, 295), stroke: 1.6pt)
  // 微管圆柱（13 根原纤维的圆点阵列）
  for row in range(7) {
    let y = 205 + row * 20
    for col in range(3) {
      let x = 798 + col * 20
      let c = if row < 2 { red } else if row < 4 { white } else if row < 5 { red } else { yel }
      dot(x + (if calc.even(row) { 0 } else { 4 }), y, 6, c)
    }
  }
  // 顶部加上的二聚体与箭头
  dot(815, 170, 8, red); dot(852, 170, 8, white)
  draw.content(P(833, 155), text(size: 13pt, weight: "bold", fill: ink)[+], anchor: "center")
  draw.line(P(815, 180), P(810, 200), stroke: 1.4pt); draw.line(P(806, 193), P(810, 202), P(816, 194), stroke: 1.4pt)
  draw.line(P(852, 180), P(846, 200), stroke: 1.4pt); draw.line(P(842, 193), P(846, 202), P(852, 194), stroke: 1.4pt)
  // 底部脱落二聚体
  dot(825, 385, 8, red); dot(860, 395, 8, white)
  draw.line(P(812, 350), P(820, 374), stroke: 1.4pt); draw.line(P(816, 368), P(820, 376), P(825, 369), stroke: 1.4pt)
  draw.line(P(848, 350), P(856, 384), stroke: 1.4pt); draw.line(P(852, 378), P(856, 386), P(861, 379), stroke: 1.4pt)
  draw.content(P(900, 276), text(size: 9pt, weight: "bold", fill: ink)[GTP], anchor: "center")
  draw.content(P(900, 302), text(size: 9pt, weight: "bold", fill: ink)[水解], anchor: "center")
  // 右侧电镜小图（灰阶示意）
  draw.rect(P(1020, 185), P(1085, 322), fill: rgb("#666666"), stroke: 1pt)
  for i in range(18) {
    draw.rect(P(1026 + calc.rem(i * 7, 50), 192 + calc.rem(i * 13, 120)), P(1036 + calc.rem(i * 7, 50), 200 + calc.rem(i * 13, 120)), fill: rgb("#9A9A9A"), stroke: none)
  }
  draw.circle(P(1052, 320), radius: 24 * u, fill: rgb("#444444"), stroke: 1pt)
  draw.line(P(1020, 340), P(1002, 382), stroke: 0.7pt)
  draw.line(P(1085, 340), P(1102, 382), stroke: 0.7pt)
  draw.content(P(1052, 386), text(size: 9pt, weight: "bold", fill: ink)[25 nm], anchor: "center")
  // ================= 微丝 =================
  heading(405, [微丝])
  draw.content(P(270, 470), text(size: 9.5pt, weight: "bold", fill: ink)[组装], anchor: "center")
  draw.content(P(270, 498), text(size: 9.5pt, weight: "bold", fill: ink)[(+)端], anchor: "center")
  // G-actin 单体
  dot(125, 505, 12, gray); dot(188, 496, 12, gray); dot(140, 556, 12, gray); dot(192, 572, 12, gray)
  // 组装箭头
  draw.line(P(215, 530), P(315, 562), stroke: 1.6pt); draw.line(P(301, 554), P(317, 562), P(303, 570), stroke: 1.6pt)
  draw.line(P(228, 590), P(315, 592), stroke: 1.6pt); draw.line(P(303, 585), P(317, 592), P(303, 599), stroke: 1.6pt)
  // F-actin
  actin-strand(335, 780, 30)
  draw.content(P(560, 665), text(size: 10pt, weight: "bold", style: "italic", fill: ink)[F-肌动蛋白], anchor: "center")
  draw.content(P(560, 700), text(size: 10pt, weight: "bold", fill: ink)[（丝状肌动蛋白）], anchor: "center")
  // 解聚
  draw.content(P(820, 470), text(size: 9.5pt, weight: "bold", fill: ink)[解体], anchor: "center")
  draw.content(P(820, 498), text(size: 9.5pt, weight: "bold", fill: ink)[(-) 端], anchor: "center")
  draw.line(P(785, 560), P(870, 544), stroke: 1.6pt); draw.line(P(856, 538), P(872, 544), P(860, 553), stroke: 1.6pt)
  draw.line(P(785, 592), P(880, 606), stroke: 1.6pt); draw.line(P(866, 600), P(882, 606), P(868, 614), stroke: 1.6pt)
  dot(920, 552, 12, gray); dot(942, 602, 12, gray)
  // 左侧说明
  draw.content(P(70, 675), text(size: 9.5pt, weight: "bold", style: "italic", fill: ink)[G-肌动蛋白单体], anchor: "west")
  draw.content(P(70, 705), text(size: 9.5pt, weight: "bold", fill: ink)[已标记为脉冲-], anchor: "west")
  draw.content(P(70, 735), text(size: 9.5pt, weight: "bold", fill: ink)[示踪实验], anchor: "west")
  // 右侧电镜（绿色条带示意）
  draw.rect(P(1068, 518), P(1160, 626), fill: rgb("#4E7C1A"), stroke: 1pt)
  draw.rect(P(1075, 555), P(1158, 568), fill: rgb("#8BC34A"), stroke: none)
  draw.line(P(978, 565), P(1060, 565), stroke: 1.2pt)
  draw.line(P(978, 592), P(1060, 592), stroke: 1.2pt)
  draw.content(P(1020, 635), text(size: 9.5pt, weight: "bold", fill: ink)[7 nm], anchor: "center")
  // ================= 中间丝 =================
  heading(770, [中间丝（IFs）])
  // 单体（两条反向平行的波浪链）
  for k in range(2) {
    let y0 = 845 + k * 58
    let pts = range(24).map(i => (60 + i * 7.2, y0 + 6 * calc.sin(i * 1.4)))
    for i in range(23) {
      draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: 1.1pt)
    }
  }
  draw.content(P(52, 832), text(size: 7.5pt, fill: ink)[NH#sub[2]], anchor: "east")
  draw.content(P(232, 832), text(size: 7.5pt, fill: ink)[COOH], anchor: "west")
  draw.content(P(52, 892), text(size: 7.5pt, fill: ink)[COOH], anchor: "east")
  draw.content(P(232, 892), text(size: 7.5pt, fill: ink)[NH#sub[2]], anchor: "west")
  draw.content(P(145, 945), text(size: 9pt, weight: "bold", fill: ink)[单体], anchor: "center")
  // 二聚体（两条交错波浪链）
  for k in range(2) {
    let y0 = 852 + k * 6
    let pts = range(20).map(i => (262 + i * 10, y0 - 12 + k * 20 + 5 * calc.sin(i * 1.1 + k)))
    for i in range(19) {
      draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: 1.1pt)
    }
  }
  draw.content(P(250, 832), text(size: 7.5pt, fill: ink)[COOH], anchor: "west")
  draw.content(P(478, 832), text(size: 7.5pt, fill: ink)[NH#sub[2]], anchor: "east")
  draw.content(P(360, 945), text(size: 9pt, weight: "bold", fill: ink)[二聚体], anchor: "center")
  // 四聚体
  draw.bezier(P(505, 870), P(560, 850), P(620, 900), P(680, 880), stroke: 1.2pt)
  draw.bezier(P(505, 895), P(560, 875), P(620, 925), P(680, 905), stroke: 1.2pt)
  draw.bezier(P(535, 855), P(570, 885), P(590, 855), P(630, 885), stroke: 1.2pt)
  draw.content(P(590, 940), text(size: 9pt, weight: "bold", fill: ink)[四聚体], anchor: "center")
  // 强绳状束（IF）
  draw.content(P(900, 775), text(size: 9.5pt, weight: "bold", fill: ink)[坚韧的绳索-], anchor: "center")
  draw.content(P(900, 805), text(size: 9.5pt, weight: "bold", fill: ink)[像束状], anchor: "center")
  for k in range(2) {
    let y0 = 856 + k * 10
    for i in range(14) {
      let x0 = 720 + i * 17
      draw.bezier(P(x0, y0), P(x0 + 10, y0 - 18), P(x0 + 22, y0 + 18), P(x0 + 34, y0), stroke: 1pt)
    }
  }
  draw.content(P(760, 930), text(size: 8.5pt, weight: "bold", fill: ink)[IF], anchor: "center")
  // 右侧电镜金棕色小图
  draw.line(P(970, 850), P(1048, 828), stroke: 1.2pt)
  draw.line(P(970, 895), P(1048, 890), stroke: 1.2pt)
  draw.rect(P(1050, 838), P(1140, 888), fill: rgb("#B8860B"), stroke: 1pt)
  for i in range(30) {
    draw.circle(P(1054 + calc.rem(i * 17, 82), 842 + calc.rem(i * 11, 42)), radius: 2 * u, fill: rgb("#E8C25A"), stroke: none)
  }
  draw.content(P(1080, 912), text(size: 9pt, weight: "bold", fill: ink)[10nm], anchor: "center")
})
