// ============================================================
//  图：小脑皮层微环路（FoN_OER_37-9_Cerebellar-Microcircuitry，1281x~650）
//  颗粒细胞接受苔藓纤维（来自脑桥核）输入并发出平行纤维；
//  浦肯野细胞（抑制性）接受平行纤维与攀援纤维（来自下橄榄）输入，
//  并抑制深部小脑核团；星状细胞与篮状细胞参与抑制。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 800 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.0pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 抑制性小圆（红圈 −）与兴奋性小圆（紫圈 +）
#let minus(x, y) = {
  draw.circle(P(x, y), radius: 0.16, fill: white, stroke: 1.8pt + rgb("#c0302a"))
  T(P(x, y), [−], size: 7.5pt, fill: rgb("#c0302a"))
}
#let plus(x, y) = {
  draw.circle(P(x, y), radius: 0.16, fill: white, stroke: 1.8pt + rgb("#7a3a9a"))
  T(P(x, y), [+], size: 7.5pt, fill: rgb("#7a3a9a"))
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 800), fill: white, stroke: none)

  let pur = rgb("#7a3a9a")
  let red = rgb("#c0302a")
  let oc = 1.8pt + black

  // 分层虚线（分子层、浦肯野层、颗粒层）
  for y in (80, 250, 350, 470, 560) {
    draw.line(P(220, y), P(1250, y), stroke: 1pt + rgb("#999999"))
  }
  // 层名括号
  draw.line(P(120, 80), P(100, 80), P(100, 250), P(120, 250), stroke: 2pt + black)
  draw.line(P(120, 350), P(100, 350), P(100, 470), P(120, 470), stroke: 2pt + black)
  draw.line(P(120, 560), P(100, 560), P(100, 700), P(120, 700), stroke: 2pt + black)
  T(P(130, 160), [分子], size: 8pt, anchor: "start")
  T(P(130, 188), [层], size: 8pt, anchor: "start")
  T(P(130, 405), [浦肯野], size: 8pt, anchor: "start")
  T(P(130, 433), [层], size: 8pt, anchor: "start")
  T(P(130, 625), [颗粒], size: 8pt, anchor: "start")
  T(P(130, 653), [层], size: 8pt, anchor: "start")

  // ---------- 颗粒细胞（颗粒层内，紫圈 +）与平行纤维（上行到分子层） ----------
  // 颗粒细胞胞体
  draw.circle(P(660, 520), radius: 0.16, fill: white, stroke: 1.8pt + pur)
  T(P(660, 520), [+], size: 7.5pt, fill: pur)
  T(P(690, 490), [颗粒], size: 8pt, anchor: "start")
  T(P(690, 518), [细胞], size: 8pt, anchor: "start")
  // 平行纤维（向上到分子层顶端再左折）
  draw.line(P(660, 500), P(660, 80), stroke: 2.2pt + pur)
  draw.line(P(660, 80), P(420, 80), stroke: 2.2pt + pur)
  // 平行纤维上的小圆
  draw.circle(P(660, 500), radius: 0.055, fill: pur, stroke: none)
  T(P(720, 105), [平行], size: 8pt, anchor: "start")
  T(P(720, 133), [纤维], size: 8pt, anchor: "start")

  // ---------- 浦肯野细胞（分子层树突 + 浦肯野层胞体 + 轴突下行） ----------
  // 树突（扇形分枝，紫色）
  draw.line(P(480, 290), P(480, 120), stroke: 2.2pt + pur)
  for i in range(5) {
    let y = 130 + i * 28
    draw.line(P(480, y), P(400 - i * 8, y - 20), stroke: 1.8pt + pur)
    draw.line(P(480, y), P(560 + i * 8, y - 20), stroke: 1.8pt + pur)
  }
  // 胞体（红圈 −）
  minus(480, 405)
  T(P(510, 440), [浦肯野], size: 8pt, anchor: "start")
  T(P(510, 468), [细胞], size: 8pt, anchor: "start")
  // 轴突下行到深部核团（抑制）
  draw.line(P(480, 425), P(480, 720), stroke: 2.4pt + red)

  // ---------- 攀援纤维（来自下橄榄，紫色，缠绕浦肯野树突） ----------
  draw.line(P(420, 720), P(420, 400), P(440, 290), stroke: 2.2pt + pur)
  draw.bezier(P(440, 290), P(480, 180), P(455, 220), P(480, 190), stroke: 2pt + pur)
  draw.circle(P(420, 290), radius: 0.055, fill: pur, stroke: none)
  T(P(300, 240), [攀援], size: 8pt, anchor: "east")
  T(P(300, 268), [纤维], size: 8pt, anchor: "east")
  // 下橄榄（+）
  plus(420, 720)
  T(P(460, 748), [下], size: 8pt, anchor: "start")
  T(P(460, 776), [橄榄], size: 8pt, anchor: "start")
  // 下橄榄轴突：到攀援纤维 + 到深部核团
  draw.line(P(420, 720), P(480, 720), stroke: 2.2pt + pur)

  // ---------- 星状细胞与篮状细胞（分子层，红圈 −） ----------
  minus(600, 190)
  T(P(700, 180), [星状], size: 8pt, anchor: "start")
  T(P(700, 208), [细胞], size: 8pt, anchor: "start")
  draw.line(P(600, 190), P(500, 100), stroke: 1.6pt + red)
  minus(610, 290)
  T(P(700, 270), [篮状], size: 8pt, anchor: "start")
  T(P(700, 298), [细胞], size: 8pt, anchor: "start")
  draw.line(P(610, 290), P(495, 395), stroke: 1.8pt + red)

  // ---------- 苔藓纤维（来自脑桥核，紫色 +） ----------
  draw.line(P(660, 720), P(660, 560), stroke: 2.2pt + pur)
  draw.circle(P(660, 720), radius: 0.055, fill: pur, stroke: none)
  T(P(580, 655), [苔藓], size: 8pt, anchor: "east")
  T(P(580, 683), [纤维], size: 8pt, anchor: "east")
  // 苔藓纤维侧支到深部核团
  draw.line(P(660, 720), P(500, 720), stroke: 2pt + pur)
  T(P(1140, 750), [脑桥], size: 8pt, anchor: "start")
  T(P(1140, 778), [核团], size: 8pt, anchor: "start")
  plus(1090, 720)
  draw.line(P(1090, 720), P(660, 720), stroke: 2.2pt + pur)

  // ---------- 深部小脑核团细胞（青色三联圆） ----------
  draw.circle(P(400, 660), radius: 0.16, fill: rgb("#c8f0f0"), stroke: 1.8pt + rgb("#3a9a9a"))
  draw.circle(P(430, 660), radius: 0.16, fill: rgb("#c8f0f0"), stroke: 1.8pt + rgb("#3a9a9a"))
  draw.circle(P(460, 660), radius: 0.16, fill: rgb("#c8f0f0"), stroke: 1.8pt + rgb("#3a9a9a"))
  T(P(350, 650), [小脑深部], size: 8pt, anchor: "east")
  T(P(350, 678), [核细胞], size: 8pt, anchor: "east")
  // 输出上行到红核/丘脑（紫色线向右）
  draw.line(P(480, 720), P(1300, 720), stroke: 2.2pt + pur)
})
