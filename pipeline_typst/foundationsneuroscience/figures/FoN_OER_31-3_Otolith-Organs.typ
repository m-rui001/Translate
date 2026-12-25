// ============================================================
//  图：耳石器官（FoN_OER_31-3_Otolith-Organs，1281x~450）
//  左：内耳（半规管与耳蜗），蓝色所示为椭圆囊与球囊（耳石器官）；
//  右：放大框——球囊与椭圆囊的斑（striola）及毛细胞排列。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 450 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 450), fill: white, stroke: none)

  // ---------- 左：内耳（粉色） ----------
  let fill = rgb("#f4d0c8")
  let oc = 2.4pt + black
  // 耳蜗
  draw.circle(P(860, 280), radius: 100 * u, fill: fill, stroke: oc)
  for i in range(4) {
    draw.arc(P(860, 280), start: 0deg, stop: 340deg, radius: (78 - i * 20) * u, stroke: 1.8pt + black)
  }
  // 半规管（大环）
  draw.bezier(P(560, 360), P(500, 200), P(540, 280), P(510, 230), stroke: oc)
  draw.bezier(P(500, 200), P(640, 130), P(550, 160), P(600, 135), stroke: oc)
  draw.bezier(P(640, 130), P(700, 320), P(690, 200), P(700, 260), stroke: oc)
  draw.bezier(P(560, 410), P(580, 480), P(565, 445), P(578, 470), stroke: oc)
  draw.bezier(P(580, 480), P(700, 470), P(640, 490), P(680, 480), stroke: oc)
  draw.bezier(P(700, 470), P(680, 350), P(690, 420), P(685, 385), stroke: oc)
  // 前庭区（连接部）
  draw.bezier(P(700, 300), P(780, 280), P(740, 280), P(760, 278), stroke: oc)
  // 椭圆囊（蓝色，小弯豆）
  draw.bezier(P(690, 320), P(720, 330), P(700, 325), P(712, 330), stroke: 1.8pt + black)
  draw.bezier(P(720, 330), P(725, 360), P(730, 345), P(730, 355), stroke: 1.8pt + black)
  draw.bezier(P(725, 360), P(695, 365), P(715, 365), P(705, 366), stroke: 1.8pt + black)
  draw.bezier(P(695, 365), P(690, 320), P(685, 345), P(686, 332), stroke: 1.8pt + black)
  draw.bezier(P(693, 328), P(715, 335), P(702, 330), P(710, 333), stroke: 1.4pt + black)
  draw.bezier(P(715, 335), P(718, 358), P(722, 345), P(721, 353), stroke: 1.4pt + black)
  draw.bezier(P(718, 358), P(696, 360), P(710, 362), P(702, 361), stroke: 1.4pt + black)
  draw.bezier(P(696, 360), P(693, 328), P(690, 345), P(691, 336), stroke: 1.4pt + black)
  // 球囊（蓝色，小弯豆，偏下）
  draw.bezier(P(720, 400), P(750, 405), P(730, 400), P(742, 403), stroke: 1.8pt + black)
  draw.bezier(P(750, 405), P(755, 435), P(760, 420), P(760, 430), stroke: 1.8pt + black)
  draw.bezier(P(755, 435), P(725, 438), P(745, 440), P(732, 440), stroke: 1.8pt + black)
  draw.bezier(P(725, 438), P(720, 400), P(716, 420), P(717, 410), stroke: 1.8pt + black)
  // 内部细条纹
  for i in range(3) {
    draw.line(P(730 + i * 8, 412), P(732 + i * 8, 432), stroke: 1.2pt + black)
  }

  // ---------- 右：放大框（立方体示意） ----------
  // 立方体边框（透视）
  draw.line(..(P(900, 180), P(1100, 150), P(1150, 190), P(950, 220)), close: true, stroke: 1.8pt + black)
  draw.line(..(P(900, 180), P(900, 380), P(950, 420), P(950, 220)), close: true, stroke: 1.8pt + black)
  draw.line(P(950, 420), P(1150, 390), P(1150, 190), stroke: 1.8pt + black)
  draw.line(P(950, 220), P(1150, 190), stroke: 1.8pt + black)
  // 球囊（蓝色豆形，左上壁）
  draw.bezier(P(960, 240), P(990, 220), P(970, 225), P(982, 218), stroke: 1.8pt + black)
  draw.bezier(P(990, 220), P(1000, 300), P(1005, 260), P(1002, 285), stroke: 1.8pt + black)
  draw.bezier(P(1000, 300), P(970, 320), P(990, 315), P(978, 320), stroke: 1.8pt + black)
  draw.bezier(P(970, 320), P(960, 240), P(955, 280), P(956, 260), stroke: 1.8pt + black)
  for i in range(5) {
    draw.line(P(975 + i * 4, 240 + i * 12), P(980 + i * 4, 250 + i * 12), stroke: 1.1pt + black)
  }
  // 椭圆囊（蓝色，右下）
  draw.bezier(P(1040, 360), P(1100, 340), P(1060, 345), P(1085, 340), stroke: 1.8pt + black)
  draw.bezier(P(1100, 340), P(1130, 380), P(1125, 355), P(1132, 370), stroke: 1.8pt + black)
  draw.bezier(P(1130, 380), P(1070, 400), P(1110, 395), P(1090, 400), stroke: 1.8pt + black)
  draw.bezier(P(1070, 400), P(1040, 360), P(1050, 385), P(1042, 372), stroke: 1.8pt + black)
  // 斑（striola）弯线与毛细胞点列
  draw.bezier(P(1060, 365), P(1090, 365), P(1070, 360), P(1082, 362), stroke: 2pt + black)
  draw.bezier(P(1090, 365), P(1110, 380), P(1100, 370), P(1108, 378), stroke: 2pt + black)
  for i in range(6) {
    draw.line(P(1055 + i * 8, 372 + i * 2), P(1052 + i * 8, 384 + i * 2), stroke: 1.1pt + black)
  }

  // ---------- 标签 ----------
  T(P(780, 165), [椭圆囊], size: 13pt)
  draw.line(P(780, 180), P(710, 330), stroke: 1.8pt + black)
  T(P(890, 165), [球囊], size: 13pt)
  draw.line(P(890, 180), P(740, 405), stroke: 1.8pt + black)
  T(P(760, 100), [耳石器官], size: 13pt)
  draw.line(P(700, 70), P(880, 70), stroke: 2pt + black)
  draw.line(P(700, 70), P(700, 85), stroke: 2pt + black)
  draw.line(P(880, 70), P(880, 85), stroke: 2pt + black)
  T(P(940, 460), [耳蜗], size: 13pt)
  draw.line(P(940, 440), P(940, 382), stroke: 1.8pt + black)

  T(P(1060, 210), [微纹], size: 13pt)
  draw.line(P(1060, 225), P(980, 235), stroke: 1.8pt + black)
  draw.line(P(1060, 225), P(1085, 360), stroke: 1.8pt + black)
  T(P(900, 330), [球囊], size: 13pt, anchor: "end")
  T(P(1060, 480), [椭圆囊], size: 13pt)
})
