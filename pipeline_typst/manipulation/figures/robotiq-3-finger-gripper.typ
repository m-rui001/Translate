// =====================================================================
// 插图 robotiq-3-finger-gripper —— Robotiq 三指自适应夹爪产品照
// 原图：figures/robotiq-3-finger-gripper.jpeg（405×543 px，白底）
// 语义：黑色三指夹爪（左侧长指、中间与右侧短指，指尖银灰色），底座
//   印有 ROBOTIQ 白色标识；左下/下部有 COM 与 PWR 圆形接口；底部阴影。
//   简化矢量示意，保留品牌文字与接口标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 405
#let H = 543
#let u = 11.0 / W
#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#1b1c1e")
#let gray = rgb("#3c3e42")
#let silverc = rgb("#b9bec3")

#let poly(pts, fill: none, s: (paint: ink, thickness: 1.1pt)) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)
#let txt(x, y, body, size: 8pt, fill: ink, weight: "regular", anchor: "center") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Arial", "Noto Sans SC"), size: size, fill: fill, weight: weight, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 底部阴影
  draw.circle(P(225, 520), radius: (150 * u, 18 * u), fill: rgb("#e0e0e0"), stroke: none)

  // ---------- 底座主体（黑色圆角壳体） ----------
  draw.line(P(28, 340), P(45, 300), P(120, 280), P(300, 280), P(375, 310), P(388, 400), P(360, 470), P(300, 505), P(110, 505), P(45, 470), P(25, 400), close: true, fill: ink, stroke: (paint: ink, thickness: 1.4pt))
  // 底座高光面
  draw.line(P(48, 330), P(120, 300), P(270, 300), P(340, 330), P(330, 390), P(180, 400), P(70, 380), close: true, fill: gray, stroke: none)

  // ---------- 左侧长指（两节 + 银灰指尖） ----------
  // 第一节
  draw.line(P(48, 290), P(38, 170), P(62, 130), P(108, 130), P(128, 170), P(135, 290), close: true, fill: ink, stroke: (paint: ink, thickness: 1.2pt))
  // 第二节
  draw.line(P(40, 150), P(32, 70), P(58, 42), P(112, 40), P(138, 68), P(132, 150), close: true, fill: ink, stroke: (paint: ink, thickness: 1.2pt))
  // 银灰指尖
  poly(((42, 52), (38, 20), (62, 8), (108, 6), (134, 22), (132, 58)), fill: silverc, s: (paint: gray, thickness: 1.0pt))
  // 关节轴白点
  draw.circle(P(84, 140), radius: 11 * u, fill: rgb("#d9dde0"), stroke: (paint: rgb("#888"), thickness: 1pt))
  draw.circle(P(84, 68), radius: 8 * u, fill: rgb("#d9dde0"), stroke: none)

  // ---------- 中间短指 ----------
  draw.line(P(205, 300), P(200, 190), P(222, 160), P(270, 158), P(292, 190), P(286, 300), close: true, fill: ink, stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(203, 175), P(208, 105), P(230, 78), P(272, 78), P(294, 102), P(292, 175), close: true, fill: ink, stroke: (paint: ink, thickness: 1.2pt))
  poly(((206, 106), (208, 84), (230, 70), (272, 70), (292, 88), (290, 110)), fill: silverc, s: (paint: gray, thickness: 1.0pt))
  draw.circle(P(246, 178), radius: 8 * u, fill: rgb("#d9dde0"), stroke: none)

  // ---------- 右侧短指 ----------
  draw.line(P(322, 300), P(316, 170), P(338, 140), P(388, 140), P(398, 172), P(398, 300), close: true, fill: ink, stroke: (paint: ink, thickness: 1.2pt))
  draw.line(P(320, 155), P(326, 82), P(348, 54), P(382, 54), P(400, 80), P(400, 155), close: true, fill: ink, stroke: (paint: ink, thickness: 1.2pt))
  poly(((328, 84), (332, 60), (350, 48), (382, 48), (398, 64), (398, 86)), fill: silverc, s: (paint: gray, thickness: 1.0pt))
  draw.circle(P(360, 158), radius: 8 * u, fill: rgb("#d9dde0"), stroke: none)
  // 指节小孔
  for (ax, ay) in ((70, 210), (98, 210), (230, 225), (265, 225), (345, 210), (380, 210)) {
    draw.circle(P(ax, ay), radius: 3.5 * u, fill: rgb("#8a9096"), stroke: none)
  }

  // ---------- ROBOTIQ 标识 ----------
  // 两个白色方块组成的图形标
  draw.rect(P(58, 340), P(72, 354), fill: white, stroke: none)
  draw.rect(P(76, 340), P(90, 354), fill: white, stroke: none)
  draw.rect(P(58, 358), P(72, 368), fill: white, stroke: none)
  txt(165, 362, [ROBOTIQ], size: 13pt, fill: white, weight: "bold")

  // ---------- 接口：COM / PWR ----------
  // COM 圆口（左下）
  draw.circle(P(72, 425), radius: 20 * u, fill: rgb("#2b2e32"), stroke: (paint: rgb("#a8adb2"), thickness: 2pt))
  draw.circle(P(72, 425), radius: 12 * u, fill: rgb("#0e1012"), stroke: none)
  draw.circle(P(68, 421), radius: 4 * u, fill: silverc, stroke: none)
  txt(55, 402, [COM], size: 7pt, fill: white)
  // PWR 银色圆柱口（右下）
  draw.rect(P(158, 438), P(232, 482), fill: silverc, stroke: (paint: gray, thickness: 1.2pt))
  draw.circle(P(204, 460), radius: 20 * u, fill: silverc, stroke: (paint: gray, thickness: 1.4pt))
  draw.circle(P(204, 460), radius: 11 * u, fill: rgb("#6a6f74"), stroke: none)
  draw.circle(P(204, 460), radius: 4 * u, fill: rgb("#1c1e20"), stroke: none)
  txt(240, 438, [PWR], size: 7pt, fill: white)
  // 底部小螺丝孔
  for sx in (120, 145, 170) {
    draw.circle(P(sx, 488), radius: 3 * u, fill: rgb("#8a9096"), stroke: none)
  }
})
