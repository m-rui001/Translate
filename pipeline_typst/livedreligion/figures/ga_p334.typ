// =====================================================================
// 图（第 16 章 图 3）—— 较高神庙（II）平面图
// 原图：pipeline_typst/livedreligion/figures/ga_p334.jpg（787×728）
// 据 Alföldy 1997, 220, fig. 11。岩基上的五座方形坑（Grube A–E）、
// 凹槽（Rinnen）、孔洞（Löcher）与台阶、栏杆、排水等标注。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 787
#set page(width: W * 1cm, height: 728 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "de")
#let P(x, y) = (x * u, -y * u)
#let ln = rgb("#333333")
#let lt = rgb("#777777")

#context canvas({
  draw.rect(P(0, 0), P(787, 728), fill: white, stroke: none)

  // 岩体轮廓（大多边形）
  let rock = ((70, 180), (150, 90), (420, 40), (650, 70), (740, 160), (700, 360), (740, 610), (500, 700), (170, 660), (40, 420))
  for i in range(rock.len()) {
    let a = rock.at(i)
    let b = rock.at(calc.rem(i + 1, rock.len()))
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1pt + ln)
  }
  // 内部虚线边界
  draw.line(P(110, 360), P(180, 250), P(360, 220), P(560, 280), P(620, 420), P(560, 560), P(360, 600), P(160, 540), P(110, 360),
    stroke: (paint: lt, thickness: 0.8pt, dash: "dashed"))

  // 五个方形坑（Grube A–E，双层方框，旋转一定角度）
  let pit(x, y, w, h, lab, rot: 0) = {
    draw.rect(P(x, y), P(x + w, y + h), fill: white, stroke: 1.2pt + ln)
    draw.rect(P(x + 8, y + 8), P(x + w - 8, y + h - 8), fill: none, stroke: 0.8pt + ln)
    draw.content(P(x + w / 2, y + h / 2), text(size: 9pt, rotate(rot * 1deg, reflow: true)[#lab]), anchor: "center")
  }
  pit(386, 258, 92, 40, "Grube A", rot: 28)
  pit(256, 370, 96, 44, "Grube B", rot: 28)
  pit(180, 470, 100, 46, "Grube C", rot: 28)
  pit(118, 500, 96, 44, "Grube D", rot: 28)
  pit(150, 640, 112, 42, "Grube E", rot: 28)

  // 台阶（Stufen）与栏杆（Geländer）
  for k in range(0, 7) {
    draw.line(P(600 + k * 10, 110 + k * 6), P(650 + k * 10, 140 + k * 6), stroke: 0.8pt + ln)
  }
  draw.content(P(628, 86), text(size: 9pt, rotate(75deg, reflow: true)[栏杆]), anchor: "center")
  draw.content(P(704, 172), text(size: 9pt)[台阶], anchor: "center")
  draw.line(P(668, 200), P(726, 196), stroke: 0.8pt + ln)

  // 凹槽 Rinnen
  draw.line(P(186, 448), P(336, 426), stroke: 8pt + rgb("#d0d0d0"))
  draw.line(P(186, 448), P(336, 426), stroke: 0.8pt + ln)
  draw.content(P(262, 452), text(size: 9pt, rotate(-9deg, reflow: true)[沟槽]), anchor: "center")

  // 孔洞 Löcher
  for (x, y) in ((344, 490), (352, 502), (360, 514)) {
    draw.circle(P(x, y), radius: 3pt, fill: ln, stroke: none)
  }
  draw.content(P(372, 524), text(size: 9pt)[洞孔], anchor: "west")

  // 标注：Umfang mit Stufen、Geitenab、Absperrung、Spiegel 等
  draw.content(P(536, 386), text(size: 9pt, rotate(-56deg, reflow: true)[台阶围合]), anchor: "center")
  draw.content(P(562, 312), text(size: 9pt, rotate(-56deg, reflow: true)[山羊坡]), anchor: "center")
  draw.content(P(300, 626), text(size: 9pt, rotate(20deg, reflow: true)[围挡（房屋建造）]), anchor: "center")
  draw.content(P(420, 694), text(size: 9pt, rotate(20deg, reflow: true)[镜面（罗马？）岩壁（悬挑）]), anchor: "center")
  draw.content(P(50, 600), text(size: 9pt)[粗糙岩壁], anchor: "west")
  draw.content(P(50, 612), text(size: 8pt)[（花岗岩）6335], anchor: "west")
  draw.content(P(52, 628), text(size: 9pt)[6335], anchor: "west")
  draw.content(P(520, 692), text(size: 9pt, rotate(-40deg, reflow: true)[下部剖面]), anchor: "center")
  draw.content(P(486, 606), text(size: 9pt)[6340], anchor: "center")
  draw.content(P(486, 592), text(size: 9pt)[洞孔], anchor: "center")
  draw.content(P(700, 420), text(size: 9pt)[6351], anchor: "center")
  draw.content(P(702, 392), text(size: 9pt)[6351], anchor: "center")
  draw.content(P(700, 376), text(size: 9pt)[台阶], anchor: "center")
  draw.content(P(470, 136), text(size: 9pt)[基座], anchor: "center")
  draw.content(P(470, 150), text(size: 9pt)[6352], anchor: "center")
  draw.content(P(462, 330), text(size: 9pt)[风化孔], anchor: "center")
  draw.content(P(202, 190), text(size: 9pt)[6317], anchor: "center")
  draw.content(P(160, 250), text(size: 9pt)[6338], anchor: "center")
  draw.content(P(96, 276), text(size: 9pt)[6310], anchor: "center")
  draw.content(P(60, 660), text(size: 9pt)[12 处屋顶梁座], anchor: "west")
  draw.content(P(60, 676), text(size: 9pt)[6329], anchor: "west")
  draw.content(P(700, 60), text(size: 9pt)[6320], anchor: "center")
  draw.content(P(660, 66), text(size: 9pt, rotate(14deg, reflow: true)[上部剖面]), anchor: "center")
  draw.content(P(700, 166), text(size: 9pt)[台阶], anchor: "center")
  draw.content(P(748, 660), text(size: 9pt, rotate(-24deg, reflow: true)[台阶]), anchor: "center")

  // 标题与比例尺
  draw.content(P(40, 36), text(size: 12pt, weight: "bold")[高处——岩台。], anchor: "west")
  draw.line(P(36, 78), P(360, 78), stroke: 1.4pt)
  for (k, lab) in ((0, "0"), (1, "1"), (2, "2"), (3, "3"), (4, "4"), (5, "5m")) {
    let xx = 36 + k * 64
    draw.line(P(xx, 70), P(xx, 86), stroke: 1pt)
    draw.content(P(xx, 62), text(size: 8pt)[#lab], anchor: "center")
  }
})
