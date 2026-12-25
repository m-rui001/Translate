// =====================================================================
// 图 12-1 —— 伦理图景（The Ethics Landscape）
// 原图：figures/ch12_fig1.png（1184×1219）
// 上部：跨越多个议题的“伦理”推理与“道德”判断（对错）；
// 下部：经验与文化影响价值观，进而影响行为。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1184
#let H = 1219
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, ellipse, circle, arr, dot) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.ellipse, kit.circle, kit.arr, kit.dot)
#let u = kit.u

#set page(width: 15.87cm, height: 15.51cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let c-frame = rgb("#2f5fa8")
#let c-bg = rgb("#ededed")
#let c-blue = rgb("#8fb8e0")
#let c-blue2 = rgb("#a8c8e8")
#let c-yellow = rgb("#f5c030")
#let c-green = rgb("#2f9a4a")
#let c-red = rgb("#d9302a")

// 小人图标
#let person(x, y, col) = {
  circle(x, y - 8, 7, fill: col, stroke: none)
  rect(x - 9, y, x + 9, y + 22, fill: col, stroke: none, radius: 5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(592, 45, [伦理图景], size: 30pt)

  // 左侧文字
  txt(318, 170, [对个人、], size: 21pt)
  txt(318, 208, [群体、], size: 21pt)
  txt(318, 246, [与社会], size: 21pt)

  // 人群剪影（13 人，中间一人为红色）
  let rows = ((508, 150, 4), (578, 175, 5), (508, 215, 4))
  for r in rows {
    let n = r.at(2)
    for i in range(n) {
      let x = r.at(0) + (i - (n - 1) / 2.0) * 46
      let is-red = r.at(1) == 175 and i == 2
      person(x, r.at(1), if is-red { c-red } else { ink })
    }
  }

  // 右侧文字
  txt(800, 170, [变化], size: 21pt)
  txt(800, 208, [通过], size: 21pt)
  txt(800, 246, [时间], size: 21pt)

  // 上框（伦理与道德）
  rect(35, 300, 1145, 745, fill: c-bg, stroke: st(c-frame, 2.2pt), radius: 32pt)

  // 伦理蓝色区域
  ellipse(315, 495, 290, 128, fill: c-blue, stroke: none)
  txt(315, 380, [一般], size: 12pt)
  txt(315, 404, [跨越多个议题], size: 12pt)
  txt(315, 440, [伦理], size: 30pt)
  txt(315, 492, [伦理推理、思维、观点和原则], size: 14pt)
  txt(315, 520, [（例如涉及伤害、正义、公平、], size: 14pt)
  txt(315, 546, [对后代的关切）], size: 14pt)

  // 道德
  ellipse(548, 632, 138, 34, fill: c-blue2, stroke: none)
  txt(548, 602, [特定议题], size: 10pt)
  txt(548, 635, [道德], size: 18pt, weight: "bold")
  txt(230, 655, [宗教], size: 15pt, style: "italic", fill: rgb("#2f5fa8"))
  draw.line(P(290, 660), P(435, 640), stroke: (paint: rgb("#2f5fa8"), thickness: 1.8pt, dash: "dashed"), mark: (end: "stealth", scale: 0.7, fill: rgb("#2f5fa8")))

  // 判断：对 / 错
  ln((600, 495), (880, 495), stroke: st(rgb("#5f8fc8"), 2.0pt))
  txt(740, 476, [评估、判断], size: 15pt, fill: rgb("#5f8fc8"))
  arr((880, 495), (955, 410), col: rgb("#5f8fc8"), t: 2.4pt, scale: 0.75)
  arr((880, 495), (955, 580), col: rgb("#5f8fc8"), t: 2.4pt, scale: 0.75)
  txt(1040, 390, [右], size: 26pt, fill: c-green)
  txt(1045, 545, [错误], size: 26pt, fill: c-red)

  // 中间双向箭头：influences
  arr((612, 755), (612, 1005), col: rgb("#2f5fa8"), t: 6.0pt, scale: 0.9, both: true)
  txt(650, 880, [影响], size: 16pt, angle: 90deg, fill: rgb("#2f5fa8"))

  // 下框（经验、文化、价值观、行为）
  rect(15, 1015, 1170, 1210, fill: c-bg, stroke: st(c-frame, 2.2pt), radius: 26pt)
  txt(105, 1075, [经验], size: 24pt)
  txt(105, 1122, [与文化], size: 24pt)
  arr((275, 1090), (400, 1090), col: rgb("#2f5fa8"), t: 4.5pt, scale: 0.85)
  txt(335, 1068, [影响], size: 14pt, fill: rgb("#2f5fa8"))

  ellipse(590, 1112, 138, 88, fill: c-yellow, stroke: none)
  txt(590, 1078, [价值观], size: 26pt, weight: "bold")
  txt(590, 1112, [社会原则], size: 14pt)
  txt(590, 1138, [目标], size: 14pt)
  txt(590, 1164, [标准], size: 14pt)

  arr((765, 1090), (880, 1090), col: rgb("#2f5fa8"), t: 4.5pt, scale: 0.85)
  txt(822, 1068, [影响], size: 14pt, fill: rgb("#2f5fa8"))
  txt(1015, 1078, [行为], size: 24pt)
  txt(1015, 1122, [行动], size: 14pt)
})
