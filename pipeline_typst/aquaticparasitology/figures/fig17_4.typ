// =====================================================================
// 图 17.4 —— 寄生虫记录按宿主类群构成的比例饼图
// 原图：figures/fig17_4.png（1100 × 753 px）
//   · 饼心 (370, 385)，半径 370；绝大多数记录来自硬骨鱼 Teleosts
//     （浅青色，占圆盘约 94%），其余依次为细窄扇区：
//       Squids（鱿鱼，红）、Elasmobranchs（板鳃类，青绿）、
//       Prawns（对虾，淡黄）、Lobsters（龙虾，钢蓝）、
//       Scallops（扇贝，绿）、Mammals（哺乳类，黑）。
//   · 右侧为 7 项竖排图例（彩色方块 + 英文类群名）。
// 扇区按原图圆心角精确划分：
//   硬骨鱼 从 +14.6° 逆时针至 353.4°；其余扇区沿顺时针自 +14.6° 排列。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1100
#let H = 753
#let u = 10.0 / W
#let S(x) = x * u * 1cm
#set page(width: 10.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: S(40), lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, body, size: S(40), fill: black, anchor: "center", weight: "regular") = draw.content(
  P(x, y), text(size: size, fill: fill, weight: weight, rotate(0deg, reflow: true, body)), anchor: anchor)

// 以折线多边形逼近扇形（角度为数学角：0°=正东，逆时针为正；屏幕 y 向下取负）
#let sector(cx, cy, r, a0, a1, fill) = {
  let n = 90
  let pts = ((cx, cy),)
  for i in range(0, n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push((cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: (paint: black, thickness: S(2.6)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 370; let cy = 385; let r = 370

  // ===================== 扇区（顺时针自 +14.6° 依次排列） =====================
  // Teleosts：从 +14.6° 逆时针绕行至 353.4°（即占满整个圆减去右侧窄楔）
  sector(cx, cy, r, 14.6, 353.4 + 360, rgb("#bfe0e2"))
  // Squids：+14.6° → +6.9°
  sector(cx, cy, r, 6.9, 14.6, rgb("#e0605a"))
  // Elasmobranchs：+6.9° → +1.5°
  sector(cx, cy, r, 1.5, 6.9, rgb("#16b8a8"))
  // Prawns：+1.5° → -2.3°
  sector(cx, cy, r, -2.3, 1.5, rgb("#f5d27a"))
  // Lobsters：-2.3° → -4.2°
  sector(cx, cy, r, -4.2, -2.3, rgb("#3f6a9a"))
  // Scallops：-4.2° → -5.4°
  sector(cx, cy, r, -5.4, -4.2, rgb("#6cc04a"))
  // Mammals：-5.4° → -6.6°
  sector(cx, cy, r, -6.6, -5.4, rgb("#1a1a1a"))

  // ===================== 右侧图例 =====================
  let items = (
    ("硬骨鱼类", rgb("#bfe0e2"), 130), ("枪乌贼", rgb("#e0605a"), 200),
    ("板鳃类", rgb("#16b8a8"), 285), ("对虾", rgb("#f5d27a"), 365),
    ("龙虾", rgb("#3f6a9a"), 445), ("扇贝", rgb("#6cc04a"), 520),
    ("哺乳类", rgb("#1a1a1a"), 600),
  )
  for it in items {
    let (name, col, y) = it
    draw.rect(P(790, y - 13), P(815, y + 13), fill: col, stroke: none)
    T(840, y, name, size: S(42), anchor: "west", weight: "bold")
  }
})
