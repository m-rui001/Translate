// =====================================================================
// 图 ch14_frog —— 模仿箭毒蛙（Ranitomeya imitator, Varadero）发育系列
// 原图：ch14_frog.png（724 × 1024 px，照片拼图）
// 自下而上：卵 → 无腿蝌蚪 → 长尾幼蛙 → 成体（简化矢量示意）
// =====================================================================
#set page(width: 9cm, height: 1024 / 724 * 9cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 9 / 724
#let P(x, y) = (x * u, -y * u)

// 配色
#let dark = rgb("#2a1a10")
#let yellow = rgb("#f2a81d")
#let yellow-dark = rgb("#d88a12")
#let blue = rgb("#5a9ab5")
#let blue-light = rgb("#8fc2d4")
#let tail-grey = rgb("#b8ada0")
#let tail-light = rgb("#d8d0c4")
#let egg-shell = rgb("#e6e6e6")
#let egg-embryo = rgb("#6a6a66")
#let ink = rgb("#2a2a2a")
#let grey-txt = rgb("#6e6e6e")

// 卵：cx,cy 圆心，r 半径
#let egg(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#f4f4f2"), stroke: (paint: rgb("#c9c9c4"), thickness: 1.4pt))
  draw.circle(P(cx, cy + r * 0.12), radius: r * 0.62 * u, fill: egg-shell, stroke: none)
  draw.circle(P(cx - r * 0.12, cy + r * 0.05), radius: r * 0.34 * u, fill: egg-embryo, stroke: none)
  draw.circle(P(cx - r * 0.22, cy - r * 0.04), radius: r * 0.14 * u, fill: rgb("#d8d8d8"), stroke: none)
}

// 蝌蚪：cx,cy 头中心，w 头宽，h 头高，tl 尾长，legs 0/1/2（腿发育程度）
#let tadpole(cx, cy, w, h, tl, legs: 0.0) = {
  // 尾（灰褐渐变，两条轮廓线 + 浅色尾鳍）
  draw.catmull(P(cx + w * 0.3, cy), P(cx + w * 0.6 + tl * 0.45, cy + tl * 0.10), P(cx + w * 0.5 + tl * 0.9, cy + tl * 0.34), P(cx + w * 0.7 + tl, cy + tl * 0.52), stroke: (paint: tail-grey, thickness: 4.2pt))
  draw.catmull(P(cx + w * 0.35, cy + h * 0.16), P(cx + w * 0.6 + tl * 0.5, cy + tl * 0.20), P(cx + w * 0.7 + tl * 0.9, cy + tl * 0.56), stroke: (paint: tail-light, thickness: 5.0pt))
  // 身体（深色椭圆）
  draw.catmull(P(cx - w * 0.5, cy), P(cx - w * 0.34, cy - h * 0.42), P(cx, cy - h * 0.5), P(cx + w * 0.36, cy - h * 0.32), P(cx + w * 0.5, cy), P(cx + w * 0.36, cy + h * 0.34), P(cx, cy + h * 0.5), P(cx - w * 0.34, cy + h * 0.42), close: true, fill: dark, stroke: none)
  // 黄色纵纹
  draw.catmull(P(cx - w * 0.38, cy - h * 0.18), P(cx, cy - h * 0.28), P(cx + w * 0.34, cy - h * 0.14), stroke: (paint: yellow, thickness: 2.2pt))
  draw.catmull(P(cx - w * 0.38, cy + h * 0.12), P(cx, cy + h * 0.22), P(cx + w * 0.32, cy + h * 0.12), stroke: (paint: yellow-dark, thickness: 2.0pt))
  // 眼
  draw.circle(P(cx - w * 0.24, cy - h * 0.14), radius: w * 0.11 * u, fill: rgb("#111111"), stroke: none)
  draw.circle(P(cx - w * 0.27, cy - h * 0.17), radius: w * 0.04 * u, fill: rgb("#f0e0b0"), stroke: none)
  // 后腿/前腿（legs > 0 时出现）
  if legs > 0.1 {
    // 后腿芽
    draw.catmull(P(cx + w * 0.2, cy + h * 0.30), P(cx + w * 0.42, cy + h * 0.50), P(cx + w * 0.58, cy + h * 0.62), stroke: (paint: dark, thickness: 4.0pt * legs))
    draw.catmull(P(cx + w * 0.28, cy + h * 0.34), P(cx + w * 0.50, cy + h * 0.44), P(cx + w * 0.62, cy + h * 0.70), stroke: (paint: blue, thickness: 3.0pt * legs))
  }
  if legs > 0.6 {
    // 前腿
    draw.catmull(P(cx - w * 0.12, cy + h * 0.36), P(cx - w * 0.10, cy + h * 0.64), P(cx - w * 0.26, cy + h * 0.80), stroke: (paint: dark, thickness: 3.2pt))
    draw.catmull(P(cx + w * 0.10, cy + h * 0.36), P(cx + w * 0.14, cy + h * 0.64), P(cx + w * 0.02, cy + h * 0.82), stroke: (paint: dark, thickness: 3.2pt))
  }
}

// 幼蛙/成蛙：cx,cy 身体中心，w 体长，h 体高，tl 尾长（0 为无尾），adult 是否成体（蓝腿）
#let froglet(cx, cy, w, h, tl: 0, adult: false) = {
  let lc = if adult { blue } else { rgb("#3a6a85") }

  // ---- 尾巴（若仍有，先画在身体后方） ----
  if tl > 0 {
    draw.catmull(P(cx + w * 0.30, cy + h * 0.08), P(cx + w * 0.62 + tl * 0.35, cy + tl * 0.16), P(cx + w * 0.60 + tl * 0.9, cy + tl * 0.42), stroke: (paint: tail-grey, thickness: 3.6pt))
    draw.catmull(P(cx + w * 0.34, cy + h * 0.22), P(cx + w * 0.64 + tl * 0.40, cy + tl * 0.24), P(cx + w * 0.78 + tl * 0.88, cy + tl * 0.46), stroke: (paint: tail-light, thickness: 4.0pt))
  }

  // ---- 远侧后腿（在身体后方微露） ----
  draw.catmull(
    P(cx + w * 0.10, cy + h * 0.08), P(cx + w * 0.36, cy + h * 0.10), P(cx + w * 0.50, cy + h * 0.28),
    P(cx + w * 0.44, cy + h * 0.46), P(cx + w * 0.26, cy + h * 0.40), P(cx + w * 0.10, cy + h * 0.28),
    close: true, fill: lc, stroke: none,
  )

  // ---- 前腿（自胸下伸出，撑地） ----
  draw.catmull(
    P(cx - w * 0.24, cy + h * 0.18), P(cx - w * 0.30, cy + h * 0.46), P(cx - w * 0.34, cy + h * 0.72),
    P(cx - w * 0.20, cy + h * 0.84), P(cx - w * 0.08, cy + h * 0.72), P(cx - w * 0.10, cy + h * 0.44), P(cx - w * 0.12, cy + h * 0.22),
    close: true, fill: lc, stroke: none,
  )
  // 前足趾
  for (tx, ty) in ((-0.34, 0.80), (-0.28, 0.86), (-0.20, 0.88), (-0.12, 0.84)) {
    draw.line(P(cx + w * tx, cy + h * 0.74), P(cx + w * tx - w * 0.04, cy + h * ty + h * 0.06), stroke: (paint: lc, thickness: 2.4pt))
  }

  // ---- 身体（深色椭圆，头在左） ----
  draw.catmull(
    P(cx - w * 0.46, cy - h * 0.04), P(cx - w * 0.40, cy - h * 0.34), P(cx - w * 0.12, cy - h * 0.48),
    P(cx + w * 0.22, cy - h * 0.44), P(cx + w * 0.44, cy - h * 0.14), P(cx + w * 0.42, cy + h * 0.18),
    P(cx + w * 0.16, cy + h * 0.40), P(cx - w * 0.20, cy + h * 0.40), P(cx - w * 0.42, cy + h * 0.20),
    close: true, fill: dark, stroke: none,
  )
  // ---- 黄色背带（两条，较细） ----
  draw.catmull(P(cx - w * 0.40, cy - h * 0.14), P(cx - w * 0.14, cy - h * 0.32), P(cx + w * 0.16, cy - h * 0.30), P(cx + w * 0.40, cy - h * 0.12), stroke: (paint: yellow, thickness: h * 0.085 * 1pt))
  draw.catmull(P(cx - w * 0.34, cy + h * 0.10), P(cx - w * 0.06, cy - h * 0.02), P(cx + w * 0.24, cy + h * 0.02), stroke: (paint: yellow-dark, thickness: h * 0.065 * 1pt))

  // ---- 近侧后腿（蓝，折叠，叠在身体右下） ----
  draw.catmull(
    P(cx + w * 0.06, cy + h * 0.16), P(cx + w * 0.28, cy - h * 0.06), P(cx + w * 0.46, cy + h * 0.04),
    P(cx + w * 0.50, cy + h * 0.28), P(cx + w * 0.44, cy + h * 0.52), P(cx + w * 0.26, cy + h * 0.60),
    P(cx + w * 0.14, cy + h * 0.48), P(cx + w * 0.22, cy + h * 0.30), P(cx + w * 0.10, cy + h * 0.26),
    close: true, fill: lc, stroke: none,
  )
  // 后腿黑斑 + 胫部折线
  draw.catmull(P(cx + w * 0.20, cy + h * 0.14), P(cx + w * 0.36, cy + h * 0.06), P(cx + w * 0.46, cy + h * 0.14), stroke: (paint: dark, thickness: 2.4pt))
  for (px, py) in ((0.22, 0.20), (0.32, 0.26), (0.40, 0.36), (0.30, 0.44), (0.20, 0.38), (0.44, 0.50)) {
    draw.circle(P(cx + w * px, cy + h * py), radius: w * 0.024 * u, fill: dark, stroke: none)
  }
  // 后足趾
  for (tx, ty) in ((0.14, 0.62), (0.20, 0.68), (0.28, 0.70), (0.36, 0.66)) {
    draw.line(P(cx + w * 0.26, cy + h * 0.56), P(cx + w * tx, cy + h * ty), stroke: (paint: lc, thickness: 2.4pt))
  }

  // ---- 两眼（头部左上、左下，俯视可见） ----
  for sgn in (-1, 1) {
    draw.circle(P(cx - w * 0.30, cy + sgn * h * 0.22), radius: w * 0.075 * u, fill: yellow-dark, stroke: none)
    draw.circle(P(cx - w * 0.30, cy + sgn * h * 0.22), radius: w * 0.050 * u, fill: rgb("#111111"), stroke: none)
    draw.circle(P(cx - w * 0.32, cy + sgn * h * 0.24), radius: w * 0.016 * u, fill: rgb("#f5e6b0"), stroke: none)
  }
  // 口线（头部左下方）
  draw.catmull(P(cx - w * 0.45, cy + h * 0.06), P(cx - w * 0.40, cy + h * 0.14), P(cx - w * 0.32, cy + h * 0.16), stroke: (paint: rgb("#6a5a40"), thickness: 1.2pt))
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(724, 1024), fill: white, stroke: none)

  // 标题与学名
  draw.content(P(360, 32), anchor: "center", text(size: 13pt, weight: "bold", fill: ink)[模仿箭毒蛙(Varadero)])
  draw.content(P(360, 66), anchor: "center", text(size: 10pt, fill: grey-txt, font: "Times New Roman")[Ranitomeya imitator (Varadero)])

  // ============ 发育系列（自下而上） ============
  // 卵（3 枚）
  egg(372, 878, 23)
  egg(372, 930, 23)
  egg(374, 982, 23)

  // 无腿蝌蚪 3 只
  tadpole(364, 810, 30, 36, 42, legs: 0.0)
  tadpole(358, 750, 34, 44, 74, legs: 0.0)
  tadpole(350, 690, 40, 52, 76, legs: 0.0)

  // 长尾蝌蚪（开始长后腿）
  tadpole(346, 644, 46, 58, 120, legs: 0.35)

  // 幼蛙（仍有长尾、四肢长出）
  froglet(354, 590, 92, 48, tl: 52, adult: false)
  froglet(352, 526, 112, 54, tl: 62, adult: false)
  froglet(350, 462, 132, 58, tl: 56, adult: false)
  froglet(354, 402, 152, 64, tl: 32, adult: false)

  // 无尾幼蛙 → 亚成体
  froglet(366, 344, 176, 72, tl: 0, adult: false)
  froglet(378, 276, 204, 86, tl: 0, adult: false)

  // 成体（最大，突出蓝黑色网状腿）
  froglet(352, 166, 252, 114, tl: 0, adult: true)
})
