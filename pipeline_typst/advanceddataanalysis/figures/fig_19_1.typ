// 图 19.1：三格漫画（相关不等于因果的幽默示例），人物以火柴人矢量示意
#set page(width: 12cm, height: (12 * 357 / 861) * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 861
#let H = 357
#let u = 12 / W
#let P(x, y) = (x * u, -y * u)
// 火柴人：头、躯干、手臂、腿
#let stick(x, y, h: 80) = {
  draw.circle(P(x, y), radius: 14 * u, fill: white, stroke: 0.9pt + ink)
  draw.line(P(x, y + 14), P(x, y + 48), stroke: 0.9pt + ink)
  draw.line(P(x, y + 24), P(x - 20, y + 42), stroke: 0.9pt + ink)
  draw.line(P(x, y + 24), P(x + 20, y + 42), stroke: 0.9pt + ink)
  draw.line(P(x, y + 48), P(x - 16, y + 80), stroke: 0.9pt + ink)
  draw.line(P(x, y + 48), P(x + 16, y + 80), stroke: 0.9pt + ink)
}
#let txt(x, y, w, s) = draw.content(P(x, y), box(width: w * u * 1cm, align(center + top, text(size: 8.5pt, fill: ink, s))), anchor: "north")
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 三个画格
  draw.rect(P(8, 8), P(283, 350), stroke: 0.9pt + ink)
  draw.rect(P(292, 8), P(567, 350), stroke: 0.9pt + ink)
  draw.rect(P(576, 8), P(853, 350), stroke: 0.9pt + ink)
  // 第一格：两人对话
  txt(18, 20, 250, [我以前以为相关就意味着因果。])
  txt(18, 175, 250, [后来我上了一门统计学课。现在我不这么想了。])
  stick(95, 275)
  stick(195, 272)
  // 第二格：一人回应
  txt(302, 30, 250, [听起来这门课挺有用。])
  stick(430, 240)
  // 第三格：一人回应
  txt(590, 40, 250, [嗯，也许吧。])
  stick(720, 240)
})
