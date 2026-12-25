// =====================================================================
// 图 11.1 —— 人机工程学与人的因素（HFE）：互动的科学（维恩图）
// 原图：fig11.1.png（1178×668 px）
// 三个圆：Cognitive Factors（上，蓝）、Physical Factors（左下，粉）、
// Organizational Factors（右下，黄）；交集颜色以裁切填充精确重现，
// 中央 HF/E 为三圆重叠。四周为各领域包含的要素列表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 1178
#let PH = 668
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 9.7pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 三个圆的圆心与半径（由原图像素量取）
#let C-top = (616, 221)
#let C-left = (478, 445)
#let C-right = (732, 445)
#let R = 208

// 圆路径（仅用于裁切/绘制）
#let circ(c) = draw.circle(P(c.at(0), c.at(1)), radius: R * u, stroke: (paint: rgb("#1c1c1c"), thickness: 1.2pt))

// 实心填充圆（用于裁切体）
#let disc(c, col) = draw.circle(P(c.at(0), c.at(1)), radius: R * u, fill: col, stroke: none)

// 对称排布的多行说明文字
#let lines(x, y0, arr, dy: 33, size: 10.4pt) = {
  for (i, ln) in arr.enumerate() {
    draw.content(P(x, y0 + i * dy), text(size: size)[#ln], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 三圆底色 ----------
  disc(C-top, rgb("#c7d4e9"))
  disc(C-left, rgb("#f0c6cd"))
  disc(C-right, rgb("#f8f5d6"))

  // ---------- 两两交集与三圆交集（裁切填色） ----------
  // 上 ∩ 左：紫
  draw.clip({ disc(C-top, white) }, { disc(C-left, rgb("#bb9dba")) }, mode: "inside")
  // 上 ∩ 右：灰绿
  draw.clip({ disc(C-top, white) }, { disc(C-right, rgb("#b6c4ae")) }, mode: "inside")
  // 左 ∩ 右：桃色
  draw.clip({ disc(C-left, white) }, { disc(C-right, rgb("#efc2b8")) }, mode: "inside")
  // 三圆交集：深棕粉
  draw.clip({ disc(C-top, white) }, { draw.clip({ disc(C-left, white) }, { disc(C-right, rgb("#b08a8a")) }, mode: "inside") }, mode: "inside")

  // ---------- 圆轮廓 ----------
  circ(C-top)
  circ(C-left)
  circ(C-right)

  // ---------- 圆内标签 ----------
  draw.content(P(616, 145), text(size: 9.7pt)[Cognitive], anchor: "center")
  draw.content(P(616, 182), text(size: 9.7pt)[Factors], anchor: "center")
  draw.content(P(418, 545), text(size: 9.7pt)[Physical], anchor: "center")
  draw.content(P(418, 582), text(size: 9.7pt)[Factors], anchor: "center")
  draw.content(P(828, 535), text(size: 9.7pt)[Organizational], anchor: "center")
  draw.content(P(828, 572), text(size: 9.7pt)[Factors], anchor: "center")
  draw.content(P(615, 372), text(size: 15pt, fill: rgb("#5c2a2a"))[HF/E], anchor: "center")

  // ---------- 四周要素列表 ----------
  // 左上：认知/运动机能
  for (i, ln) in ("Perception", "Memory", "Reasoning", "Motor response").enumerate() {
    draw.content(P(22, 42 + i * 32), text(size: 9.7pt)[#ln], anchor: "west")
  }
  // 右上：人机交互/沟通/团队
  lines(962, 42, ("Human-computer", "interaction", "Communication", "Teamwork"), dy: 40)
  // 左下：解剖/生理/人体测量/生物力学
  for (i, ln) in ("Human anatomy", "Physiology", "Anthropometrics", "Biomechanics").enumerate() {
    draw.content(P(14, 428 + i * 32), text(size: 9.7pt)[#ln], anchor: "west")
  }
  // 右下：参与/合作/社会技术系统/环境
  lines(1072, 430, ("Participation", "Cooperation", "Socio-technical", "systems", "Environment"), dy: 31)
})
