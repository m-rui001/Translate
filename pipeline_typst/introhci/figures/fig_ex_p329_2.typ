// ============================================================
// 练习题图(p329 第 2 题)-- 教室/日程触摸屏界面线框图
// 顶部一排 7 个磁贴(日历、Photos、Hall、lunch、leisure、Classroom、exit);
// 第二行 5 个情绪表情 + 末位"不适用"斜杠圆; 中央为"Classroom"大面板
// (2×2 学生与课桌); 底部一排控制键(返回、喇叭、禁止、哭脸、笑脸、播放)。
// 原图:figures/fig_ex_p329_2.png(1102×778 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1102
#let H = 778
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#2a2a2a")
#let g1 = rgb("#cfcfcf")
#let g2 = rgb("#a8a8a8")
#let g3 = rgb("#7d7d7d")
#let g4 = rgb("#5a5a5a")
#let sans = ("Arial", "Liberation Sans", "Noto Sans SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: sans, lang: "en", size: 6pt)

#let L(pts, th: 2.0pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
#let E(cx, cy, rx, ry, fill: none, th: 2.0pt, paint: ink) = {
  let pts = range(0, 37).map(i => {
    let a = i / 36 * 2 * calc.pi
    (cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: (paint: paint, thickness: th), close: true)
}
#let R(x0, y0, x1, y1, r: 8, fill: white, th: 3.0pt, paint: ink) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: fill,
    stroke: (paint: paint, thickness: th))
}
// 小号居中文字
#let T(cx, cy, body, size: 7pt, fill: ink, bold: true) = {
  draw.content(P(cx, cy), anchor: "center",
    text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#f4f4f4"), stroke: none)
  draw.rect(P(4, 6), P(1098, 772), fill: none, stroke: (paint: ink, thickness: 2.6pt))

  // ================= 顶部 7 个磁贴 =================
  let tiles = ((18, 38, 132, 146), (170, 30, 290, 142), (332, 28, 442, 146),
               (484, 26, 592, 148), (638, 28, 748, 146), (790, 26, 900, 148),
               (948, 30, 1066, 146))
  let labels = ("", "Photos", "Hall", "lunch", "leisure", "Classroom", "exit")
  for (i, (x0, y0, x1, y1)) in tiles.enumerate() {
    // 下半部灰色渐变块(用两层矩形示意)
    draw.rect(P(x0, (y0 + y1) / 2), P(x1, y1), radius: 6 * u,
      fill: g2, stroke: none)
    draw.rect(P(x0, (y0 + y1) / 2 + 10), P(x1, y1), radius: 6 * u,
      fill: g3, stroke: none)
    R(x0, y0, x1, y1, r: 8, fill: none, th: 3.0pt)
    if labels.at(i) != "" {
      T((x0 + x1) / 2, y0 + 28, labels.at(i), size: 7pt)
    }
  }
  // 磁贴 0: 日期文字
  draw.content(P(75, 68), anchor: "center", text(size: 7pt, fill: white)[Wednesday])
  draw.content(P(75, 88), anchor: "center", text(size: 7pt, fill: white)[21st])
  draw.content(P(75, 110), anchor: "center", text(size: 7pt, fill: white)[January])
  draw.content(P(75, 130), anchor: "center", text(size: 7pt, fill: white)[2009])
  // 磁贴 1: Photos(两张小图片 + 叠放)
  draw.rect(P(196, 82), P(234, 126), fill: g1, stroke: (paint: g3, thickness: 2pt))
  draw.rect(P(218, 92), P(256, 134), fill: g1, stroke: (paint: g3, thickness: 2pt))
  draw.line(P(222, 124), P(232, 108), P(242, 118), P(250, 100), stroke: (paint: g3, thickness: 1.5pt))
  // 磁贴 2: Hall(门框与门)
  draw.rect(P(352, 80), P(422, 138), fill: g1, stroke: (paint: ink, thickness: 2.2pt))
  L(((360, 138), (360, 96), (414, 96), (414, 138)), th: 2.2pt)
  L(((387, 96), (387, 138)), th: 2.0pt)
  E(398, 118, 3, 3, fill: ink, th: 0pt)
  // 磁贴 3: lunch(盘子 + 杯子 + 刀叉)
  E(512, 120, 26, 12, fill: g1, th: 2.0pt)
  E(512, 120, 16, 7, fill: white, th: 1.5pt)
  L(((538, 92), (556, 92), (552, 132), (542, 132)), fill: g1, th: 1.8pt, close: true)
  L(((476, 96), (476, 126)), th: 2.0pt)
  L(((468, 96), (468, 108)), th: 2.0pt)
  L(((484, 96), (484, 108)), th: 2.0pt)
  // 磁贴 4: leisure(书/卡片/游戏手柄)
  draw.rect(P(660, 86), P(700, 130), fill: g1, stroke: (paint: ink, thickness: 2pt))
  draw.rect(P(684, 100), P(730, 132), fill: g4, stroke: (paint: ink, thickness: 2pt))
  L(((692, 116), (704, 108), (716, 116), (726, 110)), th: 1.6pt)
  E(670, 120, 12, 7, fill: g1, th: 2.0pt)
  // 磁贴 5: Classroom(四个学生与课桌)
  for (sx, sy) in ((812, 74), (864, 74), (812, 108), (864, 108)) {
    E(sx, sy, 8, 8, fill: g1, th: 1.8pt)
    L(((sx - 10, sy + 24), (sx - 6, sy + 12), (sx + 6, sy + 12), (sx + 10, sy + 24)),
      fill: g1, th: 1.8pt, close: true)
    draw.rect(P(sx - 16, sy + 24), P(sx + 16, sy + 32), fill: g2, stroke: (paint: ink, thickness: 1.4pt))
  }
  // 磁贴 6: exit(房子 + 箭头 + 行人)
  L(((970, 112), (970, 84), (990, 68), (1010, 84), (1010, 112)), th: 2.0pt, close: true)
  draw.rect(P(982, 96), P(994, 112), fill: g2, stroke: (paint: ink, thickness: 1.4pt))
  L(((1016, 100), (1040, 100)), th: 2.4pt)
  L(((1032, 92), (1042, 100), (1032, 108)), th: 2.4pt)
  E(1042, 84, 6, 6, fill: g1, th: 1.6pt)
  L(((1042, 90), (1042, 108), (1034, 122), (1048, 122), (1042, 108)), th: 1.8pt)

  // ================= 第二行:5 个表情 + 禁止 =================
  let ex = (272, 386, 500, 614, 728)
  for (i, cx) in ex.enumerate() {
    E(cx, 216, 42, 30, fill: g1, th: 2.4pt, paint: g3)
    E(cx - 12, 208, 4, 4, fill: g4, th: 0pt)
    E(cx + 12, 208, 4, 4, fill: g4, th: 0pt)
    // 嘴:前三个平/微弧,后两个微笑
    if i < 3 {
      L(((cx - 12, 224), (cx + 12, 224)), th: 2.0pt, paint: g4)
    } else {
      L(((cx - 14, 220), (cx, 230), (cx + 14, 220)), th: 2.0pt, paint: g4)
    }
  }
  // 第六个:禁止符号(圆 + 斜杠)
  E(810, 216, 40, 30, fill: g2, th: 2.4pt, paint: g4)
  E(810, 216, 28, 20, fill: white, th: 2.0pt, paint: g4)
  L(((792, 204), (828, 228)), th: 6.0pt, paint: g4)
  L(((792, 204), (828, 228)), th: 2.4pt, paint: white)

  // ================= 中央 Classroom 面板 =================
  R(338, 322, 756, 602, r: 16, fill: g1, th: 5.0pt, paint: g2)
  draw.rect(P(372, 350), P(722, 566), fill: g2, stroke: none)
  T(548, 386, [Classroom], size: 13pt, fill: g1)
  // 2×2 课桌与学生
  for (sx, sy) in ((430, 434), (630, 434), (430, 510), (630, 510)) {
    E(sx, sy, 15, 14, fill: g1, th: 2.4pt, paint: g4)
    L(((sx - 18, sy + 42), (sx - 10, sy + 22), (sx + 10, sy + 22), (sx + 18, sy + 42)),
      fill: g1, th: 2.4pt, paint: g4, close: true)
    draw.rect(P(sx - 34, sy + 38), P(sx + 34, sy + 46), fill: g3, stroke: (paint: g4, thickness: 2pt))
    L(((sx - 28, sy + 46), (sx - 28, sy + 62)), th: 2.2pt, paint: g4)
    L(((sx + 28, sy + 46), (sx + 28, sy + 62)), th: 2.2pt, paint: g4)
  }

  // ================= 底部控制栏 =================
  // 返回按钮(椭圆 + 左三角)
  E(82, 698, 60, 45, fill: g2, th: 3.0pt, paint: g4)
  L(((96, 674), (96, 722), (52, 698)), fill: white, th: 0pt, close: true)
  // 喇叭
  L(((226, 690), (246, 684), (246, 714), (226, 708)), fill: g2, th: 2.4pt, close: true)
  L(((246, 686), (258, 678), (258, 720), (246, 712)), fill: g2, th: 2.4pt, close: true)
  for r in (14, 24, 34) {
    // 声波弧线
    let arc = range(0, 13).map(i => {
      let a = (-50 + i * 100 / 12) * 1deg
      (260 + r * calc.cos(a), 699 + r * calc.sin(a))
    })
    L(arc, th: 2.4pt, paint: ink)
  }
  // 禁止按钮(椭圆内斜杠)
  E(452, 698, 52, 38, fill: g2, th: 4.0pt, paint: g4)
  E(452, 698, 40, 27, fill: white, th: 2.2pt, paint: g4)
  L(((426, 682), (478, 714)), th: 8.0pt, paint: g4)
  // 哭脸
  E(632, 698, 50, 38, fill: g1, th: 3.0pt, paint: g4)
  E(616, 686, 5, 5, fill: g4, th: 0pt)
  E(648, 686, 5, 5, fill: g4, th: 0pt)
  L(((608, 720), (632, 706), (656, 720)), th: 3.0pt, paint: g4)
  // 笑脸
  E(812, 698, 56, 42, fill: g1, th: 3.0pt, paint: g4)
  E(794, 682, 5, 5, fill: g4, th: 0pt)
  E(830, 682, 5, 5, fill: g4, th: 0pt)
  L(((780, 704), (812, 724), (844, 704)), th: 3.0pt, paint: g4)
  // 播放按钮(方形框 + 椭圆 + 右三角)
  draw.rect(P(922, 648), P(1062, 752), fill: white, stroke: (paint: g4, thickness: 4.0pt))
  E(992, 700, 56, 42, fill: g2, th: 3.0pt, paint: g4)
  L(((976, 674), (976, 726), (1020, 700)), fill: white, th: 0pt, close: true)
}, length: 1cm)
