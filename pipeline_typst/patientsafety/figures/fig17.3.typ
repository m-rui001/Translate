// =====================================================================
// 图 17.3 —— 卫生操作者为保持良好临床记录应做和不应做的事
// 原图：fig17.3.png（931×1633 px）
// 左列红圆「Not to do」＋5 张卡片；右列绿圆「To do」＋8 张卡片。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 931
#let PH = 1633
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let cP = rgb("#efdcdd")
#let cG = rgb("#e8eddc")
#let cV = rgb("#e4dfea")
#let cB = rgb("#dee9f1")
#let cO = rgb("#fce6dd")

#let card(x1, x2, y1, y2, fill, tx, lines) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: none)
  // 文字块在卡片内垂直居中，行距 30 px
  let ytop = (y1 + y2) / 2 - (lines.len() - 1) * 15
  for (i, ln) in lines.enumerate() {
    draw.content(P(tx, ytop + i * 30 + 2), text(size: 8.6pt)[#ln], anchor: "west")
  }
}

#let badge(cx, cy, r, col, a, b) = {
  draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
  draw.content(P(cx, cy - 16), text(fill: white, size: 11pt)[#a], anchor: "center")
  draw.content(P(cx, cy + 16), text(fill: white, size: 11pt)[#b], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左列：Not to do ----------
  card(151, 447, 78, 274, cP, 182, ("Use abbreviations",))
  card(151, 447, 274, 464, cG, 182, ("Make offensive,", "humorous or", "personal comments"))
  card(151, 447, 464, 654, cV, 182, ("Use ambiguous", "terms"))
  card(151, 447, 654, 844, cB, 182, ("Delete or alter the", "contests of clinical", "notes in a way that", "is untrackable"))
  card(151, 447, 844, 1038, cO, 182, ("Do not put the", "documents in", "chronological order"))
  badge(100, 99, 92, rgb("#c34845"), [Not], [to do])

  // ---------- 右列：To do ----------
  card(631, 922, 78, 267, cP, 664, ("Use dated entires", "and write clear,", "accurate and legible", "notes"))
  card(631, 922, 267, 458, cG, 664, ("Use structured note", "(i.e. SOAP:", "Subjective,", "Objective,", "Assessment and", "Plan)"))
  card(631, 922, 458, 650, cV, 664, ("Make records at the", "same time as the", "events you are", "recording or as soon", "as possible afterwards", "Make objective"))
  card(631, 922, 650, 842, cB, 664, ("Report anyoral", "communications", "(phone call, person", "conversation, etc)", "and subsequent", "actions"))
  card(631, 922, 842, 1034, cO, 664, ("Do not forget", "informed consent", "Report anynon-", "compliance"))
  card(631, 922, 1034, 1226, cP, 664, ("Document objections", "regarding care or", "case management"))
  card(631, 922, 1226, 1425, cG, 664, ("Medication allergies", "and adverse", "reactions are", "prominently noted", "in the record"))
  card(631, 922, 1425, 1624, cV, 664, ("Do not put", "diagnostic and", "laboratory reports", "into the record, if", "they were not reviewed", "by a practitioner"))
  badge(578, 99, 92, rgb("#a3bb4a"), [To], [do])
})
