// 图 10.5 寄生蠕虫（鳍鳅类宿主）生活史中的化学线索与迁移示意图
// 主图：河流自左上森林（青绿陆地、棕色崖壁）流经低地注入湖泊（右侧剖块，蓝绿渐变水体），
//   红色虚线示寄生虫在河流—河口羽流（river plume）—湖泊（lake）间的迁移轨迹；
// 三个插图：
//   a（右上）：alarm cue, or no migratory cue——报警线索下幼虫（红色波状）不迁移/迁移失败（红叉），
//      右侧 3 尾成鱼（♂ ♀）留在原处；
//   b（左下）：migratory cue——迁移线索下幼虫随黄箭头向右侧 3 尾成鱼迁移；
//   c（顶部）：mating pheromone（配对信息素：左鱼释放红色波浪线吸引右鱼，红箭头）与
//      nests（巢：右鱼产卵，黄色小圆点，黑箭头）。
#set page(width: 13.0cm, height: 11.71cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1504
#let u = 13.0cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 9pt, weight: "regular", anchor: "center", ang: 0deg) = draw.content(P(x, y), text(size: size, weight: weight, fill: black, rotate(ang, reflow: true, body)), anchor: anchor)

#let ink = rgb(20, 18, 20)
#let teal-land = rgb(78, 191, 168)
#let teal-fish = rgb(88, 184, 176)
#let river-col = rgb(190, 228, 240)
#let lake-col = rgb(214, 241, 248)
#let cliff-d = rgb(74, 46, 34)
#let cliff-r = rgb(122, 64, 52)
#let cliff-m = rgb(61, 31, 38)
#let redc = rgb(232, 70, 70)
#let yellow = rgb(246, 220, 130)

#context canvas({
  draw.rect((0pt, 0pt), (13.0cm, -11.71cm), fill: white, stroke: none)

  // ================= 主图：地质块体（自下而上） =================
  // 左侧崖壁分层
  draw.line(..((0, 340), (120, 400), (240, 600), (335, 860), (335, 1060), (150, 900), (0, 860)).map(p => P(p.at(0), p.at(1))), close: true, fill: cliff-d, stroke: none)
  draw.line(..((0, 650), (150, 720), (335, 900), (335, 1060), (180, 920), (0, 820)).map(p => P(p.at(0), p.at(1))), close: true, fill: cliff-r, stroke: none)
  draw.line(..((0, 800), (180, 900), (335, 1040), (335, 1170), (130, 1080), (0, 1000)).map(p => P(p.at(0), p.at(1))), close: true, fill: cliff-m, stroke: none)
  // 陆地顶面（青绿色）
  let land = ((0, 305), (170, 265), (300, 300), (430, 285), (560, 350), (685, 400), (740, 400), (775, 470), (815, 520), (850, 620), (900, 690), (1000, 680), (1130, 780), (1250, 860), (1400, 960), (1560, 1010), (1560, 1120), (1300, 1180), (1110, 1080), (900, 1010), (760, 1040), (335, 860), (0, 740))
  draw.line(..land.map(p => P(p.at(0), p.at(1))), close: true, fill: teal-land, stroke: none)

  // 湖泊块体：顶面 + 两个渐变侧面
  draw.line(..((770, 1060), (1000, 1020), (1300, 1090), (1660, 1130), (1430, 1210), (1110, 1300), (780, 1120)).map(p => P(p.at(0), p.at(1))), close: true, fill: lake-col, stroke: none)
  // 左前侧面（由浅到深蓝的竖向切片）
  for i in range(0, 40) {
    let t = i / 39.0
    let col = rgb(int(190 - 130 * t), int(230 - 110 * t), int(244 - 90 * t))
    let y0 = 1120 + t * 0
    // 竖条沿斜边
    let x0 = 780 + t * 330
    let x1 = x0 + 9
    draw.line(P(x0, 1120 + (x0 - 780) * 0.636), P(x0, 1180 + (x0 - 780) * 0.636 + 120), stroke: (paint: col, thickness: 3pt))
  }
  // 更简洁的底面渐变覆盖
  draw.line(..((780, 1120), (1110, 1330), (1110, 1445), (780, 1190)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(96, 160, 196), stroke: none)
  draw.line(..((780, 1160), (1110, 1385), (1110, 1445), (780, 1190)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(50, 112, 150), stroke: none)
  draw.line(..((1110, 1330), (1430, 1210), (1430, 1300), (1110, 1445)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(140, 198, 224), stroke: none)
  draw.line(..((1110, 1380), (1430, 1250), (1430, 1300), (1110, 1445)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(70, 138, 178), stroke: none)

  // ================= 河流与河口羽流 =================
  let river = ((300, 365), (360, 360), (450, 390), (540, 420), (600, 500), (640, 590), (720, 650), (780, 720), (800, 780), (860, 840), (940, 870), (990, 930), (970, 1000), (1000, 1050),
    (930, 1040), (900, 960), (860, 900), (790, 840), (740, 760), (700, 700), (620, 640), (580, 560), (520, 500), (450, 470), (400, 420), (310, 400))
  draw.line(..river.map(p => P(p.at(0), p.at(1))), close: true, fill: river-col, stroke: none)
  // 河口羽流（浅色扇形扩散入湖）
  draw.line(..((940, 1000), (1040, 1000), (1150, 1050), (1250, 1120), (1150, 1150), (1020, 1110), (930, 1060)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(196, 232, 244), stroke: none)
  // 湖岸黄色沉积带
  draw.catmull(..((690, 975), (760, 965), (840, 990), (930, 975), (1000, 940), (1060, 950), (1120, 920)).map(p => P(p.at(0), p.at(1))), stroke: (paint: yellow, thickness: 6pt))
  // 红色虚线迁移路径（沿河向下，河口盘旋，入湖）
  let rdash = (paint: redc, thickness: 2.2pt, dash: (array: (8pt, 5pt), phase: 0pt))
  draw.catmull(..((600, 600), (645, 660), (700, 740), (760, 800), (840, 870), (900, 940), (960, 1010), (1010, 1050)).map(p => P(p.at(0), p.at(1))), stroke: rdash)
  draw.catmull(..((1010, 1050), (1060, 1010), (1110, 1040), (1070, 1090), (990, 1100)).map(p => P(p.at(0), p.at(1))), stroke: rdash)
  draw.catmull(..((990, 1100), (900, 1110), (860, 1070), (920, 1020), (1000, 1055)).map(p => P(p.at(0), p.at(1))), stroke: rdash)
  draw.catmull(..((1030, 1050), (1120, 1020), (1220, 1040), (1300, 1100), (1370, 1140)).map(p => P(p.at(0), p.at(1))), stroke: rdash)
  // 河中的小红箭头（指向下游方向）
  draw.line(P(906, 1002), P(930, 1020), stroke: (paint: redc, thickness: 3pt))
  draw.line(P(930, 1020), P(910, 1020), stroke: (paint: redc, thickness: 3pt))
  draw.line(P(930, 1020), P(928, 1000), stroke: (paint: redc, thickness: 3pt))

  // 树木与小土丘（沿河）
  let tree(cx, cy, sz: 1.0) = {
    draw.line(..((cx, cy), (cx - 10 * sz, cy - 42 * sz), (cx - 22 * sz, cy - 34 * sz)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(46, 120, 92), stroke: none)
    draw.line(P(cx, cy), P(cx + 2 * sz, cy - 30 * sz), stroke: (paint: rgb(50, 70, 55), thickness: 2pt))
    draw.line(..((cx - 28 * sz, cy - 18 * sz), (cx, cy - 70 * sz), (cx + 26 * sz, cy - 20 * sz), (cx + 10 * sz, cy - 8 * sz)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(46, 110, 85), stroke: none)
  }
  tree(55, 330, sz: 1.2)
  tree(480, 770, sz: 1.1)
  draw.line(..((430, 790), (470, 775), (510, 790), (480, 805)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(74, 50, 40), stroke: none)
  tree(1160, 920, sz: 1.3)
  tree(1270, 935, sz: 1.1)
  draw.line(..((1110, 950), (1150, 940), (1185, 955), (1140, 965)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(74, 50, 40), stroke: none)
  tree(845, 1045, sz: 1.1)

  // ================= 鱼类（细长鳗形，青绿色） =================
  let eel(cx, cy, s: 1.0) = {
    let body = ((112, 0), (98, -11), (70, -15), (30, -13), (-10, -9), (-50, -6), (-78, -2), (-96, -10), (-118, -6), (-132, -13), (-122, 2), (-100, -1), (-80, 6), (-40, 10), (10, 12), (58, 11), (92, 7))
    let tf = (px, py) => P(cx + px * s, cy + py * s)
    draw.line(..body.map(q => tf(q.at(0), q.at(1))), close: true, fill: teal-fish, stroke: (paint: ink, thickness: 0.8pt))
    // 白色腹带
    draw.catmull(..((95, 4), (50, 7), (0, 7), (-50, 4), (-80, 3)).map(q => tf(q.at(0), q.at(1))), stroke: (paint: white, thickness: 2.2pt * s))
    draw.circle(tf(92, -4), radius: 3.2 * u, fill: ink, stroke: none)
  }

  // ================= 标签框（river plume / lake） =================
  draw.rect(P(1190, 1088), P(1390, 1138), fill: white, stroke: (paint: ink, thickness: 1.8pt))
  T(1290, 1113, [河流羽流], size: 11pt)
  draw.rect(P(1030, 1280), P(1175, 1334), fill: white, stroke: (paint: ink, thickness: 1.8pt))
  T(1102, 1307, [湖泊], size: 11pt)
  // 湖中的鳗形鱼
  eel(1380, 1175, s: 1.9)

  // ================= 插图 a（右上） =================
  draw.rect(P(900, 437), P(1656, 751), fill: white, stroke: (paint: ink, thickness: 2pt))
  T(878, 388, [a], size: 18pt, weight: "bold")
  T(1185, 468, [报警信号，或无洄游信号], size: 11pt)
  // 圆：上半水色，下半浅粉（幼虫）；红色 X
  let ac = (1040, 596)
  draw.circle(P(ac.at(0), ac.at(1)), radius: 102 * u, fill: rgb(214, 236, 246), stroke: none)
  draw.line(..((960, 590), (1120, 590), (1024, 668), (1024, 700), (1056, 700), (1056, 668), (960, 588)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(200, 232, 244), stroke: none)
  draw.circle(P(ac.at(0), ac.at(1)), radius: 102 * u, stroke: (paint: ink, thickness: 2pt))
  // 幼虫（红色波状线）
  for i in range(0, 7) {
    let lx = 962 + calc.rem(i, 4) * 40
    let ly = 612 + calc.quo(i, 4) * 34 + calc.rem(i, 2) * 10
    draw.bezier(P(lx, ly), P(lx + 10, ly - 14), P(lx + 22, ly + 14), P(lx + 34, ly - 2), stroke: (paint: rgb(205, 70, 70), thickness: 2.2pt))
  }
  // 红叉
  let cross(cx, cy, r, th: 5pt) = {
    draw.line(P(cx - r, cy - r), P(cx + r, cy + r), stroke: (paint: rgb(232, 80, 76), thickness: th))
    draw.line(P(cx - r, cy + r), P(cx + r, cy - r), stroke: (paint: rgb(232, 80, 76), thickness: th))
  }
  cross(1034, 588, 44, th: 6pt)
  // 黄色粗箭头（自圆向右）
  let yarrow(x0, x1, cy) = {
    let pts = ((x0, cy - 22), (x1 - 46, cy - 22), (x1 - 46, cy - 46), (x1, cy), (x1 - 46, cy + 46), (x1 - 46, cy + 22), (x0, cy + 22))
    for p in pts { }
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(250, 226, 146), stroke: (paint: ink, thickness: 2pt))
  }
  yarrow(1142, 1326, 596)
  cross(1236, 592, 28, th: 5pt)
  // 三尾成鱼与性别符号
  eel(1430, 552, s: 1.25)
  eel(1430, 600, s: 1.25)
  eel(1430, 660, s: 1.25)
  T(1380, 480, [♂], size: 15pt)
  T(1432, 480, [♀], size: 15pt)

  // ================= 插图 b（左下） =================
  draw.rect(P(12, 832), P(724, 1172), fill: white, stroke: (paint: ink, thickness: 2pt))
  T(38, 790, [b], size: 18pt, weight: "bold")
  T(120, 860, [洄游信号], size: 11pt)
  let bc = (140, 1012)
  draw.circle(P(bc.at(0), bc.at(1)), radius: 102 * u, fill: rgb(214, 236, 246), stroke: none)
  draw.line(..((48, 1000), (232, 1000), (232, 1024), (48, 1024)).map(p => P(p.at(0), p.at(1))), close: true, fill: rgb(150, 216, 232), stroke: none)
  draw.circle(P(bc.at(0), bc.at(1)), radius: 102 * u, stroke: (paint: ink, thickness: 2pt))
  for i in range(0, 8) {
    let lx = 70 + calc.rem(i, 4) * 38
    let ly = 1030 + calc.quo(i, 4) * 32 + calc.rem(i, 2) * 8
    draw.bezier(P(lx, ly), P(lx + 10, ly - 14), P(lx + 22, ly + 14), P(lx + 34, ly - 2), stroke: (paint: rgb(205, 70, 70), thickness: 2.2pt))
  }
  T(62, 1130, [幼虫], size: 11pt)
  // 黄色粗箭头（带黑边）
  yarrow(246, 442, 1012)
  // 三尾成鱼
  eel(520, 962, s: 1.35)
  eel(560, 1018, s: 1.35)
  eel(540, 1072, s: 1.35)
  T(478, 882, [♂], size: 15pt)
  T(532, 882, [♀], size: 15pt)

  // ================= 插图 c（顶部） =================
  draw.rect(P(165, 55), P(1289, 303), fill: white, stroke: (paint: ink, thickness: 2pt))
  T(160, 22, [c], size: 18pt, weight: "bold")
  T(437, 98, [交配信息素], size: 11pt)
  T(937, 94, [巢穴], size: 11pt)
  draw.line(P(735, 72), P(735, 282), stroke: (paint: ink, thickness: 2pt))
  // 左侧：配对信息素
  T(368, 144, [♂], size: 15pt)
  T(546, 140, [♀], size: 15pt)
  eel(330, 220, s: 1.25)
  eel(570, 220, s: 1.25)
  eel(330, 262, s: 1.25)
  eel(590, 262, s: 1.25)
  // 红色波浪信息素
  for i in range(0, 4) {
    let yy = 236 + i * 9
    draw.bezier(P(345, yy), P(420, yy - 10), P(490, yy + 10), P(560, yy), stroke: (paint: rgb(228, 80, 80), thickness: 1.8pt))
  }
  // 红色粗箭头
  let rarrow(x0, x1, cy) = {
    let pts = ((x0, cy - 12), (x1 - 20, cy - 12), (x1 - 20, cy - 26), (x1, cy), (x1 - 20, cy + 26), (x1 - 20, cy + 12), (x0, cy + 12))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: redc, thickness: 3pt))
  }
  rarrow(438, 502, 239)
  // 右侧：巢与卵
  T(903, 146, [♂], size: 15pt)
  T(1078, 140, [♀], size: 15pt)
  eel(840, 228, s: 1.25)
  eel(1070, 224, s: 1.25)
  // 黑色粗箭头
  let karrow(x0, x1, cy) = {
    let pts = ((x0, cy - 12), (x1 - 20, cy - 12), (x1 - 20, cy - 26), (x1, cy), (x1 - 20, cy + 26), (x1 - 20, cy + 12), (x0, cy + 12))
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 3pt))
  }
  karrow(932, 996, 232)
  // 卵（小圆点簇）
  for (ex, ey) in ((956, 264), (980, 252), (1000, 268), (1024, 252), (1040, 268), (1012, 288), (972, 286), (1036, 244)) {
    draw.circle(P(ex, ey), radius: 8 * u, fill: rgb(238, 240, 226), stroke: (paint: rgb(60, 70, 50), thickness: 1pt))
    draw.circle(P(ex, ey), radius: 3 * u, fill: rgb(80, 96, 60), stroke: none)
  }
})
