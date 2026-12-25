// 图 9.13 美国东部落叶面积的空间格局 (a, b) 与年际变化 (c)
// 原图 1376×1065 px；地图边界与损失斑块为矢量示意近似（蓝/黄/橙/红分级）
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 1065
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

// 简化美国东北部/五大湖州界轮廓（多边形列表，示意）
#let states = (
  // 密歇根上半岛
  ((120, 95), (240, 80), (300, 105), (255, 135), (150, 130)),
  // 密歇根下半岛
  ((255, 150), (330, 145), (365, 205), (340, 270), (290, 285), (255, 245)),
  // 威斯康星
  ((120, 160), (250, 150), (252, 255), (200, 295), (135, 280), (110, 230)),
  // 明尼苏达
  ((80, 150), (120, 160), (110, 240), (120, 310), (80, 330), (55, 260)),
  // 爱荷华
  ((120, 315), (250, 305), (255, 360), (130, 375)),
  // 伊利诺伊
  ((255, 305), (325, 300), (330, 430), (270, 440), (252, 360)),
  // 印第安纳
  ((330, 300), (400, 300), (405, 420), (335, 430)),
  // 俄亥俄
  ((405, 295), (485, 300), (500, 390), (420, 415)),
  // 肯塔基
  ((405, 425), (520, 400), (560, 450), (470, 490), (410, 465)),
  // 田纳西
  ((415, 480), (560, 452), (650, 470), (630, 520), (455, 520)),
  // 宾夕法尼亚
  ((520, 260), (640, 250), (670, 340), (540, 365), (505, 330)),
  // 纽约
  ((590, 180), (700, 165), (720, 250), (640, 275), (580, 245)),
  // 新泽西/马里兰/弗吉尼亚
  ((660, 330), (740, 325), (760, 420), (690, 450), (650, 380)),
  // 西弗吉尼亚
  ((515, 370), (640, 355), (660, 430), (540, 440)),
  // 北卡
  ((610, 470), (760, 440), (790, 520), (660, 545)),
  // 南卡
  ((660, 545), (790, 520), (820, 600), (700, 620)),
  // 佐治亚
  ((600, 580), (700, 620), (690, 680), (590, 670)),
  // 新英格兰
  ((700, 150), (800, 120), (840, 180), (820, 250), (720, 250)),
  // 缅因
  ((800, 90), (870, 70), (890, 140), (830, 185), (800, 150)),
)

// 色斑块（确定性伪随机点），在指定椭圆区域内散布
#let speckles(cx, cy, rx, ry, n, cols, seed: 0, r: 2.4) = {
  for i in range(n) {
    let t = i * 2.399963 + seed
    let rad = calc.sqrt(calc.rem(i * 0.618, 1.0))
    let x = cx + rx * rad * calc.cos(t)
    let y = cy + ry * rad * calc.sin(t)
    let col = cols.at(calc.rem(i * 7 + seed * 3, cols.len()))
    draw.circle(P(x, y), radius: (r + 1.6 * calc.rem(i, 3) / 3) * u, fill: col, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 面板 a =================
  // 州界
  for s in states {
    draw.line(..s.map(p => P(p.at(0), p.at(1))), close: true,
      fill: white, stroke: 0.9pt + rgb("#BBBBBB"))
  }
  // 密歇根湖（白色水面，蓝灰边）
  let lakeM = ((255, 150), (280, 140), (295, 175), (285, 235), (265, 270), (250, 245))
  draw.line(..lakeM.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1pt + rgb("#888888"))
  // 色斑：以蓝色为主的失叶斑块（1994-2010 年）
  let blue = rgb("#3E7CA8")
  let yellow = rgb("#D9B638")
  let oranges = (rgb("#E0A030"), rgb("#D98030"))
  // 密歇根上半岛/北部
  speckles(240, 115, 70, 22, 220, (blue, blue, blue), seed: 1)
  // 威斯康星
  speckles(185, 225, 60, 55, 260, (blue, blue, yellow), seed: 2)
  // 缅因/新英格兰
  speckles(840, 145, 48, 50, 260, (blue, blue, blue, yellow), seed: 3)
  // 纽约
  speckles(660, 220, 55, 40, 250, (blue, yellow), seed: 4)
  // 宾夕法尼亚
  speckles(600, 320, 70, 45, 320, (blue, blue, yellow, yellow), seed: 5)
  // 弗吉尼亚/西弗吉尼亚
  speckles(620, 430, 70, 55, 300, (blue, yellow, yellow, oranges.at(0)), seed: 6)
  // 北卡/南卡
  speckles(680, 560, 70, 45, 160, (blue, blue, yellow), seed: 7)
  // 面板标号与标题
  draw.content(P(150, 30), anchor: "center", text(size: 18.0pt, weight: "bold")[a])
  // 图例（a 上方）
  let lgx = 360
  let lgy = 22
  // 两列色块：1-7（蓝→黄）、8->12（橙→红）
  let palette = (
    rgb("#2E5F8A"), rgb("#3E6F9A"), rgb("#5A8AA8"), rgb("#6F9690"),
    rgb("#8FA86A"), rgb("#B5B85A"), rgb("#D9C64A"), rgb("#E0B53A"),
    rgb("#E0A030"), rgb("#DE8A2E"), rgb("#D96A2E"), rgb("#C83A2A"), rgb("#B51E1E"),
  )
  for i in range(13) {
    let col = calc.rem(i, 2)
    let row = int(i / 2)
    let x = lgx + col * 48
    let y = lgy + row * 18
    draw.rect(P(x, y), P(x + 20, y + 13), fill: palette.at(i), stroke: 0.6pt + rgb("#666666"))
    draw.content(P(x + 30, y + 7), anchor: "west", text(size: 6.6pt)[#if i == 12 { ">12" } else { str(i + 1) }])
  }
  draw.content(P(430, 130), anchor: "center", text(size: 15.6pt, align(center)[年 \ 失叶]))
  draw.content(P(430, 185), anchor: "center", text(size: 7.2pt)[（1975-2010）])

  // ================= 面板 b =================
  // 州界平移：+680 x
  let ox = 680
  for s in states {
    draw.line(..s.map(p => P(p.at(0) + ox, p.at(1))), close: true,
      fill: white, stroke: 0.9pt + rgb("#BBBBBB"))
  }
  let lakeM2 = ((255, 150), (280, 140), (295, 175), (285, 235), (265, 270), (250, 245))
  draw.line(..lakeM2.map(p => P(p.at(0) + ox, p.at(1))), close: true, fill: white, stroke: 1pt + rgb("#888888"))
  // 少量黄/橙/红斑块（1994-2010 后的近期失叶）
  speckles(240 + ox, 120, 50, 18, 60, (yellow,), seed: 11)
  speckles(185 + ox, 220, 50, 45, 60, (yellow, yellow), seed: 12)
  speckles(660 + ox, 220, 50, 40, 70, (yellow, oranges.at(0)), seed: 13)
  speckles(600 + ox, 320, 65, 42, 120, (yellow, yellow, oranges.at(0), oranges.at(1)), seed: 14)
  speckles(620 + ox, 425, 65, 50, 130, (yellow, oranges.at(0), oranges.at(1), rgb("#C83A2A")), seed: 15)
  speckles(680 + ox, 560, 60, 40, 40, (yellow,), seed: 16)
  draw.content(P(810, 30), anchor: "center", text(size: 18.0pt, weight: "bold")[b])
  // 图例 b（白、黄、橙、红）
  let lgx2 = 990
  let lgy2 = 40
  draw.content(P(lgx2 + 50, lgy2), anchor: "center", text(size: 13.2pt, align(center)[年 \ 失叶]))
  draw.content(P(lgx2 + 50, lgy2 + 44), anchor: "center", text(size: 6.6pt)[（1994-2010）])
  for (i, (lab, col)) in (("0", rgb("#FFFFFF")), ("1", rgb("#8FAF3A")),
    ("2", rgb("#E0A030")), (">2", rgb("#C83A2A"))).enumerate() {
    let yy = lgy2 + 66 + i * 24
    draw.rect(P(lgx2, yy), P(lgx2 + 28, yy + 18), fill: col, stroke: 0.8pt + rgb("#666666"))
    draw.content(P(lgx2 + 38, yy + 9), anchor: "west", text(size: 9.0pt)[#lab])
  }

  // ================= 面板 c：面积年际变化柱状图 =================
  let cvals = (
    (1975, 0.2), (1976, 0.2), (1977, 0.6), (1978, 0.7), (1979, 0.3),
    (1980, 2.1), (1981, 5.3), (1982, 3.4), (1983, 1.0), (1984, 0.45),
    (1985, 0.75), (1986, 1.05), (1987, 0.55), (1988, 0.3), (1989, 1.2),
    (1990, 3.0), (1991, 1.6), (1992, 1.1), (1993, 0.7), (1994, 0.45),
    (1995, 0.6), (1996, 0.08), (1997, 0.1), (1998, 0.15), (1999, 0.2),
    (2000, 0.6), (2001, 0.8), (2002, 0.15), (2003, 0.1), (2004, 0.05),
    (2005, 0.3), (2006, 0.55), (2007, 0.58), (2008, 0.68), (2009, 0.2), (2010, 0.55),
  )
  let bx0 = 190
  let bx1 = 1340
  let by0 = 650
  let by1 = 950
  // y 轴 0–6
  for v in range(0, 7) {
    let y = by1 - (by1 - by0) * v / 6
    draw.line(P(bx0 - 10, y), P(bx0, y), stroke: 1.2pt)
    draw.content(P(bx0 - 20, y), anchor: "east", text(size: 12.0pt)[#v])
  }
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 1.4pt + rgb("#333333"))
  draw.line(P(bx0, by1), P(bx1, by1), stroke: 1.4pt + rgb("#333333"))
  draw.content(P(40, 80), anchor: "center", text(size: 18.0pt, weight: "bold")[c])
  // 柱
  let n = cvals.len()
  let pitch = (bx1 - bx0 - 15) / n
  let blue = rgb("#4E7CA8")
  for (i, (yr, val)) in cvals.enumerate() {
    let gx = bx0 + 12 + pitch * (i + 0.5)
    let bw = pitch * 0.62
    let yTop = by1 - (by1 - by0) * val / 6
    draw.rect(P(gx - bw / 2, yTop), P(gx + bw / 2, by1), fill: blue, stroke: none)
    draw.content(P(gx, by1 + 14), anchor: "north",
      text(size: 9.0pt)[#rotate(-90deg, reflow: true)[#yr]])
  }
  // 轴标题
  draw.content(P(80, 800), anchor: "center",
    text(size: 15.0pt)[#rotate(-90deg, reflow: true)[公顷（百万）]])
  draw.content(P((bx0 + bx1) / 2, 1042), anchor: "center", text(size: 15.6pt)[年份])
})
