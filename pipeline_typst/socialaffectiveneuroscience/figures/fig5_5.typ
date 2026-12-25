// =====================================================================
// 图 5.5 —— 篮球运动员与新手观看者对正确/错误篮球动作的 ERP
// 原图：fig5_5.png（597×770 px）
// A) BASKETBALL PLAYERS（红）：Fp1/Fp2/Pz、AF7/AF8/Oz 六个导联；
// B) NAÏVE VIEWERS（蓝）：同样六个导联；实线=Correct，点线=Incorrect。
// 波形按原图整体形态（额区双正峰、顶枕区大负波）矢量示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 597
#let PH = 770
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 6.6pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

// 通道面板：坐标轴 + 两条波形
#let panel(ox, oy, label, shape, col, wscale: 1.0, amp: 1.0) = {
  // 坐标轴（基线 y=oy，左纵轴 x=ox）
  draw.line(P(ox, oy - 40), P(ox, oy + 32), stroke: (paint: black, thickness: 1.1pt))
  draw.line(P(ox, oy), P(ox + 110, oy), stroke: (paint: black, thickness: 1.1pt))
  // 刻度（横轴 0–800 ms 五个刻度）
  for i in range(0, 5) {
    let x = ox + 8 + i * 23
    draw.line(P(x, oy - 3), P(x, oy + 3), stroke: (paint: black, thickness: 0.7pt))
    draw.content(P(x, oy + 11), text(size: 4.6pt)[#(i * 200)], anchor: "center")
  }
  // 纵轴刻度
  for i in range(0, 5) {
    let y = oy - 34 + i * 16
    draw.line(P(ox - 3, y), P(ox, y), stroke: (paint: black, thickness: 0.7pt))
    draw.content(P(ox - 5, y), text(size: 4.6pt)[#(10 - i * 5)], anchor: "east")
  }
  draw.content(P(ox + 95, oy - 30), text(size: 7.4pt)[#label], anchor: "center")
  // 正确（实线）与错误（点线）波形
  let draw-wave(pts, dash: none, thick: 1.3pt) = {
    let path = ()
    for (t, v) in pts {
      path.push(P(ox + 8 + t / 800 * 104, oy - v * amp))
    }
    if dash == none {
      draw.catmull(..path, stroke: (paint: col, thickness: thick))
    } else {
      draw.line(..path, stroke: (paint: col, thickness: thick, dash: dash))
    }
  }
  draw-wave(shape.correct)
  draw-wave(shape.incorrect, dash: (1.2pt, 1.6pt))
}

// 额区通道形态（早期两个正峰，随后回落基线）
#let frontal = (
  correct: ((0,0),(40,-2),(80,4),(120,10),(160,8),(190,-2),(220,2),(260,16),(300,8),(340,2),(380,14),(420,6),(460,0),(520,-2),(600,-3),(700,-2),(800,-2)),
  incorrect: ((0,0),(40,-2),(80,4),(120,11),(160,9),(190,-2),(220,3),(260,18),(300,9),(340,2),(380,16),(420,7),(460,0),(520,-2),(600,-3),(700,-2),(800,-2)),
)
// 顶枕区通道形态（Pz/Oz：大负波向下，后缓慢恢复）
#let occipital = (
  correct: ((0,0),(40,2),(80,4),(120,8),(160,4),(200,0),(240,-4),(280,-10),(320,-16),(360,-24),(400,-30),(440,-26),(480,-18),(520,-12),(560,-8),(620,-6),(700,-4),(800,-2)),
  incorrect: ((0,0),(40,2),(80,4),(120,9),(160,5),(200,0),(240,-4),(280,-11),(320,-18),(360,-27),(400,-35),(440,-30),(480,-20),(520,-13),(560,-8),(620,-6),(700,-4),(800,-2)),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- A) 篮球运动员 ----------
  draw.content(P(6, 20), text(size: 9.6pt, weight: "bold")[A)], anchor: "west")
  draw.content(P(285, 18), text(size: 10.4pt)[篮球运动员], anchor: "center")
  // 上排：Fp1 / Fp2 / Pz
  panel(45, 110, "Fp1", frontal, rgb("#c00000"))
  panel(235, 110, "Fp2", frontal, rgb("#c00000"))
  panel(430, 110, "Pz", occipital, rgb("#c00000"), amp: 0.9)
  // 下排：AF7 / AF8 / Oz
  panel(45, 285, "AF7", frontal, rgb("#c00000"))
  draw.content(P(102, 215), text(size: 7.8pt, weight: "bold")[N400], anchor: "center")
  panel(235, 285, "AF8", frontal, rgb("#c00000"))
  panel(430, 285, "Oz", occipital, rgb("#c00000"), amp: 1.0)
  // A 图例
  draw.line(P(215, 340), P(255, 340), stroke: (paint: rgb("#c00000"), thickness: 1.4pt))
  draw.content(P(262, 340), text(size: 8.4pt)[正确], anchor: "west")
  draw.line(P(215, 358), P(255, 358), stroke: (paint: rgb("#c00000"), thickness: 1.4pt, dash: (1.2pt, 1.6pt)))
  draw.content(P(262, 358), text(size: 8.4pt)[错误], anchor: "west")

  // ---------- B) 新手观看者 ----------
  draw.content(P(6, 386), text(size: 9.6pt, weight: "bold")[B)], anchor: "west")
  draw.content(P(280, 382), text(size: 10.4pt)[天真的观众], anchor: "center")
  let bcol = rgb("#1f3f8a")
  panel(45, 480, "Fp1", frontal, bcol, amp: 0.95)
  panel(235, 480, "Fp2", frontal, bcol, amp: 0.95)
  panel(430, 480, "Pz", occipital, bcol, amp: 0.85)
  panel(45, 655, "AF7", frontal, bcol, amp: 0.95)
  panel(235, 655, "AF8", frontal, bcol, amp: 0.95)
  panel(430, 655, "Oz", occipital, bcol, amp: 0.92)
  // B 图例
  draw.line(P(215, 712), P(255, 712), stroke: (paint: bcol, thickness: 1.4pt))
  draw.content(P(262, 712), text(size: 8.4pt)[正确], anchor: "west")
  draw.line(P(215, 730), P(255, 730), stroke: (paint: bcol, thickness: 1.4pt, dash: (1.2pt, 1.6pt)))
  draw.content(P(262, 730), text(size: 8.4pt)[错误], anchor: "west")
})
