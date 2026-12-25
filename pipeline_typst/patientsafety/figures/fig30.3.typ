// =====================================================================
// 图 30.3 —— 分级自信（四级挑战行为示例）
// 原图：fig30.3.png（1246×697 px）
// 一个带边框的文本框：Situation + Level 1–4，各级标题与引语分色。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1246
#let PH = 697
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, lang: "en")
#set smartquote(enabled: false)
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1e1d1b")
#let c-g = rgb("#364e29")
#let c-y = rgb("#bb920f")
#let c-r = rgb("#ae1515")
#let c-b = rgb("#22507c")

// 居中单行文字辅助
#let line(y, body, col: c-ink, size: 8.6pt, weight: "regular", italic: false) = {
  let t(body) = text(fill: col, size: size, weight: weight, body)
  if italic {
    draw.content(P(623, y), emph(t(body)), anchor: "center")
  } else {
    draw.content(P(623, y), t(body), anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  // 外框
  draw.rect(P(12, 11), P(1234, 687), stroke: (paint: c-ink, thickness: 1.6pt), fill: none)

  // Situation
  line(55, [Situation], size: 10.2pt, weight: "bold")
  line(83, [A trainee anaesthetist is working with a consultant, who has been up all night on call.])
  line(107, [The consultant has just intubated a patient. The trainee suspects an oesophageal intubation.])

  // Level 1
  line(171, [Level 1: Observation], col: c-g, size: 10.2pt, weight: "bold")
  line(199, [Make a neutral factual observation about the situation], col: c-g)
  line(230, ["The patient's chest doesn't appear to be moving."], col: c-g, size: 9.4pt, italic: true)

  // Level 2
  line(290, [Level 2 : Suggestion], col: c-y, size: 10.2pt, weight: "bold")
  line(318, [Offer a face-saving alternative], col: c-y)
  line(347, ["Perhaps I could ventilate manually while you listen to the chest."], col: c-y, size: 9.4pt, italic: true)

  // Level 3
  line(407, [Level 3 : Challenge], col: c-r, size: 10.2pt, weight: "bold")
  line(435, [Question the plan and/or the assumptions], col: c-r)
  line(464, ["Excuse me Sir, I don't see any sign of gas exchange, the O#sub[2] sats are starting to fall.], col: c-r, size: 9.4pt, italic: true)
  line(492, [Are you sure the endotracheal tube is in the right place?"], col: c-r, size: 9.4pt, italic: true)

  // Level 4
  line(544, [Level 4 : Emergency], col: c-b, size: 10.2pt, weight: "bold")
  line(572, [Give order using standardised language and formal title, with consequence of failure to comply], col: c-b)
  line(601, ["Dr Smith, \*you must listen\*. The patient is hypoxic.], col: c-b, size: 9.4pt, italic: true)
  line(630, [Check the tube now or I will take over/call for help/hit the emergency button"], col: c-b, size: 9.4pt, italic: true)
})
