// ============================================================
// 图 29.2 —— 手指触摸的解剖几何（左：Finger、指甲、Contact Area、
// Actual Target、Sensed Target 与 a/b/c/d 标注）以及不同手指角度
// （−15°、0°、15°、45°、90°）与贴靠角度（65°、45°、25°、15°）下的
// 指腹接触照片矩阵（右侧以简化矢量插画重绘）
// 原图：figures/fig_29_2.png（1499×598 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1499
#let H = 598
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let st = (paint: ink, thickness: 2pt)

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 10.5pt)

// 由参数方程生成旋转椭圆点
#let ellpts(cx, cy, rx, ry, ang: 0deg, n: 48) = {
  range(n).map(i => {
    let a = i / n * 360deg
    let x = rx * calc.cos(a)
    let y = ry * calc.sin(a)
    let ca = calc.cos(ang)
    let sa = calc.sin(ang)
    P(cx + x * ca - y * sa, cy + x * sa + y * ca)
  })
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧：手指几何示意 =================
  // 手指主体（浅米色）
  let fpts = ((500, -5), (870, -5), (868, 170), (820, 330), (740, 430), (600, 458),
    (420, 440), (160, 418), (48, 398), (34, 352), (52, 300), (120, 150), (240, 40), (400, -2))
  draw.line(..fpts.map(((x, y)) => P(x, y)), fill: rgb("#ead8ab"),
    stroke: (paint: ink, thickness: 3pt), close: true)
  // 指甲（更浅的米色椭圆 + 下缘高光弧）
  draw.line(..ellpts(300, 300, 128, 66, ang: -33deg), fill: rgb("#f6ecd2"),
    stroke: (paint: ink, thickness: 2.4pt), close: true)
  draw.line(..((150, 350), (215, 392), (330, 400), (438, 366)).map(((x, y)) => P(x, y)),
    stroke: (paint: ink, thickness: 2pt))
  // 指尖下方的实际目标线（斜线）
  draw.line(P(42, 562), P(352, 470), stroke: st)
  // 分界线（竖斜线）
  draw.line(P(300, 462), P(408, 598), stroke: st)
  // 接触区（虚线椭圆）与感知目标（黑色实心小椭圆）
  draw.line(..ellpts(492, 494, 152, 36, ang: -4deg),
    stroke: (paint: ink, thickness: 1.8pt, dash: "dashed"), close: true)
  draw.line(..ellpts(488, 502, 28, 8, ang: -4deg), fill: ink, stroke: none, close: true)

  // 图中的圆标 a / b / c / d
  let badge(cx, cy, s) = {
    draw.circle(P(cx, cy), radius: 19 * u, fill: white, stroke: st)
    draw.content(P(cx, cy), anchor: "center", text(size: 10.5pt)[#s])
  }
  badge(236, 536, [a])
  badge(300, 400, [b])
  badge(616, 436, [c])
  badge(456, 536, [d])

  // 文字标注
  draw.content(P(476, 356), anchor: "center", text(size: 11pt, style: "italic")[手指])
  draw.content(P(10, 545), anchor: "west", text(size: 10.5pt)[实际目标])
  draw.content(P(530, 548), anchor: "west", text(size: 10.5pt)[感知目标])
  draw.content(P(694, 452), anchor: "west", text(size: 10.5pt)[接触区域])

  // ================= 右侧：手指角度照片矩阵 =================
  // 单个格子：白底 + 指腹 + 指甲 + 十字参考线
  let cell(x0, y0, tilt: 0) = {
    draw.rect(P(x0, y0), P(x0 + 124, y0 + 108), fill: rgb("#fafafa"), stroke: (paint: rgb("#e2e2e2"), thickness: 0.8pt))
    // 指腹（下宽上圆的鼓包）
    let b = ((x0 + 16, y0 + 108), (x0 + 10, y0 + 84), (x0 + 16, y0 + 56), (x0 + 32, y0 + 32),
      (x0 + 62, y0 + 20), (x0 + 92, y0 + 32), (x0 + 108, y0 + 56), (x0 + 114, y0 + 84),
      (x0 + 108, y0 + 108))
    draw.line(..b.map(((px, py)) => P(px + tilt, py)), fill: rgb("#c98f6f"), stroke: none, close: true)
    // 指甲
    draw.rect(P(x0 + 38 + tilt, y0 + 30), P(x0 + 88 + tilt, y0 + 74), radius: 12 * u,
      fill: rgb("#ecc4a4"), stroke: (paint: rgb("#b07a58"), thickness: 0.8pt))
    // 参考线：水平贯穿、上方竖直短线
    draw.line(P(x0 + 2, y0 + 64), P(x0 + 122, y0 + 64), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
    draw.line(P(x0 + 62 + tilt * 0.3, y0 + 4), P(x0 + 62 + tilt * 0.3, y0 + 28), stroke: (paint: rgb("#555555"), thickness: 1.2pt))
  }

  let cols = (812, 946, 1082, 1218, 1354)
  // 五行：65°（仅中间）、45°（全部）、25°（仅中间）、15°（全部）
  cell(cols.at(2), 20)
  for (i, cx) in cols.enumerate() { cell(cx, 148, tilt: (i - 2) * 3) }
  cell(cols.at(2), 292)
  for (i, cx) in cols.enumerate() { cell(cx, 432, tilt: (i - 2) * 4) }

  // 左侧角度标签
  let ang(y, s) = draw.content(P(790, y), anchor: "east", text(size: 11pt)[#s])
  ang(74, [65°])
  ang(202, [45°])
  ang(346, [25°])
  ang(486, [15°])
  // 底部指角标签
  for (i, s) in ("−15°", "0°", "15°", "45°", "90°").enumerate() {
    draw.content(P(cols.at(i) + 62, 578), anchor: "center", text(size: 11pt)[#s])
  }
}, length: 1cm)
