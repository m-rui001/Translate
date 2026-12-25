// =====================================================================
// 图 3.1 —— 《纽约客》风格漫画（Robert Leighton，2019）：一只龙虾人在
// 诊室里向坐在办公椅上的医生倾诉（鱼类归属被误读为海豚占比）。
// 原图：figures/fig3.1.png（765×567 px）
// 说明：原图为黑白手绘漫画；以 CeTZ 线条与浅灰水彩块重绘（示意近似），
// 保留人物姿态、办公桌、电脑、文件柜与左下角签名“LEIGHTON”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 765
#let H = 567
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let INK = rgb("#1c1c1c")
#let WASH = rgb("#e3e3e3")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#fdfdfc"), stroke: none)

  // ---------- 背景：检查室柜体与墙面 ----------
  draw.line(P(28, 22), P(585, 22), P(585, 150), P(28, 150), close: true, fill: rgb("#f7f7f6"), stroke: 0.9pt + INK)
  // 左上角深色柜门版
  draw.rect(P(36, 28), P(105, 140), fill: rgb("#8f8f8f"), stroke: 0.8pt + INK)
  for k in range(0, 9) {
    draw.line(P(38, 32 + k * 12), P(103, 36 + k * 12), stroke: 0.4pt + rgb("#b8b8b8"))
  }
  // 柜门分缝
  draw.line(P(320, 22), P(320, 150), stroke: 0.7pt + INK)
  draw.line(P(452, 22), P(452, 150), stroke: 0.7pt + INK)
  draw.line(P(28, 150), P(585, 150), stroke: 1.0pt + INK)
  // 右侧墙面与竖向管槽
  draw.line(P(585, 22), P(680, 10), P(680, 330), P(585, 300), stroke: 0.8pt + INK)
  draw.line(P(620, 24), P(620, 310), stroke: 0.6pt + INK)
  // 墙面便签与文件架
  for (x, y, ww, hh) in ((490, 160, 26, 22), (524, 162, 28, 24), (562, 166, 24, 20), (492, 190, 26, 22)) {
    draw.rect(P(x, y), P(x + ww, y + hh), fill: rgb("#f0f0f0"), stroke: 0.7pt + INK)
  }
  draw.line(P(470, 224), P(562, 224), stroke: 0.7pt + INK)
  // 文件盒
  draw.line(P(470, 232), P(540, 228), P(546, 300), P(474, 304), close: true, fill: rgb("#f2f2f2"), stroke: 0.8pt + INK)
  draw.rect(P(486, 252), P(508, 288), fill: rgb("#fbfbfb"), stroke: 0.8pt + INK)
  for i in range(0, 5) {
    draw.line(P(514 + i * 6, 234), P(516 + i * 6, 300), stroke: 0.6pt + INK)
  }
  // 地面阴影
  for (x, y, rx) in ((340, 495, 75), (610, 480, 62), (470, 440, 45)) {
    draw.circle(P(x, y), radius: (rx * u, 10 * u), fill: rgb("#e9e9e9"), stroke: none)
  }

  // ---------- 办公桌与电脑 ----------
  // 桌面
  draw.line(P(58, 300), P(540, 300), P(540, 328), P(58, 332), close: true, fill: rgb("#fafafa"), stroke: 1.0pt + INK)
  draw.line(P(58, 332), P(58, 500), stroke: 1.0pt + INK)
  draw.line(P(92, 332), P(92, 468), stroke: 0.8pt + INK)
  draw.line(P(340, 330), P(340, 520), stroke: 1.0pt + INK)
  draw.line(P(58, 500), P(340, 472), stroke: 0.9pt + INK)
  // 桌下阴影
  draw.line(P(100, 400), P(330, 360), P(330, 420), P(100, 470), close: true, fill: rgb("#ededed"), stroke: none)
  // 显示器
  draw.line(P(118, 175), P(245, 172), P(245, 262), P(118, 262), close: true, fill: rgb("#f4f4f4"), stroke: 1.0pt + INK)
  draw.line(P(130, 184), P(234, 182), P(234, 250), P(130, 250), close: true, fill: rgb("#e7e7e7"), stroke: 0.6pt + INK)
  draw.line(P(165, 262), P(200, 262), P(205, 286), P(180, 286), close: true, fill: rgb("#e0e0e0"), stroke: 0.9pt + INK)
  draw.line(P(118, 288), P(245, 286), stroke: 1.0pt + INK)
  // 键盘
  draw.line(P(240, 294), P(315, 290), P(320, 304), P(245, 308), close: true, fill: rgb("#ededed"), stroke: 0.8pt + INK)
  for i in range(0, 6) {
    draw.line(P(248 + i * 11, 296 - i * 0.4), P(252 + i * 11, 305 - i * 0.4), stroke: 0.35pt + INK)
  }

  // ---------- 龙虾人（坐姿，前景中央） ----------
  // 尾巴/下身（弯曲向左下）
  draw.line(P(352, 300), P(366, 372), P(356, 420), P(372, 470), P(394, 500), stroke: 16pt + WASH)
  draw.line(P(352, 300), P(366, 372), P(356, 420), P(372, 470), P(394, 500), stroke: 1.0pt + INK)
  // 尾部扇形
  draw.line(P(380, 474), P(402, 502), P(420, 506), P(416, 520), P(392, 518), P(374, 508), close: true, fill: rgb("#eeeeee"), stroke: 0.9pt + INK)
  // 另一条腿弯向右侧
  draw.line(P(420, 330), P(452, 392), P(440, 440), P(452, 482), stroke: 12pt + WASH)
  draw.line(P(420, 330), P(452, 392), P(440, 440), P(452, 482), stroke: 1.0pt + INK)
  // 躯干（分节甲壳）
  draw.line(P(330, 176), P(398, 170), P(436, 232), P(446, 300), P(420, 346), P(372, 346), P(338, 300), P(322, 236), close: true, fill: rgb("#f2f2f2"), stroke: 1.0pt + INK)
  // 甲壳横向分节线
  for i in range(0, 7) {
    let yy = 198 + i * 20
    draw.line(P(330 - i * 1.2, yy), P(418 + i * 3.4, yy + 4), stroke: 0.7pt + INK)
  }
  // 手臂（左侧，握纸）与右侧爪
  draw.line(P(330, 200), P(300, 256), P(286, 300), P(300, 330), stroke: 10pt + WASH)
  draw.line(P(330, 214), P(302, 264), P(292, 304), stroke: 0.9pt + INK)
  draw.line(P(434, 226), P(458, 268), P(466, 300), stroke: 9pt + WASH)
  draw.line(P(434, 232), P(456, 272), P(462, 300), stroke: 0.9pt + INK)
  // 左爪与爪钳
  draw.line(P(296, 318), P(284, 338), P(300, 350), P(318, 342), close: true, fill: rgb("#e8e8e8"), stroke: 0.9pt + INK)
  draw.line(P(288, 336), P(274, 354), P(288, 360), stroke: 0.8pt + INK)
  draw.line(P(300, 346), P(306, 362), P(320, 358), stroke: 0.8pt + INK)
  // 右爪（伸向右侧）
  draw.line(P(462, 296), P(492, 300), P(508, 318), P(486, 324), P(468, 310), close: true, fill: rgb("#e8e8e8"), stroke: 0.9pt + INK)
  draw.line(P(500, 306), P(514, 292), P(520, 300), stroke: 0.8pt + INK)
  draw.line(P(506, 318), P(522, 324), P(518, 334), stroke: 0.8pt + INK)
  // 手中纸张/病历
  draw.line(P(270, 344), P(330, 350), P(342, 404), P(284, 398), close: true, fill: rgb("#fbfbfb"), stroke: 0.9pt + INK)
  for i in range(0, 4) {
    draw.line(P(278, 356 + i * 9), P(326, 360 + i * 9), stroke: 0.35pt + INK)
  }
  // 头部（龙虾头，带触须与两侧刺）
  draw.line(P(350, 172), P(338, 132), P(346, 96), P(374, 74), P(404, 72), P(424, 92), P(430, 130), P(420, 170), close: true, fill: rgb("#f5f5f5"), stroke: 1.0pt + INK)
  draw.line(P(360, 154), P(404, 148), stroke: 2.4pt + INK)
  draw.line(P(364, 160), P(404, 154), stroke: 0.7pt + INK)
  // 眼睛
  draw.circle(P(378, 108), radius: 4 * u, fill: rgb("#fdfdfd"), stroke: 0.9pt + INK)
  draw.circle(P(380, 108), radius: 1.5 * u, fill: INK, stroke: none)
  draw.circle(P(406, 108), radius: 4 * u, fill: rgb("#fdfdfd"), stroke: 0.9pt + INK)
  draw.circle(P(408, 108), radius: 1.5 * u, fill: INK, stroke: none)
  // 头顶触须
  draw.line(P(390, 74), P(380, 48), P(360, 34), stroke: 0.8pt + INK)
  draw.line(P(398, 74), P(404, 46), P(420, 36), stroke: 0.8pt + INK)
  // 两侧锯齿状腮须
  for i in range(0, 6) {
    draw.line(P(344, 116 + i * 9), P(320, 110 + i * 9), stroke: 0.8pt + INK)
    draw.line(P(344, 118 + i * 9), P(324, 122 + i * 9), stroke: 0.8pt + INK)
    draw.line(P(424, 116 + i * 9), P(448, 110 + i * 9), stroke: 0.8pt + INK)
    draw.line(P(424, 118 + i * 9), P(442, 124 + i * 9), stroke: 0.8pt + INK)
  }

  // ---------- 医生（右侧，坐在办公椅上） ----------
  // 办公椅靠背
  draw.line(P(650, 282), P(742, 300), P(750, 400), P(680, 420), close: true, fill: rgb("#ededed"), stroke: 1.0pt + INK)
  // 身体（白大褂）
  draw.line(P(598, 284), P(640, 270), P(676, 296), P(682, 372), P(640, 388), P(606, 350), close: true, fill: rgb("#f8f8f8"), stroke: 1.0pt + INK)
  draw.line(P(620, 274), P(646, 316), P(668, 300), stroke: 0.7pt + INK)
  // 长裤与腿
  draw.line(P(600, 350), P(570, 402), P(536, 420), P(556, 444), P(604, 414), P(640, 380), close: true, fill: rgb("#dcdcdc"), stroke: 1.0pt + INK)
  draw.line(P(610, 372), P(570, 436), P(536, 456), P(558, 474), P(606, 436), P(650, 392), close: true, fill: rgb("#e4e4e4"), stroke: 1.0pt + INK)
  // 鞋
  draw.line(P(526, 450), P(500, 466), P(510, 478), P(546, 474), close: true, fill: rgb("#f4f4f4"), stroke: 0.9pt + INK)
  draw.line(P(532, 458), P(504, 470), P(512, 482), P(550, 480), close: true, fill: rgb("#eeeeee"), stroke: 0.9pt + INK)
  // 头部（仰头，长鼻，谢顶）
  draw.line(P(648, 246), P(658, 214), P(678, 198), P(706, 202), P(716, 226), P(712, 258), P(690, 278), P(662, 276), close: true, fill: rgb("#fafafa"), stroke: 1.0pt + INK)
  // 鼻子与嘴
  draw.line(P(658, 226), P(642, 218), P(656, 238), stroke: 0.9pt + INK)
  draw.line(P(660, 254), P(678, 260), stroke: 0.8pt + INK)
  draw.circle(P(662, 222), radius: 2 * u, fill: INK, stroke: none)
  // 稀疏头发
  for i in range(0, 5) {
    draw.line(P(700 + i * 3, 204 + i * 4), P(716 + i * 2, 214 + i * 5), stroke: 0.7pt + INK)
  }
  // 手臂搭在扶手
  draw.line(P(610, 300), P(584, 332), P(600, 360), P(640, 356), stroke: 6pt + rgb("#f6f6f6"))
  draw.line(P(608, 304), P(586, 334), P(602, 358), stroke: 0.9pt + INK)
  // 椅子扶手与立柱
  draw.line(P(596, 346), P(664, 358), P(664, 380), P(596, 368), close: true, fill: rgb("#f2f2f2"), stroke: 0.9pt + INK)
  draw.line(P(664, 404), P(664, 458), stroke: 2.2pt + INK)
  // 椅脚五爪
  for a in (-150, -110, -60, 0, 55) {
    let dx = 64 * calc.cos(a * 1deg)
    let dy = 26 * calc.sin(a * 1deg)
    draw.line(P(664, 268 + 192), P(664 + dx, 268 + 192 - dy), stroke: 1.8pt + INK)
    draw.circle(P(664 + dx, 268 + 192 - dy), radius: 4 * u, fill: rgb("#f8f8f8"), stroke: 0.9pt + INK)
  }
  draw.line(P(664, 268 + 240), P(664 + 20, 268 + 240), stroke: 1.0pt + INK)
  draw.line(P(664, 268 + 240), P(664 - 28, 268 + 240), stroke: 1.0pt + INK)

  // ---------- 签名 ----------
  draw.content(P(28, 522), anchor: "west", text(font: "Segoe Print", size: 11pt, fill: INK)[Leighton])
})
