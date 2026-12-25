// =====================================================================
// 图 5.4 —— 膨胀的三角形：不安全照护如何突破其边界
// 原图：fig5.4.png（694×509 px）
// 外层大三角形与内层嵌套小三角形；蓝色圆（Unsafe Care）膨胀越过边界；
// 背景 HARM 大字；三边标注：Staff unaware of risks / Complex high volume
// setting / Punitive culture。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let PW = 694
#let PH = 509
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 12pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 外层大三角形（浅蓝底） ----------
  draw.line(P(346, 12), P(12, 490), P(682, 490), close: true, fill: rgb("#eaf2f9"), stroke: (paint: black, thickness: 1.3pt))

  // ---------- 蓝色圆（Unsafe Care，膨胀并超出内三角形） ----------
  // 用外三角形裁切，使圆被限制在大三角内（底部贴近）
  draw.clip({ draw.line(P(346, 12), P(12, 490), P(682, 490), close: true, fill: white, stroke: none) }, {
    draw.circle(P(346, 355), radius: 200 * u, fill: rgb("#7fa9d6"), stroke: (paint: rgb("#5a85b8"), thickness: 2pt))
  }, mode: "inside")

  // ---------- 内层嵌套三角形 ----------
  draw.line(P(346, 120), P(115, 445), P(580, 445), close: true, fill: none, stroke: (paint: black, thickness: 1.5pt))

  // ---------- HARM 大字（灰色带阴影） ----------
  draw.content(P(350, 154), text(size: 46pt, weight: "bold", fill: rgb("#b4b4b4"))[HARM], anchor: "center")
  draw.content(P(346, 150), text(size: 46pt, weight: "bold", fill: rgb("#8f8f8f"))[HARM], anchor: "center")

  // ---------- 文字标注 ----------
  draw.content(P(346, 345), text(size: 13pt)[Unsafe Care], anchor: "center")
  draw.content(P(170, 300), rotate(-66deg, reflow: true, text(size: 12pt)[Staff unaware of risks]), anchor: "center")
  draw.content(P(525, 295), rotate(60deg, reflow: true, text(size: 12pt)[Complex high volume setting]), anchor: "center")
  draw.content(P(346, 474), text(size: 13pt)[Punitive culture], anchor: "center")
})
