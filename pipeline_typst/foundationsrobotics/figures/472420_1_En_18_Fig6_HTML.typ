// 图 18.6  Kinova 机械臂实物与控制用线稿（原图 1358×978）
// 语义：左半为室内实测照片（白色机械臂向左侧书堆伸展，夹爪缠蓝色胶带）；
//       右半为同姿态线稿，标出 Tool frame、Base frame 及两个红/绿/蓝坐标三轴。
#import "_kit.typ": *

#fig(1358, 978, wcm: 14.0, h => {
  let (P, rect, ellipse, circle, ln, arr, pl, txt, curve) = (h.P, h.rect, h.ellipse, h.circle, h.ln, h.arr, h.pl, h.txt, h.curve)
  rect(0, 0, 1358, 978, fill: white)
  // ---------- 左半照片区域 ----------
  rect(0, 0, 730, 978, fill: rgb("#b9b9b7"))
  // 背景墙明暗
  rect(0, 0, 730, 300, fill: rgb("#c3c3c1"))
  rect(0, 520, 730, 978, fill: rgb("#a9a9a6"))
  // 左下书桌边缘（绿色/深灰/褐色）
  pl(((0, 690), (360, 720), (360, 796), (0, 760)), fill: rgb("#e6e2dc"), stroke: none, close: true)
  pl(((0, 676), (360, 714), (360, 730), (0, 692)), fill: rgb("#3d9a48"), stroke: none, close: true)
  pl(((0, 698), (360, 730), (360, 786), (0, 746)), fill: rgb("#7d5a3c"), stroke: none, close: true)
  pl(((340, 706), (730, 742), (730, 812), (360, 756)), fill: rgb("#2b2b2b"), stroke: none, close: true)
  // 桌上书堆（米色 + 蓝色）
  rect(40, 742, 230, 800, fill: rgb("#d8d0c0"), stroke: st(rgb("#9a927f"), 1pt))
  rect(36, 730, 214, 760, fill: rgb("#2c4a8a"), stroke: st(rgb("#1c3060"), 1pt))
  rect(60, 756, 300, 790, fill: rgb("#c9bfa8"), stroke: st(rgb("#8a806a"), 1pt))
  // 黑色电脑/设备盒
  rect(630, 592, 730, 780, fill: rgb("#222222"), stroke: st(rgb("#111111"), 1pt))
  for i in range(0, 3) {
    for j in range(0, 4) {
      circle(664 + i * 24, 628 + j * 30, 5, fill: rgb("#cccccc"), stroke: none)
    }
  }
  // 白色机械臂（照片）：基座、竖臂、弯头、前伸臂、夹爪
  let whitec = rgb("#e3e3e1")
  let white-d = rgb("#c2c2be")
  let blu = rgb("#2c4f96")
  // 基座（黑色）
  ellipse(664, 930, 78, 34, fill: rgb("#1e1e1e"), stroke: st(rgb("#111111"), 1.5pt))
  ellipse(664, 904, 62, 26, fill: rgb("#2c2c2c"), stroke: st(rgb("#111111"), 1.5pt))
  // 竖臂下段
  pl(((606, 900), (628, 760), (646, 690), (700, 676), (726, 700), (734, 800), (718, 900), (664, 912)),
     fill: whitec, stroke: st(white-d, 1.6pt), close: true)
  // 中段弯折
  pl(((646, 690), (600, 600), (590, 500), (628, 440), (686, 450), (706, 512), (700, 610), (726, 700), (700, 676)),
     fill: whitec, stroke: st(white-d, 1.6pt), close: true)
  // 上段横臂（向左伸）
  pl(((446, 280), (480, 200), (560, 136), (680, 110), (796, 126), (820, 190), (800, 262), (690, 330),
      (566, 356), (470, 350)), fill: whitec, stroke: st(white-d, 1.6pt), close: true)
  // 腕部（向左）
  pl(((240, 300), (320, 286), (470, 296), (480, 352), (420, 380), (290, 372), (232, 350)),
     fill: whitec, stroke: st(white-d, 1.6pt), close: true)
  // 夹爪（蓝色胶带缠绕）
  pl(((30, 240), (150, 228), (216, 240), (226, 292), (160, 314), (40, 310)), fill: blu, stroke: st(rgb("#1c3060"), 1.4pt), close: true)
  pl(((120, 280), (236, 286), (242, 344), (130, 340)), fill: rgb("#d6d6d2"), stroke: st(rgb("#8f8f8a"), 1.2pt), close: true)
  rect(140, 296, 190, 334, fill: rgb("#f2f2f0"), stroke: st(rgb("#999994"), 1pt))
  // 蓝色胶带接头
  rect(196, 250, 236, 300, fill: blu, stroke: st(rgb("#1c3060"), 1pt))
  // KINOVA 标志
  txt(742, 180, [KINOVA], size: 12pt, fill: rgb("#2c4f96"), font: "Arial", angle: -8deg)

  // ---------- 右半线稿 ----------
  rect(730, 0, 1358, 978, fill: white)
  let thin = st(rgb("#111111"), 1.5pt)
  // 基座轮廓
  pl(((930, 820), (1010, 814), (1010, 930), (930, 936)), fill: white, stroke: thin, close: true)
  pl(((946, 842), (990, 838), (990, 908), (946, 912)), fill: white, stroke: st(rgb("#111111"), 1pt), close: true)
  // 竖臂
  pl(((934, 816), (922, 720), (940, 600), (986, 590), (1014, 640), (1024, 760), (1016, 824),
      (994, 838), (952, 838)), fill: white, stroke: thin, close: true)
  // 中弯
  pl(((940, 600), (948, 498), (980, 452), (1022, 452), (1050, 498), (1050, 590), (1014, 640), (986, 590)),
     fill: white, stroke: thin, close: true)
  // 横臂（向左）
  pl(((760, 300), (770, 232), (820, 190), (900, 170), (1010, 176), (1060, 204), (1076, 270),
      (1056, 340), (1000, 378), (920, 388), (850, 374), (790, 342), (760, 322)),
     fill: white, stroke: thin, close: true)
  // 腕部
  pl(((688, 270), (760, 250), (830, 252), (850, 306), (790, 336), (710, 332), (684, 306)),
     fill: white, stroke: thin, close: true)
  // 夹爪
  pl(((640, 164), (674, 128), (700, 170), (714, 234), (680, 246), (656, 210)), fill: white, stroke: thin, close: true)
  pl(((712, 142), (744, 130), (718, 180), (728, 244), (700, 250), (690, 200)), fill: white, stroke: thin, close: true)
  // 腕部内部圆弧细节
  curve(((690, 300), (720, 288), (748, 294), (764, 326)), stroke: st(rgb("#111111"), 1.2pt))
  // 关节圆圈（螺栓）
  for (x, y, r) in ((962, 862, 12), (986, 760, 12), (1006, 640, 12), (960, 520, 12), (1020, 360, 12), (900, 260, 12)) {
    circle(x, y, r, fill: white, stroke: thin)
    circle(x, y, 3, fill: rgb("#111111"), stroke: none)
  }
  // 两个坐标三轴
  let axes(x, y) = {
    arr((x, y), (x, y - 62), col: rgb("#1f4fa8"), t: 2.8pt, scale: 0.6)
    arr((x, y), (x + 58, y), col: rgb("#1e9e3c"), t: 2.8pt, scale: 0.6)
    arr((x, y), (x - 42, y + 34), col: rgb("#d62728"), t: 2.4pt, scale: 0.55)
  }
  axes(690, 110)
  txt(1112, 96, [工具坐标系], size: 13pt, fill: rgb("#111111"), anchor: "west")
  axes(966, 962)
  txt(1076, 950, [基座坐标系], size: 13pt, fill: rgb("#111111"), anchor: "west")
})
