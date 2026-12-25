// 图 15.24 重组噬菌体感染、复制与裂解
#import "_kit.typ": *

#fig(1184, 819, (u, P) => {
  let fs(n) = fpt(n, u) * 0.8040
  txtl(P(592, 22), (
    "通过感染克隆大片段基因组DNA",
    "使用包装的重组噬菌体载体。",
  ), size: fs(32), lh: 1.12, weight: "bold")
  // 倾斜的黄色宿主细胞（圆角多边形）
  let cx = 525; let cy = 500; let ang = -14
  let rp(x, y) = {
    let a = ang * 1deg
    let dx = x - cx; let dy = y - cy
    (cx + dx * calc.cos(a) - dy * calc.sin(a), cy + dx * calc.sin(a) + dy * calc.cos(a))
  }
  let pts = ()
  let hw = 255.0; let hh = 330.0; let rr = 55.0
  // 圆角矩形边界采样
  let corners = ((hw - rr, -hh + rr, -90, 0), (hw - rr, hh - rr, 0, 90), (-hw + rr, hh - rr, 90, 180), (-hw + rr, -hh + rr, 180, 270))
  for (ccx, ccy, a0, a1) in corners {
    for k in range(7) {
      let a = (a0 + (a1 - a0) * k / 6) * 1deg
      let q = rp(cx + ccx + rr * calc.cos(a), cy + ccy + rr * calc.sin(a))
      pts.push(P(q.at(0), q.at(1)))
    }
  }
  poly(pts, close: true, fill: rgb(255, 240, 0), color: black, lw: 2pt)
  // 细胞右侧裂口
  poly((P(760, 440), P(790, 470), P(770, 490), P(800, 510), P(775, 525), P(795, 548), P(760, 555)), close: true, fill: white, color: black, lw: 1.5pt)
  poly((P(755, 440), P(790, 465), P(775, 505), P(795, 540), P(755, 555)), close: true, fill: rgb(255, 240, 0), color: rgb(255, 240, 0), lw: 1pt)
  // 黄色裂解碎片
  for (x, y) in ((808, 455), (822, 486), (812, 520), (835, 505)) {
    circ(P(x, y), 8, fill: rgb(255, 240, 0), stroke: none)
  }
  // 噬菌体：六边形头部 + 红色 DNA + 尾须
  let phage(x, y, sc) = {
    let r = 22 * sc
    let pts = ()
    for k in range(6) {
      let a = (k * 60 + 30) * 1deg
      pts.push(P(x + r * calc.cos(a), y + r * calc.sin(a)))
    }
    poly(pts, close: true, fill: white, color: black, lw: 1.5pt * sc)
    // 内部红色线性 DNA
    seg(P(x - r * 0.35, y + r * 0.45), P(x + r * 0.35, y - r * 0.45), lw: 2.5pt * sc, color: rgb(230, 20, 20))
    // 尾须
    seg(P(x + r * 0.85, y), P(x + r * 1.55, y - 6 * sc), lw: 1.5pt * sc, color: black)
    seg(P(x + r * 0.85, y), P(x + r * 1.55, y + 7 * sc), lw: 1.5pt * sc, color: black)
    seg(P(x + r * 0.9, y - 4 * sc), P(x + r * 1.3, y - 14 * sc), lw: 1.5pt * sc, color: black)
  }
  // 细胞内噬菌体
  let inside = ((590, 225), (700, 255), (625, 310), (625, 382), (550, 430), (735, 382), (775, 445), (615, 465), (700, 520), (555, 520), (550, 600), (620, 640), (545, 680), (650, 730), (640, 610))
  for (x, y) in inside { phage(x, y, 1.0) }
  // 两个红色杆状物（细胞质内）
  seg(P(388, 310), P(425, 365), lw: 3pt, color: rgb(230, 20, 20))
  seg(P(330, 440), P(360, 490), lw: 3pt, color: rgb(230, 20, 20))
  seg(P(390, 310), P(427, 365), lw: 3pt, color: rgb(230, 20, 20))
  // 进入细胞的噬菌体（左）
  poly((P(250, 340), P(285, 340), P(300, 365), P(285, 390), P(250, 390), P(232, 365)), close: true, fill: white, color: black, lw: 1.8pt)
  oval(P(266, 365), 14, 14, fill: none, color: black, lw: 2pt)
  arc_col(P(266, 365), 20, 20, 250, 330, rgb(220, 30, 30), lw: 4pt)
  seg(P(300, 365), P(325, 360), lw: 1.5pt, color: black)
  seg(P(300, 365), P(325, 375), lw: 1.5pt, color: black)
  // 细胞外噬菌体（右）
  for (x, y) in ((880, 335), (845, 410), (925, 405)) { phage(x, y, 1.0) }
  // 右侧说明文字
  txtl(P(725, 545), (
    "感染、复制",
    "新噬菌体的",
    "线性DNA、裂解……",
  ), size: fs(29), lh: 1.18, weight: "bold", anchor: "left")
})
