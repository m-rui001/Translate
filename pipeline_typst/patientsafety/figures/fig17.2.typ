// =====================================================================
// 图 17.2 —— 多学科团队查房中各类专业人员的职责
// 原图：fig17.2.png（约 1238×1280 px）
// 四条彩色旗帜形立柱（PHYSICIAN / NURSE / PHARMACIST / ALLIED HEALTH
// PROFESSIONALS），底部浅红横条为 PATIENT AND/OR CAREGIVER 的参与。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 1238
#let PH = 1280
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let banner(x1, x2, col, title, ty, items) = {
  draw.line(P(x1, 12), P(x2, 220), P(x2, 910), P(x1, 1140), close: true, fill: col, stroke: none)
  draw.content(P((x1 + x2) / 2, ty), text(size: 9.8pt, weight: "bold", fill: white)[#title], anchor: "center")
  let cy = ty + 34
  for it in items {
    for (j, ln) in it.enumerate() {
      draw.content(P(x1 + 18, cy + j * 19), text(size: 8.2pt, fill: white)[#ln], anchor: "west")
    }
    cy += it.len() * 19 + 6
  }
}
#let bullet-items(lines, bullet: false) = {
  let out = ()
  for (i, ln) in lines.enumerate() {
    let pre = if bullet and i == 0 { "• " } else { "" }
    out.push((pre + ln,))
  }
  out
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 医生（黄绿色） ----------
  banner(76, 332, rgb("#b3c22b"), "PHYSICIAN", 205, (
    ("• leads the round and", "introduces the", "multidisciplinary", "team to patient", "and/or family"),
    ("• provides the team", "with updated clinical", "history and", "examination, tests", "results, response to", "treatment, then", "collect information", "from patients and/or", "family, staff"),
    ("• reviews drug chart",),
    ("• summarizes team", "inputs"),
    ("• defines daily plan and", "goals"),
    ("• plans discharge",),
    ("• discusses care plan", "with patient and/or", "family, checking their", "understanding."),
  ))

  // ---------- 护士（绿色） ----------
  banner(345, 601, rgb("#4caf6a"), "NURSE", 465, (
    ("provides an update", "about vital signs and", "safety checks (urinary", "catheters, intravenous", "lines, VTE, infection,", "pressure ulcers and fall", "prevention)"),
  ))

  // ---------- 药师（蓝色） ----------
  banner(614, 870, rgb("#5c93bf"), "PHARMACIST", 600, (
    ("reviews patient's", "medications, checks", "VTE prescription and", "reviews drug chart", "daily"),
  ))

  // ---------- 相关卫生专业人员（紫色） ----------
  draw.line(P(883, 12), P(1160, 220), P(1160, 910), P(883, 1140), close: true, fill: rgb("#8a65a5"), stroke: none)
  draw.content(P(1021, 680), text(size: 9.8pt, weight: "bold", fill: white)[ALLIED HEALTH], anchor: "center")
  draw.content(P(1021, 705), text(size: 9.8pt, weight: "bold", fill: white)[PROFESSIONALS], anchor: "center")
  let ah = ("• provides update of", "care provided,", "discharge and follow-", "up arrangements.")
  for (i, ln) in ah.enumerate() {
    draw.content(P(902, 745 + i * 22), text(size: 8.6pt, fill: white)[#ln], anchor: "west")
  }

  // ---------- 底部患者/照护者横条 ----------
  draw.rect(P(8, 1168), P(1230, 1252), fill: rgb("#f2c6c0"), stroke: (paint: rgb("#e8a23a"), thickness: 4pt))
  draw.content(P(24, 1192), text(size: 9.6pt, fill: white)[PATIENT AND/OR CAREGIVER], anchor: "west")
  draw.content(P(24, 1222), text(size: 8.8pt, fill: white)[express their feeling or concerns, ask questions about care plan or discharge and provide any additional information.], anchor: "west")
})
