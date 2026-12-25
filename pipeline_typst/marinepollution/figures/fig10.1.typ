// =====================================================================
// 图 10.1 —— α 辐射（氦核）、β 辐射（高能电子）和 γ 射线（光子）的穿透力
// 原图：figures/fig10.1.jpg（1188×508 px，书内中文版）
// 左侧三种放射源 → 纸 / 铝 / 铅 三块屏蔽板；α 被纸阻挡、β 被铝阻挡、
// γ 穿透铅板，各自在阻挡处以黄色星芒表示被吸收/衰减。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let px-w = 1188
#let px-h = 508
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

// 颜色
#let c-paper = rgb("#e9e7e5")
#let c-paper-edge = rgb("#8f8c89")
#let c-al = rgb("#d3d5d7")
#let c-al-side = rgb("#eeeeef")
#let c-al-edge = rgb("#9a9c9e")
#let c-pb = rgb("#b5aeae")
#let c-pb-top = rgb("#cfc9c8")
#let c-pb-side = rgb("#8d8989")
#let c-pb-edge = rgb("#6f6b6b")
#let c-star = rgb("#ffd83d")
#let c-star-edge = rgb("#e08a1e")

// 星芒（12 角爆炸形，表示射线在屏蔽板处的终结/减弱）
#let burst(cx, cy, r-out: 22, r-in: 11, n: 12, fill: c-star, edge: c-star-edge) = {
  let pts = ()
  for i in range(n * 2) {
    let a = i * 180deg / n
    let r = if calc.even(i) { r-out } else { r-in }
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: (paint: edge, thickness: 1.1pt))
}

// 沿直线绘制的箭杆（到终点处不画箭头，由调用方加 mark）
#let ray(x1, y1, x2, y2, thick: 2.2pt) = draw.line(P(x1, y1), P(x2, y2),
  stroke: (paint: rgb("#1b1b1b"), thickness: thick))

// 波浪线（γ 射线），从 x1 到 x2，中心 y，振幅 amp，波长 lam
#let wave(x1, x2, yc, amp: 11, lam: 52) = {
  let pts = ()
  let n = int((x2 - x1) / 3)
  for i in range(n + 1) {
    let x = x1 + (x2 - x1) * i / n
    let y = yc + amp * calc.sin((x - x1) * 2 * calc.pi / lam)
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: rgb("#1b1b1b"), thickness: 1.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ==================== 屏蔽板（先画，射线叠加其上） ====================
  // 1) 纸（薄片）
  draw.line(P(280, 24), P(467, 100), P(467, 444), P(280, 372), close: true,
    fill: c-paper, stroke: (paint: c-paper-edge, thickness: 1.4pt))

  // 2) 铝板（带右侧厚度面）
  draw.line(P(593, 27), P(785, 101), P(785, 458), P(593, 374), close: true,
    fill: c-al, stroke: (paint: c-al-edge, thickness: 1.4pt))
  draw.line(P(785, 101), P(800, 109), P(800, 454), P(785, 458), close: true,
    fill: c-al-side, stroke: (paint: c-al-edge, thickness: 1.2pt))

  // 3) 铅板（厚块：正面 + 顶面 + 右侧面）
  draw.line(P(920, 28), P(1105, 59), P(1105, 460), P(920, 373), close: true,
    fill: c-pb, stroke: (paint: c-pb-edge, thickness: 1.4pt))
  draw.line(P(920, 28), P(1000, 11), P(1184, 96), P(1105, 59), close: true,
    fill: c-pb-top, stroke: (paint: c-pb-edge, thickness: 1.4pt))
  draw.line(P(1105, 59), P(1184, 96), P(1184, 441), P(1105, 460), close: true,
    fill: c-pb-side, stroke: (paint: c-pb-edge, thickness: 1.4pt))

  // ==================== α 辐射（氦核） ====================
  // 氦核：2 个质子（橙）+ 2 个中子（灰蓝），领结式排布
  let cr = 9
  draw.circle(P(150, 113), radius: cr * u * 1cm, fill: rgb("#f0a047"), stroke: rgb("#c97a2a") + 1pt)
  draw.circle(P(166, 127), radius: cr * u * 1cm, fill: rgb("#f0a047"), stroke: rgb("#c97a2a") + 1pt)
  draw.circle(P(150, 131), radius: cr * u * 1cm, fill: rgb("#7c9bb5"), stroke: rgb("#4f6c85") + 1pt)
  draw.circle(P(166, 117), radius: cr * u * 1cm, fill: rgb("#7c9bb5"), stroke: rgb("#4f6c85") + 1pt)
  // α 射线：仅到纸板前即被阻挡
  draw.line(P(190, 118), P(340, 118), stroke: (paint: rgb("#1b1b1b"), thickness: 2.0pt),
    mark: (end: "stealth"))
  burst(360, 119, r-out: 15, r-in: 8)

  // ==================== β 辐射（高能电子） ====================
  // β 粒子：单个蓝色高能电子
  draw.circle(P(151, 222), radius: 6 * u * 1cm, fill: rgb("#2f7fc4"), stroke: rgb("#1b5c95") + 0.8pt)
  // β 射线：穿过纸（纸板遮挡中段），在铝板处被阻挡
  draw.line(P(187, 223), P(357, 223), stroke: (paint: rgb("#1b1b1b"), thickness: 2.0pt))
  draw.line(P(470, 225), P(674, 225), stroke: (paint: rgb("#1b1b1b"), thickness: 2.0pt),
    mark: (end: "stealth"))
  burst(682, 227, r-out: 15, r-in: 8)

  // ==================== γ 辐射（光子） ====================
  // γ 射线：长波状，穿过纸与铝，在铅板处终止
  wave(187, 357, 322, amp: 14, lam: 65)
  // 纸后段
  wave(470, 676, 321, amp: 14, lam: 65)
  // 铝后段（末端略向上进入星芒）
  wave(799, 990, 322, amp: 14, lam: 65)
  draw.line(P(986, 320), P(996, 310), stroke: (paint: rgb("#1b1b1b"), thickness: 1.8pt))
  burst(1002, 305, r-out: 15, r-in: 8)

  // ==================== 文字标注 ====================
  draw.content(P(58, 118), anchor: "center", text(size: 10pt)[阿尔法 (α)])
  draw.content(P(58, 222), anchor: "center", text(size: 10pt)[贝塔 (β)])
  draw.content(P(58, 315), anchor: "center", text(size: 10pt)[伽玛 (γ)])
  draw.content(P(373, 480), anchor: "center", text(size: 10.5pt)[纸])
  draw.content(P(690, 480), anchor: "center", text(size: 10.5pt)[铝])
  draw.content(P(1030, 480), anchor: "center", text(size: 10.5pt)[铅])
})
