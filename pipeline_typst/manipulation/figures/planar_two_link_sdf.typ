// =====================================================================
// planar_two_link_sdf —— 平面两连杆机械臂与有符号距离场示意
// 原图：pipeline_typst/manipulation/figures/planar_two_link_sdf.png（523×431 px）
// 关节 A（绿）、B（蓝）、末端 C（红），连杆 L 以圆角粗线表示，标注 q0/q1/(x,y)/SDF 点 P。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 523
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: 431 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "en")

// 圆角胶囊杆：先画粗黑线再画稍细白线，端点补圆
#let capsule(a, b, w: 34, stroke-c: black) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: stroke-c, thickness: w * u * 1cm))
  draw.circle(P(a.at(0), a.at(1)), radius: w / 2 * u * 1cm, fill: stroke-c, stroke: none)
  draw.circle(P(b.at(0), b.at(1)), radius: w / 2 * u * 1cm, fill: stroke-c, stroke: none)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: white, thickness: (w - 5) * u * 1cm))
  draw.circle(P(a.at(0), a.at(1)), radius: (w - 5) / 2 * u * 1cm, fill: white, stroke: none)
  draw.circle(P(b.at(0), b.at(1)), radius: (w - 5) / 2 * u * 1cm, fill: white, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(523, 431), fill: white, stroke: none)

  // 底座与地面斜线
  draw.rect(P(80, 382), P(140, 415), stroke: 2pt, fill: white)
  for k in range(5) {
    let x0 = 75 + 18 * k
    draw.line(P(x0, 425), P(x0 + 12, 415), stroke: 1.6pt)
  }
  draw.line(P(75, 415), P(150, 415), stroke: 2pt)

  // 两个连杆（A→B→C）
  let A = (107, 373)
  let B = (345, 247)
  let C = (485, 22)
  // 中心虚线
  draw.line(P(A.at(0), A.at(1)), P(B.at(0), B.at(1)), stroke: (paint: rgb("#888888"), thickness: 1.4pt, dash: "dashed"))
  draw.line(P(B.at(0), B.at(1)), P(C.at(0), C.at(1)), stroke: (paint: rgb("#888888"), thickness: 1.4pt, dash: "dashed"))
  capsule(A, B)
  capsule(B, C)

  // 关节 A（绿色）及角度/轴
  draw.circle(P(A.at(0), A.at(1)), radius: 15 * u * 1cm, fill: rgb("#008000"), stroke: none)
  draw.line(P(107, 373), P(107, 242), stroke: 1.8pt)
  draw.line(P(107, 242), P(99, 258), stroke: 1.8pt)
  draw.line(P(107, 242), P(115, 258), stroke: 1.8pt)
  draw.line(P(107, 373), P(247, 373), stroke: 1.8pt)
  draw.line(P(247, 373), P(231, 365), stroke: 1.8pt)
  draw.line(P(247, 373), P(231, 381), stroke: 1.8pt)
  draw.content(P(84, 405), text(size: 12pt, fill: rgb("#008000"), style: "italic")[A], anchor: "center")
  // q0 弧
  let q0 = range(13).map(i => {
    let a = -32deg * i / 12
    P(107 + 55 * calc.cos(a), 373 + 55 * calc.sin(a))
  })
  draw.line(..q0, stroke: 1.8pt)
  draw.line(P(154, 340), P(152, 337), stroke: 2pt)
  draw.content(P(238, 346), $q_0$, anchor: "center")

  // 关节 B（蓝色）与 q1 弧
  draw.circle(P(B.at(0), B.at(1)), radius: 15 * u * 1cm, fill: rgb("#0090d0"), stroke: none)
  draw.content(P(360, 277), text(size: 12pt, fill: rgb("#0070c0"), style: "italic")[B], anchor: "center")
  draw.line(P(B.at(0), B.at(1)), P(492, 181), stroke: (paint: rgb("#888888"), thickness: 1.2pt, dash: "dashed"))
  let q1 = range(13).map(i => {
    // 从连杆1延长线方向 (-33°) 转到连杆2方向 (-61°)
    let a = (-33 - 28 * i / 12) * 1deg
    P(345 + 62 * calc.cos(a), 247 + 62 * calc.sin(a))
  })
  draw.line(..q1, stroke: 1.8pt)
  draw.content(P(452, 158), $q_1$, anchor: "center")

  // L 双箭头标注
  draw.line(P(92, 326), P(318, 208), stroke: 1.8pt)
  draw.line(P(92, 326), P(107, 332), stroke: 1.8pt)
  draw.line(P(92, 326), P(96, 311), stroke: 1.8pt)
  draw.line(P(318, 208), P(303, 202), stroke: 1.8pt)
  draw.line(P(318, 208), P(314, 223), stroke: 1.8pt)
  draw.content(P(195, 248), $L$, anchor: "center")

  // SDF 点 P 与符号
  draw.circle(P(140, 86), radius: 5 * u * 1cm, fill: black, stroke: none)
  draw.content(P(70, 68), $attach(x, tl: W, bl: p), attach(y, tl: W, bl: p)$ + $)$, anchor: "center")

  // 末端 C 与坐标
  draw.circle(P(C.at(0), C.at(1)), radius: 15 * u * 1cm, fill: rgb("#e00000"), stroke: none)
  draw.content(P(400, 24), $(x, y)$, anchor: "center")
  draw.content(P(504, 24), text(size: 12pt, fill: red, style: "italic")[C], anchor: "center")
})
