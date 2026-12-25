// =====================================================================
// 图 8.19 —— 含 0/1/2/4 个微核（micronuclei）的细胞显微照片示意
// 原图：fig_8.19.png（1246×368 px）
// 注：原图为显微照片，本图用矢量暗色细胞、小亮点微核及黄色闪电
// 作示意近似，保留四个面板标题与布局。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1246
#let H = 368
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 显微镜下暗色细胞（纹理噪声 + 深核）
#let darkcell(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#2a2a2a"), stroke: rgb("#111111"))
  // 内部颗粒纹理
  for k in range(20) {
    let a = k * 53deg
    let rr = r * (0.15 + 0.05 * calc.rem(k * 7, 9))
    draw.circle(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)), radius: (2 + calc.rem(k, 3)) * u, fill: rgb("#555555"), stroke: none)
  }
  draw.circle(P(cx - r * 0.2, cy - r * 0.2), radius: r * 0.35 * u, fill: rgb("#4a4a4a"), stroke: none)
}

// 微核（小暗点）
#let micronucleus(cx, cy, r) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#4a4a4a"), stroke: rgb("#222222"))
}

// 黄色闪电
#let bolt(cx, y) = {
  draw.line(P(cx, y), P(cx - 16, y + 60), P(cx + 4, y + 60), P(cx - 16, y + 128), P(cx + 28, y + 48), P(cx + 8, y + 48), P(cx + 28, y), close: true, fill: rgb("#f2c94c"), stroke: rgb("#c9a02a"))
}

// 面板框架与标题
#let panel(x1, x2, title) = {
  draw.rect(P(x1, 52), P(x2, 350), fill: white, stroke: (paint: rgb("#888888"), thickness: 2.4pt))
  T((x1 + x2) / 2, 28, title, size: 12pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 面板 1：0 个微核
  panel(10, 306, [无微核细胞])
  darkcell(132, 196, 28)
  darkcell(180, 168, 30)

  // 面板 2：1 个微核
  panel(318, 614, [含 1 个微核的细胞])
  darkcell(416, 214, 30)
  darkcell(486, 206, 32)
  micronucleus(472, 140, 4)
  bolt(558, 74)

  // 面板 3：2 个微核
  panel(626, 922, [含 2 个微核的细胞])
  darkcell(756, 212, 30)
  darkcell(820, 190, 34)
  micronucleus(804, 242, 5)
  micronucleus(846, 256, 4)
  bolt(870, 74)

  // 面板 4：4 个微核
  panel(934, 1230, [含 4 个微核的细胞])
  darkcell(1042, 208, 28)
  darkcell(1088, 232, 28)
  micronucleus(1076, 170, 4)
  micronucleus(1112, 186, 4)
  micronucleus(1050, 246, 5)
  micronucleus(1080, 268, 4)
  bolt(1182, 74)
})
