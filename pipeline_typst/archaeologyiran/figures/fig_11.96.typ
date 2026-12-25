// =====================================================================
// 图 11.96 —— 努什-伊·詹（Nush-i Jan），主要中位（Median）层平面图
// 原图：figures/fig_11.96.jpg（921×467）
// 说明：A–V × 5–15 的方格网；灰色实心墙表示厚石墙，斜线填充带表示
//       主要建筑墙体。保留原图全部编号与英文标注：Room 1、2、2A、3、
//       4、10、11、12、18、22、23、25、26、38、39、45A、46、cistern、
//       platform、tunnel、southern arches、SOUTH COURT、SOUTH STREET、
//       EAST COURT、up / down，以及指北针与 0–15 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 921
#let H = 467
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#171717")
#let gray = rgb("#8f8f8f")
#let light = rgb("#d8d8d8")

// 多边形斜线填充（45° 线 x+y=c，对多边形求交后画内部线段）
#let hatch-poly(pts, spacing: 5.5, fill: light) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: ink, thickness: 0.6pt))
  let cs = ()
  for p in pts { cs.push(p.at(0) + p.at(1)) }
  let c0 = calc.floor(calc.min(..cs) / spacing) * spacing
  let c1 = calc.max(..cs)
  let c = c0
  while c <= c1 {
    let hits = ()
    for i in range(pts.len()) {
      let a = pts.at(i)
      let b = pts.at(calc.rem(i + 1, pts.len()))
      let d = (b.at(0) - a.at(0)) + (b.at(1) - a.at(1))
      if calc.abs(d) > 1e-6 {
        let t = (c - (a.at(0) + a.at(1))) / d
        if t >= 0 and t <= 1 {
          hits.push((a.at(0) + (b.at(0) - a.at(0)) * t, a.at(1) + (b.at(1) - a.at(1)) * t))
        }
      }
    }
    if hits.len() >= 2 {
      hits = hits.sorted(key: p => p.at(0))
      let i = 0
      while i + 1 < hits.len() {
        let a = hits.at(i)
        let b = hits.at(i + 1)
        if calc.abs(a.at(0) - b.at(0)) + calc.abs(a.at(1) - b.at(1)) > 1 {
          draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: 0.3pt))
        }
        i += 2
      }
    }
    c += spacing
  }
}

// 旋转矩形：返回旋转后 4 点
#let rp(cx, cy, ang, lx, ly) = {
  let a = ang * calc.pi / 180
  (cx + lx * calc.cos(a) - ly * calc.sin(a), cy + lx * calc.sin(a) + ly * calc.cos(a))
}
#let rrect(cx, cy, ang, lx0, ly0, lx1, ly1) = {
  (rp(cx, cy, ang, lx0, ly0), rp(cx, cy, ang, lx1, ly0), rp(cx, cy, ang, lx1, ly1), rp(cx, cy, ang, lx0, ly1))
}

// 旋转矩形房间：外墙斜线填充带 + 内部留白
#let room(cx, cy, ang, lx0, ly0, lx1, ly1, t: 7, label: none, hatch: true) = {
  let outer = rrect(cx, cy, ang, lx0, ly0, lx1, ly1)
  if hatch { hatch-poly(outer) } else { draw.line(..outer.map(p => P(p.at(0), p.at(1))), close: true, fill: light, stroke: (paint: ink, thickness: 0.6pt)) }
  let inner = rrect(cx, cy, ang, lx0 + t, ly0 + t, lx1 - t, ly1 - t)
  draw.line(..inner.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  if label != none {
    let c = rp(cx, cy, ang, (lx0 + lx1) / 2, (ly0 + ly1) / 2)
    draw.content(P(c.at(0), c.at(1)), text(size: 5.8pt)[#label], anchor: "center")
  }
}

// 实心灰墙多边形
#let gray-wall(pts) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: gray, stroke: (paint: ink, thickness: 0.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 方格网与边框 =================
  let letters = ("A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V")
  let xs = range(22).map(i => 14 + i * 42.6)
  let ys = range(11).map(i => 16 + i * 43.4)
  for (i, l) in letters.enumerate() {
    draw.content(P(14 + i * 42.6, 8), text(size: 5.4pt)[#l], anchor: "center")
    draw.content(P(14 + i * 42.6, 461), text(size: 5.4pt)[#l], anchor: "center")
  }
  for i in range(11) {
    draw.content(P(9, 16 + i * 43.4), text(size: 5.4pt)[#(i + 5)], anchor: "center")
    draw.content(P(912, 16 + i * 43.4), text(size: 5.4pt)[#(i + 5)], anchor: "center")
  }
  // 网格 “+” 标记（内部交点）
  for ix in range(1, 21) {
    for iy in range(0, 10) {
      let xx = 14 + ix * 42.6
      let yy = 16 + iy * 43.4
      draw.line(P(xx - 3, yy), P(xx + 3, yy), stroke: (paint: ink, thickness: 0.4pt))
      draw.line(P(xx, yy - 3), P(xx, yy + 3), stroke: (paint: ink, thickness: 0.4pt))
    }
  }
  // 外边框
  draw.rect(P(1, 1), P(920, 466), fill: none, stroke: (paint: ink, thickness: 0.9pt))

  // ================= 左侧独立建筑 2 =================
  let b2 = ((62, 165), (88, 160), (96, 205), (86, 240), (70, 232), (78, 205), (62, 200), (58, 180))
  gray-wall(b2)
  // 内墙缺口
  for k in range(4) {
    draw.line(P(66 + k * 6, 176 + k * 2), P(74 + k * 6, 172 + k * 2), stroke: (paint: white, thickness: 2.0pt))
  }
  gray-wall(((96, 232), (112, 230), (114, 252), (98, 254)))
  draw.content(P(112, 236), text(size: 7.0pt)[2], anchor: "center")

  // ================= 西建筑群：rooms 46, 45A, 38, 39 =================
  // 外墙斜线填充带（大矩形带缺口）
  hatch-poly(((140, 120), (432, 122), (432, 302), (146, 302), (140, 280)))
  // 内部大空间留白（room 39）
  let inner39 = ((152, 150), (422, 152), (422, 292), (158, 292), (152, 268))
  draw.line(..inner39.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 0.5pt))
  // 46 与 45A 两个小房间（左侧）
  draw.line(P(150, 176), P(150, 248), P(188, 248), P(188, 178), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(188, 188), P(232, 188), P(232, 240), P(188, 240), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 内墙（斜线带）
  hatch-poly(((172, 176), (186, 176), (186, 248), (172, 248)))
  hatch-poly(((160, 196), (188, 190), (188, 204), (160, 212)))
  draw.content(P(164, 196), text(size: 5.8pt)[46], anchor: "center")
  draw.content(P(200, 206), text(size: 5.8pt)[45A], anchor: "center")
  // Room 38 走道
  draw.line(P(196, 128), P(420, 130), P(420, 148), P(196, 146), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(196, 137), text(size: 5.8pt)[38], anchor: "center")
  // 平台 platform
  draw.rect(P(216, 254), P(366, 268), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(300, 262), text(size: 6.0pt)[平台], anchor: "center")
  draw.content(P(204, 246), text(size: 5.8pt)[39], anchor: "center")
  // 柱洞 / 小圆孔（Room 39 内两排）
  for (hx, hy) in ((240, 175), (270, 206), (297, 208), (358, 196), (372, 212), (250, 228), (315, 230), (362, 246), (250, 246)) {
    draw.circle(P(hx, hy), radius: 3.4 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
    draw.circle(P(hx, hy), radius: 1.5 * u, fill: ink, stroke: none)
  }
  // 隧道 tunnel（两条平行虚线 + 滑道）
  draw.line(P(222, 166), P(360, 168), stroke: (paint: ink, thickness: 0.5pt, dash: (2pt, 1.5pt)))
  draw.line(P(222, 182), P(360, 184), stroke: (paint: ink, thickness: 0.5pt, dash: (2pt, 1.5pt)))
  for k in range(14) {
    draw.line(P(232 + k * 9, 167), P(232 + k * 9, 183), stroke: (paint: ink, thickness: 0.4pt))
  }
  draw.content(P(300, 160), text(size: 6.0pt)[隧道], anchor: "center")
  draw.line(P(358, 176), P(378, 176), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(386, 176), text(size: 5.4pt)[down], anchor: "west")
  draw.content(P(190, 288), text(size: 7.0pt)[4], anchor: "center")

  // ================= 中央北部：楼梯与螺旋梯 =================
  // 下行台阶（J 列）
  draw.line(P(400, 92), P(418, 90), P(420, 128), P(404, 132), close: true, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  for k in range(7) {
    draw.line(P(402 + k * 0.5, 94 + k * 5.2), P(419, 93 + k * 5.2), stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(408, 140), text(size: 5.6pt)[down], anchor: "center")
  // 顶部灰墙平台
  gray-wall(((370, 46), (431, 44), (432, 96), (420, 96), (420, 58), (370, 58)))
  // 螺旋梯（L 列附近的灰墙方块）
  gray-wall(((432, 62), (482, 62), (482, 118), (458, 118), (458, 86), (444, 86), (444, 74), (432, 74)))
  draw.line(P(444, 92), P(444, 108), P(462, 108), stroke: (paint: ink, thickness: 0.5pt))
  draw.line(P(450, 92), P(450, 100), P(468, 100), P(468, 84), stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(436, 104), text(size: 5.4pt)[up], anchor: "center")

  // ================= 中央建筑：Room 1 / 2A / 3 =================
  // 斜线填充的方形建筑（倾斜 -15°）
  room(500, 178, -15, -55, -55, 55, 55, t: 10, label: none)
  // 内部菱形台座（Room 1 中央）
  let dia = ((498, 150), (518, 168), (498, 190), (478, 172))
  draw.line(..dia.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P(498, 170), text(size: 4.4pt)[1], anchor: "center")
  draw.content(P(540, 186), text(size: 7.0pt)[1], anchor: "center")
  // Room 2A（小房间）
  let r2a = ((478, 196), (520, 192), (524, 232), (484, 236))
  draw.line(..r2a.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(502, 214), text(size: 6.4pt)[2A], anchor: "center")
  // 小门道
  draw.line(P(468, 236), P(492, 258), P(500, 250), P(478, 228), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt))

  // ================= 中庭与水窖 =================
  draw.line(P(434, 276), P(449, 270), P(456, 290), P(452, 306), P(438, 306), P(432, 292), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.content(P(426, 288), text(size: 5.6pt)[蓄水池], anchor: "east")
  draw.content(P(492, 298), text(size: 6.2pt)[南 庭院], anchor: "center")
  draw.content(P(490, 326), text(size: 7.0pt)[3], anchor: "center")

  // ================= 南侧拱廊与南街 =================
  // 一排拱（8 个）沿斜墙
  let arch-x0 = 400
  let arch-y = 340
  for k in range(8) {
    let ax = arch-x0 + k * 22
    let ay = arch-y + k * 4.4
    // 拱券（上凸小弧）+ 两侧竖线
    let arcpts = ()
    for j in range(7) {
      let t = j / 6
      let a = calc.pi * (1 - t)
      arcpts.push(P(ax + 9 - 9 * calc.cos(a), ay + 9 - 6 * calc.sin(a)))
    }
    draw.line(..arcpts, stroke: (paint: ink, thickness: 0.7pt))
    draw.line(P(ax, ay + 9), P(ax, ay + 16), stroke: (paint: ink, thickness: 0.7pt))
    draw.line(P(ax + 18, ay + 9), P(ax + 18, ay + 16), stroke: (paint: ink, thickness: 0.7pt))
    // 拱下灰色墩
    gray-wall(((ax - 2, ay + 16), (ax + 20, ay + 17), (ax + 20, ay + 22), (ax - 2, ay + 21)))
  }
  draw.content(P(445, 336), text(size: 5.6pt)[南], anchor: "center")
  draw.content(P(445, 344), text(size: 5.6pt)[拱], anchor: "center")
  draw.content(P(622, 384), text(size: 6.0pt)[南 街道], anchor: "center")

  // ================= 东建筑群（倾斜 -12°） =================
  let ecx = 642
  let ecy = 200
  let ang = -12
  // 外墙大灰带（斜线填充）
  let eout = rrect(ecx, ecy, ang, -96, -120, 86, 122)
  hatch-poly(eout)
  let ein = rrect(ecx, ecy, ang, -86, -110, 76, 112)
  draw.line(..ein.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 0.6pt))
  // Room 10
  room(ecx, ecy, ang, -96, -122, -72, -82, t: 6, label: none)
  draw.content(P(rp(ecx, ecy, ang, -84, -102).at(0), rp(ecx, ecy, ang, -84, -102).at(1)), text(size: 5.8pt)[10], anchor: "center")
  // Room 12 与 Room 11 长走道
  room(ecx, ecy, ang, -44, -120, 70, -98, t: 8, label: "12")
  room(ecx, ecy, ang, -64, -92, 76, -70, t: 8, label: "11")
  // 内部斜线隔墙（长条）
  for (ly0, ly1, lab) in ((-60, -36, "18"), (-28, -6, "26"), (2, 24, "25"), (32, 54, "23")) {
    room(ecx, ecy, ang, -60, ly0, 46, ly1, t: 8, label: lab)
  }
  // 楼梯 up
  let st = rrect(ecx, ecy, ang, 52, -42, 72, -2)
  draw.line(..st.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  for k in range(5) {
    let a = rp(ecx, ecy, ang, 54, -38 + k * 7)
    let b = rp(ecx, ecy, ang, 70, -38 + k * 7)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: ink, thickness: 0.5pt))
  }
  let upl = rp(ecx, ecy, ang, 62, -52)
  draw.content(P(upl.at(0), upl.at(1)), text(size: 5.4pt)[up], anchor: "center")
  // Room 22
  room(ecx, ecy, ang, 46, 60, 72, 98, t: 6, label: "22")

  // ================= 东侧与南侧灰色弧形围墙 =================
  // 东侧弧形墙（从右上方向下绕，再折向南侧）
  let outerwall = (
    (735, 112), (790, 104), (815, 130), (868, 196), (878, 238), (868, 290),
    (862, 360), (838, 392), (800, 402), (690, 402), (620, 392), (600, 380),
    (606, 372), (690, 388), (798, 390), (826, 378), (844, 344), (848, 290),
    (860, 236), (850, 200), (790, 128), (735, 122),
  )
  draw.line(..outerwall.map(p => P(p.at(0), p.at(1))), close: true, fill: gray, stroke: (paint: ink, thickness: 0.6pt))
  draw.content(P(790, 310), text(size: 6.2pt)[东 庭院], anchor: "center")

  // 左下小型灰色构件（墙基）
  gray-wall(((150, 224), (165, 222), (167, 240), (152, 242)))

  // ================= 指北针（左下）与比例尺 =================
  draw.line(P(92, 300), P(92, 370), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(92, 296), P(86, 312), P(98, 312), close: true, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(80, 322), P(104, 322), stroke: (paint: ink, thickness: 0.8pt))
  // 比例尺：黑白相间 0–15 M
  let sx = 180
  let sy = 386
  let seg = 34
  for i in range(3) {
    draw.rect(P(sx + i * seg, sy), P(sx + (i + 1) * seg, sy + 4), fill: if calc.rem(i, 2) == 0 { rgb("#333333") } else { rgb("#bbbbbb") }, stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.content(P(sx, sy - 7), text(size: 5.2pt)[0], anchor: "center")
  draw.content(P(sx + seg, sy - 7), text(size: 5.2pt)[5], anchor: "center")
  draw.content(P(sx + 2 * seg, sy - 7), text(size: 5.2pt)[10], anchor: "center")
  draw.content(P(sx + 3 * seg, sy - 7), text(size: 5.2pt)[15 M], anchor: "center")
  draw.line(P(sx, sy + 4), P(sx + 3 * seg, sy + 4), stroke: (paint: ink, thickness: 0.8pt))
})
