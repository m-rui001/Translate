// 图 18.7  Kinova 机械臂尺寸与各致动器坐标系（原图 1359×1198）
// 语义：左为正视、右为侧视的机械臂线稿；标注 Base frame、Actuator 1–6、Tool frame，
//       尺寸 128.3、115、280、140、20、130，侧视另有 28.5、105、105、28.5；
//       两端附 x、y、z 彩色坐标轴。
#import "_kit.typ": *

#fig(1359, 1198, wcm: 13.5, h => {
  let (P, rect, ellipse, circle, ln, arr, pl, txt, curve) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.arr, h.pl, h.txt, h.curve)
  rect(0, 0, 1359, 1198, fill: white)
  let blk = rgb("#111111")
  let blue = rgb("#1f4fa8")
  let red = rgb("#d62728")
  let green = rgb("#1e9e3c")
  let thin = st(blk, 1.4pt)

  // 彩色坐标轴辅助
  let axes(x, y, s) = {
    arr((x, y), (x, y - s * 70), col: blue, t: 2.6pt, scale: 0.6)
    arr((x, y), (x + s * 70, y), col: green, t: 2.6pt, scale: 0.6)
    circle(x, y, 9, fill: white, stroke: st(red, 2.4pt))
  }
  // 左下世界坐标
  axes(34, 1136, 1)
  txt(30, 1058, [$z$], size: 12pt, fill: blue)
  txt(4, 1168, [$x$], size: 12pt, fill: red)
  txt(114, 1168, [$y$], size: 12pt, fill: green)
  // 右下世界坐标（与左反号 x）
  arr((1288, 1136), (1288, 1066), col: blue, t: 2.6pt, scale: 0.6)
  arr((1288, 1136), (1220, 1136), col: red, t: 2.6pt, scale: 0.6)
  circle(1288, 1136, 9, fill: white, stroke: st(green, 2.4pt))
  txt(1280, 1058, [$z$], size: 12pt, fill: blue)
  txt(1200, 1168, [$x$], size: 12pt, fill: red)
  txt(1320, 1168, [$y$], size: 12pt, fill: green)

  // ---------- 正视机械臂（左） ----------
  // 基座
  pl(((368, 1000), (486, 1000), (486, 1094), (368, 1094)), fill: white, stroke: thin, close: true)
  pl(((368, 1080), (486, 1080), (486, 1098), (368, 1098)), fill: white, stroke: thin, close: true)
  // 大臂（竖直）
  pl(((382, 1000), (382, 840), (398, 790), (462, 780), (470, 740), (470, 770), (474, 760),
      (474, 560), (462, 520), (430, 508), (396, 516), (378, 548), (372, 640), (372, 840), (368, 1000)),
     fill: white, stroke: thin, close: true)
  // 上臂与弯头
  pl(((398, 520), (398, 400), (420, 340), (470, 324), (520, 332), (556, 360), (562, 400),
      (558, 470), (548, 502), (530, 512), (470, 508)), fill: white, stroke: thin, close: true)
  // 腕部
  pl(((390, 300), (390, 190), (430, 150), (478, 150), (492, 178), (478, 208), (452, 210), (452, 300)),
     fill: white, stroke: thin, close: true)
  // 夹爪
  pl(((300, 150), (356, 70), (386, 40), (396, 50), (350, 120), (340, 150)), fill: white, stroke: thin, close: true)
  pl(((334, 130), (370, 70), (402, 60), (404, 84), (376, 108), (360, 148)), fill: white, stroke: thin, close: true)
  pl(((470, 130), (510, 60), (530, 50), (534, 76), (506, 104), (490, 148)), fill: white, stroke: thin, close: true)
  pl(((486, 118), (524, 68), (544, 74), (542, 98), (512, 122), (500, 150)), fill: white, stroke: thin, close: true)
  // 关节圆筒
  ellipse(430, 190, 34, 20, fill: white, stroke: thin)
  ellipse(450, 500, 44, 24, fill: white, stroke: thin)
  ellipse(448, 790, 40, 22, fill: white, stroke: thin)

  // 各帧标记
  axes(372, 1096, 0.55)
  txt(330, 1130, [$O_1$], size: 10pt)
  axes(384, 770, 0.55)
  txt(330, 806, [$O_2$], size: 10pt)
  axes(366, 560, 0.5)
  txt(340, 590, [$O_3$], size: 10pt)
  axes(430, 560, 0.5)
  txt(444, 590, [$O_4$], size: 10pt)
  axes(424, 320, 0.55)
  txt(430, 350, [$O_5$], size: 10pt)
  axes(392, 100, 0.5)
  txt(360, 70, [$O_6$], size: 10pt)
  // 工具坐标系
  arr((424, 40), (424, -6), col: blue, t: 2.4pt, scale: 0.5)
  arr((436, 42), (514, 42), col: green, t: 2.4pt, scale: 0.5)
  circle(424, 40, 9, fill: white, stroke: st(red, 2.2pt))
  txt(458, 18, [$O_"工具"$], size: 11pt)
  // 指向 O5 的引线
  ln((150, 214), (412, 324), stroke: st(blk, 2.4pt))
  axes(112, 194, 0.6)
  txt(80, 244, [$O_6$], size: 10pt)

  // 尺寸线（左视图右侧）
  let vdim(x, y0, y1, label, tx) = {
    ln((x, y0), (x, y1), stroke: st(blk, 1pt))
    arr((x, y0 + 4), (x, y0), col: blk, t: 1pt, scale: 0.35, both: true)
    txt(tx, (y0 + y1) / 2, label, size: 11pt, fill: blk, anchor: "west")
  }
  // 130（工具到 O6）
  vdim(552, 40, 190, [130], 566)
  // 20（O3/O4 处宽度）
  ln((378, 560), (342, 560), stroke: st(blk, 0.8pt))
  ln((430, 560), (342, 560), stroke: st(blk, 0.8pt))
  arr((342, 548), (342, 572), col: blk, t: 0.8pt, scale: 0.35, both: true)
  txt(300, 566, [20], size: 11pt, anchor: "east")
  // 140：O3 到 O5
  vdim(552, 320, 560, [140], 566)
  // 280：O2 到 O3
  vdim(552, 560, 770, [280], 566)
  // 115：基座到 O2
  vdim(552, 770, 1000, [115], 566)
  // 128.3：底座高
  vdim(552, 1000, 1098, [128.3], 566)
  // 30：底座宽度
  ln((368, 960), (300, 960), stroke: st(blk, 0.8pt))
  ln((486, 960), (300, 960), stroke: st(blk, 0.8pt))
  arr((300, 948), (300, 972), col: blk, t: 0.8pt, scale: 0.35, both: true)
  txt(270, 966, [30], size: 11pt, anchor: "east")

  // 右侧文字：各致动器
  let names = ((1078, [基座坐标系]), (912, [执行器 1]), (742, [执行器 2]), (572, [执行器 3]),
               (432, [执行器 4]), (338, [执行器 5]), (202, [执行器 6]))
  for (y, t) in names {
    txt(594, y, t, size: 12.5pt, fill: blk, anchor: "west", font: "Arial")
  }

  // ---------- 侧视机械臂（右） ----------
  // 基座
  pl(((968, 1000), (1096, 1000), (1096, 1102), (968, 1102)), fill: white, stroke: thin, close: true)
  // 直立大臂（带腰身）
  pl(((988, 1000), (988, 770), (998, 720), (1038, 700), (1064, 690), (1066, 560), (1050, 520),
      (1008, 512), (980, 540), (976, 700), (980, 820), (978, 1000)), fill: white, stroke: thin, close: true)
  pl(((1018, 512), (1018, 330), (1036, 280), (1064, 272), (1082, 292), (1082, 380), (1076, 500),
      (1066, 512)), fill: white, stroke: thin, close: true)
  // 腕与前臂
  pl(((1020, 280), (1020, 180), (1050, 140), (1080, 140), (1090, 170), (1074, 194), (1058, 180),
      (1064, 240), (1076, 280)), fill: white, stroke: thin, close: true)
  // 夹爪
  pl(((1010, 110), (1040, 40), (1064, 36), (1072, 52), (1050, 76), (1048, 120)), fill: white, stroke: thin, close: true)
  pl(((1070, 110), (1090, 50), (1110, 44), (1114, 66), (1096, 94), (1092, 122)), fill: white, stroke: thin, close: true)
  // KINOVA 竖排
  txt(1030, 860, [KINOVA], size: 12pt, fill: rgb("#444444"), anchor: "center", font: "Arial", angle: -90deg)
  // 侧视坐标帧
  axes(1044, 470, 0.5)
  txt(1010, 600, [$O_6$], size: 9pt)
  axes(1096, 470, 0.5)
  txt(1114, 452, [$O_5$], size: 9pt)
  axes(990, 452, 0.45)
  txt(964, 426, [$O_5$], size: 8pt)
  // 侧视尺寸
  ln((964, 350), (930, 350), stroke: st(blk, 0.9pt))
  ln((1120, 350), (1154, 350), stroke: st(blk, 0.9pt))
  arr((1090, 352), (1130, 352), col: blk, t: 0.8pt, scale: 0.35)
  txt(1150, 344, [28.5], size: 11pt, anchor: "west")
  ln((1204, 470), (1112, 470), stroke: st(blk, 0.9pt))
  arr((1136, 470), (1180, 470), col: blk, t: 0.8pt, scale: 0.35)
  txt(1188, 466, [28.5], size: 11pt, anchor: "west")
  ln((910, 420), (1010, 420), stroke: st(blk, 0.9pt))
  ln((910, 490), (1010, 490), stroke: st(blk, 0.9pt))
  arr((910, 434), (910, 476), col: blk, t: 0.8pt, scale: 0.35, both: true)
  txt(884, 446, [105], size: 11pt, anchor: "east")
  ln((910, 250), (1010, 250), stroke: st(blk, 0.9pt))
  ln((910, 320), (1010, 320), stroke: st(blk, 0.9pt))
  arr((910, 264), (910, 306), col: blk, t: 0.8pt, scale: 0.35, both: true)
  txt(884, 276, [105], size: 11pt, anchor: "east")
})
