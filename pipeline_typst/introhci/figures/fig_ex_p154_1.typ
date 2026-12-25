// ============================================================
// 练习题图(p154 第 1 题)-- 圣何塞工业设计/人因工程办公室平面图
// 含:左上 Industrial Design and Engineering(内有 Meeting Room A)、
// 左侧 Industrial Design and Human Factors (IDHF)、主楼(CAD Station、
// EE Lab、Reception、Test Room、ME Lab、Engineering Offices、Kitchen、
// Gus's Desk)、Test Area、Model Shop、图例与标题。
// 灰色网点建筑以浅灰底近似;符号: ●停留点、⇄主要路线、桌形=成员工位、
// ☆=资源、△=共享工作区。
// 原图:figures/fig_ex_p154_1.png(1505×723 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1505
#let H = 723
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let bfill = rgb("#c6c6c6")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 8pt)

#let L(pts, th: 1.3pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
#let E(cx, cy, rx, ry, fill: ink, th: 0pt, paint: ink) = {
  let pts = range(0, 29).map(i => {
    let a = i / 28 * 2 * calc.pi
    (cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: (paint: paint, thickness: th), close: true)
}
// 白色粗体带黑边描边文字(建筑内标注)
#let wl(cx, cy, body, size: 12pt) = {
  draw.content(P(cx, cy), anchor: "center",
    text(size: size, fill: white, stroke: 0.9pt + rgb("#222222"),
      weight: "bold", body))
}
// 黑色文本
#let bl(x, y, body, size: 12pt, anchor: "west", bold: true) = {
  draw.content(P(x, y), anchor: anchor,
    text(size: size, fill: ink, weight: if bold { "bold" } else { "regular" }, body))
}
// 建筑块(灰底)
#let bld(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: bfill, stroke: (paint: ink, thickness: 1.6pt))
}
// 门(白色四分之一圆 + 黑边)
#let door(cx, cy, r, a0, a1) = {
  let pts = ((cx, cy),)
  for i in range(0, 13) {
    let a = (a0 + (a1 - a0) * i / 12) * 1deg
    pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
  }
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: white,
    stroke: (paint: ink, thickness: 2.0pt), close: true)
}
// 空心三角(共享工作区)
#let tri(cx, cy, s: 11) = {
  L(((cx, cy - s), (cx - s, cy + s * 0.8), (cx + s, cy + s * 0.8)), fill: white,
    th: 1.6pt, close: true)
}
// 五角星(资源)
#let star(cx, cy, r: 12) = {
  let pts = ()
  for i in range(0, 10) {
    let a = (-90 + i * 36) * 1deg
    let rr = if calc.even(i) { r } else { r * 0.42 }
    pts.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: ink, stroke: none, close: true)
}
// 桌形(成员工位): 斜顶桌面 + 桌腿
#let desk(cx, cy) = {
  L(((cx - 18, cy - 8), (cx + 8, cy - 14), (cx + 18, cy - 4), (cx - 10, cy + 2)),
    fill: ink, th: 0pt, close: true)
  L(((cx - 14, cy + 2), (cx - 14, cy + 14)), th: 3.2pt)
  L(((cx + 12, cy), (cx + 12, cy + 12)), th: 3.2pt)
  L(((cx - 16, cy + 12), (cx + 12, cy + 12)), th: 2.4pt)
}
// 双头/单头细箭头路线
#let arrow(a, b, head: true, th: 1.4pt) = {
  L(((a.at(0), a.at(1)), (b.at(0), b.at(1))), th: th)
  if head {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    let s = 11
    let nh = (b.at(0) - ux * s + uy * s * 0.45, b.at(1) - uy * s - ux * s * 0.45)
    let nl = (b.at(0) - ux * s - uy * s * 0.45, b.at(1) - uy * s + ux * s * 0.45)
    L((b, nh, nl), th: 1.2pt, close: true, fill: ink)
  }
}
#let darrow(a, b) = {
  L(((a.at(0), a.at(1)), (b.at(0), b.at(1))), th: 3.4pt)
  let pts2 = ((b, a),)
  // 两端箭头
  for (p1, p2) in ((a, b), (b, a)) {
    let dx = p1.at(0) - p2.at(0)
    let dy = p1.at(1) - p2.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    let s = 18
    let nh = (p1.at(0) - ux * s + uy * s * 0.5, p1.at(1) - uy * s - ux * s * 0.5)
    let nl = (p1.at(0) - ux * s - uy * s * 0.5, p1.at(1) - uy * s + ux * s * 0.5)
    L((p1, nh, nl), th: 0pt, close: true, fill: ink)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 图例(顶部中央) =================
  E(500, 32, 10, 10)
  bl(540, 32, [Locations Gus stopped at], size: 9.5pt)
  darrow((400, 72), (535, 72))
  bl(540, 72, [Gus’s main routes], size: 9.5pt)
  desk(497, 126)
  bl(540, 124, [Team member’s desk], size: 9.5pt)
  star(500, 166, r: 12)
  bl(540, 166, [Resource (e.g., receptionist, device, or electrical equipment)], size: 9.5pt)
  tri(500, 205, s: 11)
  bl(540, 205, [Shared workspace / meeting area], size: 9.5pt)

  // ================= 标题(右上) =================
  draw.content(P(1200, 40), anchor: "center", text(size: 11pt)[San Jose—Industrial Design, Human])
  draw.content(P(1200, 76), anchor: "center", text(size: 11pt)[Factors & Engineering Offices])

  // ================= 左上建筑: Industrial Design and Engineering =================
  bld(12, 12, 314, 172)
  wl(162, 46, [Industrial Design], size: 9.0pt)
  wl(162, 82, [and Engineering], size: 9.0pt)
  // Meeting Room A(浅色小房间)
  draw.rect(P(36, 102), P(166, 168), fill: rgb("#e2e2e2"), stroke: (paint: ink, thickness: 1.6pt))
  bl(118, 124, [Meeting], size: 8pt, anchor: "center")
  bl(118, 152, [Room A], size: 8pt, anchor: "center")
  E(60, 150, 7, 7)
  tri(32, 150, s: 9)
  // 门(底边右侧)
  door(190, 172, 36, 0, 90)

  // ================= 左侧建筑: IDHF =================
  // 上大块 + 下延伸块
  L(((14, 328), (356, 328), (356, 520), (190, 520)), fill: bfill, th: 1.6pt, close: false)
  draw.rect(P(14, 328), P(356, 520), fill: bfill, stroke: (paint: ink, thickness: 1.6pt))
  draw.rect(P(14, 520), P(190, 702), fill: bfill, stroke: (paint: ink, thickness: 1.6pt))
  wl(185, 370, [Industrial Design], size: 10.5pt)
  wl(185, 408, [and Human Factors], size: 10.5pt)
  wl(185, 446, [(IDHF)], size: 10.5pt)
  // 门: 顶部右側
  door(215, 328, 40, -90, 0)
  // 门: 右侧凹口处(通向主楼)
  door(390, 440, 36, -90, 0)
  // 门: 下部缺口上方
  door(258, 550, 38, -90, 0)

  // 上下建筑间的双箭头与说明
  darrow((124, 188), (124, 312))
  bl(68, 226, [3], size: 11pt, anchor: "center")
  bl(50, 262, [Blocks], size: 11pt)

  // 从主楼向左的路线箭头
  arrow((405, 300), (292, 300))
  L(((405, 300), (405, 384)), th: 1.4pt)
  L(((398, 372), (405, 386), (412, 372)), fill: ink, th: 0pt, close: true)

  // ================= 主楼 =================
  draw.rect(P(416, 326), P(845, 704), fill: bfill, stroke: (paint: ink, thickness: 1.9pt))
  // 内部隔墙
  let wall(pts) = L(pts, th: 1.3pt, paint: ink)
  wall(((610, 326), (610, 470), (760, 470), (760, 704)))
  wall(((416, 570), (530, 570), (530, 704)))
  wall(((530, 570), (845, 570)))
  wall(((760, 470), (845, 470)))
  wall(((530, 470), (760, 470), (760, 570)))
  wall(((530, 470), (530, 570)))
  // 房间标注
  wl(545, 346, [CAD], size: 10pt)
  wl(545, 384, [Station], size: 10pt)
  wl(690, 418, [EE Lab], size: 10pt)
  wl(778, 402, [Reception], size: 10pt)
  wl(462, 526, [Test Room], size: 8.0pt)
  wl(446, 608, [ME], size: 11pt)
  wl(446, 644, [Lab], size: 11pt)
  wl(655, 648, [Engineering], size: 11.5pt)
  wl(655, 680, [Offices], size: 11.5pt)
  wl(790, 622, [Kitchen], size: 10pt)
  bl(486, 446, [Gus’s], size: 7.5pt, anchor: "center")
  bl(486, 476, [Desk], size: 7.5pt, anchor: "center")
  // 门(主楼四周)
  door(765, 326, 42, -90, 0)
  door(845, 616, 38, -90, 0)
  door(416, 402, 36, -90, 0)

  // 工位/停留点/资源/共享区
  desk(522, 494)
  // 停留点(黑色圆点)
  for (dx, dy) in ((462, 378), (658, 400), (545, 525), (455, 666), (546, 640),
                   (455, 690), (598, 668)) {
    E(dx, dy, 11, 11)
  }
  // 资源(星)
  for (sx, sy) in ((488, 378), (704, 392), (741, 392), (788, 568), (500, 524),
                   (480, 678)) {
    star(sx, sy, r: 12)
  }
  // 共享工作区(三角)
  for (tx, ty) in ((470, 356), (452, 682), (655, 626), (690, 594)) {
    tri(tx, ty, s: 11)
  }
  // 其他成员工位
  desk(612, 640)
  desk(700, 590)
  // 路线箭头(细线,多处)
  arrow((520, 520), (560, 560))
  arrow((560, 560), (600, 610))
  arrow((545, 525), (470, 378), head: false)
  arrow((470, 500), (480, 560))
  arrow((480, 560), (545, 525))
  arrow((598, 668), (690, 610))
  arrow((690, 610), (700, 592))
  arrow((680, 470), (700, 392), head: false)
  arrow((700, 392), (740, 392), head: false)
  arrow((741, 392), (770, 430), head: false)
  arrow((770, 430), (740, 392))
  arrow((770, 430), (745, 560))
  arrow((745, 560), (700, 590))
  arrow((520, 500), (505, 600))
  arrow((505, 600), (455, 666))
  arrow((655, 626), (545, 525), head: false)

  // ================= Test Area =================
  draw.rect(P(845, 326), P(1105, 580), fill: bfill, stroke: (paint: ink, thickness: 1.9pt))
  wl(976, 392, [Test], size: 11.5pt)
  wl(976, 430, [Area], size: 11.5pt)
  door(930, 326, 44, -90, 0)

  // ================= Model Shop =================
  draw.rect(P(1246, 416), P(1496, 646), fill: bfill, stroke: (paint: ink, thickness: 1.9pt))
  wl(1370, 468, [Model], size: 11.5pt)
  wl(1370, 506, [Shop], size: 11.5pt)
  E(1324, 558, 11, 11)
  star(1352, 558, r: 12)
  door(1300, 416, 44, -90, 0)

  // ================= 建筑之间的双箭头路线 =================
  // 主楼上方 → Test Area 上方
  darrow((812, 304), (1058, 304))
  // Test Area → Model Shop
  darrow((1112, 438), (1240, 438))
  bl(1176, 470, [3 Blocks], size: 11pt, anchor: "center")

  // ================= 街道名 =================
  bl(488, 300, [MAIN STREET], size: 10.5pt, anchor: "west")
}, length: 1cm)
