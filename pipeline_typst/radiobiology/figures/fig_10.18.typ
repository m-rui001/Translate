// =====================================================================
// 图 10.18 —— 缓步动物（水熊虫）成体与卵的形态（扫描电镜示意）
// 原图：fig_10.18.png（与 10.17 共用旧合成图，含英文残留）
// 重绘：a 侧视图、b 背面观、c 整体形态、d 具突起卵、e 具棘卵，
// 中文标签与比例尺；保留 10 µm / 200 µm / 20 µm / 50 µm 单位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 720
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let bg = rgb("#626262")
#let body = rgb("#b8b8b8")
#let shade = rgb("#8a8a8a")
#let hi = rgb("#d8d8d8")
#let line = rgb("#7a7a7a")

#let ell(cx, cy, rx, ry, ang: 0deg, fill: none, stroke: none, th: 1pt) = {
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let pts = ()
  for i in range(36) {
    let a = i / 36 * 2 * calc.pi
    let ex = rx * calc.cos(a)
    let ey = ry * calc.sin(a)
    pts.push(P(cx + ex * ca - ey * sa, cy + ex * sa + ey * ca))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}

// 面板背景 + 编号 + 图注 + 比例尺
#let panel(x0, y0, x1, y1, tag, cap, scale) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: bg, stroke: rgb("#e0e0e0"), radius: 3 * u)
  T(x0 + 20, y0 + 26, tag, size: 15pt, fill: white, weight: "bold", anchor: "center")
  T(x0 + 18, y1 - 36, cap, size: 9pt, fill: white, anchor: "west")
  // 比例尺
  let sw = 58
  let sx = x1 - sw - 46
  let sy = y1 - 26
  draw.rect(P(sx - 8, sy - 18), P(x1 - 20, sy + 10), fill: rgb("#222222"), stroke: none)
  draw.line(P(sx, sy + 4), P(sx + sw, sy + 4), stroke: (paint: white, thickness: 3pt))
  T(sx + sw / 2, sy - 7, scale, size: 8.4pt, fill: white, weight: "bold")
}

// 足（向下短肢 + 爪）
#let leg(x, y, len: 46, dir: 1, w: 17pt) = {
  draw.line(P(x, y), P(x + 4, y + dir * len), stroke: (paint: body, thickness: w, cap: "round"))
  draw.line(P(x + 4, y + dir * len), P(x - 7, y + dir * (len + 14)), stroke: (paint: shade, thickness: 3pt))
  draw.line(P(x + 4, y + dir * len), P(x + 3, y + dir * (len + 16)), stroke: (paint: shade, thickness: 3pt))
  draw.line(P(x + 4, y + dir * len), P(x + 14, y + dir * (len + 14)), stroke: (paint: shade, thickness: 3pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  T(600, 27, [缓步动物（水熊虫）成体与卵的形态（扫描电镜示意）], size: 13.5pt, weight: "bold", fill: rgb("#2a2a3a"))

  // ============================================================
  // a 侧视图
  // ============================================================
  panel(30, 52, 575, 392, [a], [侧视图：成体体表与足], [10 µm])
  // 躯干由 5 个体节叠合
  let segs = ((168, 232, 42, 62, -8deg), (232, 222, 48, 68, 0deg), (300, 216, 50, 70, 2deg), (370, 220, 48, 68, 4deg), (438, 228, 44, 62, 8deg))
  for (cx, cy, rx, ry, a) in segs {
    ell(cx, cy, rx, ry, ang: a, fill: body, stroke: shade, th: 1.2pt)
  }
  // 头部
  ell(122, 240, 38, 46, ang: -10deg, fill: body, stroke: shade, th: 1.2pt)
  draw.circle(P(108, 236), radius: 5 * u, fill: shade)
  // 体节分界线与纹理
  for x in (196, 264, 332, 400) {
    draw.line(P(x, 172), P(x - 6, 286), stroke: (paint: line, thickness: 2.2pt))
  }
  for i in range(30) {
    let cx = 120 + calc.rem(i * 53, 300)
    let cy = 186 + calc.rem(i * 37, 86)
    draw.circle(P(cx, cy), radius: 2 * u, fill: shade)
  }
  // 四对足
  for x in (186, 266, 346, 424) {
    leg(x, 282, len: 42, dir: 1, w: 16pt)
  }
  // 高光
  ell(300, 188, 30, 12, ang: 2deg, fill: hi)

  // ============================================================
  // b 背面观
  // ============================================================
  panel(610, 52, 1168, 392, [b], [背面观：分节与足], [10 µm])
  // 躯干横向椭圆，头部在左
  ell(800, 212, 55, 82, ang: 0deg, fill: body, stroke: shade, th: 1.2pt)
  for (cx, rx) in ((842, 52), (918, 62), (998, 66), (1080, 58)) {
    ell(cx, 212, rx, 78, ang: 0deg, fill: body, stroke: shade, th: 1.2pt)
  }
  // 分节线
  for x in (872, 954, 1040) {
    draw.line(P(x, 140), P(x, 284), stroke: (paint: line, thickness: 2.2pt))
  }
  // 侧足
  for x in (820, 902, 986, 1070) {
    leg(x, 282, len: 40, dir: 1, w: 15pt)
    leg(x, 142, len: 38, dir: -1, w: 15pt)
  }
  // 表面颗粒
  for i in range(34) {
    let cx = 760 + calc.rem(i * 47, 380)
    let cy = 160 + calc.rem(i * 31, 104)
    draw.circle(P(cx, cy), radius: 2 * u, fill: shade)
  }
  ell(960, 178, 46, 12, ang: 0deg, fill: hi)

  // ============================================================
  // c 整体形态
  // ============================================================
  panel(30, 420, 460, 700, [c], [整体形态（低倍）], [200 µm])
  ell(245, 560, 168, 52, ang: 0deg, fill: body, stroke: shade, th: 1.2pt)
  ell(96, 560, 34, 40, ang: 0deg, fill: body, stroke: shade, th: 1.2pt)
  for x in (140, 215, 290, 360) {
    leg(x, 604, len: 25, dir: 1, w: 12pt)
    leg(x, 516, len: 24, dir: -1, w: 12pt)
  }
  for i in range(26) {
    let cx = 120 + calc.rem(i * 41, 240)
    let cy = 536 + calc.rem(i * 23, 52)
    draw.circle(P(cx, cy), radius: 1.8 * u, fill: shade)
  }

  // ============================================================
  // d 具突起卵
  // ============================================================
  panel(490, 420, 790, 700, [d], [具突起卵], [20 µm])
  draw.circle(P(640, 560), radius: 78 * u, fill: rgb("#c8c8c8"), stroke: shade, th: 1.4pt)
  // 表面短突起（螺旋排列）
  for k in range(36) {
    let ang = k * 137.5 * 1deg
    let rr = 68 * calc.sqrt((k + 0.5) / 36)
    let cx = 640 + rr * calc.cos(ang)
    let cy = 560 + rr * calc.sin(ang)
    draw.circle(P(cx, cy), radius: 8 * u, fill: rgb("#e8e8e8"), stroke: shade, th: 1pt)
    draw.circle(P(cx - 2, cy - 2), radius: 3 * u, fill: rgb("#f8f8f8"))
  }

  // ============================================================
  // e 具棘卵
  // ============================================================
  panel(820, 420, 1168, 700, [e], [具棘卵], [50 µm])
  // 放射状棘刺
  for i in range(16) {
    let a = (i * 22.5 + 6) * 1deg
    let bx = 994 + 46 * calc.cos(a)
    let by = 560 + 46 * calc.sin(a)
    let tx = 994 + 88 * calc.cos(a)
    let ty = 560 + 88 * calc.sin(a)
    draw.line(P(bx, by), P(tx, ty), stroke: (paint: rgb("#c8c8c8"), thickness: 9pt, cap: "round"))
    draw.line(P(tx, ty), P(994 + 102 * calc.cos(a), 560 + 102 * calc.sin(a)), stroke: (paint: rgb("#e0e0e0"), thickness: 4pt, cap: "round"))
  }
  draw.circle(P(994, 560), radius: 48 * u, fill: rgb("#d0d0d0"), stroke: shade, th: 1.4pt)
  draw.circle(P(994, 560), radius: 24 * u, fill: rgb("#b0b0b0"), stroke: shade, th: 1pt)
  // 表面小突起
  for i in range(18) {
    let a = i * 20 * 1deg
    let rr = 34
    draw.circle(P(994 + rr * calc.cos(a), 560 + rr * calc.sin(a)), radius: 5 * u, fill: rgb("#e8e8e8"))
  }
})
