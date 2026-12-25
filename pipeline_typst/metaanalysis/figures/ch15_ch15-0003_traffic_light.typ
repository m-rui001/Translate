// ============================================================
// 图 15.x 悬挂的黄色交通信号灯（摄影作矢量示意近似）
// 原图：ch15_ch15-0003_traffic_light.jpg（3342×1338 px）
// 浅蓝灰天空与云层 + 左侧黄色信号灯组（顶部红灯亮起）。
// 照片作示意性简化，保留灯组布局、朝向与亮灯颜色。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 3342
#let PH = 1338
#let W = 16.0
#let u = W / PW
#let P(x, y) = (x * u, -y * u)
#let S(col, t) = (paint: col, thickness: t)
#let poly(pts, fill, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: stroke, close: true)
#let ell(x, y, rx, ry, fill, stroke: none) = draw.circle(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)

#let yel = rgb("#d4962a")
#let yelD = rgb("#a66e18")
#let yelL = rgb("#eab84c")
#let darko = rgb("#221a12")

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: rgb("#cddae2"), stroke: none)
  // 天空渐变（横带）
  draw.rect(P(0, 0), P(PW, 220), fill: rgb("#c2d2dc"), stroke: none)
  draw.rect(P(0, 950), P(PW, PH), fill: rgb("#dbe5ea"), stroke: none)
  // 柔光（左上）
  draw.rect(P(0, 0), P(900, 500), fill: rgb("#d2dde4"), stroke: none)

  // ---- 云层（右侧与右下）----
  let clouds = (
    (2520, 170, 240, 80), (2740, 230, 300, 90), (2960, 330, 260, 80), (2380, 300, 200, 60),
    (2640, 420, 320, 90), (2960, 470, 300, 90), (3200, 560, 240, 80), (2450, 560, 240, 70),
    (2760, 650, 340, 100), (3100, 740, 300, 90), (2500, 780, 280, 90), (2860, 860, 360, 100),
    (3230, 930, 240, 80), (2420, 980, 240, 70), (2760, 1060, 340, 90), (3140, 1140, 300, 90),
    (2500, 1200, 300, 90), (2860, 1260, 360, 90), (3240, 1280, 260, 70),
  )
  for (cx, cy, rx, ry) in clouds {
    ell(cx, cy, rx, ry, rgb("#edf1f3"))
  }
  for (cx, cy, rx, ry) in clouds {
    ell(cx - rx * 0.15, cy - ry * 0.25, rx * 0.62, ry * 0.55, rgb("#f7f9fa"))
  }
  // 云底淡灰阴影
  for (cx, cy, rx, ry) in ((2680, 300, 220, 40), (2900, 530, 220, 40), (2760, 740, 240, 40), (2600, 900, 220, 35), (2860, 1180, 280, 45)) {
    ell(cx, cy, rx, ry, rgb("#d8dfe3"))
  }

  // ================= 信号灯组 =================
  // ---- 顶部吊架与支架 ----
  draw.line(P(930, 20), P(960, 20), P(966, 120), P(940, 140), fill: rgb("#1e1e1e"), stroke: none)
  for k in range(5) {
    ell(946 + k * 16, 40 + k * 4, 12, 22, rgb("#2a2a2a"))
    ell(946 + k * 16, 40 + k * 4, 5, 10, rgb("#565656"))
  }
  // 灯组中部背板（竖长黄色箱体）
  poly(((812, 200), (1010, 150), (1240, 205), (1230, 900), (960, 960), (770, 890)), yelD)
  poly(((840, 220), (1010, 178), (1210, 225), (1200, 880), (965, 930), (800, 870)), yel)
  // 背板竖向加强筋
  for x in (880, 980, 1080) {
    draw.line(P(x, 215), P(x - 15, 880), stroke: S(yelD, 6pt))
  }

  // ---- 左侧一列三个灯罩（朝左）----
  for yy in (232, 440, 650) {
    let h = 168
    // 罩体
    poly(((610, yy), (760, yy - 14), (778, yy + h - 10), (632, yy + h)), yel)
    poly(((610, yy), (632, yy + h), (640, yy + h), (618, yy + 4)), yelL)
    // 灯口（黑）
    ell(604, yy + h / 2, 34, h / 2 - 2, darko)
    ell(604, yy + h / 2, 26, h / 2 - 12, rgb("#3a2e22"))
    // 安装座
    poly(((760, yy + 30), (800, yy + 20), (806, yy + 120), (770, yy + 132)), yelD)
  }

  // ---- 中央三个大灯罩（斜朝右前，顶部红灯亮）----
  // 顶灯（红灯）
  let cy1 = 165
  poly(((900, cy1), (1010, cy1 - 30), (1110, cy1 + 6), (1140, cy1 + 80), (1080, cy1 + 160), (930, cy1 + 150)), yel)
  poly(((900, cy1), (930, cy1 + 150), (960, cy1 + 148), (930, cy1 + 6)), yelL)
  ell(1090, cy1 + 84, 86, 96, rgb("#2a1a16"))
  // 红色发光条纹
  for k in range(7) {
    let t = k / 6.0
    let x0 = 1040 + t * 78
    let y0 = cy1 + 30 + t * 12
    draw.line(P(x0, y0), P(x0 + 12, y0 + 92), stroke: S(rgb("#e0453a"), 5pt))
  }
  ell(1084, cy1 + 84, 54, 62, rgb("#d13a30"))
  for k in range(5) {
    draw.line(P(1056 + k * 13, cy1 + 38), P(1062 + k * 13, cy1 + 132), stroke: S(rgb("#ff6a5a"), 4pt))
  }
  // 中灯
  let cy2 = 400
  poly(((850, cy2), (970, cy2 - 26), (1110, cy2 + 12), (1140, cy2 + 90), (1060, cy2 + 168), (900, cy2 + 150)), yel)
  poly(((850, cy2), (900, cy2 + 150), (930, cy2 + 148), (880, cy2 + 6)), yelL)
  ell(1074, cy2 + 88, 88, 92, darko)
  ell(1074, cy2 + 88, 70, 74, rgb("#33281c"))
  // 底灯
  let cy3 = 630
  poly(((830, cy3), (950, cy3 - 24), (1104, cy3 + 10), (1120, cy3 + 96), (1030, cy3 + 172), (880, cy3 + 150)), yel)
  poly(((830, cy3), (880, cy3 + 150), (910, cy3 + 148), (860, cy3 + 6)), yelL)
  ell(1040, cy3 + 90, 88, 92, darko)
  ell(1040, cy3 + 90, 70, 74, rgb("#33281c"))
  // 中央灯罩下方的小圆环/旋钮
  ell(930, cy3 + 190, 30, 34, yelD)
  ell(930, cy3 + 190, 18, 22, rgb("#6b4a16"))

  // ---- 右侧一列三个灯罩（朝右）----
  for (yy, col) in ((290, yel), (480, yel), (670, yel)) {
    let h = 160
    poly(((1190, yy), (1340, yy + 6), (1338, yy + h), (1186, yy + h - 10)), col)
    poly(((1186, yy + h - 10), (1338, yy + h), (1336, yy + h - 16), (1188, yy + h - 26)), yelD)
    poly(((1200, yy + 4), (1340, yy + 14), (1338, yy + 30), (1200, yy + 20)), yelL)
    ell(1362, yy + h / 2, 28, h / 2 - 6, darko)
    ell(1362, yy + h / 2, 20, h / 2 - 14, rgb("#3a2e22"))
  }
  // 右下黑色深绿色灯罩（朝向略下）
  poly(((1210, 830), (1330, 820), (1352, 900), (1230, 922)), rgb("#1c2a2a"))
  ell(1286, 902, 58, 22, rgb("#101818"))

  // ---- 底部支架与吊钩 ----
  poly(((850, 900), (1030, 880), (1050, 960), (870, 990)), yelD)
  draw.line(P(900, 960), P(886, 1060), P(908, 1078), P(924, 990), fill: yel, stroke: none)
  draw.line(P(960, 950), P(964, 1065), P(996, 1072), P(992, 955), fill: yel, stroke: none)
  draw.line(P(1010, 940), P(1018, 1050), P(1048, 1052), P(1036, 935), fill: yel, stroke: none)
  // 螺栓点
  for (bx, by) in ((820, 260), (800, 470), (790, 680), (1010, 240), (1000, 600), (1180, 300), (1180, 480), (1180, 670)) {
    ell(bx, by, 10, 10, yelD)
  }
})
