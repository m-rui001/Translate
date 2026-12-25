// =====================================================================
// 图 30.2 —— 临床背景中的态势感知（SA：Perception / Comprehension / Projection）
// 原图：fig30.2.png（934×496 px）
// 倾斜的三层圆角框（粉底、米色中框、米色内框），分别呈现 SA Level 1–3
// 的典型引语；标题为草绿色，层级小标题为深橄榄色。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 934
#let PH = 496
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9pt, lang: "en")
#set smartquote(enabled: false)
#let P(x, y) = (x * u, -y * u)

#let c-pink = rgb("#fbe3e2")
#let c-cream = rgb("#fdf0d8")
#let c-dark = rgb("#3a2a1f")
#let c-olive = rgb("#5b5b18")
#let c-green = rgb("#2e7d32")

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 整体绕中心逆时针/顺时针倾斜（与原图约 3.8° 的卡片倾斜一致）
  draw.scope({
    draw.rotate(-3.8deg, origin: P(467, 250))

    // 外层（粉红底）
    draw.rect(P(70, 35), P(885, 455), radius: 42 * u, fill: c-pink, stroke: (paint: c-dark, thickness: 2.6pt))
    // 中层（米色）
    draw.rect(P(100, 60), P(800, 350), radius: 55 * u, fill: c-cream, stroke: (paint: c-dark, thickness: 2.6pt))
    // 内层（SA Level 1 米色框）
    draw.rect(P(125, 75), P(545, 235), radius: 40 * u, fill: c-cream, stroke: (paint: c-olive, thickness: 2.4pt))

    // SA Level 1
    draw.content(P(335, 94), text(size: 8pt, fill: c-olive)[SA Level 1], anchor: "center")
    draw.content(P(335, 126), text(size: 15pt, fill: c-green)[Perception], anchor: "center")
    draw.content(P(330, 160), text(size: 11pt, weight: "bold")["He's not breathing, looks], anchor: "center")
    draw.content(P(330, 190), text(size: 11pt, weight: "bold")[blue..."], anchor: "center")

    // SA Level 2
    draw.content(P(570, 232), text(size: 8pt, fill: c-olive)[SA Level 2], anchor: "center")
    draw.content(P(525, 264), text(size: 15pt, fill: c-green)[Comprehension], anchor: "center")
    draw.content(P(510, 296), text(size: 11pt, weight: "bold")["...he's hypoxic..."], anchor: "center")

    // SA Level 3
    draw.content(P(762, 312), text(size: 8pt, fill: c-olive)[SA Level 3], anchor: "center")
    draw.content(P(770, 348), text(size: 15pt, fill: c-green)[Projection], anchor: "center")
    draw.content(P(250, 386), text(size: 11.5pt, weight: "bold")["...he's going to arrest if I don't give oxygen"], anchor: "west")
  })
})
