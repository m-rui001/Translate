// =====================================================================
// 图 1.12 —— 热电偶测温的瞬态响应曲线（一阶集总热容）
// 原图：figures/fig01-12.png（1496×1037 px）
// 参数：T∞ = 200°C，Ti = 20°C；t = T 时读数为 63.2%，
//       t = 3T 时达到原温差的 95%
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let Hpx = 1037
#let u = W / 1496
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 绘图区：t ∈ [0,5] → x ∈ [480,1450]；T ∈ [0,200] → y ∈ [900,240]
#let xp(t) = 480 + t / 5 * 970
#let yp(T) = 900 - T / 200 * 660

#context canvas({
  draw.rect(P(0, 0), P(1496, 1037), fill: white, stroke: none)

  // 坐标轴
  draw.line(P(480, 900), P(480, 200), stroke: 2pt)
  draw.line(P(480, 900), P(1470, 900), stroke: 2pt)
  draw.line(P(480, 200), P(472, 218), stroke: 2pt)
  draw.line(P(480, 200), P(488, 218), stroke: 2pt)
  draw.line(P(1470, 900), P(1450, 893), stroke: 2pt)
  draw.line(P(1470, 900), P(1450, 907), stroke: 2pt)

  // 纵轴标题（竖排旋转）
  draw.content(P(360, 560), rotate(-90deg, reflow: true, text(size: fs(24))[Temperature, T (°C)]), anchor: "center")
  // 横轴标题
  draw.content(P(980, 990), text(size: fs(24))[时间 t（s）], anchor: "center")

  // 纵轴刻度与标注
  draw.line(P(470, yp(0)), P(490, yp(0)), stroke: 1.4pt)
  draw.line(P(470, yp(50)), P(490, yp(50)), stroke: 1.4pt)
  draw.line(P(470, yp(100)), P(490, yp(100)), stroke: 1.4pt)
  draw.line(P(470, yp(150)), P(490, yp(150)), stroke: 1.4pt)
  draw.line(P(470, yp(200)), P(490, yp(200)), stroke: 1.4pt)
  draw.content(P(455, yp(0)), text(size: fs(24))[0], anchor: "east")
  draw.content(P(455, yp(50)), text(size: fs(24))[50], anchor: "east")
  draw.content(P(455, yp(100)), text(size: fs(24))[100], anchor: "east")
  draw.content(P(455, yp(150)), text(size: fs(24))[150], anchor: "east")
  draw.content(P(455, yp(200)), text(size: fs(24))[$T_infinity = 200$], anchor: "east")
  // Ti = 20
  draw.content(P(440, yp(20)), text(size: fs(24))[$T_i = 20$], anchor: "east")
  // 横轴刻度
  for k in range(0, 6) {
    draw.line(P(xp(k), 890), P(xp(k), 910), stroke: 1.4pt)
    draw.content(P(xp(k), 935), text(size: fs(24))[#k], anchor: "center")
  }

  // 顶部边框线与刻度（部分图框）
  draw.line(P(480, 240), P(1450, 240), stroke: 1.4pt)
  for k in range(0, 6) {
    draw.line(P(xp(k), 240), P(xp(k), 260), stroke: 1.4pt)
  }

  // 响应曲线 T(t) = 20 + 180(1 - e^{-t/T})
  let pts = ()
  let tau = 1.0
  for i in range(61) {
    let t = i / 60 * 5
    let T = 20 + 180 * (1 - calc.exp(-t / tau))
    pts.push(P(xp(t), yp(T)))
  }
  draw.line(..pts, stroke: (paint: rgb("#a01c1c"), thickness: 2.8pt))

  // t=T 与 t=3T 的竖直虚线
  draw.line(P(xp(1.05), 240), P(xp(1.05), 900), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.line(P(xp(3.3), 240), P(xp(3.3), 900), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))
  draw.content(P(xp(1.05), 930), text(size: fs(24))[$t = T$], anchor: "center")
  draw.content(P(xp(3.3), 930), text(size: fs(24))[$t = 3T$], anchor: "center")

  // 初始斜率切线（虚线，从 Ti 到顶部）
  draw.line(P(xp(0), yp(20)), P(xp(1.05), yp(200)), stroke: (paint: black, thickness: 1.4pt, dash: "dashed"))

  // 注释：热电偶读数
  draw.line(P(xp(1.6), yp(138)), P(xp(2.35), yp(105)), stroke: 1.6pt)
  draw.content(P(xp(2.45), yp(125)), text(size: fs(21))[热电偶], anchor: "west")
  draw.content(P(xp(2.45), yp(95)), text(size: fs(21))[读数], anchor: "west")

  // 注释：95% 原温差
  draw.line(P(xp(3.3), yp(190)), P(xp(3.95), yp(165)), stroke: 1.6pt)
  draw.content(P(xp(4.0), yp(175)), text(size: fs(21))[读数], anchor: "west")
  draw.content(P(xp(4.0), yp(145)), text(size: fs(21))[已达到], anchor: "west")
  draw.content(P(xp(4.0), yp(115)), text(size: fs(21))[原温差的], anchor: "west")
  draw.content(P(xp(4.0), yp(85)), text(size: fs(21))[], anchor: "west")
  draw.content(P(xp(4.0), yp(55)), text(size: fs(21))[温度], anchor: "west")
  draw.content(P(xp(4.0), yp(25)), text(size: fs(21))[95%], anchor: "west")
})
