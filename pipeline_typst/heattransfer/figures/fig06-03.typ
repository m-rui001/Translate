// 图 6.3 奥斯本·雷诺肖像与其层流–湍流转捩实验装置示意
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 12.06cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1862
#let ph = 1497
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ===== 右侧肖像（矢量示意近似：暗底、灰发、红袍、白领） =====
  let px0 = 875.0
  let py0 = 20.0
  let px1 = 1835.0
  let py1 = 880.0
  draw.rect(P(px0, py0), P(px1, py1), fill: rgb("#3b3a52"), stroke: none)
  // 红色学术袍肩部
  draw.line(P(px0 + 30, py1 - 30), P(1050, 730), P(1230, 690), P(1420, 690), P(1620, 720), P(px1 - 20, py1 - 20), P(px1 - 20, py1 - 190), P(1450, 780), P(1230, 780), P(1000, 830), P(px0 + 30, py1 - 150), P(px0 + 30, py1 - 30), fill: rgb("#8f3434"), stroke: rgb("#6f2424") + 1pt)
  // 白色衬衫与黑领带
  draw.line(P(1310, 660), P(1385, 610), P(1450, 670), P(1430, 760), P(1440, 800), P(1300, 790), P(1295, 720), close: true, fill: rgb("#e8e4dc"), stroke: none)
  draw.line(P(1372, 675), P(1400, 680), P(1405, 800), P(1360, 800), close: true, fill: rgb("#262633"), stroke: none)
  // 头部（浅肤色椭圆）
  let hx = 1370.0
  let hy = 400.0
  draw.circle(P(hx, hy), radius: 175 * u, fill: rgb("#d8b08c"), stroke: none)
  // 两侧灰白头发
  draw.line(P(hx - 170, hy - 10), P(hx - 190, hy + 55), P(hx - 150, hy + 95), P(hx - 130, hy + 40), P(hx - 135, hy - 30), close: true, fill: rgb("#b9b1a4"), stroke: none)
  draw.line(P(hx + 160, hy - 30), P(hx + 175, hy + 35), P(hx + 145, hy + 75), P(hx + 128, hy + 20), P(hx + 130, hy - 40), close: true, fill: rgb("#b9b1a4"), stroke: none)
  // 额头高光与鼻影
  draw.line(P(hx - 40, hy - 40), P(hx + 20, hy - 55), P(hx + 60, hy - 20), P(hx + 10, hy - 5), close: true, fill: rgb("#e4c3a1"), stroke: none)
  draw.line(P(hx - 5, hy + 5), P(hx - 25, hy + 70), P(hx + 5, hy + 78), stroke: rgb("#a87858") + 3pt)
  // 胡须（灰白）
  draw.line(P(hx - 75, hy + 95), P(hx - 95, hy + 140), P(hx - 40, hy + 175), P(hx + 40, hy + 175), P(hx + 90, hy + 140), P(hx + 75, hy + 95), P(hx + 30, hy + 120), P(hx, hy + 108), P(hx - 35, hy + 122), close: true, fill: rgb("#cfc7bb"), stroke: none)
  // 眼睛与眉毛
  draw.line(P(hx - 75, hy - 5), P(hx - 35, hy - 12), P(hx - 30, hy + 4), P(hx - 70, hy + 8), close: true, fill: rgb("#2b2b33"), stroke: none)
  draw.line(P(hx + 30, hy - 12), P(hx + 72, hy - 5), P(hx + 68, hy + 8), P(hx + 28, hy + 4), close: true, fill: rgb("#2b2b33"), stroke: none)
  // 耳朵
  draw.line(P(hx - 172, hy + 5), P(hx - 195, hy + 15), P(hx - 185, hy + 55), P(hx - 160, hy + 60), stroke: rgb("#c69a76") + 4pt)
  // 左侧文字（英文原文）
  L(20, 350, [奥斯本·雷诺（1842–1912）], size: 13pt, anchor: "start")
  let lines = (
    "雷诺出生于爱尔兰，但长期",
    "在曼彻斯特大学任教。",
    "他是 19 世纪末流体力学",
    "领域的重要贡献者 [6.3]。",
    "其经典的层流—湍流转捩",
    "实验装置（见下图）直到",
    "20 世纪 70 年代仍被用作",
    "曼彻斯特大学的学生实验。",
  )
  for i in range(0, lines.len()) {
    L(75, 425 + i * 54, lines.at(i), size: 12pt, anchor: "start")
  }

  // ===== 下方：雷诺转捩实验装置示意 =====
  // 入口水箱/喇叭口
  draw.line(P(470, 1030), P(505, 1010), P(520, 1075), P(495, 1120), stroke: 2.0pt)
  draw.line(P(575, 1010), P(640, 1045), P(690, 1090), stroke: 2.0pt)
  draw.line(P(470, 1220), P(505, 1240), P(520, 1175), P(495, 1130), stroke: 2.0pt)
  draw.line(P(575, 1240), P(650, 1205), P(720, 1150), stroke: 2.0pt)
  // 墨水管（粗黑弯管）
  draw.line(P(515, 1055), P(515, 1150), P(560, 1190), P(680, 1192), P(760, 1192), stroke: 14pt)
  // 水平中心虚线
  draw.line(P(420, 1190), P(1760, 1190), stroke: 1.4pt, dash: (16pt, 10pt))
  // 实验管（上下壁）
  draw.line(P(780, 1120), P(800, 1100), P(1750, 1100), stroke: 3.0pt)
  draw.line(P(780, 1210), P(800, 1230), P(1750, 1230), stroke: 3.0pt)
  // 管右端椭圆开口
  draw.circle(P(1750, 1165), radius: 65 * u, stroke: 3.0pt, fill: white)
  // 墨水管中喷出的细墨线（层流到湍流的转变）
  draw.line(P(770, 1192), P(900, 1192), P(1000, 1190), stroke: 2.4pt)
  // 转捩后的卷曲涡线
  let curls = (
    ((1010, 1172), (1040, 1148), (1075, 1165)),
    ((1080, 1162), (1120, 1140), (1155, 1162)),
    ((1190, 1150), (1225, 1135), (1250, 1158)),
    ((1270, 1165), (1300, 1148), (1330, 1170)),
    ((1350, 1145), (1390, 1132), (1420, 1158)),
    ((1430, 1170), (1465, 1150), (1495, 1172)),
    ((1510, 1155), (1540, 1140), (1570, 1160)),
    ((1030, 1210), (1065, 1185), (1100, 1205)),
    ((1130, 1208), (1170, 1185), (1200, 1210)),
    ((1230, 1180), (1265, 1198), (1300, 1178)),
    ((1330, 1202), (1370, 1185), (1410, 1205)),
    ((1440, 1200), (1480, 1182), (1515, 1204)),
  )
  for c in curls {
    draw.line(P(c.at(0).at(0), c.at(0).at(1)), P(c.at(1).at(0), c.at(1).at(1)), P(c.at(2).at(0), c.at(2).at(1)), stroke: 2.0pt)
  }
  // 左侧速度剖面（抛物型，平均流速 u_av）
  draw.line(P(790, 1100), P(790, 1230), stroke: 2.0pt)
  let prof1 = ()
  for i in range(0, 21) {
    let s = i / 20.0
    let yy = 1230 - 130 * s
    let xx = 790 + 145 * (1 - calc.pow(2 * s - 1, 2))
    prof1 = prof1 + (P(xx, yy),)
  }
  draw.line(..prof1, stroke: 2.2pt)
  draw.line(P(790, 1230), P(790, 1262), stroke: 2.0pt)
  draw.line(P(862, 1230), P(862, 1262), stroke: 2.0pt)
  draw.line(P(930, 1230), P(930, 1262), stroke: 2.0pt)
  // 右侧剖面
  draw.line(P(1600, 1100), P(1600, 1230), stroke: 2.0pt)
  let prof2 = ()
  for i in range(0, 21) {
    let s = i / 20.0
    let yy = 1230 - 130 * s
    let xx = 1600 + 145 * calc.pow(calc.sin(calc.pi * s), 0.25)
    prof2 = prof2 + (P(xx, yy),)
  }
  draw.line(..prof2, stroke: 2.2pt)
  // 箭头与标注
  // Ink supply
  arrow((720, 975), (720, 1030), stroke: 2.2pt)
  L(735, 955, [供墨], size: 13pt)
  // Water flow
  L(545, 1370, [水], size: 13pt)
  L(545, 1415, [流动], size: 13pt)
  arrow((640, 1245), (690, 1215), stroke: 2.0pt)
  // D 直径
  arrow((1060, 1040), (1060, 1100), stroke: 2.2pt)
  arrow((1060, 1290), (1060, 1230), stroke: 2.2pt)
  draw.line(P(1060, 1040), P(1060, 1020), P(1090, 1020), stroke: 1.8pt)
  L(1120, 1010, [D], size: 14pt)
  // 入口与出口的速度坐标 u 与 u_av
  L(795, 1262, [0], size: 12pt)
  arrow((790, 1295), (890, 1295), stroke: 2.0pt)
  L(900, 1295, [u], size: 12pt)
  L(862, 1320, $u_"av"$, size: 12pt)
  L(1605, 1262, [0], size: 12pt)
  arrow((1600, 1295), (1700, 1295), stroke: 2.0pt)
  L(1710, 1295, [u], size: 12pt)
  L(1672, 1320, $u_"av"$, size: 12pt)
  // 轴向标记
  L(1760, 1175, [z], size: 13pt)
})
