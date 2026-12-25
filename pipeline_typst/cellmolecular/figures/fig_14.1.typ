// =====================================================================
// 图 14.1 —— 揭示真核基因组复杂性的 DNA 复性实验（CeTZ 手工重绘）
// 原图：fig_14.1.png（1119×567 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1119
#let H = 567
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let red = rgb("#C85050")
#let lred = rgb("#E06060")
// 离心管：上矩形 + 下圆底
#let tube(cx) = {
  let x0 = cx - 45
  let x1 = cx + 45
  draw.line(P(x0, 150), P(x0, 335), stroke: 1.6pt)
  draw.line(P(x1, 150), P(x1, 335), stroke: 1.6pt)
  draw.arc(P(cx, 335), start: 180deg, stop: 360deg, radius: 45 * u, stroke: 1.6pt)
  // 管内下部灰色液体
  draw.rect(P(x0 + 2, 255), P(x1 - 2, 335), fill: rgb("#D8D8D8"), stroke: none)
  draw.arc(P(cx, 335), start: 180deg, stop: 360deg, radius: 43 * u, fill: rgb("#D8D8D8"), stroke: none)
  draw.line(P(x0 + 2, 255), P(x1 - 2, 255), stroke: 1.2pt)
}
// 管口
#let tube-top(cx) = draw.line(P(cx - 45, 150), P(cx + 45, 150), stroke: 1.6pt)
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(559, 42), text(size: 10.05pt, weight: "bold", fill: ink)[这是一个揭示......的实验], anchor: "center")
  draw.content(P(559, 105), text(size: 10.05pt, weight: "bold", fill: ink)[#text(fill: rgb("#C05050"), style: "italic")[复杂性] of a eukaryotic genome.], anchor: "center")
  // 三个管
  tube(275); tube-top(275)
  tube(582); tube-top(582)
  tube(880); tube-top(880)
  // 管 1：高分子量 DNA（长红线段）
  for (x0, y0, x1, y1) in ((245,275,290,330),(260,285,300,340),(280,270,315,320),(300,275,320,335),(270,290,310,335),(290,280,330,325),(310,270,335,315)) {
    draw.line(P(x0, y0), P(x1, y1), stroke: stroke(paint: red, thickness: 1.8pt))
  }
  // 管 2：dsDNA 短片段（水平短红棒）
  for (x, y, a) in ((545,285,20),(560,300,25),(585,280,22),(595,305,24),(550,320,18),(575,325,22),(605,290,20),(560,340,20),(590,345,22),(615,315,18)) {
    draw.line(P(x - a / 2, y), P(x + a / 2, y), stroke: stroke(paint: rgb("#E06060"), thickness: 2pt))
  }
  // 管 3：ssDNA 片段（随机角度短红棒）
  for (x, y, a) in ((850,290,40),(880,302,60),(905,310,70),(840,315,50),(870,325,20),(900,335,55),(860,342,65),(890,350,40),(865,278,30),(838,300,80),(918,340,45),(890,280,35)) {
    let dx = 12 * calc.cos(a * 1deg)
    let dy = 12 * calc.sin(a * 1deg)
    let px = x - 20 * calc.cos(a * 1deg) * 0.4
    draw.line(P(x - dx, y - dy), P(x + dx, y + dy), stroke: stroke(paint: rgb("#E06060"), thickness: 1.8pt))
  }
  // 左文字与箭头
  draw.content(P(130, 175), text(size: 7.81pt, weight: "bold", fill: ink)[小心], anchor: "center")
  draw.content(P(130, 212), text(size: 7.81pt, weight: "bold", fill: ink)[DNA], anchor: "center")
  draw.content(P(130, 250), text(size: 7.81pt, weight: "bold", fill: ink)[提取], anchor: "center")
  draw.line(P(185, 215), P(220, 215), stroke: 2.4pt)
  draw.line(P(210, 204), P(224, 215), P(210, 226), stroke: 2.4pt)
  // 箭头上文字
  draw.content(P(415, 178), text(size: 7.81pt, weight: "bold", fill: ink)[切割至平均], anchor: "center")
  draw.content(P(415, 232), text(size: 7.81pt, weight: "bold", fill: ink)[10Kbp片段], anchor: "center")
  draw.line(P(315, 208), P(535, 208), stroke: 2.6pt)
  draw.line(P(522, 197), P(538, 208), P(522, 219), stroke: 2.6pt)
  draw.content(P(720, 178), text(size: 7.81pt, weight: "bold", fill: ink)[加热至100°C], anchor: "center")
  draw.content(P(720, 232), text(size: 7.81pt, weight: "bold", fill: ink)[变性], anchor: "center")
  draw.line(P(620, 208), P(840, 208), stroke: 2.6pt)
  draw.line(P(826, 197), P(842, 208), P(826, 219), stroke: 2.6pt)
  draw.line(P(935, 208), P(975, 208), stroke: 2.6pt)
  draw.line(P(962, 197), P(978, 208), P(962, 219), stroke: 2.6pt)
  draw.content(P(1040, 178), text(size: 7.81pt, weight: "bold", fill: ink)[冷却至], anchor: "center")
  draw.content(P(1040, 232), text(size: 7.81pt, weight: "bold", fill: ink)[60°C], anchor: "center")
  // 管下方标签
  draw.content(P(275, 425), text(size: 8.93pt, weight: "bold", fill: ink)[高分子量], anchor: "center")
  draw.content(P(275, 475), text(size: 8.93pt, weight: "bold", fill: ink)[DNA提取物], anchor: "center")
  draw.content(P(582, 395), text(size: 8.93pt, weight: "bold", fill: ink)[dsDNA], anchor: "center")
  draw.content(P(582, 447), text(size: 8.93pt, weight: "bold", fill: ink)[片段], anchor: "center")
  draw.content(P(880, 395), text(size: 8.93pt, weight: "bold", fill: ink)[ssDNA], anchor: "center")
  draw.content(P(880, 447), text(size: 8.93pt, weight: "bold", fill: ink)[片段], anchor: "center")
  // 底部三行
  draw.content(P(559, 515), text(size: 7.81pt, weight: "bold", fill: ink)[在60°C下，单链片段（ssDNA）], anchor: "center")
  draw.content(P(559, 557), text(size: 7.81pt, weight: "bold", fill: ink)[应该开始寻找它们的互补序列，并], anchor: "center")
})
