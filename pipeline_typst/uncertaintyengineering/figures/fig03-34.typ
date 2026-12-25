// =====================================================================
// 图 3.34 —— 六足并联机器人/运动平台：左 CAD 示意（1500 mm）与右整机（6000 mm）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-34.png（997×708 px）
// 画面：左图运动平台标注 上丝杠驱动、偏心驱动、z_su、z_sl、φ_ecc,i、
// 俯仰 θ_x、滚转 θ_y，标尺 1500 mm；
// 右图整机标注 上丝杠驱动、偏心驱动、z_su、z_sl、下丝杠驱动、滑块、轴承，
// 标尺 6000 mm，旁有人形比例示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm, height: 708 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#d2d2d2")
#let g2 = rgb("#b0b0b0")

// 支腿连杆（折线）
#let legs(pts) = {
  for p in pts {
    draw.line(P(p.at(0), p.at(1)), P(p.at(2), p.at(3)), P(p.at(4), p.at(5)), stroke: 1.1pt + ink)
  }
}

#canvas({
  draw.rect(P(0, 0), P(997, 708), fill: white, stroke: none)

  // ================= 左：运动平台 CAD =================
  // 底座
  draw.rect(P(50, 590), P(360, 650), fill: g1, stroke: 1.2pt + ink)
  // 立柱
  draw.rect(P(240, 300), P(285, 590), fill: g1, stroke: 1.1pt + ink)
  draw.rect(P(75, 180), P(120, 590), fill: g1, stroke: 1.1pt + ink)
  // 上平台
  draw.rect(P(80, 140), P(300, 180), fill: g2, stroke: 1.2pt + ink)
  // 中部平台
  draw.rect(P(210, 300), P(310, 340), fill: g2, stroke: 1.1pt + ink)
  // 丝杠
  draw.line(P(262, 180), P(262, 300), stroke: 1.0pt + ink)
  draw.line(P(262, 340), P(262, 590), stroke: 1.0pt + ink)
  // 偏心驱动连杆
  legs(((120, 240, 180, 260, 240, 240), (180, 260, 220, 320, 262, 300)))
  // 支杆
  draw.line(P(290, 320), P(340, 380), stroke: 1.0pt + ink)
  draw.line(P(340, 380), P(370, 420), stroke: 1.0pt + ink)
  // 标注
  draw.content(P(190, 70), text(size: 12pt)[上], anchor: "center")
  draw.content(P(190, 100), text(size: 8pt)[丝杠驱动], anchor: "center")
  draw.line(P(190, 110), P(262, 175), stroke: 0.8pt + ink)
  draw.content(P(110, 330), text(size: 8pt)[偏心], anchor: "center")
  draw.content(P(110, 355), text(size: 8pt)[驱动], anchor: "center")
  draw.content(P(260, 245), text(size: 8pt)[$z_("su")$], anchor: "center")
  draw.content(P(260, 420), text(size: 8pt)[$z_("sl")$], anchor: "center")
  draw.content(P(385, 385), text(size: 8pt)[$phi_("ecc", i)$], anchor: "center")
  // 俯仰/滚转
  draw.line(P(170, 520), P(300, 520), stroke: 1.0pt + ink)
  draw.content(P(230, 505), text(size: 8pt)[俯仰 $theta_x$], anchor: "center")
  draw.line(P(170, 560), P(300, 560), stroke: 1.0pt + ink)
  draw.content(P(230, 585), text(size: 8pt)[滚转 $theta_y$], anchor: "center")
  // 标尺 1500 mm
  draw.line(P(25, 140), P(25, 650), stroke: 0.9pt + ink)
  draw.line(P(18, 140), P(32, 140), stroke: 0.8pt + ink)
  draw.line(P(18, 650), P(32, 650), stroke: 0.8pt + ink)
  draw.content(P(12, 400), text(size: 8pt, rotate(-90deg, reflow: true)[1500 mm]), anchor: "center")

  // ================= 右：整机示意 =================
  // 主框架（六边形外轮廓）
  draw.line(P(520, 120), P(790, 90), P(900, 160), P(910, 430), P(780, 470),
            P(650, 440), P(560, 360), P(520, 220), close: true, stroke: 1.2pt + ink)
  // 内部机架
  draw.rect(P(650, 100), P(830, 430), fill: rgb("#f4f4f4"), stroke: 1.0pt + ink)
  // 顶部驱动电机
  draw.rect(P(700, 20), P(760, 90), fill: g2, stroke: 1.1pt + ink)
  for i in range(3) {
    draw.line(P(760, 40 + i * 14), P(830, 55 + i * 14), stroke: 0.9pt + ink)
  }
  // 中央丝杠
  draw.line(P(735, 90), P(735, 430), stroke: 1.1pt + ink)
  // 右侧驱动电机/减速器
  draw.circle(P(820, 170), radius: 28 * u, fill: g2, stroke: 1.1pt + ink)
  draw.circle(P(820, 170), radius: 12 * u, fill: white, stroke: 0.9pt + ink)
  // 偏心连杆
  legs(((690, 120, 650, 200, 700, 230), (700, 230, 690, 170, 735, 160)))
  // 平台横梁
  draw.rect(P(620, 400), P(830, 440), fill: g1, stroke: 1.1pt + ink)
  // 下部滑块/轴承
  draw.rect(P(630, 440), P(660, 470), fill: g2, stroke: 1.0pt + ink)
  draw.rect(P(790, 440), P(820, 470), fill: g2, stroke: 1.0pt + ink)
  // 支腿/底盘
  draw.line(P(600, 470), P(570, 620), stroke: 1.2pt + ink)
  draw.line(P(800, 470), P(840, 620), stroke: 1.2pt + ink)
  draw.line(P(560, 640), P(850, 640), stroke: 1.2pt + ink)
  draw.line(P(570, 620), P(600, 640), P(630, 620), stroke: 1.0pt + ink)
  // 人形比例
  draw.circle(P(880, 500), radius: 10 * u, stroke: 1.0pt + ink)
  draw.line(P(880, 510), P(880, 580), stroke: 1.2pt + ink)
  draw.line(P(880, 530), P(862, 560), stroke: 1.0pt + ink)
  draw.line(P(880, 530), P(898, 560), stroke: 1.0pt + ink)
  draw.line(P(880, 580), P(866, 625), stroke: 1.0pt + ink)
  draw.line(P(880, 580), P(894, 625), stroke: 1.0pt + ink)

  // 右侧整机标注
  draw.content(P(640, 36), text(size: 12pt)[上], anchor: "center")
  draw.content(P(640, 68), text(size: 8pt)[丝杠驱动], anchor: "center")
  draw.line(P(655, 72), P(700, 90), stroke: 0.8pt + ink)
  draw.content(P(485, 215), text(size: 8pt)[偏心], anchor: "center")
  draw.content(P(485, 240), text(size: 8pt)[驱动], anchor: "center")
  draw.content(P(770, 200), text(size: 8pt)[$z_("su")$], anchor: "center")
  draw.content(P(770, 330), text(size: 8pt)[$z_("sl")$], anchor: "center")
  draw.content(P(700, 600), text(size: 12pt)[下], anchor: "center")
  draw.content(P(700, 630), text(size: 8pt)[丝杠驱动], anchor: "center")
  draw.line(P(700, 580), P(650, 460), stroke: 0.8pt + ink)
  draw.content(P(590, 510), text(size: 8pt)[滑块], anchor: "center")
  draw.content(P(590, 538), text(size: 8pt)[轴承], anchor: "center")
  draw.line(P(615, 515), P(640, 465), stroke: 0.8pt + ink)
  // 标尺 6000 mm
  draw.line(P(960, 80), P(960, 640), stroke: 0.9pt + ink)
  draw.line(P(953, 80), P(967, 80), stroke: 0.8pt + ink)
  draw.line(P(953, 640), P(967, 640), stroke: 0.8pt + ink)
  draw.content(P(950, 360), text(size: 8pt, rotate(-90deg, reflow: true)[6000 mm]), anchor: "center")
})
