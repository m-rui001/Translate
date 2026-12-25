// 图 13.6 铁氧化物 δ56Fe-δ18O 与成矿/改造过程（a: 样品分布 b: 演化路径）
#import "iso_lib.typ": *
#set page(width: 24cm, height: 24cm * 1860 / 1063, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1063
#let H = 1860
#let u = 24cm / W
#let greeny = rgb("#e8e030")
#let bluec = rgb("#4a7ab0")
#let redc = rgb("#c04040")
#context canvas({
  bg(u, W, H)
  // ===== 面板 a =====
  let x0 = 135; let y0 = 28; let w = 880; let h = 600
  frame(u, x0, y0, w, h, sw: 2pt)
  let fx(v) = x0 + (v + 1.0) / 3.0 * w
  let fy(v) = y0 + h - (v + 10) / 20 * h
  for v in range(-1, 3) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 14, w: 1.8pt); txt(u, fx(v), y0 + h + 40, str(v), size: 22pt) }
  for v in (-10, -6, -2, 2, 6, 10) { ln(u, x0, fy(v), x0 + 14, fy(v), w: 1.8pt); txt(u, x0 - 16, fy(v), str(v), size: 22pt, anchor: "east") }
  txt(u, 55, y0 + h/2, [δ#super[18]O#sub[SMOW]], size: 26pt, rot: -90deg)
  txt(u, x0 + w/2, y0 + h + 95, [δ#super[56]Fe], size: 28pt)
  txt(u, x0 + 35, y0 + 45, [a], size: 34pt, weight: "bold")
  // 热液来源灰带
  rc(u, fx(-0.5), y0 + 20, fx(0.0) - fx(-0.5), h - 40, fill: rgb("#c8c8c8"), stroke: rgb("#808080"), sw: 1.5pt, dash: "dashed")
  txt(u, fx(-0.25), y0 + 45, [热液], size: 14pt); txt(u, fx(-0.25), y0 + 68, [来源], size: 14pt)
  // 蓝色虚线圈
  let field = ((-0.35,-7.6),(-0.1,-7.0),(0.1,-5.0),(0.35,-3.7),(0.55,-3.0),(0.75,-2.6),(0.9,-2.0),(1.2,-0.5),(1.05,2.0),(0.95,4.0),(1.15,5.3),(1.0,5.9),(0.78,4.5),(0.5,3.2),(0.2,2.4),(0.0,1.0),(0.0,-1.0),(0.15,-3.5),(0.3,-5.1),(0.4,-7.0),(0.1,-8.8),(-0.1,-8.5),(-0.35,-7.6))
  pg(u, field.map(p => (fx(p.at(0)), fy(p.at(1)))), fill: none, stroke: rgb("#2a5a90"), sw: 3pt, dash: "dashed")
  // 红色点线
  ln(u, fx(0.15), fy(-7.0), fx(0.55), fy(-4.6), w: 4pt, dash: "dotted", c: rgb("#d83030")); ln(u, fx(0.55), fy(-4.6), fx(1.05), fy(-1.4), w: 4pt, dash: "dotted", c: rgb("#d83030"))
  txt(u, fx(0.37), fy(-4.3), [≈], size: 28pt, c: rgb("#d83030"))
  // 点
  let dmD(x, y) = pg(u, ((fx(x), fy(y) - 13),(fx(x) + 13, fy(y)),(fx(x), fy(y) + 13),(fx(x) - 13, fy(y))), fill: black)
  let triD(x, y) = pg(u, ((fx(x), fy(y) - 14),(fx(x) + 13, fy(y) + 10),(fx(x) - 13, fy(y) + 10)), fill: black)
  let triO(x, y) = pg(u, ((fx(x), fy(y) - 14),(fx(x) + 13, fy(y) + 10),(fx(x) - 13, fy(y) + 10)), fill: white, stroke: redc, sw: 1.5pt)
  let sqD(x, y) = rc(u, fx(x) - 11, fy(y) - 11, 22, 22, fill: black)
  let mpl(x, y) = { rc(u, fx(x) - 13, fy(y) - 13, 26, 26, fill: greeny, stroke: bluec, sw: 3pt) }
  let circ(x, y) = el(u, fx(x), fy(y), 11, 11, fill: black)
  sqD(0.75, 9.8)
  triD(0.76, 3.6); triD(0.95, 0.8); triD(1.02, 1.2)
  triO(-0.85, -2.8); triO(0.58, -8.3); triO(0.62, -7.3); triO(0.66, -6.4); triO(0.48, -6.8); triO(1.10, -4.5)
  dmD(0.46, -7.2); dmD(0.66, -8.8); dmD(1.06, -7.1)
  mpl(0.16, 1.6); mpl(0.44, -2.9); mpl(0.58, -5.7); mpl(0.66, -5.4); mpl(1.09, -2.7)
  circ(-0.35, -7.2)
  // 图例
  let ly = 770
  let it(x, y, draw, name) = { draw(x, y); txt(u, x + 35, y, name, size: 20pt, anchor: "west") }
  it(150, ly, (x, y) => pg(u, ((x, y - 14),(x + 13, y),(x, y + 14),(x - 13, y)), fill: black), [他形赤铁矿])
  it(500, ly, (x, y) => rc(u, x - 11, y - 11, 22, 22, fill: black), [碧玉铁质岩])
  it(850, ly, (x, y) => pg(u, ((x, y - 14),(x + 13, y + 10),(x - 13, y + 10)), fill: black), [磁铁矿])
  it(120, ly + 70, (x, y) => pg(u, ((x, y - 14),(x + 13, y + 10),(x - 13, y + 10)), fill: white, stroke: redc, sw: 1.5pt), [假象赤铁矿])
  it(470, ly + 70, (x, y) => { rc(u, x - 13, y - 13, 26, 26, fill: greeny, stroke: bluec, sw: 3pt) }, [微片状赤铁矿])
  it(810, ly + 70, (x, y) => el(u, x, y, 11, 11, fill: black), [板状赤铁矿])
  // ===== 面板 b =====
  let bx = 150; let by = 920; let bw = 600; let bh = 820
  frame(u, bx, by, bw, bh, sw: 2pt)
  let fxb(v) = bx + (v + 0.5) / 1.7 * bw
  let fyb(v) = by + bh - (v + 12) / 24 * bh
  txt(u, bx - 5, by + 45, [b], size: 34pt, weight: "bold")
  for v in (-0.4, 0.0, 0.4, 0.8, 1.2) { ln(u, fxb(v), by + bh, fxb(v), by + bh - 12, w: 1.5pt); txt(u, fxb(v), by + bh + 35, str(v), size: 18pt) }
  for v in (-12, -8, -4, 0, 4, 8, 12) { ln(u, bx, fyb(v), bx + 12, fyb(v), w: 1.5pt); txt(u, bx - 14, fyb(v), str(v), size: 18pt, anchor: "east") }
  txt(u, 55, by + bh/2, [δ#super[18]O (oxide, water)], size: 20pt, rot: -90deg)
  txt(u, bx + bw/2 + 150, by + bh + 75, [δ#super[56]Fe hematite/magnetite], size: 22pt)
  // 灰区
  let f1 = ((-0.25,-6.0),(-0.05,-6.0),(0.0,-2.8),(0.1,-0.7),(0.3,-0.2),(0.4,-2.0),(0.55,-4.5),(0.6,-5.0),(0.7,-10.5),(0.85,-12.0),(1.1,-12.0),(1.0,-10.0),(0.8,-4.0),(0.75,-2.0),(0.7,-1.5),(0.65,-3.0),(0.55,-5.0),(0.45,-2.5),(0.4,-0.5),(0.2,0.3),(0.0,0.2),(-0.2,-3.0),(-0.25,-6.0))
  pg(u, f1.map(p => (fxb(p.at(0)), fyb(p.at(1)))), fill: rgb("#b0b0b0"), stroke: black, sw: 1.5pt)
  // 标注
  txt(u, fxb(-0.32), fyb(-7.5), [高], size: 13pt); txt(u, fxb(-0.32), fyb(-8.5), [流体/岩石], size: 13pt); txt(u, fxb(-0.32), fyb(-9.5), [比值], size: 13pt)
  txt(u, fxb(0.86), fyb(-9.4), [高], size: 13pt); txt(u, fxb(0.86), fyb(-10.3), [流体/岩石], size: 13pt); txt(u, fxb(0.86), fyb(-11.2), [比值], size: 13pt)
  txt(u, fxb(0.28), fyb(-5.2), [(3)], size: 18pt); txt(u, fxb(0.9), fyb(-5.8), [(4)], size: 18pt)
  // 上方框和箭头（位于坐标轴范围内，互不重叠）
  rc(u, fxb(-0.35), fyb(11.4), fxb(0.95) - fxb(-0.35), fyb(7.8) - fyb(11.4), stroke: black, sw: 1.5pt, dash: "dotted")
  rc(u, fxb(-0.35), fyb(7.2), fxb(0.95) - fxb(-0.35), fyb(1.5) - fyb(7.2), stroke: black, sw: 1.5pt)
  txt(u, fxb(0.3), fyb(10.8), [δ#super[18]O metamorphic fluid], size: 15pt); txt(u, fxb(0.3), fyb(9.7), [（计算值）], size: 15pt)
  txt(u, fxb(0.3), fyb(6.4), [Dales Gorge BIF（四分位距）], size: 15pt)
  txt(u, fxb(0.28), fyb(4.8), [δ#super[18]O magnetite], size: 19pt); txt(u, fxb(0.28), fyb(3.6), [（实测值）], size: 19pt)
  ar(u, fxb(0.62), fyb(1.2), fxb(0.62), fyb(3.2), w: 2pt); txt(u, fxb(0.68), fyb(2.2), [(2)], size: 18pt)
  // 斜线框 (0)
  rc(u, fxb(-0.55), fyb(0.0), fxb(-0.2) - fxb(-0.55), fyb(-0.8) - fyb(0.0), fill: rgb("#c8c8c8"), stroke: black, sw: 1.5pt)
  for i in range(10) { ln(u, fxb(-0.55) + i * 14, fyb(0.0), fxb(-0.55) + i * 14 + 8, fyb(-0.8), w: 1.2pt) }
  txt(u, fxb(-0.37), fyb(-0.4), [(0)], size: 16pt)
  ar(u, fxb(-0.15), fyb(-0.4), fxb(0.1), fyb(-0.4), w: 2pt); txt(u, fxb(-0.05), fyb(-0.2), [(1)], size: 16pt)
  // 数据符号
  let triFx(x, y, up: true) = if up { pg(u, ((fxb(x), fyb(y) - 10),(fxb(x) + 9, fyb(y) + 8),(fxb(x) - 9, fyb(y) + 8)), fill: white, stroke: black, sw: 1.5pt) } else { pg(u, ((fxb(x), fyb(y) + 10),(fxb(x) + 9, fyb(y) - 8),(fxb(x) - 9, fyb(y) - 8)), fill: white, stroke: black, sw: 1.5pt) }
  let circF(x, y) = { el(u, fxb(x), fyb(y), 8, 8, fill: white, stroke: black, sw: 1.5pt); ln(u, fxb(x) - 5, fyb(y), fxb(x) + 5, fyb(y), w: 1pt); ln(u, fxb(x), fyb(y) - 5, fxb(x), fyb(y) + 5, w: 1pt) }
  let dmF(x, y) = pg(u, ((fxb(x), fyb(y) - 10),(fxb(x) + 10, fyb(y)),(fxb(x), fyb(y) + 10),(fxb(x) - 10, fyb(y))), fill: rgb("#707070"), stroke: black, sw: 1.2pt)
  let sqF(x, y) = rc(u, fxb(x) - 9, fyb(y) - 9, 18, 18, fill: white, stroke: black, sw: 1.5pt)
  let triUp(x, y) = pg(u, ((fxb(x), fyb(y) - 10),(fxb(x) + 9, fyb(y) + 8),(fxb(x) - 9, fyb(y) + 8)), fill: white, stroke: black, sw: 1.5pt)
  let triDn(x, y) = pg(u, ((fxb(x), fyb(y) + 10),(fxb(x) + 9, fyb(y) - 8),(fxb(x) - 9, fyb(y) - 8)), fill: white, stroke: black, sw: 1.5pt)
  // 标号 A-N 大致分布
  triUp(-0.18, -8.5); triDn(-0.18, -11.0); dmF(-0.18, -9.8); circF(-0.18, -7.5); txt(u, fxb(-0.15), fyb(-9.0), [A], size: 13pt)
  triUp(-0.05, -4.5); triDn(-0.05, -11.0); dmF(-0.05, -9.5); circF(-0.05, -8.2); txt(u, fxb(-0.02), fyb(-8.7), [B], size: 13pt)
  triUp(0.1, -3.5); triDn(0.1, -11.0); dmF(0.1, -9.4); circF(0.1, -7.8); txt(u, fxb(0.13), fyb(-8.3), [C], size: 13pt)
  triUp(0.22, 0.5); triDn(0.22, -5.2); dmF(0.22, -6.0); circF(0.22, -4.8); txt(u, fxb(0.25), fyb(-5.5), [D], size: 13pt)
  triUp(0.32, 1.0); triDn(0.32, -1.5); dmF(0.32, -2.6); circF(0.32, -0.5); txt(u, fxb(0.35), fyb(-1.2), [E], size: 13pt)
  triUp(0.42, 1.5); triDn(0.42, -1.5); dmF(0.42, -2.4); circF(0.42, -0.2); txt(u, fxb(0.45), fyb(-0.9), [F], size: 13pt)
  triUp(0.5, 1.2); triDn(0.5, -4.5); dmF(0.5, -3.8); circF(0.5, -0.2); txt(u, fxb(0.53), fyb(-0.9), [G], size: 13pt)
  triUp(0.78, -3.0); triDn(0.78, -8.8); dmF(0.78, -6.5); circF(0.78, -4.8); txt(u, fxb(0.74), fyb(-4.8), [K], size: 13pt)
  triUp(0.88, -3.5); triDn(0.88, -8.8); dmF(0.88, -6.5); circF(0.88, -4.8); txt(u, fxb(0.91), fyb(-4.8), [L], size: 13pt)
  triUp(1.02, -7.8); triDn(1.02, -11.0); dmF(1.02, -8.2); circF(1.02, -7.2); txt(u, fxb(1.05), fyb(-7.8), [M], size: 13pt)
  triUp(1.12, -7.8); triDn(1.12, -11.4); dmF(1.12, -8.2); circF(1.12, -7.2); txt(u, fxb(1.15), fyb(-7.8), [N], size: 13pt)
  // 右侧样品ID表
  let rx = 760; let ry = 930
  rc(u, rx, ry, 295, 430, stroke: black, sw: 2pt)
  txt(u, rx + 12, ry + 20, [样品编号], size: 14pt, anchor: "west")
  let ids = ([EC661-242.2], [NDT-09000], [D302-13.25], [Cp001], [4eMP-1], [HH555-121.8], [PAR-11W1], [D302-17.6], [STR006], [STR001 (weathered)], [MR1167-34.3], [PSA0821-157.7], [PA002], [N-PA001])
  for (i, id) in ids.enumerate() {
    txt(u, rx + 12, ry + 52 + i * 26, id, size: 12pt, anchor: "west")
  }
  txt(u, rx + 12, ry + 414, [所有赤铁矿 @ 61–112°C], size: 12pt, anchor: "west")
  rc(u, rx, ry + 430, 295, 240, stroke: black, sw: 2pt)
  let legrows = (
    (446, [△ δ#super[18]O H#sub[2]O @ higher T]),
    (471, [⊕ 数据（含编号）]),
    (496, [▽ δ#super[18]O H#sub[2]O @ lower T]),
    (531, [(0) 施肥海水]),
    (556, [(1) Fe 氧化与沉积]),
    (581, [(2) 变质 @ 270–310°C]),
    (606, [(3) 深生蚀变/成矿]),
    (628, [@ 61-253°C]),
    (653, [(4) 风化 @ 25 至 112°C]),
  )
  for (dy, t) in legrows {
    txt(u, rx + 10, ry + dy, t, size: 11pt, anchor: "west")
  }
})
