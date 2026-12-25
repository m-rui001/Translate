// =====================================================================
// 图 15.15 —— 双脱氧核苷酸 DNA 测序的四个反应管（CeTZ 手工重绘）
// 原图：fig_15.15.png（1296×562 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1296
#let H = 562
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#E01A1A")
#let gold = rgb("#C8A800")
// 反应管：矩形上段 + 圆底
#let tube(cx) = {
  let w = 36
  let top = 300
  let bot = 460
  draw.line(P(cx - w, top), P(cx - w, bot - 30), stroke: 1.2pt)
  draw.line(P(cx + w, top), P(cx + w, bot - 30), stroke: 1.2pt)
  draw.arc(P(cx, bot - 30), start: 180deg, stop: 360deg, radius: w * u, stroke: 1.2pt)
  draw.line(P(cx - w, top), P(cx + w, top), stroke: 1.2pt)
  // 灰色液体
  draw.rect(P(cx - w + 2, 340), P(cx + w - 2, bot - 30), fill: rgb("#D0D0D0"), stroke: none)
  draw.arc(P(cx, bot - 30), start: 180deg, stop: 360deg, radius: (w - 2) * u, fill: rgb("#D0D0D0"), stroke: none)
  draw.line(P(cx - w + 2, 340), P(cx + w - 2, 340), stroke: 1pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(648, 38), text(size: 9.87pt, weight: "bold", fill: ink)[二脱氧核苷酸DNA测序], anchor: "center")
  // 段落
  draw.content(P(55, 115), text(size: 7.81pt, weight: "bold", fill: ink)[以下每个试管含有：DNA聚合酶、dTTP、dCTP、], anchor: "west")
  draw.content(P(55, 172), text(size: 7.81pt, weight: "bold", fill: ink)[dGTP, #text(fill: gold)[#("*")]dATP (#text(fill: red)[放射性]), DNA to be sequenced, an], anchor: "west")
  draw.content(P(55, 228), text(size: 7.81pt, weight: "bold", fill: ink)[用于引发DNA合成的寡核苷酸，以及], anchor: "west")
  draw.content(P(55, 284), text(size: 7.81pt, weight: "bold", fill: ink)[二脱氧核苷酸，如图所示：], anchor: "west")
  // 四个管
  for (cx, lab) in ((155, "ddATP"), (460, "ddGTP"), (765, "ddCTP"), (1110, "ddTTP")) {
    tube(cx)
    draw.content(P(cx, 520), text(size: 10.28pt, weight: "bold", fill: ink, lab), anchor: "center")
  }
})
