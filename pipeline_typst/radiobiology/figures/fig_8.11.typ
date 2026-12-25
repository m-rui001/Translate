// =====================================================================
// 图 8.11 —— 辐射诱导白内障（radiation-induced cataract）的累积负荷模型
// 原图：fig_8.11.png（1248×822 px）
// 纯 CeTZ 手绘：(a) 年龄相关白内障与电离辐射暴露的终生累积模式；
// (b) 未受照个体的白内障阈值与年龄/老视阶段；(c) 受照个体阈值提前。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 822
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.85pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 5.85pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 水平粗箭头（蓝色描边，淡蓝填充）
#let harrow(x1, x2, y, h, fill: rgb("#cfe0f2"), stroke: rgb("#2a4a8a")) = {
  draw.rect(P(x1, y - h / 2), P(x2 - 34, y + h / 2), fill: fill, stroke: (paint: stroke, thickness: 2pt))
  draw.line(P(x2 - 34, y - h / 2 - 12), P(x2, y), P(x2 - 34, y + h / 2 + 12), close: true, fill: fill, stroke: (paint: stroke, thickness: 2pt))
}

// 三角形负荷图
#let loadgraph(x0, y0, x1, y1, threshold_y, label_y) = {
  // 三角（浅蓝）
  draw.line(P(x0, y1), P(x0, y0), P(x1, y1), close: true, fill: rgb("#cfe0f2"), stroke: (paint: rgb("#2a4a8a"), thickness: 2pt))
  T((x0 + x1) / 2, (y0 + y1) / 2 + 20, [致白内障负荷], size: 5.85pt, fill: rgb("#cfe0f2").darken(35%))
  // 红色阈值线
  draw.line(P(x0 - 30, threshold_y), P(x1 + 40, threshold_y), stroke: (paint: rgb("#c92a2a"), thickness: 2.4pt))
  T(x1 + 48, label_y, [白内障], size: 6.5pt, fill: rgb("#c92a2a"), anchor: "west")
  T(x1 + 48, label_y + 18, [阈值], size: 6.5pt, fill: rgb("#c92a2a"), anchor: "west")
  T(x1 + 48, label_y + 36, [（单个], size: 6.5pt, fill: rgb("#c92a2a"), anchor: "west")
  T(x1 + 48, label_y + 54, [个体）], size: 6.5pt, fill: rgb("#c92a2a"), anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  T(20, 28, [*a*], size: 7.8pt)
  // 年龄刻度
  for (lab, xx) in (("0 岁", 190), ("10", 290), ("30", 430), ("40", 505), ("50", 570), ("60", 635), ("70", 700), ("80", 765)) {
    T(xx, 80, lab, size: 6.5pt)
  }
  // 大箭头框（渐变蓝）
  for k in range(20) {
    let t0 = k / 20
    let t1 = (k + 1) / 20
    let xa = 200 + t0 * 480
    let xb = 200 + t1 * 480
    let col = if t0 < 0.5 { rgb("#e0bcc8") } else { rgb("#b8cce0") }
    draw.rect(P(xa, 105), P(xb, 200), fill: col.lighten(10%), stroke: none)
  }
  // 箭头头部
  draw.line(P(680, 105), P(800, 152), P(680, 200), close: true, fill: rgb("#a8c4e0"), stroke: (paint: rgb("#2a4a8a"), thickness: 2pt))
  draw.line(P(680, 105), P(680, 200), stroke: (paint: rgb("#2a4a8a"), thickness: 2pt))
  // 箭头边框
  draw.line(P(200, 105), P(680, 105), stroke: (paint: rgb("#2a4a8a"), thickness: 2pt))
  draw.line(P(200, 200), P(680, 200), stroke: (paint: rgb("#2a4a8a"), thickness: 2pt))
  draw.line(P(200, 105), P(200, 200), stroke: (paint: rgb("#2a4a8a"), thickness: 2pt))
  T(400, 124, [（老视前期／老视期）], size: 6.17pt)
  T(400, 148, [终生环境暴露与损伤累积], size: 6.17pt, weight: "bold")
  T(400, 176, [（致白内障负荷）], size: 6.17pt, weight: "bold")
  T(860, 148, [衰老的晶状体], size: 7.15pt)

  // 右上：年龄相关白内障
  T(1018, 26, [年龄相关白内障], size: 7.15pt, weight: "bold")
  T(960, 48, [核性（29.7–51.7%）], size: 6.17pt)
  T(960, 68, [皮质性（22.9–33.8%）], size: 6.17pt)
  T(960, 88, [PSC（4.6–9.7%）], size: 6.17pt)
  // 黑色弧形箭头
  for k in range(5) {
    let pts = ()
    for i in range(14) {
      let t = i / 13
      pts.push(P(470 + t * 320, 135 - 64 * calc.sin(t * 180deg) + k * 8))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 4pt))
    draw.line(P(790, 135 - 64 + k * 8), P(766, 132 - 64 + k * 8), stroke: (paint: black, thickness: 4pt))
    draw.line(P(790, 135 - 64 + k * 8), P(772, 150 - 64 + k * 8), stroke: (paint: black, thickness: 4pt))
  }
  // 左下：电离辐射暴露
  // 黄色支架
  draw.line(P(255, 222), P(255, 256), P(390, 256), P(390, 222), stroke: (paint: rgb("#f2c94c"), thickness: 6pt))
  T(178, 310, [电离], size: 6.5pt, weight: "bold")
  T(178, 326, [辐射], size: 6.5pt, weight: "bold")
  T(178, 342, [暴露], size: 6.5pt, weight: "bold")
  // 紫色闪电
  draw.line(P(280, 274), P(262, 306), P(286, 306), P(270, 334), P(306, 292), P(282, 292), P(296, 274), close: true, fill: rgb("#9a8ac8"), stroke: rgb("#5a4a88"))
  // 红色暴露人群
  T(430, 312, [原子弹爆炸幸存者], size: 6.5pt, fill: rgb("#c92a2a"), weight: "bold")
  T(430, 330, [血管瘤患者], size: 6.5pt, fill: rgb("#c92a2a"), weight: "bold")
  T(430, 348, [事故清理人员], size: 6.5pt, fill: rgb("#c92a2a"), weight: "bold")
  // 黄色光束
  for k in range(3) {
    let pts = ()
    for i in range(14) {
      let t = i / 13
      pts.push(P(390 + t * 330, 248 + k * 14 + 50 * calc.sin(t * 90deg) + t * 30))
    }
    draw.line(..pts, stroke: (paint: rgb("#f2c02a"), thickness: 5pt))
    draw.line(P(720, 298 + k * 14), P(700, 288 + k * 14), stroke: (paint: rgb("#f2c02a"), thickness: 5pt))
    draw.line(P(720, 298 + k * 14), P(702, 308 + k * 14), stroke: (paint: rgb("#f2c02a"), thickness: 5pt))
  }
  T(880, 310, [后囊下], size: 6.5pt, weight: "bold")
  T(880, 328, [白内障], size: 6.5pt, weight: "bold")
  T(880, 346, [（PSC）], size: 6.5pt, weight: "bold")
  T(900, 372, [（皮质性与核性）], size: 5.85pt)

  // ================= (b) =================
  T(20, 400, [*b*], size: 7.8pt)
  // 负荷三角
  let x0 = 30
  let x1 = 500
  let y0 = 470
  let y1 = 628
  draw.line(P(x0, y1), P(x0, y0), P(x1, y1), close: true, fill: rgb("#cfe4f2"), stroke: (paint: rgb("#2a4a8a"), thickness: 2pt))
  T(250, 610, [致白内障负荷], size: 5.85pt, fill: white)
  // 阈值红线
  draw.line(P(10, 528), P(540, 528), stroke: (paint: rgb("#c92a2a"), thickness: 2.4pt))
  // 红圈
  draw.circle(P(330, 528), radius: 28 * u, fill: none, stroke: (paint: rgb("#c92a2a"), thickness: 3pt))
  T(370, 492, [年龄相关], size: 6.5pt)
  T(370, 510, [白内障], size: 6.5pt)
  T(560, 520, [白内障], size: 6.5pt, fill: rgb("#c92a2a"), anchor: "west")
  T(560, 538, [阈值], size: 6.5pt, fill: rgb("#c92a2a"), anchor: "west")
  T(560, 556, [（单个], size: 6.5pt, fill: rgb("#c92a2a"), anchor: "west")
  T(560, 574, [个体）], size: 6.5pt, fill: rgb("#c92a2a"), anchor: "west")
  // AGE 箭头
  harrow(10, 540, 660, 44, fill: rgb("#cfe4f2"))
  T(270, 660, [年龄], size: 7.15pt, fill: white, weight: "bold")
  // 老视条
  draw.rect(P(10, 688), P(500, 726), fill: rgb("#f2d8d8"), stroke: (paint: rgb("#2a4a8a"), thickness: 1.6pt))
  draw.rect(P(10, 688), P(330, 726), fill: rgb("#e8b8c0"), stroke: (paint: rgb("#2a4a8a"), thickness: 1.6pt))
  T(170, 708, [老视前期], size: 6.5pt, fill: white)
  T(392, 708, [老视期], size: 6.5pt, fill: rgb("#555555"))

  // ================= (c) =================
  T(628, 400, [*c*], size: 7.8pt)
  // IR 照射三角（左边界紫，右蓝）
  let cx0 = 650
  let cx1 = 1120
  let cy0 = 390
  let cy1 = 628
  draw.line(P(cx0, cy1), P(cx0, cy0), P(cx1, cy1), close: true, fill: rgb("#e8d8f0"), stroke: (paint: rgb("#2a4a8a"), thickness: 2pt))
  // 黄色区域（IR-induced）
  let ir = (P(cx0 + 8, cy0 + 12), P(cx0 + 100, cy1 - 8), P(cx0 + 330, cy1 - 8))
  draw.line(..ir, close: true, fill: rgb("#f2e0a2"), stroke: none)
  // 阈值线
  draw.line(P(630, 528), P(1240, 528), stroke: (paint: rgb("#c92a2a"), thickness: 2.4pt))
  draw.circle(P(870, 528), radius: 28 * u, fill: none, stroke: (paint: rgb("#c92a2a"), thickness: 3pt))
  T(870, 456, [辐射诱发], size: 6.5pt)
  T(870, 474, [白内障], size: 6.5pt)
  // 紫线（IR 后斜率位置）
  draw.line(P(cx0, cy1), P(cx0, cy0), stroke: (paint: rgb("#7a3a8a"), thickness: 4pt))
  // 阈值标签
  T(1150, 520, [白内障], size: 6.17pt, fill: rgb("#c92a2a"), anchor: "west")
  T(1150, 538, [阈值], size: 6.17pt, fill: rgb("#c92a2a"), anchor: "west")
  T(1150, 556, [（受照], size: 6.17pt, fill: rgb("#c92a2a"), anchor: "west")
  T(1150, 574, [个体）], size: 6.17pt, fill: rgb("#c92a2a"), anchor: "west")
  // 蓝色三角内文字
  T(830, 610, [致白内障负荷], size: 5.85pt, fill: white)
  // 电离辐射标签与闪电
  T(690, 492, [电离], size: 5.85pt, weight: "bold")
  T(690, 508, [辐射], size: 5.85pt, weight: "bold")
  T(690, 524, [暴露], size: 5.85pt, weight: "bold")
  draw.line(P(752, 530), P(738, 556), P(758, 556), P(744, 582), P(774, 548), P(754, 548), P(768, 530), close: true, fill: rgb("#9a8ac8"), stroke: rgb("#5a4a88"))
  // AGE 箭头
  harrow(630, 1160, 660, 44, fill: rgb("#cfe4f2"))
  T(890, 660, [年龄], size: 7.15pt, fill: white, weight: "bold")
  // 老视条
  draw.rect(P(630, 688), P(1120, 726), fill: rgb("#f2d8d8"), stroke: (paint: rgb("#2a4a8a"), thickness: 1.6pt))
  draw.rect(P(630, 688), P(950, 726), fill: rgb("#e8b8c0"), stroke: (paint: rgb("#2a4a8a"), thickness: 1.6pt))
  T(790, 708, [老视前期], size: 6.5pt, fill: white)
  T(1012, 708, [老视期], size: 6.5pt, fill: rgb("#555555"))
})
