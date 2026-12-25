// =====================================================================
// 图 12.1 —— 国际人机工程学协会促进系统内多利益相关者协作的模型
// 原图：fig12.1.png（1249×680 px）
// 顶部 Fast Track 粗箭头与灯炮图标；左列步骤 1–3、右列步骤 6–8、
// 底部步骤 4–5 以箭头串联；中央列出系统设计与协作要点；
// 顶部中间为指向下方的条纹分析路径三角。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1249
#let PH = 680
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.4pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 圆角方框
#let box(x1, y1, x2, y2) = {
  draw.rect(P(x1, y1), P(x2, y2), radius: 14 * u, fill: white, stroke: (paint: black, thickness: 1.3pt))
}
// 方框内多行文字
#let b(lines, cx, ys, size: 9.6pt) = {
  for (ln, y) in lines.zip(ys) {
    draw.content(P(cx, y), text(size: size, align(center)[#ln]), anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 顶部：Fast Track / Project (s) ----------
  draw.content(P(650, 19), text(size: 10.2pt)[Fast Track], anchor: "center")
  draw.content(P(650, 50), text(size: 10.2pt)[\- Instinctive, Experience-based, Focusing on Particular Aspects -], anchor: "center")
  draw.line(P(216, 74), P(992, 74), stroke: (paint: black, thickness: 4pt))
  draw.line(P(1008, 74), P(994, 65), P(994, 83), fill: black, stroke: none, close: true)
  draw.content(P(1038, 74), text(size: 10.8pt, weight: "bold")[Project (s)], anchor: "west")

  // ---------- 条纹向下的分析路径三角 ----------
  draw.line(P(572, 88), P(662, 88), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(572, 88), P(615, 212), stroke: (paint: black, thickness: 1.2pt))
  draw.line(P(662, 88), P(615, 212), stroke: (paint: black, thickness: 1.2pt))
  for i in range(0, 15) {
    let yy = 92 + i * 8
    let hw = 45 * (1 - (yy - 88) / 124)
    draw.line(P(617 - hw, yy), P(617 + hw, yy), stroke: (paint: black, thickness: 1.1pt))
  }
  draw.content(P(675, 102), text(size: 10pt)[Procedural for analytical], anchor: "west")
  draw.content(P(675, 128), text(size: 10pt)[approach], anchor: "west")

  // ---------- 灯泡图标（左上） ----------
  draw.circle(P(128, 55), radius: 29 * u, fill: rgb("#2b2b2b"), stroke: none)
  draw.circle(P(128, 49), radius: 20 * u, fill: white, stroke: none)
  draw.line(P(116, 74), P(140, 74), stroke: (paint: black, thickness: 3.2pt))
  draw.line(P(118, 83), P(138, 83), stroke: (paint: black, thickness: 2.6pt))
  draw.line(P(120, 92), P(136, 92), stroke: (paint: black, thickness: 2.6pt))
  draw.line(P(120, 68), P(120, 82), stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(136, 68), P(136, 82), stroke: (paint: black, thickness: 2.4pt))
  let rays = ((0, -48), (30, -42), (-30, -42), (48, -22), (-48, -22), (50, 4), (-50, 4), (38, 28), (-38, 28))
  for (dx, dy) in rays {
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d
    let uy = dy / d
    draw.line(P(128 + ux * 37, 55 + uy * 37), P(128 + ux * 49, 55 + uy * 49),
      stroke: (paint: black, thickness: 2.6pt))
  }
  // 灯泡到步骤 1 的连线
  draw.line(P(148, 132), P(148, 218), stroke: (paint: black, thickness: 1.4pt))
  // 步骤 8 上方指向 Project(s) 的箭头
  draw.line(P(1120, 220), P(1120, 122), stroke: (paint: black, thickness: 1.5pt))
  draw.line(P(1120, 108), P(1112, 134), P(1128, 134), fill: black, stroke: none, close: true)

  // ---------- 步骤方框 1–5（左列与底部） ----------
  box(10, 218, 288, 312)
  b(("1. Identify A Value", "Added Topic"), 149, (244, 276))
  box(40, 342, 316, 436)
  b(("2. Capture Project", "Outlines"), 178, (368, 400))
  box(85, 463, 357, 557)
  b(("3. Identify Needs",), 221, (510,))
  box(295, 581, 568, 664)
  b(("4. Identify", "Stakeholders"), 431, (607, 639))
  box(684, 581, 957, 664)
  b(("5. Identify", "Stakeholder", "Relationship"), 820, (600, 622, 644))

  // ---------- 步骤方框 6–8（右列） ----------
  box(893, 460, 1170, 553)
  b(("6. Identify Potential", "Benefits"), 1031, (487, 519))
  box(930, 342, 1205, 436)
  b(("7. Develop", "Strategies"), 1068, (368, 400))
  box(965, 220, 1239, 313)
  b(("8. Specify Project", "Proposals"), 1102, (247, 279))

  // ---------- 方框间连接与箭头 ----------
  draw.line(P(150, 312), P(162, 342), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(180, 436), P(205, 463), stroke: (paint: black, thickness: 1.4pt))
  // 3 → 4 弧形箭头
  draw.bezier(P(240, 557), P(295, 630), P(262, 590), P(292, 608), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(295, 622), P(280, 611), P(292, 600), fill: black, stroke: none, close: true)
  // 4 → 5 水平箭头
  draw.line(P(568, 622), P(672, 622), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(684, 622), P(668, 613), P(668, 631), fill: black, stroke: none, close: true)
  // 5 → 6 弧形箭头
  draw.bezier(P(957, 620), P(1050, 553), P(1000, 600), P(1030, 574), stroke: (paint: black, thickness: 1.6pt))
  draw.line(P(1068, 553), P(1048, 557), P(1058, 572), fill: black, stroke: none, close: true)
  // 6 → 7 → 8 竖向连接
  draw.line(P(1068, 460), P(1078, 436), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(1085, 342), P(1098, 313), stroke: (paint: black, thickness: 1.4pt))

  // ---------- 中央系统设计与协作要点 ----------
  let center = (
    "Support Systemic HFF Design",
    "Discover Shared Objectives & Goals",
    "Participatory Ideas Generator",
    "Share Ideas & Understandings",
    "Comprehensive & Balanced Projects",
    "Uplift HFE Influences",
    "Provide Accountability Base",
  )
  for (i, ln) in center.enumerate() {
    draw.content(P(620, 322 + i * 30), text(size: 9.8pt)[#ln], anchor: "center")
  }
})
