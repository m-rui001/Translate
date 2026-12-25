// =====================================================================
// 图 17.4 —— 患者最常被夹困的区域（医院病床示意）
// 原图：fig17.4.png（1249×508 px）
// 区域 1：床头板/床尾板与床垫之间；2：床栏下；3：床栏与床垫之间；
// 4：床栏端部下；5：两床栏之间；6：床栏端部与床头板/床尾板边缘之间；
// 7：床栏内。红色标签：Footboard / Rail / Mattress / Headboard。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let PW = 1249
#let PH = 508
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let c-blue = rgb("#4b70b5")   // 床体蓝
#let c-yel = rgb("#fecd0e")    // 床栏黄
#let c-red = rgb("#bb1816")    // 部件标签红
#let s-blue = (paint: c-blue, thickness: 1.25pt)
#let s-yel = (paint: c-yel, thickness: 1.35pt)

// 圆角矩形路径（用四段弧 + 直线手动组合，便于控制圆角）
#let rrect(x1, y1, x2, y2, r, stroke) = {
  draw.line(P(x1 + r, y1), P(x2 - r, y1), stroke: stroke)
  draw.line(P(x1 + r, y2), P(x2 - r, y2), stroke: stroke)
  draw.line(P(x1, y1 + r), P(x1, y2 - r), stroke: stroke)
  draw.line(P(x2, y1 + r), P(x2, y2 - r), stroke: stroke)
  // CeTZ 中 arc 的 position 是弧的起点（不是圆心）
  draw.arc(P(x2, y1 + r), start: 0deg, stop: 90deg, radius: r * u, stroke: stroke)
  draw.arc(P(x1 + r, y1), start: 90deg, stop: 180deg, radius: r * u, stroke: stroke)
  draw.arc(P(x1, y2 - r), start: 180deg, stop: 270deg, radius: r * u, stroke: stroke)
  draw.arc(P(x2 - r, y2), start: 270deg, stop: 360deg, radius: r * u, stroke: stroke)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 床头板（右侧，斜面板） ----------
  draw.line(P(1045, 8), P(1238, 128), P(1238, 370), P(1045, 370), close: true, stroke: s-blue)
  draw.line(P(1059, 20), P(1222, 142), P(1222, 370), stroke: s-blue)
  // 床头板底座（两条水平线 + 左端封口）
  draw.line(P(1125, 353), P(1125, 376), stroke: s-blue)
  draw.line(P(1125, 363), P(1238, 363), stroke: s-blue)
  draw.line(P(1125, 376), P(1238, 376), stroke: s-blue)

  // ---------- 床尾板（左侧，斜面板） ----------
  draw.line(P(10, 35), P(132, 166), P(132, 438), P(10, 308), close: true, stroke: s-blue)
  draw.line(P(22, 52), P(120, 168), P(120, 420), P(22, 303), close: true, stroke: s-blue)

  // ---------- 床架横梁与床腿 ----------
  draw.line(P(132, 353), P(1126, 353), stroke: s-blue)
  draw.line(P(132, 387), P(1126, 387), stroke: s-blue)
  draw.line(P(132, 353), P(132, 387), stroke: s-blue)
  draw.line(P(1126, 353), P(1126, 387), stroke: s-blue)
  // 四条床腿与斜撑
  draw.line(P(302, 387), P(302, 452), stroke: s-blue)
  draw.line(P(379, 387), P(379, 464), stroke: s-blue)
  draw.line(P(934, 387), P(934, 452), stroke: s-blue)
  draw.line(P(1011, 387), P(1011, 468), stroke: s-blue)
  draw.line(P(302, 393), P(379, 415), stroke: s-blue)
  draw.line(P(934, 393), P(1011, 415), stroke: s-blue)
  // 四个脚轮（圆环）
  let wheel(cx, cy, ro, ri) = {
    draw.circle(P(cx, cy), radius: ro * u, fill: c-blue, stroke: none)
    draw.circle(P(cx, cy), radius: ri * u, fill: white, stroke: none)
  }
  wheel(303, 455, 28, 13)
  wheel(380, 468, 28, 13)
  wheel(915, 455, 28, 13)
  wheel(995, 470, 29, 13)

  // ---------- 床垫 ----------
  rrect(156, 254, 1095, 353, 20, s-blue)
  draw.content(P(686, 306), text(fill: c-red, size: 8.7pt)[Mattress], anchor: "center")

  // ---------- 床栏支撑杆（粗蓝条，带折角插入床垫） ----------
  let support(x0, x1) = {
    draw.line(P(x0, 219), P(x0, 245), P(x1, 265), P(x1, 353), stroke: (paint: c-blue, thickness: 3.4pt), join: "round")
  }
  support(305, 315)
  support(475, 485)
  support(770, 784)
  support(940, 954)

  // ---------- 左右床栏（黄色圆角框 + 竖向分隔） ----------
  let rail(x1, x2, splits) = {
    // 外框
    draw.line(P(x1 + 28, 128), P(x2 - 28, 128), stroke: s-yel)
    draw.line(P(x1 + 28, 219), P(x2 - 28, 219), stroke: s-yel)
    draw.line(P(x1, 156), P(x1, 191), stroke: s-yel)
    draw.line(P(x2, 156), P(x2, 191), stroke: s-yel)
    draw.arc(P(x2, 156), start: 0deg, stop: 90deg, radius: 28 * u, stroke: s-yel)
    draw.arc(P(x1 + 28, 128), start: 90deg, stop: 180deg, radius: 28 * u, stroke: s-yel)
    draw.arc(P(x1, 191), start: 180deg, stop: 270deg, radius: 28 * u, stroke: s-yel)
    draw.arc(P(x2 - 28, 219), start: 270deg, stop: 360deg, radius: 28 * u, stroke: s-yel)
    // 内部分隔竖线
    for x in splits {
      draw.line(P(x, 128), P(x, 219), stroke: s-yel)
    }
  }
  rail(204, 547, (260, 376, 491))
  rail(685, 1004, (735, 843, 950))

  // ---------- 夹困区域标注 ----------
  // 3：床栏与床垫之间——黑色椭圆圈出左侧支撑杆折角处
  draw.circle(P(462, 267), radius: (15 * u, 23 * u), stroke: (paint: black, thickness: 1.1pt), fill: none)
  draw.content(P(530, 286), text(size: 8.5pt)[3], anchor: "center")

  // 1：床头板与床垫之间——黑色虚线弧
  draw.bezier(
    P(1087, 250), P(1168, 352), P(1185, 262), P(1200, 330),
    stroke: (paint: black, thickness: 1pt, dash: "dashed"),
  )
  draw.content(P(1125, 300), text(size: 8.5pt)[1], anchor: "center")

  // 其他区域编号
  draw.content(P(372, 243), text(size: 8.5pt)[2], anchor: "center")
  draw.content(P(732, 243), text(size: 8.5pt)[4], anchor: "center")
  draw.content(P(615, 172), text(size: 8.5pt)[5], anchor: "center")
  draw.content(P(1018, 160), text(size: 8.5pt)[6], anchor: "center")
  draw.content(P(310, 168), text(size: 8.5pt)[7], anchor: "center")

  // ---------- 红色部件标签 ----------
  draw.content(P(348, 94), text(fill: c-red, size: 9.2pt)[Rail], anchor: "center")
  // Footboard / Headboard 沿板面斜向排布（y 向下坐标系，rotate 角度为顺时针）
  draw.content(P(86, 82), rotate(31deg, reflow: true, text(fill: c-red, size: 9.0pt)[Footboard]), anchor: "center")
  draw.content(P(1158, 76), rotate(30deg, reflow: true, text(fill: c-red, size: 9.0pt)[Headboard]), anchor: "center")
})
