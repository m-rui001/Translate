// 图 5.21 热流图的绘制过程（四个步骤）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 12cm, height: 20.44cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let pw = 1297
#let ph = 2209
#let u = 12.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 10pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#let hatchline(x0, y0, x1, y1, n: 22, len: 16) = {
  for i in range(0, n) {
    let t = i / (n - 1)
    let x = x0 + (x1 - x0) * t
    let y = y0 + (y1 - y0) * t
    draw.line(P(x, y), P(x + len * 0.7, y + len * 0.7), stroke: 0.9pt)
  }
}
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // ================= 上半：步骤 I、II（第一次粗略草图） =================
  // 外边界 L 形区域
  let x0 = 110.0
  let x1 = 890.0
  let yt = 255.0
  let yb = 1115.0
  let xi = 545.0 // 内角 x
  let yi = 675.0 // 内角 y
  draw.line(P(x0, yb), P(x0, yt), P(x1, yt), P(x1, yb), P(xi, yb), P(xi, yi), P(x0, yi), P(x0, yb), stroke: 2.0pt)
  // 对称轴（右上斜虚线）
  draw.line(P(x1, yt), P(1150, 35), stroke: 1.4pt, dash: (16pt, 8pt))
  L(1040, 155, [对称轴], size: 11pt, rot: -38deg)
  // 左侧与底部绝热剖面线
  hatchline(x0, yt + 20, x0, yi - 20, n: 26, len: -18)
  hatchline(x0 + 20, yb, xi - 20, yb, n: 22, len: 16)
  // 粗等温线（角部圆弧）
  draw.line(P(x0, 510), P(440, 510), P(560, 550), P(650, 620), P(720, 720), P(760, 830), P(790, 960), P(790, 1115), stroke: 2.6pt)
  // 细草图线（流线）
  for i in range(0, 4) {
    let t = i / 3.0
    let xs = 210 + t * 420
    draw.line(P(xs, yt), P(xs + 10, 470), P(xs - 5, yi), stroke: 1.3pt)
  }
  for i in range(0, 4) {
    let t = i / 3.0
    let ys = 560 + t * 210
    if ys < yi {
      draw.line(P(x0, ys), P(350 - t * 60, ys), P(xi, ys + 60), stroke: 1.3pt)
    }
  }
  // 大圆弧虚线/细线（新等温线）
  draw.line(P(x1, 330), P(760, 420), P(650, 620), P(590, 780), P(580, 1000), P(660, 1115), stroke: 1.4pt, dash: (10pt, 7pt))
  // 小方块（正交标记）
  for p in ((275, 480), (450, 465), (560, 500), (700, 580)) {
    draw.rect(P(p.at(0) - 12, p.at(1) - 12), P(p.at(0) + 12, p.at(1) + 12), stroke: 1.4pt, fill: white)
  }
  // T1、T2 标注
  draw.circle(P(455, yi), radius: 5 * u, fill: black, stroke: none)
  L(330, 770, $T_1$, size: 13pt)
  draw.line(P(370, 752), P(450, yi + 6), stroke: 1.1pt)
  draw.circle(P(x1, yt + 18), radius: 5 * u, fill: black, stroke: none)
  L(1040, 370, $T_2$, size: 13pt)
  draw.line(P(1000, 360), P(x1 - 3, yt + 18), stroke: 1.1pt)
  // 步骤说明文字
  L(360, 120, [步骤 II：在方格中勾画], size: 12pt)
  L(360, 160, [与第一条等温线相关，], size: 12pt)
  L(360, 200, [并随之修正。], size: 12pt)
  L(1080, 690, [步骤 I：画出], size: 12pt)
  L(1080, 730, [一条单一分界], size: 12pt)
  L(1080, 770, [等温线。], size: 12pt)
  L(170, 930, [先作粗略], size: 12pt)
  L(170, 975, [草图], size: 12pt)

  // ================= 下半：步骤 III、IV（最终热流图） =================
  let dx0 = 110.0
  let dx1 = 880.0
  let dyt = 1320.0
  let dyb = 2150.0
  let dxi = 520.0
  let dyi = 1640.0
  draw.line(P(dx0, dyb), P(dx0, dyt), P(dx1, dyt), P(dx1, dyb), P(dxi, dyb), P(dxi, dyi), P(dx0, dyi), P(dx0, dyb), stroke: 2.2pt)
  // 绝热剖面线
  hatchline(dx0, dyt + 20, dx0, dyi - 20, n: 34, len: -18)
  hatchline(dx0 + 20, dyb, dxi - 20, dyb, n: 20, len: 16)
  // 网格：左臂与下臂的竖向/横向线（外臂）
  for i in range(1, 5) {
    let x = dx0 + i * 68
    draw.line(P(x, dyt), P(x, if i > 3 { dyi } else { dyi - 40 }), stroke: 1.5pt)
  }
  for i in range(1, 4) {
    let y = dyt + i * 58
    draw.line(P(dx0, y), P(dx1 - (dyi - y) * 0.0 - 220, y), stroke: 1.5pt)
  }
  // 角部四分之一圆弧等温线
  let r_c = 170.0
  for k in range(1, 5) {
    let r = r_c * k / 4.0
    let pts = ()
    for i in range(0, 21) {
      let a = calc.pi / 2 * i / 20.0
      pts = pts + (P(dxi + 245 - r * calc.sin(a) + 50, dyi - r * calc.cos(a) - 170),)
    }
    draw.line(..pts, stroke: 1.5pt)
  }
  // 下臂竖直网格线
  for i in range(0, 5) {
    let x = dxi + 70 + i * 68
    draw.line(P(x, dyi), P(x, dyb), stroke: 1.5pt)
  }
  // 下臂水平网格线
  for i in range(1, 7) {
    let y = dyi + i * 70
    draw.line(P(dxi, y), P(dx1, y), stroke: 1.5pt)
  }
  // 对称轴
  draw.line(P(dx1, dyt), P(1060, 1220), stroke: 1.3pt, dash: (14pt, 8pt))
  // 1/7 channel 标注
  draw.line(P(150, dyt - 2), P(150, 1255), P(160, 1245), stroke: 1.2pt)
  L(300, 1240, [通道的 1/7], size: 12pt)
  // 步骤说明
  L(1030, 1670, [步骤 III：勾画], size: 12pt)
  L(1030, 1710, [并修正，直到], size: 12pt)
  L(1030, 1750, [你对图形形状], size: 12pt)
  L(1030, 1790, [基本满意], size: 12pt)
  L(1030, 1830, [为止。], size: 12pt)
  L(260, 1830, [步骤 IV：加深], size: 12pt)
  L(260, 1870, [最终线条], size: 12pt)
  L(260, 1910, [并擦去草图], size: 12pt)
  L(260, 1950, [线。], size: 12pt)
})
