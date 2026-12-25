// =====================================================================
// 图 12.22 —— 组蛋白乙酰化使染色质松弛、基因开启（CeTZ 手工重绘）
// 原图：fig_12.22.jpeg（1230×551 px）
// 注：原图是裁切幻灯片（顶部黑边、右侧黑边），这里在白底上重排全部可见内容
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1230
#let H = 551
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#8A9AE8")
#let pink = rgb("#E89AB8")
#let yellow = rgb("#F0E88A")
#let lpurple = rgb("#B8A8E8")
#let lpink = rgb("#E8B8D8")
#let orange = rgb("#E8A050")
// 单个核小体（圆盘：四色扇形 + 黑边）
#let nucleosome(cx, cy, r: 44) = {
  draw.circle(P(cx, cy), radius: r * u, fill: blue, stroke: 2pt)
  // 四色扇区（用粗弧线近似）
  draw.arc(P(cx, cy), start: 90deg, stop: 180deg, radius: r * u, stroke: stroke(paint: pink, thickness: 26pt))
  draw.arc(P(cx, cy), start: 180deg, stop: 270deg, radius: r * u, stroke: stroke(paint: yellow, thickness: 26pt))
  draw.arc(P(cx, cy), start: 270deg, stop: 360deg, radius: r * u, stroke: stroke(paint: lpurple, thickness: 26pt))
  draw.circle(P(cx, cy), radius: r * u, fill: none, stroke: 2pt)
}
// 乙酰基小突起（橙色小椭圆）
#let acet-mark(x, y) = draw.rect(P(x - 14, y - 6), P(x + 14, y + 6), radius: 6 * u, fill: orange, stroke: stroke(paint: rgb("#A86A20"), thickness: 0.8pt))
#let ac-label(x, y) = {
  draw.content(P(x, y - 28), text(size: 8.62pt, weight: "bold", fill: ink)[Ac], anchor: "center")
  draw.line(P(x - 4, y - 14), P(x - 14, y + 12), stroke: 1.4pt)
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(615, 42), text(size: 7.81pt, weight: "bold", fill: ink)[组蛋白乙酰化调节基因表达], anchor: "center")
  // ============ 左：凝聚染色质（关闭） ============
  // 上下两排紧密堆叠的核小体
  for i in range(7) {
    nucleosome(68 + i * 46, 250, r: 42)
  }
  for i in range(6) {
    nucleosome(110 + i * 46, 365, r: 42)
  }
  // DNA 黑线缠绕
  draw.bezier(P(20, 340), P(60, 345), P(100, 390), P(160, 400), stroke: 2.4pt)
  draw.bezier(P(160, 400), P(260, 420), P(360, 405), P(470, 400), stroke: 2.4pt)
  draw.bezier(P(470, 400), P(560, 395), P(620, 380), P(660, 380), stroke: 2.4pt)
  // 底部乙酰基（少量）
  for x in (60, 130, 200, 280) {
    acet-mark(x, 420)
  }
  draw.content(P(160, 470), text(size: 7.01pt, weight: "bold", fill: ink)[凝缩（闭合）], anchor: "center")
  draw.content(P(160, 508), text(size: 7.01pt, weight: "bold", fill: ink)[染色质], anchor: "center")
  draw.content(P(180, 575), text(size: 11.86pt, weight: "bold", fill: ink)[基因失活], anchor: "center")
  // ============ 中：HAT 与 Acetyl-S-CoA ============
  draw.content(P(545, 180), text(size: 10.78pt, weight: "bold", fill: ink)[HAT], anchor: "center")
  // 顶部弯箭头（向右）
  draw.bezier(P(360, 250), P(440, 200), P(560, 195), P(620, 230), stroke: 2pt)
  draw.line(P(608, 222), P(622, 232), P(604, 238), stroke: 2pt)
  draw.content(P(525, 260), text(size: 14.01pt, weight: "bold", fill: ink)[Ac], anchor: "center")
  draw.bezier(P(495, 235), P(480, 205), P(540, 195), P(560, 210), stroke: 1.6pt)
  draw.content(P(555, 330), text(size: 10.78pt, weight: "bold", fill: ink)[Acetyl-S-CoA], anchor: "center")
  // 底部弯箭头（向左）
  draw.bezier(P(620, 380), P(560, 380), P(480, 390), P(400, 370), stroke: 2pt)
  draw.line(P(412, 362), P(398, 370), P(414, 378), stroke: 2pt)
  draw.bezier(P(500, 390), P(510, 350), P(540, 345), P(560, 355), stroke: 1.6pt)
  // ============ 右：松弛染色质（开启） ============
  // 5 个松散核小体
  for (cx, cy) in ((705, 255), (830, 225), (975, 205), (745, 380), (895, 395)) {
    nucleosome(cx, cy, r: 44)
  }
  // 松散 DNA 黑线
  draw.bezier(P(660, 385), P(700, 350), P(780, 330), P(835, 340), stroke: 2.4pt)
  draw.bezier(P(835, 340), P(880, 350), P(900, 330), P(920, 315), stroke: 2.4pt)
  draw.bezier(P(856, 330), P(880, 300), P(900, 280), P(920, 290), stroke: 2.4pt)
  draw.bezier(P(1010, 275), P(1050, 340), P(1060, 390), P(1100, 420), stroke: 2.4pt)
  // 乙酰基标记与 Ac 标签
  for (x, y, lx, ly) in ((820, 310, 785, 170), (905, 305, 870, 165), (1025, 335, 1090, 190), (740, 440, 705, 480), (880, 450, 855, 495)) {
    acet-mark(x, y)
    ac-label(lx, ly)
  }
  // 串珠间的连接 DNA
  draw.line(P(770, 310), P(800, 315), stroke: 2.4pt)
  // 右侧说明（部分被原图右缘裁切）
  draw.content(P(1040, 400), text(size: 5.93pt, weight: "bold", fill: ink)[放松的], anchor: "center")
  draw.content(P(1040, 445), text(size: 5.93pt, weight: "bold", fill: ink)[（“开放”], anchor: "center")
  draw.content(P(1040, 490), text(size: 5.93pt, weight: "bold", fill: ink)[染色质）], anchor: "center")
  draw.content(P(940, 520), text(size: 7.55pt, weight: "bold", fill: ink)[基因开启], anchor: "center")
})
