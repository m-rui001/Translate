// =====================================================================
// 图 3.3 —— 异位妊娠事件的事故链：失误类型与促成因素的时间演化
// 原图：fig3.3.png（1245×715 px）
// 左侧竖直链条（SLIP / R-BM / K-BM），末节点以红色星爆与红箭头突出；
// 右侧按事件演化列出经过（彩色文字对应 Key 中促成因素类别）与图例框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1245
#let PH = 715
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.2pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-red = rgb("#d02020")
#let c-green = rgb("#2eaa6e")
#let c-purple = rgb("#6a3d9a")
#let c-cyan = rgb("#2b9fd4")
#let c-orange = rgb("#c8961e")

#let node(cy, lbl, burst: false) = {
  if burst {
    let pts = ()
    for i in range(0, 30) {
      let a = i * (360deg / 30)
      let r = if calc.rem(i, 2) == 0 { 58 } else { 36 }
      pts.push(P(155 + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    draw.line(..pts, close: true, fill: rgb("#e21b1b"), stroke: none)
  }
  draw.rect(P(97, cy - 54), P(213, cy + 54), radius: 26pt, fill: rgb("#d6d6d6"), stroke: (paint: rgb("#8f8f8f"), thickness: 1.6pt))
  draw.rect(P(112, cy - 46), P(198, cy + 46), radius: 20pt, fill: rgb("#efefef"), stroke: (paint: rgb("#a8a8a8"), thickness: 1.2pt))
  draw.rect(P(131, cy - 22), P(235, cy + 22), fill: white, stroke: (paint: black, thickness: 2pt))
  draw.content(P(183, cy), text(weight: "bold", size: 10.2pt)[#lbl], anchor: "center")
}
#let down-arrow(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2 - 12), stroke: (paint: rgb("#8c8c8c"), thickness: 3pt))
  draw.line(P(x, y2), P(x - 9, y2 - 16), P(x + 9, y2 - 16), fill: rgb("#8c8c8c"), stroke: none, close: true)
}
#let line1(x, y, body) = { draw.content(P(x, y), body, anchor: "west") }

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let ys = (45, 145, 236, 320, 421, 490, 590)
  let lbls = ("SLIP", "R-BM", "R-BM", "R-BM", "SLIP", "SLIP", "K-BM")
  for i in range(0, 7) { node(ys.at(i), lbls.at(i), burst: i == 6) }
  for i in range(0, 6) { down-arrow(100, ys.at(i) + 55, ys.at(i + 1) - 40) }
  draw.line(P(5, 594), P(70, 594), stroke: (paint: c-red, thickness: 4pt))
  draw.line(P(88, 594), P(64, 581), P(64, 607), fill: c-red, stroke: none, close: true)

  let tx = 268
  // 年轻女性以腹痛就诊
  line1(tx, 45, [#text(fill: c-red)[Young, fit woman] admitted to ED with abdominal pain - #text(fill: c-green)[urgency not]])
  line1(tx, 75, [#text(fill: c-green)[recognised by ED trainee doctor, nurse calculated track and trigger score]])
  line1(tx, 105, [#text(fill: c-green)[incorrectly]])
  // 转科延迟
  line1(tx, 148, [Delayed transfer to gynaecology ward - #text(fill: c-purple)[inadequate handover,]])
  line1(tx, 178, [#text(fill: c-purple)[protocol for managing early pregnancy inadequate]])
  // 诊断延迟
  line1(tx, 238, [Delayed diagnosis of ectopic pregnancy - #text(fill: c-orange)[senior gynaecology trainee]])
  line1(tx, 268, [#text(fill: c-orange)[working on another site]])
  // 手术被迫在主手术室进行
  line1(tx, 323, [Due to delay surgery has to be done in main theatres - #text(fill: c-orange)[all emergency]])
  line1(tx, 353, [#text(fill: c-orange)[gynae surgery after hours takes place in main theatres]])
  // 设备差异未发现
  line1(tx, 423, [Variance in equipment not picked up - #text(fill: c-cyan)[whole team not present for]])
  line1(tx, 453, [#text(fill: c-cyan)[WHO briefing]])
  // 手术设备问题
  line1(tx, 490, [Problems with equipment for surgery - staff in main theatres unfamiliar])
  line1(tx, 520, [with laparoscopic equipment, consultant surgeon unfamiliar with main])
  line1(tx, 550, [theatres, #text(fill: c-cyan)[failure to speak up about concerns re unfamiliarity]])
  // 病情恶化
  line1(tx, 578, [#text(fill: c-red)[Patient's condition deteriorates] conversion to open procedure required -])
  line1(tx, 608, [#text(fill: c-green)[high stress levels in a team which does not normally work together,]])
  line1(tx, 638, [#text(fill: c-green)[consultant gynaecologist unaware of instrument problems]])

  // ---------- Key 图例框 ----------
  draw.rect(P(958, 238), P(1236, 568), fill: white, stroke: (paint: rgb("#999999"), thickness: 2pt))
  let kx = 968
  let ky = 250
  draw.content(P(kx, ky), text(size: 8.8pt)[Key:], anchor: "west")
  let klines = (
    "Arrows mark key points in the",
    "evolution of the incident",
    "ED - Emergency Department",
    "R-BM- Rule-based mistake",
    "K-BM - Knowledge-based",
    "mistake",
    "Contributory factors:",
  )
  for (i, ln) in klines.enumerate() {
    draw.content(P(kx, ky + 17 * (i + 1)), text(size: 8.8pt)[#ln], anchor: "west")
  }
  let factors = (("Patient", c-red), ("Individual", c-green), ("Task / technology", c-purple),
    ("Team", c-cyan), ("Work / environmental", black), ("Organisational", c-orange))
  for (i, (nm, col)) in factors.enumerate() {
    draw.content(P(kx, ky + 17 * (9 + i)), text(size: 8.8pt, fill: col)[#nm], anchor: "west")
  }
})
