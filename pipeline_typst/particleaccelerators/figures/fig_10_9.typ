// 图 10.10（正文内大图）左：RACCAM 质子治疗标度 FFAG 环三维设计；右：螺旋偶极子半磁轭方案（极片间隙成形与 EFB 场夹）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 8.11cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt)
#let W = 1358
#let H = 734
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
#let blue = rgb("#5a6fc0")
#let peach = rgb("#f0b58a")
// 旋转矩形（中心 cx,cy，宽 w、高 h，旋转角 ang，单位 px）
#let rrect(cx, cy, w, h, ang: 0deg, fill: black, stroke: none, rad: 0) = {
  let cs = calc.cos(ang); let sn = calc.sin(ang)
  let pts = ((-w/2, -h/2), (w/2, -h/2), (w/2, h/2), (-w/2, h/2))
  draw.line(..pts.map(p => P(cx + p.at(0) * cs - p.at(1) * sn, cy + p.at(0) * sn + p.at(1) * cs)), close: true, fill: fill, stroke: stroke)
}
// 椭圆采样（CeTZ 0.5.3 无 draw.ellipse）
#let ell(c, rx, ry, stroke: 1pt, fill: none, n: 96) = {
  let pts = ()
  for i in range(n) {
    let t = i / n * 2 * calc.pi
    pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
  }
  draw.line(..pts, close: true, stroke: stroke, fill: fill)
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：三维设计示意 =================
  let cx = 350
  let cy = 290
  // 中央橙色圆柱（注入器/真空室）
  ell(P(cx + 12, cy + 8), 82 * u, 46 * u, fill: rgb("#e8a04a"), stroke: (paint: black, thickness: 0.6pt))
  ell(P(cx, cy - 10), 76 * u, 40 * u, fill: rgb("#d98a2b"), stroke: (paint: black, thickness: 0.6pt))
  ell(P(cx, cy - 14), 74 * u, 38 * u, fill: rgb("#e8a04a"), stroke: (paint: black, thickness: 0.6pt))
  // 环上 10 个蓝色螺旋扇形偶极子（带厚度的弧形块）
  for k in range(10) {
    let a = k * 36deg + 8deg
    let rx = 238
    let ry = 168
    let px = cx + rx * calc.cos(a)
    let py = cy + ry * calc.sin(a)
    rrect(px, py, 104, 46, ang: a + 90deg, fill: blue, stroke: (paint: rgb("#1c2a66"), thickness: 0.6pt))
    draw.line(P(px - 44 * calc.cos(a + 90deg), py - 44 * calc.sin(a + 90deg)), P(px + 44 * calc.cos(a + 90deg), py + 44 * calc.sin(a + 90deg)), stroke: (paint: rgb("#1c2a66"), thickness: 0.4pt))
  }
  // 红色/绿色/紫红色/青色注入与束流线元件
  draw.line(P(120, 172), P(248, 180), stroke: (paint: rgb("#c0392b"), thickness: 10pt, cap: "butt"))
  draw.line(P(196, 350), P(250, 420), stroke: (paint: rgb("#c0392b"), thickness: 8pt, cap: "butt"))
  draw.line(P(300, 290), P(370, 286), stroke: (paint: rgb("#c0392b"), thickness: 8pt, cap: "butt"))
  // 内部小彩色块（RF 腔/准直器）
  for (bx, by, bw, bh, col) in ((352, 300, 18, 14, rgb("#8e44ad")), (398, 356, 20, 24, rgb("#9acd32")), (468, 366, 22, 22, rgb("#e0c020")), (474, 306, 18, 26, rgb("#8e44ad")), (420, 300, 16, 16, rgb("#2aa0c0")), (500, 296, 16, 16, rgb("#2aa0c0")), (524, 268, 16, 16, rgb("#2aa0c0")), (470, 250, 16, 20, rgb("#3cb371")), (450, 196, 20, 12, rgb("#c0392b"))) {
    draw.rect(P(bx, by), P(bx + bw, by + bh), fill: col, stroke: (paint: rgb("#333"), thickness: 0.4pt))
  }
  // 两条注入束线：斜向排列的桃色方块
  for k in range(7) {
    let t = k / 6
    let bx = 170 + t * 360
    let by = 90 + t * 130
    draw.rect(P(bx - 18, by - 14), P(bx + 18, by + 14), fill: peach, stroke: (paint: rgb("#5a3010"), thickness: 0.6pt))
  }
  draw.line(P(20, 60), P(190, 100), stroke: 0.6pt)
  draw.line(P(640, 150), P(716, 170), stroke: 0.6pt)
  for k in range(4) {
    let bx = 640 + k * 6
    let by = 120 + k * 62
    draw.rect(P(bx - 16, by - 14), P(bx + 16, by + 14), fill: peach, stroke: (paint: rgb("#5a3010"), thickness: 0.6pt))
  }
  for k in range(5) {
    let t = k / 4
    draw.rect(P(198 + t * 184, 556 - t * 96), P(230 + t * 184, 586 - t * 96), fill: peach, stroke: (paint: rgb("#5a3010"), thickness: 0.6pt))
  }
  for k in range(4) {
    draw.rect(P(596 + k * 52, 408 - k * 2), P(626 + k * 52, 434 - k * 2), fill: peach, stroke: (paint: rgb("#5a3010"), thickness: 0.6pt))
  }
  // 环的细轮廓线
  ell(P(cx, cy), 238 * u, 168 * u, stroke: (paint: rgb("#555"), thickness: 0.5pt))

  // ================= 右：半磁轭线框图 =================
  // 外部轮廓（倾斜的楔形）
  draw.line(P(960, 118), P(1340, 8), P(1354, 42), P(1356, 260), P(1100, 470), P(1010, 660), P(886, 622), P(938, 410), P(948, 228),
    close: true, stroke: (paint: black, thickness: 0.8pt), fill: none)
  // 极区表面（内部斜线填充的多边形：间隙成形极片）
  let pole = ((985, 290), (1010, 196), (1090, 172), (1180, 188), (1262, 190), (1288, 214), (1240, 236), (1200, 290), (1150, 330), (1080, 378), (1010, 392), (985, 360))
  draw.line(..pole.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: black, thickness: 0.9pt), fill: white)
  // 极面内斜线（示意等势极面/倒角）
  for k in range(0, 28) {
    let y = 192 + k * 7.2
    let xa = 1010 - (y - 192) * 0.14
    let xb = 1240 - (y - 192) * 0.95
    if xa < xb {
      draw.line(P(xa, y), P(xb, y + 6), stroke: (paint: black, thickness: 0.4pt))
    }
  }
  // 场夹（EFB）虚线
  draw.line(P(960, 250), P(1008, 210), P(1060, 170), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  draw.line(P(1250, 196), P(1290, 214), stroke: (paint: black, thickness: 0.7pt, dash: "dashed"))
  // 内部结构线
  draw.line(P(1000, 420), P(1150, 350), P(1250, 300), stroke: (paint: black, thickness: 0.5pt))
  draw.line(P(930, 560), P(1080, 450), P(1330, 280), stroke: (paint: black, thickness: 0.5pt))
})
