// =====================================================================
// 图 11.25 —— 巴斯塔姆（Bastam）城堡平面图（Kleiss 1979：Abb. 36）
// 原图：figures/fig_11.25.jpg（927×518）
// 说明：地形用晕渲排线（坡面短斜线）与岩石坡线表示；粗黑线为现存墙体
//       （ERHALTENE MAUERN），灰色/斜线为墙-碎石-平台（MAUER - SCHUTTWÄLLE
//       UND TERRASSEN），白色区为岩面加工（FELSARBEITUNGEN）；
//       标注（德文）：GRABUNG、NORD、NORD-WEST、SÜD-WEST、2 TÜRME、GANG、
//       KAMM、TÜRME、TREPPE、TOR、SATTEL 1923 m、TURM、GRABEN、DER BASTAM、
//       FELSWANDSCHON、WEG NACH QARA ZIA EDDIN、BEWÄSSERUNGSKANAL、
//       FELDER UND PFLANZUNGEN、HÄUSER DER UNTERSTADT、TAL 200 m、
//       SCHNITT A-A'、图例（3 项）、底部 0–100 M 比例尺与指北针。
//       墙体、排线与建筑为简化示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 927
#let H = 518
#let u = 17.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 17.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#151515")
#let grey = rgb("#8a8a8a")
#let greyl = rgb("#bdbdbd")
#let greyf = rgb("#d6d6d6")

// 折线
#let pl(pts, th: 0.7pt, col: ink, close: false, dash: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if dash == none { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th, join: "round")) }
  else { draw.line(close: close, ..arr, stroke: (paint: col, thickness: th, dash: dash, join: "round")) }
}
// 填充多边形
#let poly(pts, fill, col: none, th: 0.7pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  if col == none { draw.line(close: true, ..arr, fill: fill, stroke: none) }
  else { draw.line(close: true, ..arr, fill: fill, stroke: (paint: col, thickness: th)) }
}
// 文字
#let t(x, y, s, sz: 5.8pt, anchor: "center", rot: 0deg) = {
  let body = text(size: sz)[#s]
  if rot == 0deg { draw.content(P(x, y), body, anchor: anchor) }
  else { draw.content(P(x, y), rotate(rot, reflow: true, body), anchor: anchor) }
}
// 晕渲排线带：沿折线带法向短线
#let hachband(pts, h: 5, step: 3.2, side: 1) = {
  for i in range(pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    let dx = x1 - x0
    let dy = y1 - y0
    let len = calc.sqrt(dx * dx + dy * dy)
    let m = int(len / step)
    for j in range(m) {
      let tt = j / m
      let xx = x0 + dx * tt
      let yy = y0 + dy * tt
      draw.line(P(xx, yy), P(xx - side * dy / len * h, yy + side * dx / len * h), stroke: (paint: grey, thickness: 0.45pt))
    }
  }
}
// 岩石坡面（不规则波浪线填充带）
#let rockband(pts, amp: 3, step: 6) = {
  for i in range(pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    let n = int(calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0)) / step)
    let q = ()
    for j in range(n + 1) {
      let tt = j / n
      q.push((x0 + (x1 - x0) * tt, y0 + (y1 - y0) * tt + amp * calc.sin(j * 1.7)))
    }
    pl(q, th: 0.55pt, col: rgb("#555555"))
  }
}
// 粗黑墙段
#let wl(pts, th: 3.2pt) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(..arr, stroke: (paint: ink, thickness: th, join: "round"))
}
// 灰色建筑块
#let bldg(x0, y0, x1, y1, fillc: greyf, th: 0.7pt, col: ink) = {
  if col == none { draw.rect(P(x0, y0), P(x1, y1), fill: fillc, stroke: none) }
  else { draw.rect(P(x0, y0), P(x1, y1), fill: fillc, stroke: (paint: col, thickness: th)) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 地形：晕渲排线 ====================
  // 北坡（沿北墙外侧的等高排线带）
  hachband(((30, 50), (120, 34), (220, 40), (310, 56), (390, 78), (470, 96), (560, 110), (650, 118), (730, 112), (800, 96), (860, 80), (920, 70)), h: 12, step: 4.5)
  hachband(((30, 72), (130, 58), (240, 64), (330, 82), (420, 102), (520, 118), (620, 130), (720, 132), (800, 120), (900, 96)), h: 10, step: 4.5)
  // 南坡（大范围同心排线，自西向东弯向南）
  hachband(((10, 120), (60, 110), (120, 118), (180, 140), (230, 170), (270, 200)), h: 10, step: 4.2)
  hachband(((10, 150), (70, 138), (130, 150), (180, 176), (230, 206), (260, 230)), h: 10, step: 4.2)
  hachband(((0, 190), (60, 176), (130, 188), (190, 216), (240, 246)), h: 10, step: 4.2)
  hachband(((0, 232), (70, 216), (140, 226), (200, 254), (256, 286)), h: 10, step: 4.2)
  hachband(((0, 276), (70, 262), (140, 270), (210, 296), (260, 322)), h: 10, step: 4.2)
  hachband(((0, 322), (80, 306), (150, 316), (226, 342), (290, 366)), h: 10, step: 4.2)
  hachband(((10, 368), (90, 354), (170, 362), (246, 386), (320, 410), (400, 428)), h: 10, step: 4.2)
  hachband(((0, 414), (90, 400), (180, 408), (270, 430), (360, 450)), h: 10, step: 4.2)
  hachband(((30, 356), (120, 340), (200, 356), (280, 380), (360, 398), (450, 408)), h: 8, step: 4.4)
  // 东南坡与南坡东段
  hachband(((270, 330), (340, 360), (420, 378), (500, 384), (580, 378), (650, 360), (720, 340)), h: 10, step: 4.4)
  hachband(((300, 302), (380, 330), (470, 350), (560, 352), (640, 340), (710, 316)), h: 9, step: 4.4)
  hachband(((360, 282), (440, 304), (530, 322), (620, 318), (700, 300), (770, 270)), h: 9, step: 4.4)
  hachband(((430, 262), (510, 280), (600, 288), (680, 272), (750, 246), (820, 220)), h: 8, step: 4.4)
  // 东端山脊排线
  hachband(((620, 150), (700, 168), (780, 160), (850, 140), (910, 124)), h: 8, step: 4.4)
  hachband(((660, 210), (740, 226), (820, 214), (900, 190)), h: 7, step: 4.4)

  // ==================== 岩石坡与等高线（波浪线） ====================
  rockband(((120, 160), (190, 140), (260, 150), (330, 180), (400, 196), (470, 190), (540, 170), (610, 158), (680, 168), (740, 190)), amp: 2.5)
  rockband(((160, 196), (230, 180), (300, 196), (370, 222), (450, 232), (530, 214), (600, 190), (670, 190), (740, 212)), amp: 2.5)
  rockband(((60, 236), (130, 220), (200, 232), (270, 254), (340, 262), (410, 250), (480, 232)), amp: 2.5)
  rockband(((200, 290), (270, 282), (340, 300), (420, 320), (500, 310), (570, 284)), amp: 2.5)
  rockband(((100, 330), (180, 316), (250, 336), (320, 362), (390, 372)), amp: 2.5)
  // 岩石陡坎（密集短竖线组）
  for i in range(30) {
    let xx = 150 + i * 13
    let yy = 300 + calc.rem(i * 7, 26)
    draw.line(P(xx, yy), P(xx + 2, yy + 10), stroke: (paint: ink, thickness: 0.7pt))
  }
  for i in range(26) {
    let xx = 520 + i * 13
    let yy = 300 + calc.rem(i * 5, 18)
    draw.line(P(xx, yy), P(xx + 2, yy + 9), stroke: (paint: ink, thickness: 0.7pt))
  }

  // ==================== 西南山脊小路（斜向通左下） ====================
  pl(((40, 60), (90, 90), (140, 130), (190, 170), (240, 210), (270, 240)), th: 0.8pt, col: grey)
  // 南侧通道（沿等高线的双线）
  pl(((0, 470), (80, 456), (170, 470), (270, 490), (370, 500), (470, 498)), th: 1.0pt)
  pl(((0, 476), (80, 462), (170, 476), (270, 496), (370, 506)), th: 0.7pt)
  // 右下斜向虚线（Construction / canal）
  pl(((880, 460), (800, 470), (730, 490), (690, 512)), th: 0.8pt, dash: (5pt, 3pt), col: grey)

  // ==================== 北墙（粗黑） ====================
  // 北缘长墙（自西北向东北再折向东）
  wl(((36, 36), (80, 30), (140, 38), (196, 50)), th: 2.6pt)
  wl(((120, 58), (170, 62), (200, 70), (240, 70)), th: 2.2pt)
  wl(((238, 76), (280, 72), (320, 80), (360, 96), (400, 108), (440, 110), (470, 120), (500, 136), (530, 140)), th: 2.6pt)
  // 东北方大折角墙（矩形轮廓）
  wl(((430, 60), (520, 76), (600, 96), (680, 122), (720, 150)), th: 3.0pt)
  wl(((430, 60), (420, 84), (436, 96)), th: 2.6pt)
  // 左上方“建筑群”（GRABUNG）：一排小房间
  wl(((196, 28), (236, 44), (250, 20), (270, 24), (262, 62), (236, 70), (226, 56), (196, 40)), th: 2.6pt)
  bldg(250, 22, 286, 54, fillc: rgb("#e0e0e0"))
  for i in range(3) { draw.line(P(250 + i * 12, 22), P(250 + i * 12, 54), stroke: (paint: ink, thickness: 1.2pt)) }
  for i in range(3) { draw.line(P(250, 32 + i * 10), P(286, 32 + i * 10), stroke: (paint: ink, thickness: 0.8pt)) }
  // 北墙中段的塔/门
  wl(((246, 70), (252, 62), (260, 70)), th: 2.4pt)
  wl(((330, 84), (338, 76), (346, 86)), th: 2.4pt)
  // 左端小方块（建筑）
  for (x, y) in ((16, 36), (22, 62), (34, 70), (60, 58)) {
    draw.rect(P(x, y), P(x + 7, y + 7), fill: ink, stroke: ink)
  }

  // ==================== 中部：主要建筑群与城墙 ====================
  // 西侧纵向墙（自北墙向南）
  wl(((300, 96), (296, 130), (304, 160), (300, 188), (308, 214), (300, 238)), th: 2.8pt)
  wl(((300, 238), (270, 244), (240, 250), (214, 252)), th: 2.8pt)
  wl(((214, 252), (212, 272), (226, 280), (238, 272)), th: 2.6pt)
  // 西侧院落（L 形，围绕小建筑）
  wl(((150, 150), (190, 146), (220, 156), (250, 152), (262, 162)), th: 2.2pt)
  wl(((150, 150), (144, 172), (158, 190), (150, 214)), th: 2.2pt)
  bldg(172, 158, 196, 180, fillc: greyf)
  bldg(156, 200, 186, 222, fillc: greyf)
  // 中央大建筑（围合院落，含一排小室）
  wl(((380, 130), (430, 128), (470, 140), (470, 196), (430, 208), (388, 204), (380, 170)), th: 3.0pt)
  // 内部小室（灰色块）
  bldg(392, 140, 416, 158, fillc: rgb("#e2e2e2"))
  bldg(424, 140, 452, 158, fillc: rgb("#e2e2e2"))
  bldg(392, 166, 416, 190, fillc: rgb("#c9c9c9"))
  bldg(392, 190, 462, 202, fillc: ink, col: none)
  // 中央东侧一组建筑（排房，带斜线）
  bldg(460, 110, 506, 142, fillc: rgb("#d9d9d9"))
  for i in range(4) { draw.line(P(460 + i * 12, 110), P(460 + i * 12, 142), stroke: (paint: ink, thickness: 1.0pt)) }
  wl(((452, 106), (470, 100), (520, 120), (512, 148)), th: 2.6pt)
  // 中央偏右建筑（斜置小室群，Kleiss 图中“2 TÜRME”东侧）
  wl(((520, 124), (548, 134), (572, 158), (600, 152), (612, 166)), th: 2.8pt)
  bldg(538, 136, 560, 154, fillc: greyf)
  bldg(560, 146, 586, 162, fillc: greyf)
  bldg(548, 162, 576, 176, fillc: greyf)
  // 东部建筑群（排房长条：灰色长条 + 黑边）
  bldg(690, 196, 800, 212, fillc: rgb("#dedede"))
  for i in range(9) { draw.line(P(692 + i * 12, 196), P(692 + i * 12, 212), stroke: (paint: ink, thickness: 1.0pt)) }
  bldg(704, 214, 760, 224, fillc: ink, col: none)
  bldg(770, 196, 820, 214, fillc: rgb("#dedede"))
  for i in range(4) { draw.line(P(772 + i * 12, 196), P(772 + i * 12, 214), stroke: (paint: ink, thickness: 1.0pt)) }
  // 东端门道与斜墙
  wl(((800, 190), (836, 180), (846, 190), (826, 206)), th: 2.8pt)
  wl(((820, 208), (850, 222), (864, 236)), th: 2.8pt)
  // 东北小建筑群（TREPPE/TÜRME 区）
  bldg(626, 160, 650, 180, fillc: greyf)
  bldg(632, 182, 656, 200, fillc: greyf)

  // ==================== 南侧下城（HÄUSER DER UNTERSTADT） ====================
  // 大屋址（矩形墙，左下）
  wl(((300, 356), (356, 380), (372, 410), (344, 428), (310, 420)), th: 2.6pt)
  for i in range(6) { draw.line(P(330 + i * 6, 368 + i * 3), P(338 + i * 6, 396 + i * 3), stroke: (paint: ink, thickness: 0.8pt)) }
  // 小圆/小方块（下城房屋，密集）
  for i in range(80) {
    let xx = 300 + calc.rem(i * 23 + 5, 260)
    let yy = 340 + calc.rem(i * 17 + 3, 76)
    if not (xx > 300 and xx < 376 and yy > 350 and yy < 430) {
      if calc.rem(i, 3) == 0 { draw.rect(P(xx, yy), P(xx + 5, yy + 4), stroke: (paint: ink, thickness: 0.6pt)) }
      else { draw.circle(P(xx, yy), radius: 2.0 * L, stroke: (paint: ink, thickness: 0.6pt)) }
    }
  }
  // 下城石墙/台地
  wl(((360, 380), (392, 386), (420, 382), (436, 394)), th: 2.0pt)
  wl(((400, 408), (440, 416), (470, 410)), th: 2.0pt)

  // ==================== 右上：道路与灌溉渠 ====================
  // 右上斜向大路（双线）
  pl(((700, 5), (790, 20), (860, 40), (906, 64)), th: 2.0pt)
  pl(((704, 10), (790, 26), (860, 46), (908, 70)), th: 1.2pt)
  // 灌溉渠（平行线）
  pl(((720, 100), (800, 120), (860, 130), (904, 150)), th: 1.2pt)
  pl(((722, 106), (800, 126), (860, 136), (904, 156)), th: 0.8pt)
  // 冲沟/道路（GRABEN）
  pl(((560, 10), (610, 30), (640, 60), (650, 90)), th: 0.9pt)
  pl(((580, 4), (630, 24), (660, 56), (668, 86)), th: 0.7pt)
  // 小径（WEG NACH QARA ZIA EDDIN）向下
  pl(((736, 30), (740, 60), (720, 84), (700, 96)), th: 0.8pt, dash: (4pt, 3pt))

  // ==================== 图例（右下） ====================
  draw.rect(P(700, 470), P(712, 480), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  t(718, 474, "岩壁雕刻", sz: 5.2pt, anchor: "west")
  draw.rect(P(700, 486), P(712, 496), fill: ink, stroke: ink)
  t(718, 490, "保存的墙体", sz: 5.2pt, anchor: "west")
  draw.rect(P(700, 502), P(712, 512), fill: greyl, stroke: (paint: ink, thickness: 0.6pt))
  t(718, 506, "MAUER - SCHUTTWÄLLE UND TERRASSEN", sz: 5.0pt, anchor: "west")

  // ==================== 指北针与比例尺（底部） ====================
  // 指北针（斜向）
  draw.line(P(716, 404), P(740, 446), stroke: (paint: ink, thickness: 1.0pt))
  draw.line(P(740, 446), P(732, 434), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(740, 446), P(742, 430), stroke: (paint: ink, thickness: 0.9pt))
  t(746, 448, "N", sz: 5.8pt)
  // 比例尺
  draw.line(P(692, 470), P(812, 470), stroke: (paint: ink, thickness: 0.9pt))
  for i in range(11) {
    let x0 = 692 + i * 11
    draw.line(P(x0, 466), P(x0, 474), stroke: (paint: ink, thickness: 0.6pt))
  }
  for (dx, lab) in ((0, "0"), (11, "10"), (22, "20"), (33, "30"), (44, "40"), (55, "50"), (110, "100 M")) {
    t(692 + dx, 462, lab, sz: 5pt)
  }
  t(760, 482, "100 M AB 51-72", sz: 5pt)

  // ==================== 标注 ====================
  t(64, 44, "发掘", sz: 5.4pt)
  t(48, 70, "北", sz: 5.2pt)
  t(116, 40, "SÜD-西", sz: 5.2pt)
  t(160, 76, "北-西", sz: 5.0pt)
  t(226, 68, "GANG", sz: 5.0pt)
  t(280, 78, "2 塔", sz: 5.2pt)
  t(240, 96, "山脊", sz: 5.0pt)
  t(136, 122, "塔", sz: 5.2pt)
  t(90, 150, "台阶", sz: 5.2pt)
  t(390, 244, "TOR", sz: 5.4pt)
  t(300, 300, "水", sz: 5.2pt, rot: 68deg)
  t(430, 268, "泉/井", sz: 5.2pt)
  t(520, 200, "塔", sz: 5.2pt)
  t(600, 186, "台阶", sz: 5.2pt)
  t(664, 210, "TOR", sz: 5.4pt)
  t(846, 244, "TOR", sz: 5.2pt)
  t(58, 250, "鞍部", sz: 5.2pt)
  t(60, 260, "1923 m", sz: 5.0pt)
  t(300, 434, "房屋", sz: 5.0pt)
  t(300, 444, "下城", sz: 5.0pt)
  t(668, 38, "沟", sz: 5.4pt)
  t(700, 14, "通往", sz: 5.0pt)
  t(700, 24, "QARA ZIA EDDIN", sz: 5.0pt)
  t(778, 100, "灌溉渠", sz: 5.2pt)
  t(856, 164, "巴斯塔姆", sz: 5.2pt, anchor: "east")
  t(912, 232, "巴斯塔姆", sz: 5.2pt, anchor: "east")
  t(912, 258, "FELSWANDSCHON", sz: 4.8pt, anchor: "east")
  t(640, 454, "田地与种植", sz: 5.0pt)
  t(230, 496, "灌溉渠（旧）", sz: 5.0pt)
  t(40, 426, "HIMMEL ÜBER DEN STEINEN", sz: 4.8pt)
  t(40, 436, "+1721,5", sz: 4.6pt)
  t(420, 480, "剖面 A-A'", sz: 5.0pt)
})
