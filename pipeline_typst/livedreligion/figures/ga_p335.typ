// =====================================================================
// 图（第 16 章 图 4）—— 中间神庙（II）平面图（详细）
// 原图：pipeline_typst/livedreligion/figures/ga_p335.jpg（785×821）
// 据 Alföldy 1997, 218, fig. 9。台面（Flächen/Ebenen）、台阶（Stufen）、
// 排水槽（Rinne）、出水口（Ablauf）、坑（Gruben/Grube C）、谷仓（Scheune）等。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 785
#set page(width: W * 1cm, height: 821 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "de")
#let P(x, y) = (x * u, -y * u)
#let ln = rgb("#222222")
#let lt = rgb("#888888")

#context canvas({
  draw.rect(P(0, 0), P(785, 821), fill: white, stroke: none)

  // 主体矩形建筑（倾斜 28° 的台基与房间）
  let rot = 28deg
  let R(x, y) = (P(300 + x * calc.cos(rot) - y * calc.sin(rot), 420 + x * calc.sin(rot) + y * calc.cos(rot)))
  let rect(a, b, c, d, fill: white, w: 1pt) = draw.line(R(a, b), R(c, b), R(c, d), R(a, d), close: true, fill: fill, stroke: w + ln)

  // 外台基
  rect(-230, -160, 180, 150, fill: rgb("#f4f4f4"))
  // 上层平台与隔墙
  rect(-230, -90, -110, 110, fill: white)
  rect(-110, -160, 180, -70, fill: white)
  rect(-110, -70, -20, 60, fill: white)
  rect(-20, -70, 80, 30, fill: white)
  // 中央坑 Grube A（黑色斜线填充）
  rect(-60, -40, 0, 20, fill: rgb("#555555"))
  draw.content(R(-30, -10), text(size: 8pt, fill: white, rotate(28deg, reflow: true)[坑 A]), anchor: "center")
  // Grube B（小方坑）
  rect(34, -58, 62, -30, fill: rgb("#777777"))
  draw.content(R(48, -44), text(size: 6pt, fill: white)[B], anchor: "center")
  // Grube C（右下小方坑）
  rect(-90, 130, -58, 152, fill: rgb("#666666"))
  draw.content(R(-74, 141), text(size: 6pt, fill: white)[C], anchor: "center")

  // 建筑与台阶文字（沿倾斜方向）
  for (cx, cy, t, sz) in (
    (-170, 10, "Ebenen", 11), (-170, 60, "Flächen", 11), (-60, -120, "Flächen", 11),
    (120, -110, "Stufen", 10), (90, -30, "Gruben", 11), (-160, 100, "Stufen", 10),
    (-70, 100, "Flächen", 11), (20, 20, "Stufen", 10),
  ) {
    draw.content(R(cx, cy), text(size: sz * 1pt, rotate(28deg, reflow: true)[#t]), anchor: "center")
  }
  // 台阶线与标高数字
  for k in range(0, 5) {
    draw.line(R(-232, -150 + k * 14), R(-118, -150 + k * 14), stroke: 0.7pt + lt)
  }
  for (x, y, t) in (
    (-80, -110, "480"), (-150, -60, "456"), (-140, -20, "474"), (-40, -40, "486"), (-30, -30, "383"),
    (60, -100, "503"), (120, -60, "513"), (135, -40, "452"), (-180, 90, "464"), (-190, 110, "487"),
    (-150, 130, "513"), (-160, 460, "467"), (-30, -60, "480"), (0, 60, "488"), (0, 80, "495"),
    (20, 60, "491"), (70, 30, "482"), (40, 110, "491"), (90, 100, "475"), (100, 140, "440"),
    (100, 170, "451"), (120, 200, "434"), (130, 230, "427"), (-30, 180, "409"), (60, 170, "451"),
    (-60, 330, "624,06 = 406"),
  ) {
    draw.content(R(x, y), text(size: 7.5pt)[#t], anchor: "center")
  }
  // 排水槽 Rinne 与 Ablauf
  draw.line(R(-260, 60), R(-210, 100), stroke: 0.8pt + ln)
  draw.content(R(-230, 96), text(size: 9pt, rotate(-40deg, reflow: true)[水槽]), anchor: "center")
  draw.line(R(10, 40), R(50, 8), R(90, 8), stroke: 1.6pt + ln)
  draw.content(R(30, 22), text(size: 8pt, rotate(-40deg, reflow: true)[排水口]), anchor: "center")
  draw.line(R(120, 80), R(200, 60), stroke: 1.6pt + ln)
  draw.content(R(190, 120), text(size: 9pt, rotate(-10deg, reflow: true)[水槽]), anchor: "center")
  // 下方结构：Grube C、Spiegel、Scheune、小方块
  draw.line(R(50, 230), R(120, 210), R(150, 290), R(80, 310), close: true, stroke: 1pt + ln, fill: rgb("#eeeeee"))
  draw.content(R(100, 262), text(size: 9pt, rotate(28deg, reflow: true)[谷仓]), anchor: "center")
  draw.line(R(-100, 230), R(-70, 230), R(-62, 260), R(-92, 260), close: true, stroke: 1pt + ln, fill: white)
  draw.content(R(-86, 246), text(size: 9pt, rotate(28deg, reflow: true)[镜面]), anchor: "center")
  draw.line(R(-40, 160), R(10, 150), R(20, 190), R(-30, 200), close: true, stroke: 0.9pt + ln)
  draw.content(R(-10, 175), text(size: 8pt, rotate(28deg, reflow: true)[坑 C]), anchor: "center")
  draw.line(R(90, 260), R(180, 240), stroke: 1.2pt + ln)
  draw.line(R(90, 290), R(180, 270), stroke: 1.2pt + ln)
  draw.line(R(90, 320), R(180, 300), stroke: 1.2pt + ln)
  draw.line(R(90, 350), R(180, 330), stroke: 1.2pt + ln)
  for k in range(0, 4) {
    draw.line(R(100 + k * 20, 250), R(110 + k * 20, 340), stroke: 0.7pt + ln)
  }

  // 周边地形等高线与点状纹理
  for k in range(0, 20) {
    let x = 20 + calc.rem(k * 89, 760)
    let y = 20 + calc.rem(k * 137, 790)
    draw.circle(P(x, y), radius: 1.0pt, fill: rgb("#999999"), stroke: none)
  }
  draw.content(P(60, 120), text(size: 9pt)[349], anchor: "center")
  // 右侧标高与注释
  draw.content(P(640, 74), text(size: 10pt)[624,06 = 406], anchor: "center")
  // 水平参考线（顶部）
  draw.line(P(380, 20), P(600, 8), stroke: 0.6pt + lt)
})
