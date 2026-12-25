// ============================================================
// 图 4.2 —— Fitts 定律的敲击板实验装置（斜视图）：
// 板上两条黑白相间的目标条（Target Width）、两目标间距（Target Amplitude）、
// 6 Inches 标尺，以及手持触控笔的手
// 原图：figures/fig_4_2.png（1517×785 px）；坐标系沿用原图像素（y 向下）
// 触控笔与手为简化线描示意
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1517
#let H = 785
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let st = (paint: ink, thickness: 2.6pt, join: "round")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 13.5pt)

// 旋转矩形顶点（角度：弧度，屏幕坐标）
#let rpts(cx, cy, w, h, a) = {
  let pts = ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2))
  pts.map(((x, y)) => P(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)))
}
// 旋转矩形
#let rbox(cx, cy, w, h, a, fill: white) = {
  draw.line(..rpts(cx, cy, w, h, a), fill: fill, stroke: st, close: true)
}
// 两端带箭头的尺寸线
#let dim(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
    stroke: (paint: ink, thickness: 2.4pt), mark: (start: "stealth", end: "stealth", size: 5pt))
}
// 短斜刻线（尺寸界线）
#let tick(x, y) = {
  draw.line(P(x - 20, y - 12), P(x + 16, y + 16), stroke: (paint: ink, thickness: 2.4pt))
}
// Catmull 平滑
#let smooth(c, n: 8) = {
  let out = ()
  let m = c.len()
  for i in range(m - 1) {
    let p0 = if i == 0 { c.at(0) } else { c.at(i - 1) }
    let p1 = c.at(i)
    let p2 = c.at(i + 1)
    let p3 = if i + 2 < m { c.at(i + 2) } else { c.at(i + 1) }
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let x = 0.5 * (2 * p1.at(0) + (-p0.at(0) + p2.at(0)) * t + (2 * p0.at(0) - 5 * p1.at(0) + 4 * p2.at(0) - p3.at(0)) * t2 + (-p0.at(0) + 3 * p1.at(0) - 3 * p2.at(0) + p3.at(0)) * t3)
      let y = 0.5 * (2 * p1.at(1) + (-p0.at(1) + p2.at(1)) * t + (2 * p0.at(1) - 5 * p1.at(1) + 4 * p2.at(1) - p3.at(1)) * t2 + (-p0.at(1) + 3 * p1.at(1) - 3 * p2.at(1) + p3.at(1)) * t3)
      out.push(P(x, y))
    }
  }
  out.push(P(c.last().at(0), c.last().at(1)))
  out
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 斜置的实验板 =================
  let A = (20, 548)
  let B = (840, 8)
  let C = (1035, 100)
  let D = (268, 758)
  draw.line(P(A.at(0), A.at(1)), P(B.at(0), B.at(1)), P(C.at(0), C.at(1)), P(D.at(0), D.at(1)),
    fill: white, stroke: st, close: true)

  // 板的长轴方向（B→A 的反方向）
  let ang = calc.atan2(B.at(1) - A.at(1), B.at(0) - A.at(0)) // ≈ -33.4°（弧度）
  // 两个目标条：外层白框 + 中间黑色条带
  for (cx, cy) in ((432, 558), (862, 322)) {
    rbox(cx, cy, 84, 214, ang, fill: white)
    rbox(cx, cy, 26, 214, ang, fill: ink)
    // 两侧的细边线（目标条内白区）
    let a2 = ang
    let off = 36
    let nx = calc.sin(a2)
    let ny = -calc.cos(a2)
    draw.line(P(cx - 42 * calc.cos(a2) - off * nx, cy - 42 * calc.sin(a2) - off * ny),
      P(cx + 42 * calc.cos(a2) - off * nx, cy + 42 * calc.sin(a2) - off * ny),
      stroke: (paint: ink, thickness: 1.6pt))
    draw.line(P(cx - 42 * calc.cos(a2) + off * nx, cy - 42 * calc.sin(a2) + off * ny),
      P(cx + 42 * calc.cos(a2) + off * nx, cy + 42 * calc.sin(a2) + off * ny),
      stroke: (paint: ink, thickness: 1.6pt))
  }

  // ================= 尺寸标注 =================
  // 6 Inches（沿短边方向）
  dim((82, 556), (270, 716))
  tick(82, 556)
  tick(270, 716)
  draw.content(P(204, 652), anchor: "center", text(size: 13.5pt)[6 英寸])

  // Target Width（目标宽度）：两条相向短箭头与刻线
  draw.line(P(202, 348), P(250, 366), stroke: (paint: ink, thickness: 2.2pt),
    mark: (end: "stealth", size: 4.5pt))
  draw.line(P(306, 322), P(258, 340), stroke: (paint: ink, thickness: 2.2pt),
    mark: (end: "stealth", size: 4.5pt))
  tick(236, 342)
  draw.content(P(146, 334), anchor: "center", text(size: 13.5pt)[目标])
  draw.content(P(146, 364), anchor: "center", text(size: 13.5pt)[宽度])

  // Target Amplitude（目标振幅）
  dim((580, 692), (938, 450))
  tick(580, 692)
  tick(938, 450)
  draw.content(P(852, 588), anchor: "center", text(size: 13.5pt)[目标])
  draw.content(P(852, 618), anchor: "center", text(size: 13.5pt)[振幅])

  // ================= 手、触控笔与线缆（简化线描） =================
  // 衣袖与手臂轮廓
  let arm = ((1030, 330), (1060, 262), (1120, 232), (1180, 238), (1220, 272),
    (1260, 330), (1330, 390), (1440, 420), (1517, 470), (1517, 560), (1430, 562),
    (1375, 486), (1330, 420), (1280, 370), (1220, 330), (1160, 360), (1100, 414),
    (1050, 382), (1030, 340))
  draw.line(..smooth(arm), fill: white, stroke: st, close: true)
  // 握笔的拇指
  let thumb = ((1008, 316), (1000, 350), (1040, 394), (1102, 422), (1128, 392), (1090, 352), (1046, 330))
  draw.line(..smooth(thumb), fill: white, stroke: st, close: true)
  // 手指之间的关节线
  draw.line(..smooth(((1100, 300), (1130, 320), (1160, 350), (1180, 380))),
    stroke: (paint: ink, thickness: 2pt))
  draw.line(..smooth(((1140, 280), (1170, 300), (1200, 334))),
    stroke: (paint: ink, thickness: 2pt))

  // 触控笔（细长笔杆 + 黑色笔尖）
  let p1 = (858, 398)
  let p2 = (1196, 160)
  let dx = p2.at(0) - p1.at(0)
  let dy = p2.at(1) - p1.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / len
  let ny = dx / len
  let hw = 8
  draw.line(
    P(p1.at(0) + nx * hw, p1.at(1) + ny * hw), P(p2.at(0) + nx * hw, p2.at(1) + ny * hw),
    P(p2.at(0) - nx * hw, p2.at(1) - ny * hw), P(p1.at(0) - nx * hw, p1.at(1) - ny * hw),
    fill: rgb("#f4f4f4"), stroke: st, close: true,
  )
  // 笔尖
  let ux = dx / len
  let uy = dy / len
  draw.line(
    P(p1.at(0) - ux * 6, p1.at(1) - uy * 6),
    P(p1.at(0) + ux * 34 + nx * 5, p1.at(1) + uy * 34 + ny * 5),
    P(p1.at(0) + ux * 34 - nx * 5, p1.at(1) + uy * 34 - ny * 5),
    fill: ink, stroke: none, close: true,
  )
  // 笔杆上端连接到线缆
  let cable = ((1205, 152), (1252, 56), (1332, 66), (1372, 160), (1382, 300),
    (1430, 400), (1486, 462), (1517, 486))
  draw.line(..smooth(cable), stroke: (paint: ink, thickness: 2.4pt, join: "round"))
}, length: 1cm)
