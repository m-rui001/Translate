// =====================================================================
// 图 17.1 —— 卫生操作者为避免患者身份识别差错应做和不应做的事
// 原图：fig17.1.png（932×1436 px）
// 左列红圆「Not to do」＋5 张彩色卡片；右列绿圆「To do」＋7 张彩色卡片。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 932
#let PH = 1436
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.6pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 卡片底色（粉、绿、紫、蓝、桃）
#let cP = rgb("#efdcdd")
#let cG = rgb("#e8eddc")
#let cV = rgb("#e4dfea")
#let cB = rgb("#dee9f1")
#let cO = rgb("#fce6dd")

// 绘制一张卡片（x1..x2 固定，y1..y2 由调用给出）并写入多行文本
#let card(x1, x2, y1, y2, fill, tx, lines) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: none)
  // 文字块在卡片内垂直居中，行距 30 px
  let ytop = (y1 + y2) / 2 - (lines.len() - 1) * 15
  for (i, ln) in lines.enumerate() {
    draw.content(P(tx, ytop + i * 30 + 2), text(size: 8.6pt)[#ln], anchor: "west")
  }
}

// 左上/右上圆形徽章
#let badge(cx, cy, r, col, a, b) = {
  draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
  draw.content(P(cx, cy - 16), text(fill: white, size: 11pt)[#a], anchor: "center")
  draw.content(P(cx, cy + 16), text(fill: white, size: 11pt)[#b], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 左列：Not to do ----------
  card(147, 444, 78, 275, cP, 178, ("do not use room", "number, bed location", "or diagnosis as", "identifiers"))
  card(147, 444, 275, 465, cG, 178, ("do not use closed-", "ended questions"))
  card(147, 444, 465, 655, cV, 178, ("do not mix up patients", "with similar names"))
  card(147, 444, 655, 845, cB, 178, ("do not assume that", "another caregiver", "already identified the", "patient"))
  card(147, 444, 845, 1044, cO, 178, ("do not label containers", "before obtaining a", "sample or after", "obtaining more", "samples from more", "patients"))
  badge(97, 101, 92, rgb("#c34845"), [Not], [to do])

  // ---------- 右列：To do ----------
  card(626, 924, 78, 268, cP, 660, ("Identify the patients", "before any care", "delivery"))
  card(626, 924, 268, 460, cG, 660, ("use double identifiers",))
  card(626, 924, 460, 652, cV, 660, ("use open-ended", "questions"))
  card(626, 924, 652, 844, cB, 660, ("minimize noise and", "interruptions during", "identification"))
  card(626, 924, 844, 1036, cO, 660, ("put patients with", "similar name in", "different locations of", "the ward"))
  card(626, 924, 1036, 1228, cP, 660, ("label specimen", "containers in presence", "of patients"))
  card(626, 924, 1228, 1428, cG, 660, ("Use barcode systems", "to minimize the risk,", "especially in case of", "invasive procedures or", "high risk medications"))
  badge(575, 101, 92, rgb("#a3bb4a"), [To], [do])
})
