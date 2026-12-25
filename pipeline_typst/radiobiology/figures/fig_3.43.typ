// =====================================================================
// 图 3.43 —— 四种评估照射后克隆能力的体内动物实验
// 空肠隐窝实验（约 3–4 天）、皮肤克隆实验（约 12–24 天）、
// 脾集落实验/骨髓实验（约 10–11 天）、肾脏实验（约 60 周）。
// 原图：fig_3.43.png（1248×303 px）—— 原 .typ 内容误置，按图题与原图重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 303 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let arrow(x0, y0, x1, y1, col: rgb("#7a9ab8"), w: 1.6pt) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: w + col)
  let ang = calc.atan2(y1 - y0, x1 - x0)
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(x1, y1), P(x1 + 12 * calc.cos(a), y1 + 12 * calc.sin(a)), stroke: w + col)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 303), fill: white, stroke: none)

  // ================= 左上：空肠隐窝实验 =================
  T(20, 50, [空肠隐窝实验], size: 10pt, weight: "bold", anchor: "west")
  T(20, 78, [约 3–4 天], size: 8.5pt, fill: rgb("#555555"), anchor: "west")
  draw.circle(P(275, 63), radius: 38 * u, fill: rgb("#f6e6ea"), stroke: rgb("#c08a9a") + 1.2pt)
  for i in range(8) {
    let a = i / 8 * 2 * calc.pi
    draw.circle(P(275 + 25 * calc.cos(a), 63 + 25 * calc.sin(a)), radius: 5 * u, fill: rgb("#8a5a8a"), stroke: none)
  }
  draw.circle(P(275, 63), radius: 12 * u, fill: rgb("#d8aebe"), stroke: none)

  // ================= 左下：皮肤克隆实验 =================
  T(20, 185, [皮肤克隆实验], size: 10pt, weight: "bold", anchor: "west")
  T(20, 213, [约 12–24 天], size: 8.5pt, fill: rgb("#555555"), anchor: "west")
  draw.circle(P(275, 225), radius: 38 * u, fill: rgb("#f6eef2"), stroke: rgb("#c8a0b0") + 1.2pt)
  for (dx, dy, r) in ((-14, -10, 4), (6, -16, 3), (16, 2, 5), (-8, 10, 4), (4, 15, 3), (-18, 16, 2.5), (16, 18, 3.5), (-2, -2, 3)) {
    draw.circle(P(275 + dx, 225 + dy), radius: r * u, fill: rgb("#8a3a6a"), stroke: none)
  }

  // ================= 中：小鼠 =================
  // 尾巴
  let tail = ()
  for i in range(14) {
    let t = i / 13
    tail.push(P(505 - t * 92, 150 + 14 * calc.sin(t * 4 * calc.pi)))
  }
  draw.line(..tail, stroke: 2pt + rgb("#8a8a8a"))
  // 身体
  draw.circle(P(585, 152), radius: (88 * u, 48 * u), fill: rgb("#b8b8b8"), stroke: rgb("#888888") + 1.2pt)
  // 后腿与前腿
  draw.circle(P(545, 186), radius: 16 * u, fill: rgb("#a0a0a0"), stroke: none)
  draw.circle(P(622, 190), radius: 12 * u, fill: rgb("#a0a0a0"), stroke: none)
  // 头
  draw.circle(P(672, 146), radius: 37 * u, fill: rgb("#b8b8b8"), stroke: rgb("#888888") + 1.2pt)
  // 耳
  draw.circle(P(654, 110), radius: 16 * u, fill: rgb("#c8a8a8"), stroke: rgb("#9a7a7a") + 1pt)
  // 鼻、眼
  draw.circle(P(706, 146), radius: 6 * u, fill: rgb("#5a5a5a"), stroke: none)
  draw.circle(P(684, 134), radius: 4 * u, fill: rgb("#2a2a2a"), stroke: none)
  // 胡须
  draw.line(P(706, 150), P(736, 144), stroke: 0.9pt + rgb("#666666"))
  draw.line(P(706, 154), P(736, 158), stroke: 0.9pt + rgb("#666666"))

  // 指向四项实验的箭头
  arrow(660, 122, 345, 64)
  arrow(640, 192, 345, 222)
  arrow(720, 122, 1040, 70)
  arrow(720, 188, 1040, 222)

  // ================= 右上：脾集落实验 =================
  T(805, 40, [脾集落实验], size: 10pt, weight: "bold", anchor: "west")
  T(805, 68, [（骨髓实验）], size: 9pt, fill: rgb("#444444"), anchor: "west")
  T(805, 96, [约 10–11 天], size: 8.5pt, fill: rgb("#555555"), anchor: "west")
  // 脾脏（豆形）
  draw.circle(P(1095, 62), radius: (44 * u, 26 * u), fill: rgb("#8a3a4a"), stroke: rgb("#6a2a3a") + 1.2pt)
  draw.circle(P(1128, 76), radius: 16 * u, fill: white, stroke: none)
  for (dx, dy) in ((-24, -8), (-8, -12), (6, -6), (-16, 4), (2, 6), (16, -2), (-4, 14), (22, 12)) {
    draw.circle(P(1082 + dx, 62 + dy), radius: 3.2 * u, fill: rgb("#f0d890"), stroke: none)
  }

  // ================= 右下：肾脏实验 =================
  T(805, 185, [肾脏实验], size: 10pt, weight: "bold", anchor: "west")
  T(805, 213, [约 60 周], size: 8.5pt, fill: rgb("#555555"), anchor: "west")
  // 双肾（豆形）
  for (cx, cy) in ((1085, 224), (1138, 224)) {
    draw.circle(P(cx, cy), radius: (30 * u, 36 * u), fill: rgb("#b05a48"), stroke: rgb("#8a3a2a") + 1.2pt)
    draw.circle(P(cx + 17, cy), radius: 15 * u, fill: white, stroke: none)
    draw.line(P(cx - 6, cy - 14), P(cx - 6, cy + 14), stroke: 1.2pt + rgb("#8a3a2a"))
  }
})
