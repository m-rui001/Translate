// =====================================================================
// 图 11.15 —— 哈桑卢：金碗装饰方案（1989 年冬季以后：图 6）
// 原图：figures/fig_11.15.jpg（998×382）
// 说明：横长构图，上部为斜向绳纹带；画面分上下两列叙事场景：
//   上列：驭者驾战车、马匹（带缰绳与鞍具）、翼日轮、弓箭手、车轮、马与牛/
//        狮形猛兽、圈点填充区、两名行者、绵羊与牡羊；
//   下列：带翼人物与随从群、一列竖立长矛、持物侍者、牵兽/搏狮的英雄
//        （狮身方格鳞纹）、牡羊、拄杖人物；底部为双线绳纹地线。
//   深色实心块与斜线排线区按原图位置示意；人物/动物为简化线描。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 998
#let H = 382
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")
#let dark = rgb("#3b3b3b")
#let grey = rgb("#8a8a8a")

// 折线
#let pl(pts, th: 0.7pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
// 实心多边形
#let sol(pts, col) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: true, ..arr, fill: col, stroke: none)
}
// 斜线排线填充（近似矩形/四边形区域内平行斜线）
#let hatch(x0, y0, x1, y1, step: 5, col: dark) = {
  let n = int(((x1 - x0) + (y1 - y0)) / step)
  for i in range(n) {
    let t = i * step
    let xa = x0 + calc.max(0, t - (y1 - y0))
    let xb = x0 + calc.min(t, x1 - x0)
    let ya = y0 + calc.max(0, t - (x1 - x0))
    let yb = y0 + calc.min(t, y1 - y0)
    draw.line(P(xa, yb), P(xb, ya), stroke: (paint: col, thickness: 0.5pt))
  }
}
// 圆点填充（圈点区）
#let dots(x0, y0, x1, y1, step: 8, r: 1.1, col: ink) = {
  let ny = int((y1 - y0) / step)
  let nx = int((x1 - x0) / step)
  for j in range(ny + 1) {
    for i in range(nx + 1) {
      draw.circle(P(x0 + i * step + (if calc.rem(j, 2) == 1 { step / 2 } else { 0 }), y0 + j * step), radius: r * L, fill: col, stroke: none)
    }
  }
}
// 椭圆
#let ell(x, y, rx, ry, th: 0.7pt, fill: white) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: ink, thickness: th))
}

// 马（侧面朝左）：cx, cy 为腹部中心，s 体型尺度（1≈原图 110px 长）
#let horse(cx, cy, s: 1, fillc: white, mane: true) = {
  // 躯干
  ell(cx, cy, 46 * s, 20 * s, th: 0.8pt, fill: rgb("#efefef"))
  // 颈与头（左上）
  pl(((cx - 34 * s, cy - 10 * s), (cx - 58 * s, cy - 52 * s), (cx - 76 * s, cy - 50 * s), (cx - 84 * s, cy - 38 * s), (cx - 66 * s, cy - 34 * s), (cx - 48 * s, cy - 10 * s)), th: 0.8pt, close: true, fill: rgb("#efefef"))
  // 耳
  pl(((cx - 68 * s, cy - 50 * s), (cx - 72 * s, cy - 62 * s), (cx - 62 * s, cy - 52 * s)), th: 0.7pt, close: true, fill: ink)
  // 鬃毛（斜线）
  if mane {
    for i in range(5) {
      draw.line(P(cx - 44 * s - i * 5 * s, cy - 16 * s - i * 6 * s), P(cx - 52 * s - i * 5 * s, cy - 24 * s - i * 6 * s), stroke: (paint: ink, thickness: 0.8pt))
    }
  }
  // 腿（四腿，前后各二）
  let legx = (cx - 34 * s, cx - 22 * s, cx + 26 * s, cx + 38 * s)
  for i in range(4) {
    let x1 = legx.at(i)
    draw.line(P(x1, cy + 14 * s), P(x1 - (if i < 2 { 6 } else { -4 }) * s, cy + 62 * s), stroke: (paint: ink, thickness: 1.2pt))
    // 蹄
    draw.circle(P(x1 - (if i < 2 { 6 } else { -4 }) * s, cy + 62 * s), radius: 2 * s * L, fill: ink, stroke: none)
  }
  // 尾
  pl(((cx + 44 * s, cy - 6 * s), (cx + 58 * s, cy + 10 * s), (cx + 56 * s, cy + 40 * s), (cx + 50 * s, cy + 30 * s), (cx + 48 * s, cy + 6 * s)), th: 0.7pt, close: true, fill: rgb("#d9d9d9"))
  // 缰绳/辔头
  draw.line(P(cx - 78 * s, cy - 40 * s), P(cx - 30 * s, cy - 12 * s), stroke: (paint: ink, thickness: 0.6pt))
  // 鞍垫（斜线）
  pl(((cx - 10 * s, cy - 18 * s), (cx + 22 * s, cy - 18 * s), (cx + 24 * s, cy + 8 * s), (cx - 8 * s, cy + 8 * s)), th: 0.6pt, close: true, fill: rgb("#b9b9b9"))
  hatch(cx - 8 * s, cy - 16 * s, cx + 20 * s, cy + 6 * s, step: 6, col: dark)
}

// 车轮
#let wheel(cx, cy, r: 30) = {
  draw.circle(P(cx, cy), radius: r * L, stroke: (paint: ink, thickness: 1.6pt))
  draw.circle(P(cx, cy), radius: (r - 5) * L, stroke: (paint: ink, thickness: 0.7pt))
  for i in range(8) {
    let a = 2 * calc.pi * i / 8
    draw.line(P(cx, cy), P(cx + (r - 5) * calc.cos(a), cy + (r - 5) * calc.sin(a)), stroke: (paint: ink, thickness: 0.8pt))
  }
  draw.circle(P(cx, cy), radius: 4 * L, fill: ink, stroke: none)
}

// 人物：x 中心，by 脚底，h 身高；hat: "round"/"none"；robe: 长袍；arm: "up"/"fwd"/"bow"/"none"
#let person(x, by, h: 110, hat: "round", robe: true, arm: "none", beard: true) = {
  let hy = by - h
  // 长袍或短衣
  if robe {
    pl(((x - 10, hy + 22), (x + 10, hy + 22), (x + 18, by), (x - 18, by)), th: 0.8pt, close: true, fill: rgb("#f2f2f2"))
    for i in range(3) {
      draw.line(P(x - 8 + i * 7, hy + 40), P(x - 10 + i * 7, by - 4), stroke: (paint: ink, thickness: 0.5pt))
    }
  } else {
    pl(((x - 9, hy + 20), (x + 9, hy + 20), (x + 12, hy + 56), (x - 12, hy + 56)), th: 0.8pt, close: true, fill: rgb("#f2f2f2"))
    // 两腿
    draw.line(P(x - 6, hy + 56), P(x - 7, by), stroke: (paint: ink, thickness: 1.4pt))
    draw.line(P(x + 6, hy + 56), P(x + 7, by), stroke: (paint: ink, thickness: 1.4pt))
  }
  // 头与发
  ell(x, hy + 10, 7.5, 9)
  sol(((x - 9, hy + 6), (x - 10, hy + 18), (x - 4, hy + 14), (x - 3, hy + 2)), ink)
  if beard {
    sol(((x + 2, hy + 12), (x + 9, hy + 14), (x + 10, hy + 22), (x + 3, hy + 24)), ink)
  }
  if hat == "round" {
    pl(((x - 8, hy + 4), (x, hy - 4), (x + 8, hy + 4), (x + 8, hy + 7), (x - 8, hy + 7)), th: 0.6pt, close: true, fill: rgb("#f2f2f2"))
  }
  // 手臂
  if arm == "fwd" {
    draw.line(P(x + 8, hy + 28), P(x + 26, hy + 40), stroke: (paint: ink, thickness: 1.2pt))
  } else if arm == "up" {
    draw.line(P(x + 8, hy + 26), P(x + 24, hy + 4), stroke: (paint: ink, thickness: 1.2pt))
  } else if arm == "弓" {
    draw.line(P(x + 8, hy + 28), P(x + 30, hy + 26), stroke: (paint: ink, thickness: 1.2pt))
    // 弓
    draw.line(P(x + 30, hy + 6), P(x + 40, hy + 26), P(x + 30, hy + 46), stroke: (paint: ink, thickness: 1.0pt))
  } else if arm == "staff" {
    draw.line(P(x + 14, hy + 22), P(x + 18, by), stroke: (paint: ink, thickness: 1.2pt))
  }
}

// 绵羊/牡羊（侧面朝左）
#let sheep(cx, cy, s: 1, ram: true) = {
  // 羊毛团（波浪外轮廓）
  ell(cx, cy, 30 * s, 18 * s, th: 0.8pt, fill: rgb("#e9e9e9"))
  for i in range(7) {
    let a = calc.pi * (0.15 + i * 0.12)
    draw.circle(P(cx - 28 * s * calc.cos(a), cy - 16 * s * calc.sin(a)), radius: 7 * s * L, stroke: (paint: ink, thickness: 0.6pt), fill: rgb("#e9e9e9"))
  }
  // 头
  ell(cx - 34 * s, cy - 4 * s, 9 * s, 7 * s, th: 0.8pt)
  // 卷角
  if ram {
    draw.circle(P(cx - 30 * s, cy - 16 * s), radius: 8 * s * L, stroke: (paint: ink, thickness: 1.6pt))
    draw.circle(P(cx - 30 * s, cy - 16 * s), radius: 4 * s * L, stroke: (paint: ink, thickness: 1.0pt))
  }
  // 腿
  for i in range(4) {
    draw.line(P(cx - 18 * s + i * 14 * s, cy + 14 * s), P(cx - 18 * s + i * 14 * s, cy + 44 * s), stroke: (paint: ink, thickness: 1.3pt))
  }
}

// 绳纹带：沿折线画双股辫（上下两条波浪线 + 交叉短斜线）
#let rope(pts, thick: 12, wave: 3, step: 8) = {
  // 在相邻点之间分段画
  let total = ()
  for i in range(pts.len() - 1) {
    let (x0, y0) = pts.at(i)
    let (x1, y1) = pts.at(i + 1)
    let n = int(calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0)) / step)
    for j in range(n) {
      let t = j / n
      let xx = x0 + (x1 - x0) * t
      let yy = y0 + (y1 - y0) * t
      let dx = x1 - x0
      let dy = y1 - y0
      let len = calc.sqrt(dx * dx + dy * dy)
      let nx = -dy / len
      let ny = dx / len
      draw.line(P(xx - nx * thick - nx * wave, yy - ny * thick), P(xx + nx * thick, yy + ny * thick + wave), stroke: (paint: ink, thickness: 0.7pt))
    }
    draw.line(P(x0, y0 - thick * 0.7), P(x1, y1 - thick * 0.7), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(x0, y0 + thick * 0.7), P(x1, y1 + thick * 0.7), stroke: (paint: ink, thickness: 1.0pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 顶部斜向绳纹带 ====================
  rope(((4, 92), (60, 78), (130, 66), (200, 58), (280, 48), (360, 34), (430, 22), (520, 18), (620, 14), (720, 18), (820, 28), (920, 36), (994, 46)), thick: 9, wave: 2, step: 7)

  // ==================== 上列场景（y 40–230） ====================
  // 左侧：驭者 + 马群 + 战车
  person(40, 200, h: 96, hat: "round", robe: false, arm: "fwd")
  wheel(56, 300, r: 28)
  horse(130, 135, s: 1.0)
  horse(280, 130, s: 1.0)
  // 缰绳
  draw.line(P(50, 120), P(185, 108), stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(50, 126), P(238, 108), stroke: (paint: ink, thickness: 0.7pt))
  // 翼日轮（展翅圆盘 + 双角）
  ell(360, 48, 15, 15, th: 0.8pt, fill: ink)
  draw.circle(P(360, 42), radius: 4 * L, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  for i in range(4) {
    pl(((342, 44 + i * 4), (318, 36 + i * 8), (300, 46 + i * 8)), th: 0.7pt)
    pl(((378, 44 + i * 4), (402, 36 + i * 8), (420, 46 + i * 8)), th: 0.7pt)
  }
  // 车辕与驭者
  draw.line(P(360, 110), P(470, 128), stroke: (paint: ink, thickness: 1.2pt))
  person(452, 112, h: 92, hat: "round", robe: false, arm: "弓")
  // 弓与箭（射向右侧）
  draw.line(P(490, 66), P(510, 108), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(470, 86), P(540, 86), stroke: (paint: ink, thickness: 0.7pt))
  // 中间马（拉车）
  horse(560, 150, s: 1.05)
  wheel(455, 244, r: 34)
  // 绑在车上的长杆与旗
  draw.line(P(440, 140), P(560, 128), stroke: (paint: ink, thickness: 1.0pt))
  // 牛/狮形猛兽（圈点填充躯干，带角）
  ell(660, 110, 46, 26, th: 0.9pt, fill: white)
  dots(640, 92, 700, 132, step: 8, r: 1.0)
  // 头（左上）与双角
  pl(((614, 94), (596, 62), (606, 58), (622, 84), (626, 110)), th: 0.8pt, close: true, fill: white)
  draw.line(P(598, 64), P(580, 44), stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(604, 60), P(592, 34), stroke: (paint: ink, thickness: 1.6pt))
  // 腿
  for i in range(4) {
    draw.line(P(634 + i * 20, 132), P(630 + i * 20, 202), stroke: (paint: ink, thickness: 1.4pt))
  }
  // 尾
  draw.line(P(706, 104), P(730, 150), stroke: (paint: ink, thickness: 1.6pt))
  // 圈点填充的织物/鞍披（右侧大块）
  dots(700, 70, 770, 190, step: 9, r: 1.1)
  // 上列右侧：两名行者（戴圆帽、着长袍）
  person(788, 118, h: 90, hat: "round", robe: true, arm: "fwd")
  person(850, 126, h: 96, hat: "round", robe: true, arm: "fwd")
  person(940, 132, h: 104, hat: "round", robe: true, arm: "fwd")
  // 两只羊（右侧）
  sheep(840, 156, s: 0.9, ram: true)
  sheep(920, 160, s: 0.95, ram: true)

  // ==================== 下列场景（y 230–360） ====================
  // 左侧带翼人物（展翅，裙摆）
  pl(((40, 280), (90, 270), (110, 290), (96, 320), (60, 336), (30, 322)), th: 0.8pt, close: true, fill: rgb("#e6e6e6"))
  // 翅膀（三排羽）
  for i in range(3) {
    pl(((50, 290 + i * 8), (12, 300 + i * 12), (26, 316 + i * 8)), th: 0.6pt)
    pl(((106, 284 + i * 6), (140, 276 + i * 10), (136, 296 + i * 8)), th: 0.6pt)
  }
  // 头与冠
  ell(76, 278, 9, 9, th: 0.8pt)
  pl(((64, 270), (76, 258), (88, 270)), th: 0.8pt, close: true, fill: ink)
  // 随从群（三人，屈膝/跪姿，持物）
  person(150, 358, h: 96, hat: "round", robe: true, arm: "fwd")
  person(216, 360, h: 92, hat: "none", robe: true, arm: "fwd")
  person(278, 356, h: 96, hat: "round", robe: true, arm: "fwd")
  // 一列竖立长矛（带矛头）
  for i in range(5) {
    let sx = 340 + i * 18
    draw.line(P(sx, 232), P(sx, 330), stroke: (paint: ink, thickness: 1.1pt))
    pl(((sx - 5, 232), (sx, 218), (sx + 5, 232)), th: 0.7pt, close: true, fill: ink)
  }
  // 持物侍者（面向右，捧器）
  person(300, 350, h: 100, hat: "round", robe: true, arm: "fwd")
  person(392, 344, h: 100, hat: "round", robe: true, arm: "fwd")
  // 小供桌/器皿
  pl(((420, 246), (470, 240), (470, 270), (420, 276)), th: 0.8pt, close: true, fill: rgb("#dedede"))
  dots(424, 246, 466, 272, step: 7, r: 0.9)
  // 中央英雄搏狮（狮身方格鳞纹）
  // 英雄（俯身，向左牵制）
  person(520, 356, h: 118, hat: "round", robe: true, arm: "fwd")
  // 狮子（向右立/扑，鳞纹躯干）
  ell(640, 300, 64, 36, th: 0.9pt, fill: rgb("#ededed"))
  // 鳞纹（方格）
  for i in range(6) {
    for j in range(3) {
      draw.rect(P(596 + i * 16, 276 + j * 14), P(608 + i * 16, 288 + j * 14), stroke: (paint: ink, thickness: 0.6pt))
    }
  }
  // 狮头（向右上，张口）
  pl(((700, 280), (740, 268), (752, 292), (726, 310), (700, 312)), th: 0.8pt, close: true, fill: rgb("#ededed"))
  // 鬃毛（放射短线）
  for i in range(8) {
    let a = -calc.pi * (0.1 + i * 0.1)
    draw.line(P(700, 294), P(700 + 22 * calc.cos(a), 294 + 22 * calc.sin(a)), stroke: (paint: ink, thickness: 1.0pt))
  }
  // 狮腿（前后伸展）
  draw.line(P(590, 332), P(548, 344), stroke: (paint: ink, thickness: 2.2pt))
  draw.line(P(616, 336), P(590, 362), stroke: (paint: ink, thickness: 2.2pt))
  draw.line(P(686, 330), P(720, 356), stroke: (paint: ink, thickness: 2.2pt))
  draw.line(P(700, 322), P(742, 330), stroke: (paint: ink, thickness: 2.2pt))
  // 尾（上卷）
  draw.line(P(704, 290), P(730, 236), P(712, 220), stroke: (paint: ink, thickness: 1.8pt))
  // 英雄手中的长物（指向狮）
  draw.line(P(560, 260), P(606, 276), stroke: (paint: ink, thickness: 1.2pt))
  // 右下：牡羊 + 拄杖者
  sheep(810, 300, s: 1.0, ram: true)
  pl(((818, 336), (902, 328), (906, 356), (822, 362)), th: 0.7pt, close: true, fill: rgb("#e8e8e8"))
  hatch(820, 330, 904, 360, step: 8, col: dark)
  person(886, 360, h: 120, hat: "round", robe: true, arm: "staff")
  // 右下角器皿/袋
  pl(((900, 296), (940, 288), (952, 340), (910, 350)), th: 0.8pt, close: true, fill: rgb("#dcdcdc"))
  hatch(902, 292, 950, 348, step: 9, col: dark)

  // ==================== 底部绳纹地线 ====================
  rope(((6, 372), (250, 366), (500, 370), (750, 366), (992, 372)), thick: 5, wave: 1.5, step: 9)
})
