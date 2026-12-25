// =====================================================================
// 图 7.40 —— 陶器与陶片组合（1–10）
// 原图：figures/fig_7.40.jpg（1025×412）
// 说明：上排 1–4 为照片线描矢量示意（红褐/灰陶残器），5 为完整大罐的
//       半剖线图（左半绘黑带、三角与网格纹，右半为黑色剖面）；下排 6–10
//       为小杯、小罐、两件灰绿陶片与一件粉色浅大盘（照片示意）。
//       各件下附比例尺：1、5、10 为 0–10 cm，2、4、6–9 为 0–5 cm。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1025
#let H = 412
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

#let ink = rgb("#181818")
#let ln = (paint: ink, thickness: 0.8pt)
#let med = (paint: ink, thickness: 1.4pt)
#let clay = rgb("#b98a60")
#let clayd = rgb("#8a5e38")
#let greyc = rgb("#a8a692")
#let pink = rgb("#d8b4b0")

#let lab(x, y, s) = draw.content(P(x, y), text(size: 9.5pt)[#s], anchor: "center")
// 比例尺（0–5 或 0–10 cm），n 段
#let sbar(x0, x1, y, label: "10 cm", n: 5) = {
  draw.line(P(x0, y), P(x1, y), stroke: (paint: ink, thickness: 1pt))
  for k in range(n + 1) {
    let xx = x0 + (x1 - x0) * k / n
    draw.line(P(xx, y - 5), P(xx, y + 5), stroke: (paint: ink, thickness: 0.8pt))
  }
  draw.content(P(x1 + 8, y), text(size: 8pt)[#label], anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 1：残破红陶碗（照片示意） =================
  // 碗体：左半缺失，露出断面；右半完整
  let b1 = ((18, 44), (46, 32), (60, 60), (58, 104), (72, 130), (96, 146), (82, 156),
    (56, 154), (40, 136), (28, 104), (24, 68))
  draw.line(..b1.map(p => P(p.at(0), p.at(1))), close: true, fill: clay, stroke: rgb("#5a3e24"))
  // 内壁（浅色）
  draw.line(P(46, 36), P(60, 64), P(60, 100), P(74, 128), P(92, 140), P(74, 110), P(66, 70), close: true,
    fill: rgb("#d8b490"), stroke: none)
  // 断面与裂纹
  draw.line(P(18, 44), P(28, 70), P(32, 108), P(48, 142), stroke: (paint: rgb("#4a3220"), thickness: 2pt))
  draw.line(P(64, 74), P(88, 96), P(82, 128), stroke: (paint: rgb("#5a3e24"), thickness: 1.4pt))
  draw.line(P(50, 80), P(66, 118), stroke: (paint: rgb("#5a3e24"), thickness: 1.2pt))
  // 实测拼接裂线
  draw.line(P(74, 50), P(96, 76), stroke: (paint: rgb("#5a3e24"), thickness: 1pt))
  lab(112, 150, "1")
  sbar(36, 112, 168, label: "10 cm", n: 5)

  // ================= 2：带黑条纹圆肩罐（照片示意） =================
  let b2 = ((112, 50), (150, 30), (192, 26), (216, 42), (222, 88), (214, 132), (190, 160),
    (152, 168), (120, 158), (106, 128), (102, 88))
  draw.line(..b2.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b09a74"), stroke: rgb("#5a4a30"))
  // 口沿黑色
  draw.line(P(112, 50), P(150, 30), P(192, 26), P(216, 42), stroke: (paint: ink, thickness: 7pt))
  // 两组黑色横条纹
  for k in range(3) {
    draw.hobby(P(104, 70 + k * 12), P(150, 64 + k * 12), P(220, 72 + k * 12), stroke: (paint: ink, thickness: 4pt))
  }
  draw.hobby(P(106, 116), P(150, 110), P(218, 118), stroke: (paint: ink, thickness: 3pt))
  // 表面陶色斑驳
  draw.line(P(130, 90), P(160, 84), P(196, 92), P(200, 140), P(160, 158), P(126, 146), close: true,
    fill: rgb("#c8b48e"), stroke: none)
  // 裂纹
  draw.line(P(150, 30), P(138, 90), P(150, 160), stroke: (paint: rgb("#5a4a30"), thickness: 1.4pt))
  lab(206, 180, "2")
  sbar(136, 196, 186, label: "5 cm", n: 5)

  // ================= 3：圈足碗残片（照片示意） =================
  // 圆底碗，上口破损，底部圈足
  let b3 = ((238, 46), (272, 30), (312, 34), (344, 52), (350, 84), (338, 114), (310, 134),
    (272, 138), (246, 124), (234, 92))
  draw.line(..b3.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#c0a684"), stroke: rgb("#5a4a30"))
  // 内壁暗色（口部大缺口内）
  draw.line(P(252, 82), P(292, 68), P(330, 78), P(322, 112), P(282, 122), P(254, 110), close: true,
    fill: rgb("#6e5638"), stroke: rgb("#4a3822"))
  // 拼缝
  draw.line(P(272, 30), P(286, 76), P(276, 136), stroke: (paint: rgb("#4a3822"), thickness: 1.6pt))
  draw.line(P(312, 34), P(300, 74), P(318, 118), stroke: (paint: rgb("#4a3822"), thickness: 1.4pt))
  // 圈足
  draw.line(P(268, 136), P(274, 152), P(306, 154), P(312, 136), stroke: rgb("#5a4a30"), thickness: 4pt)
  draw.line(P(272, 148), P(306, 150), stroke: (paint: rgb("#3a2e1e"), thickness: 2pt))
  lab(342, 164, "3")
  sbar(268, 326, 166, label: "5m", n: 5)

  // ================= 4：小块灰陶残片 =================
  let b4 = ((376, 78), (398, 62), (426, 68), (438, 96), (434, 128), (414, 140), (390, 134),
    (376, 112))
  draw.line(..b4.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b8a684"), stroke: rgb("#5a4a30"))
  // 上部棱突与缺口
  draw.line(P(384, 80), P(408, 70), P(428, 78), P(420, 96), P(398, 98), P(382, 92), close: true,
    fill: rgb("#8a7654"), stroke: rgb("#4a3c26"))
  draw.line(P(392, 104), P(424, 102), stroke: (paint: rgb("#5a4a30"), thickness: 1.4pt))
  draw.line(P(400, 84), P(396, 132), stroke: (paint: rgb("#5a4a30"), thickness: 1.2pt))
  lab(444, 152, "4")
  sbar(392, 446, 148, label: "5 cm", n: 5)

  // ================= 5：大罐半剖线图 =================
  // 左半轮廓（实线）
  let left5 = ((500, 20), (480, 22), (466, 40), (486, 44), (492, 70), (474, 96), (456, 128),
    (452, 148), (470, 160), (500, 162))
  draw.line(..left5.map(p => P(p.at(0), p.at(1))), stroke: ln)
  // 右半轮廓（粗黑剖面线）
  let right5 = ((500, 20), (520, 22), (536, 42), (516, 46), (512, 72), (532, 98), (554, 130),
    (560, 150), (540, 160), (500, 162))
  draw.line(..right5.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 3.2pt))
  // 中轴
  draw.line(P(500, 22), P(500, 160), stroke: (paint: ink, thickness: 0.5pt))
  // 左半纹样：口沿黑带、圆点带、三角带、交叉斜线带、横带
  draw.line(P(482, 30), P(500, 30), stroke: (paint: ink, thickness: 4pt))
  for k in range(3) { draw.circle(P(486 + k * 5, 40), radius: 2.4 * u, fill: ink, stroke: none) }
  // 细横线带
  for k in range(3) { draw.line(P(480 + k * 2, 48 + k * 3), P(498, 48 + k * 3), stroke: (paint: ink, thickness: 0.9pt)) }
  // 黑白三角带
  for k in range(4) {
    let x = 472 + k * 7
    draw.line(P(x, 66), P(x + 3.5, 58), P(x + 7, 66), close: true, fill: ink, stroke: none)
  }
  // 交叉斜线带
  for k in range(4) {
    draw.line(P(468 + k * 5, 74), P(506 + k * 4, 88), stroke: (paint: ink, thickness: 0.9pt))
    draw.line(P(472 + k * 4, 86), P(504 + k * 3, 72), stroke: (paint: ink, thickness: 0.9pt))
  }
  draw.line(P(460, 92), P(506, 94), stroke: (paint: ink, thickness: 1.4pt))
  // 底部黑带
  draw.line(P(452, 146), P(476, 158), P(500, 160), stroke: (paint: ink, thickness: 6pt))
  lab(566, 154, "5")
  sbar(496, 580, 170, label: "10 cm", n: 5)

  // ================= 6：小杯（敞口、灰绿陶） =================
  let b6 = ((8, 210), (30, 204), (54, 208), (58, 230), (50, 270), (40, 282), (20, 280),
    (10, 264), (4, 230))
  draw.line(..b6.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#b0b09a"), stroke: rgb("#4a4a3a"))
  // 口沿内壁
  draw.line(P(8, 210), P(30, 216), P(54, 208), stroke: (paint: rgb("#6a6a56"), thickness: 3pt))
  // 表面横向轮制纹
  for k in range(5) { draw.hobby(P(10, 228 + k * 9), P(30, 232 + k * 9), P(52, 226 + k * 9), stroke: (paint: rgb("#7a7a64"), thickness: 1pt)) }
  lab(64, 288, "6")
  sbar(14, 66, 300, label: "5 cm", n: 5)

  // ================= 7：小罐（橄榄形、小口） =================
  let b7 = ((100, 208), (122, 200), (144, 204), (156, 214), (166, 250), (160, 280), (142, 294),
    (118, 294), (98, 282), (88, 256), (92, 226))
  draw.line(..b7.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#8e8c74"), stroke: rgb("#3e3c2c"))
  // 口沿
  draw.line(P(100, 208), P(122, 200), P(144, 204), P(156, 214), stroke: (paint: rgb("#2e2c1c"), thickness: 6pt))
  // 腹部浅色
  draw.line(P(102, 232), P(130, 224), P(158, 236), P(154, 274), P(130, 284), P(104, 274), close: true,
    fill: rgb("#a8a68e"), stroke: none)
  draw.line(P(120, 202), P(116, 290), stroke: (paint: rgb("#3e3c2c"), thickness: 1.4pt))
  lab(176, 300, "7")
  sbar(108, 166, 310, label: "", n: 5)

  // ================= 8：灰绿陶片（三角状） =================
  let b8 = ((196, 222), (224, 208), (256, 212), (268, 234), (258, 264), (230, 280), (204, 274), (190, 250))
  draw.line(..b8.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#8e9474"), stroke: rgb("#3e422c"))
  // 棱线（折角）
  draw.line(P(206, 216), P(232, 244), P(260, 226), stroke: (paint: rgb("#5a6044"), thickness: 2pt))
  draw.line(P(232, 244), P(222, 278), stroke: (paint: rgb("#5a6044"), thickness: 1.6pt))
  lab(278, 290, "8")
  sbar(214, 272, 298, label: "", n: 5)

  // ================= 9：带刻纹灰绿陶片 =================
  let b9 = ((294, 220), (320, 206), (348, 210), (356, 230), (352, 276), (338, 306), (312, 312), (294, 294), (288, 254))
  draw.line(..b9.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#a8a890"), stroke: rgb("#4a4c3a"))
  // 刻纹：上部小点列，中部大弧/勾线
  for k in range(5) { draw.circle(P(306 + k * 9, 226), radius: 2 * u, fill: rgb("#3e402e"), stroke: none) }
  draw.hobby(P(302, 262), P(320, 244), P(342, 252), P(340, 286), P(318, 298), P(302, 282), stroke: (paint: rgb("#4a4c3a"), thickness: 2pt))
  draw.line(P(312, 250), P(330, 270), P(318, 290), stroke: (paint: rgb("#4a4c3a"), thickness: 1.6pt))
  lab(366, 314, "9")
  sbar(306, 366, 318, label: "", n: 5)

  // ================= 10：粉色浅大盘（照片示意） =================
  // 大盘：宽椭圆浅盘，边缘略不规则
  let b10 = ((390, 262), (430, 242), (490, 232), (560, 234), (610, 250), (616, 274), (596, 296),
    (540, 308), (470, 310), (414, 300), (388, 284))
  draw.line(..b10.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#e0c0bc"), stroke: rgb("#8a6660"))
  // 盘内粉/白斑块（釉/风化）
  draw.line(P(440, 264), P(490, 250), P(560, 252), P(592, 266), P(560, 284), P(490, 290), P(440, 282), close: true,
    fill: rgb("#f0e2dc"), stroke: none)
  for k in range(5) {
    draw.hobby(P(450 + k * 26, 262 + calc.rem(k, 2) * 10), P(470 + k * 26, 274 + calc.rem(k, 2) * 6), P(486 + k * 26, 264), stroke: (paint: rgb("#c89890"), thickness: 1.4pt))
  }
  // 边缘厚唇（左）
  draw.line(P(390, 262), P(388, 284), P(414, 300), stroke: (paint: rgb("#9a7a72"), thickness: 4pt))
  lab(618, 320, "10")
  sbar(482, 592, 324, label: "10 cm", n: 5)
})
