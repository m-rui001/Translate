// =====================================================================
// 图 3.2 —— 跌倒事件的"事故链"：失误类型与促成因素的时间演化
// 原图：fig3.2.png（1245×714 px）
// 左侧竖直链条显示各关键节点（R-BM / K-BM / LAPSE），灰色箭头自上而下
// 标出事件演化；最末节点以红色星爆突出并以红箭头指向；右侧为按日期
// 记述的事件经过（彩色文字对应 Key 中的促成因素类别）与图例框。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1245
#let PH = 714
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.2pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 语义配色（与 Key 中促成因素类别一致）
#let c-red = rgb("#d02020")
#let c-green = rgb("#2eaa6e")
#let c-purple = rgb("#6a3d9a")
#let c-cyan = rgb("#2b9fd4")
#let c-orange = rgb("#c8961e")

// 链条节点（浅灰立体链环 + 白底标签）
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
  // 外链环
  draw.rect(P(97, cy - 54), P(213, cy + 54), radius: 26pt, fill: rgb("#d6d6d6"), stroke: (paint: rgb("#8f8f8f"), thickness: 1.6pt))
  draw.rect(P(112, cy - 46), P(198, cy + 46), radius: 20pt, fill: rgb("#efefef"), stroke: (paint: rgb("#a8a8a8"), thickness: 1.2pt))
  // 标签
  draw.rect(P(131, cy - 22), P(235, cy + 22), fill: white, stroke: (paint: black, thickness: 2pt))
  draw.content(P(183, cy), text(weight: "bold", size: 10.2pt)[#lbl], anchor: "center")
}
// 向下箭头
#let down-arrow(x, y1, y2) = {
  draw.line(P(x, y1), P(x, y2 - 12), stroke: (paint: rgb("#8c8c8c"), thickness: 3pt))
  draw.line(P(x, y2), P(x - 9, y2 - 16), P(x + 9, y2 - 16), fill: rgb("#8c8c8c"), stroke: none, close: true)
}
// 一行文字
#let line1(x, y, body) = { draw.content(P(x, y), body, anchor: "west") }

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 节点纵坐标 ----------
  let ys = (49, 144, 238, 326, 419, 484, 588)
  let lbls = ("R-BM", "LAPSE", "R-BM", "R-BM", "K-BM", "K-BM", "K-BM")
  for i in range(0, 7) {
    node(ys.at(i), lbls.at(i), burst: i == 6)
  }
  // 节点间向下箭头
  for i in range(0, 6) {
    down-arrow(100, ys.at(i) + 55, ys.at(i + 1) - 40)
  }
  // 末端红色指示箭头
  draw.line(P(5, 592), P(70, 592), stroke: (paint: c-red, thickness: 4pt))
  draw.line(P(88, 592), P(64, 579), P(64, 605), fill: c-red, stroke: none, close: true)

  // ---------- 事件经过文字 ----------
  let tx = 268
  // DAY 1 入院
  line1(tx, 44, [DAY 1 Patient admitted to ED with #text(fill: c-red)[confusion and possible sepsis and]])
  line1(tx, 74, [#text(fill: c-red)[multiple comorbidities] - #text(fill: c-purple)[inadequate use of protocol for patients at high]])
  line1(tx, 104, [#text(fill: c-purple)[risk of falls, ]#text(fill: c-orange)[no standard approach to recording falls risk]])
  // DAY 1 家属担忧
  line1(tx, 147, [DAY 1 Patient's family express concerns about risk of falling - #text(fill: c-cyan)[handover to]])
  line1(tx, 177, [#text(fill: c-cyan)[staff on ward inadequate]])
  // DAY 1 转入 MW
  line1(tx, 241, [DAY 1 Admitted to MW at 21:00 five hours after arrival in bed with side])
  line1(tx, 271, [rails up - #text(fill: c-purple)[inadequate use of protective measures for patients at high]])
  line1(tx, 301, [#text(fill: c-purple)[risk of falls]])
  // DAY 1 无目击跌倒
  line1(tx, 329, [DAY 1 Patient has unwitnessed fall - patient in bed at end of busy])
  line1(tx, 359, [medical ward, no measures for close observation of patient in place])
  // DAY 1 实习医生未开具 X 光
  line1(tx, 414, [DAY 1 Trainee doctor mentions X-Ray but does not order during])
  line1(tx, 442, [night - #text(fill: c-green)[failure to detect fracture in confused patient, no senior]])
  line1(tx, 470, [#text(fill: c-green)[doctor on ward round]])
  // DAY 2 另一医生复核并开单
  line1(tx, 492, [DAY 2 Different trainee doctor reviews patient and orders hip X-Ray -])
  line1(tx, 520, [#text(fill: c-green)[failure to escalate concerns to senior doctor, failure to detect fracture in]])
  line1(tx, 548, [#text(fill: c-green)[confused patient, no senior review]])
  // DAY 3 最终诊断
  line1(tx, 576, [DAY 3 #text(fill: c-cyan)[Different team on ward round, no senior review, ]#text(fill: c-red)[patient has]])
  line1(tx, 606, [#text(fill: c-red)[low BP, ]trainee doctor delays chasing hip X-Ray whilst treating BP -])
  line1(tx, 636, [fracture diagnosed 2 days after fall])

  // ---------- Key 图例框 ----------
  draw.rect(P(958, 238), P(1236, 580), fill: white, stroke: (paint: rgb("#999999"), thickness: 2pt))
  let kx = 968
  let ky = 250
  draw.content(P(kx, ky), text(size: 8.8pt)[Key:], anchor: "west")
  let klines = (
    "Arrows mark key points in the",
    "evolution of the incident",
    "ED - Emergency Department",
    "MW - Medical ward",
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
    draw.content(P(kx, ky + 17 * (10 + i)), text(size: 8.8pt, fill: col)[#nm], anchor: "west")
  }
})
