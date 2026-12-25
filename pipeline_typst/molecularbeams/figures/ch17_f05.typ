// 图 17.5　准分子 X 射线跃迁的势能曲线相关图（左右两半：R<0 与 R>0）
// 原图 1459×959 px；以原图像素坐标为基准，绘制坐标轴、刻度、势能曲线与标注。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1459
#let H = 959
#let w-cm = 14
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let black = rgb("#1c1c1c")
#let red = rgb("#dd1e1a")
#let sans = ("Arial", "Noto Sans SC")

// Catmull-Rom 样条采样，把稀疏的测量锚点变成光滑折线
#let smooth(pts, n: 8) = {
  let out = ()
  let m = pts.len()
  for i in range(m - 1) {
    let p0 = if i == 0 { pts.at(0) } else { pts.at(i - 1) }
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = if i + 2 < m { pts.at(i + 2) } else { pts.at(m - 1) }
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t
        + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2
        + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t
        + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2
        + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push((x, y))
    }
  }
  out.push(pts.at(m - 1))
  out
}

// 画一条光滑曲线
#let curve(pts, sw: 0.85pt, col: black) = {
  let sp = smooth(pts)
  let q = ()
  for pt in sp { q.push(P(pt.at(0), pt.at(1))) }
  draw.line(..q, stroke: (paint: col, thickness: sw, join: "round", cap: "round"))
}

// 直线段（锚点间不插值）
#let seg(pts, sw: 0.85pt, col: black, cap: "round") = {
  let q = ()
  for pt in pts { q.push(P(pt.at(0), pt.at(1))) }
  draw.line(..q, stroke: (paint: col, thickness: sw, join: "round", cap: cap))
}

// 带下标的轨道标签
#let orb(txt, sb, cx, cy) = {
  draw.content(P(cx, cy), anchor: "center",
    text(font: sans, size: 8.5pt, fill: black)[#txt#sub(sb)])
}

#context canvas({
  // 白色满幅底板，固定页面包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 坐标轴 =================
  // 左、右、中间竖直轴（中间为 R=0 轴）与底部横轴
  seg(((51, 22), (51, 823)), sw: 1.0pt)
  seg(((1436, 22), (1436, 823)), sw: 1.0pt)
  seg(((745, 22), (745, 823)), sw: 0.9pt)
  seg(((51, 822), (1436, 822)), sw: 1.0pt)

  // 左右竖轴刻度：每 33.33px 一短刻度，每 5 格一长刻度
  for k in range(25) {
    let y = 22 + k * 33.33
    let long = calc.rem(k, 5) == 4 or k == 0
    let len = if long { 18 } else { 9 }
    seg(((51 - if long { 6 } else { 0 }, y), (51 + len, y)), sw: if long { 0.9pt } else { 0.6pt })
    seg(((1436 + if long { 6 } else { 0 }, y), (1436 - len, y)), sw: if long { 0.9pt } else { 0.6pt })
  }

  // 底部横轴刻度：左右各 25 小格
  // 左半（x = 52 .. 745）：长刻度在 k=0,5,10,15,20,25
  for k in range(26) {
    let x = 52 + k * (693 / 25)
    let long = calc.rem(k, 5) == 0
    seg(((x, 822), (x, 822 - if long { 16 } else { 8 })), sw: if long { 0.9pt } else { 0.6pt })
  }
  // 右半（x = 745 .. 1436）：0.1/0.2/0.3 分别在 x=910/1078/1241
  for k in range(26) {
    let x = 745 + k * (691 / 25)
    let long = k == 0 or k == 6 or k == 12 or k == 18 or k == 25
    seg(((x, 822), (x, 822 - if long { 16 } else { 8 })), sw: if long { 0.9pt } else { 0.6pt })
  }

  // 左上角能量轴箭头及 E_B 标注
  seg(((16, 60), (16, 16)), sw: 1.0pt, cap: "butt")
  draw.line(..(P(16, 8), P(10, 22), P(22, 22)), close: true, fill: black, stroke: none)
  draw.content(P(9, 87), anchor: "center",
    text(font: "Times New Roman", style: "italic", size: 10.5pt, fill: black)[E#sub("B")])

  // ================= 左半：R→0（负 R 侧，向中心轴收敛） =================
  // 顶部 4fσu 曲线（向中心上升）
  curve(((51, 97), (150, 100), (250, 103), (320, 108), (380, 114), (430, 119),
         (460, 114), (500, 108), (540, 98), (580, 88), (620, 80), (660, 76),
         (700, 76), (745, 75)))
  // 第二条近水平曲线（中心轴处约 y=140）
  curve(((51, 99), (140, 107), (200, 110), (260, 110), (320, 116), (380, 121),
         (440, 128), (500, 132), (540, 139), (580, 142), (620, 146), (660, 146),
         (700, 144), (745, 140)))
  // 第三条：先降后升，末端并入 y≈143
  curve(((51, 100), (200, 113), (300, 130), (380, 146), (440, 162), (480, 176),
         (500, 182), (540, 194), (580, 198), (600, 200), (620, 192), (650, 175),
         (680, 160), (710, 150), (745, 143)))
  // 第四条：持续下降至中心轴 y≈340
  curve(((51, 101), (200, 110), (300, 116), (380, 125), (440, 136), (500, 152),
         (540, 170), (560, 180), (580, 188), (600, 200), (620, 214), (640, 230),
         (660, 252), (680, 268), (700, 290), (720, 310), (745, 340)))
  // 第五条：穿过电子（xc=660, y≈201）并下降至中心轴 y≈324
  curve(((51, 100), (200, 110), (300, 118), (380, 130), (440, 144), (500, 160),
         (560, 175), (600, 182), (640, 188), (660, 202), (680, 222), (700, 248),
         (720, 280), (745, 324)))
  // 底部 1sσg 曲线：先缓降，在 x≈660 处折返上升至中心轴 y≈320
  curve(((51, 349), (200, 358), (300, 364), (400, 376), (500, 400), (540, 416),
         (560, 422), (580, 431), (600, 440), (620, 450), (640, 458), (658, 461),
         (680, 447), (700, 408), (720, 358), (745, 320)))
  // 1sσg 下分支：从约 x=553 分叉，经空穴 (660,604) 下降至底轴
  curve(((51, 349), (200, 358), (300, 364), (400, 376), (500, 400), (540, 416),
         (553, 421), (570, 437), (590, 454), (610, 484), (630, 520), (645, 562),
         (655, 590), (660, 611), (670, 652), (680, 678), (700, 739), (720, 796),
         (742, 823)))

  // ================= 右半：R→∞（正 R 侧，向分离原子极限收敛） =================
  // 4fσu
  curve(((745, 75), (840, 78), (900, 86), (930, 88), (960, 102), (990, 109),
         (1020, 114), (1050, 118), (1080, 120), (1120, 114), (1170, 108),
         (1230, 104), (1300, 102), (1360, 101), (1436, 100)))
  // 3dπg
  curve(((745, 141), (800, 143), (840, 144), (880, 145), (920, 140), (960, 132),
         (990, 130), (1020, 124), (1050, 125), (1100, 118), (1160, 112),
         (1240, 106), (1320, 103), (1436, 100)))
  // 3dσg：从 160 缓慢下降至 ~198 后再上升并入上束
  curve(((745, 160), (790, 164), (830, 170), (860, 190), (880, 196), (910, 198),
         (940, 196), (980, 184), (1000, 181), (1020, 170), (1050, 160),
         (1080, 152), (1110, 144), (1140, 138), (1200, 126), (1260, 118),
         (1320, 108), (1436, 100)))
  // 3pσu：上升对角线，穿过电子 (825,205)
  curve(((745, 312), (780, 255), (810, 214), (824, 201), (850, 184), (880, 166),
         (910, 154), (940, 147), (980, 138), (1020, 130), (1060, 124),
         (1120, 116), (1200, 108), (1300, 103), (1436, 100)))
  // 2pπu：另一条上升对角线
  curve(((745, 328), (780, 296), (820, 254), (860, 218), (900, 192), (940, 173),
         (980, 154), (1020, 143), (1080, 130), (1160, 117), (1260, 108),
         (1360, 103), (1436, 100)))
  // 2sσg：从 182 下降，最终并入下束（y≈352）
  curve(((745, 182), (790, 186), (820, 210), (840, 240), (860, 264), (890, 271),
         (920, 290), (950, 320), (980, 350), (1010, 376), (1040, 384),
         (1080, 379), (1120, 373), (1160, 369), (1200, 362), (1300, 356), (1436, 352)))
  // 2pσu：U 形曲线，极小值在 (832,460)
  curve(((745, 322), (760, 347), (780, 396), (800, 438), (820, 456), (832, 460),
         (850, 456), (870, 450), (900, 434), (930, 420), (960, 410), (990, 399),
         (1020, 390), (1050, 384), (1080, 378), (1110, 374), (1140, 370),
         (1200, 362), (1300, 356), (1436, 352)))
  // 1sσg：从底轴上升，经空穴 (825,604) 并入下束
  curve(((745, 822), (770, 740), (790, 690), (810, 640), (824, 606), (840, 570),
         (850, 535), (860, 509), (880, 476), (900, 452), (920, 434), (940, 422),
         (960, 410), (990, 399), (1020, 390), (1050, 384), (1080, 378),
         (1110, 374), (1140, 370), (1200, 362), (1300, 356), (1436, 352)))

  // ================= 轨道标签（右半，带引线） =================
  // 4fσu
  orb("4fσ", "u", 983, 72)
  seg(((938, 96), (968, 80)), sw: 0.7pt)
  // 3dπg
  orb("3dπ", "g", 795, 118)
  seg(((827, 133), (860, 148)), sw: 0.7pt)
  // 3pσu
  orb("3pσ", "u", 777, 196)
  seg(((805, 193), (831, 196)), sw: 0.7pt)
  // 3dσg
  orb("3dσ", "g", 1037, 211)
  seg(((1000, 198), (973, 186)), sw: 0.7pt)
  // 2sσg
  orb("2sσ", "g", 892, 268)
  seg(((863, 262), (848, 243)), sw: 0.7pt)
  // 2pπu
  orb("2pπ", "u", 872, 319)
  seg(((843, 311), (801, 278)), sw: 0.7pt)
  // 2pσu
  orb("2pσ", "u", 882, 386)
  seg(((855, 384), (808, 446)), sw: 0.7pt)
  // 1sσg
  orb("1sσ", "g", 925, 499)
  seg(((897, 496), (848, 548)), sw: 0.7pt)

  // ================= 红色标注与图例 =================
  // Ex 0.1
  draw.content(P(206, 247), anchor: "center",
    text(font: sans, size: 9pt, fill: red)[激发 0.1])
  // Quasi-molecular X-ray transition（两行）
  draw.content(P(543, 302), anchor: "center",
    text(font: sans, size: 9pt, fill: red)[准分子])
  draw.content(P(542, 340), anchor: "center",
    text(font: sans, size: 9pt, fill: red)[X 射线跃迁])
  // 图例：电子（实心圆）与空穴（空心圆）
  draw.circle(P(138, 660), radius: 15 * u, fill: red, stroke: none)
  draw.content(P(182, 660), anchor: "west",
    text(font: sans, size: 9pt, fill: red)[电子])
  draw.circle(P(138, 733), radius: 15.5 * u, fill: none, stroke: (paint: red, thickness: 1.9pt))
  draw.content(P(182, 738), anchor: "west",
    text(font: sans, size: 9pt, fill: red)[空位])

  // ================= 电子（实心）- 空穴（空心）跃迁箭头 =================
  // 左半 x=660
  draw.circle(P(660, 201), radius: 15 * u, fill: red, stroke: none)
  draw.circle(P(660, 604), radius: 16.5 * u, fill: none, stroke: (paint: red, thickness: 1.7pt))
  seg(((660, 216), (660, 566)), sw: 1.2pt, col: red, cap: "butt")
  draw.line(..(P(660, 582), P(649, 565), P(671, 565)), close: true, fill: red, stroke: none)
  // 右半 x=825
  draw.circle(P(825, 205), radius: 15 * u, fill: red, stroke: none)
  draw.circle(P(825, 605), radius: 16.5 * u, fill: none, stroke: (paint: red, thickness: 1.7pt))
  seg(((825, 220), (825, 567)), sw: 1.2pt, col: red, cap: "butt")
  draw.line(..(P(825, 583), P(814, 566), P(836, 566)), close: true, fill: red, stroke: none)

  // ================= 底部标尺与方向标注 =================
  // 刻度数字（0.1/0.2/0.3 在横轴上方；0 在横轴下方）
  draw.content(P(908, 786), anchor: "center", text(font: sans, size: 8pt, fill: black)[0.1])
  draw.content(P(1078, 786), anchor: "center", text(font: sans, size: 8pt, fill: black)[0.2])
  draw.content(P(1214, 786), anchor: "center", text(font: sans, size: 8pt, fill: black)[0.3])
  draw.content(P(1268, 786), anchor: "center", text(font: sans, size: 8pt, fill: black)[a.u.])
  draw.content(P(751, 856), anchor: "center", text(font: sans, size: 8pt, fill: black)[0])

  // 左侧：R(t) 与 -t 及向左箭头
  draw.content(P(242, 884), anchor: "center", text(font: sans, size: 11pt, fill: black)[R(t)])
  draw.content(P(258, 938), anchor: "center", text(font: sans, size: 11pt, fill: black)[-t])
  seg(((616, 883), (322, 883)), sw: 1.1pt)
  draw.line(..(P(316, 883), P(334, 876), P(334, 890)), close: true, fill: black, stroke: none)
  seg(((616, 938), (322, 938)), sw: 1.1pt)
  draw.line(..(P(316, 938), P(334, 931), P(334, 945)), close: true, fill: black, stroke: none)

  // 右侧：R(t) 与 +t 及向右箭头
  draw.content(P(1266, 884), anchor: "center", text(font: sans, size: 11pt, fill: black)[R(t)])
  draw.content(P(1251, 936), anchor: "center", text(font: sans, size: 11pt, fill: black)[+t])
  seg(((873, 884), (1168, 884)), sw: 1.1pt)
  draw.line(..(P(1174, 884), P(1156, 877), P(1156, 891)), close: true, fill: black, stroke: none)
  seg(((873, 935), (1170, 935)), sw: 1.1pt)
  draw.line(..(P(1176, 935), P(1158, 928), P(1158, 942)), close: true, fill: black, stroke: none)
})
