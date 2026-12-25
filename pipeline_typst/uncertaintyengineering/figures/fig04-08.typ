// =====================================================================
// 图 4.8 —— 从毛坯到内孔/螺纹的加工流程（带刀具照片示意）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-08.png（997×460 px）
// 毛坯 → 钻孔（麻花钻）→ 预钻孔截面 → 铰孔（铰刀）→ 铰后孔
//                                           └ 攻螺纹（丝锥）→ 螺纹孔
// 刀具照片以灰阶矢量示意近似，位置、箭头、截面剖面线与文字按原图对应。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm, height: 460 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-dark = rgb("#555555")
#let c-mid = rgb("#9a9a9a")
#let c-light = rgb("#cfcfcf")

// 区域斜剖面线（斜率 +1），裁剪在矩形 [x0,x1]×[y0,y1] 内
#let hatch(x0, x1, y0, y1, step: 13) = {
  let c = x0 - y1
  while c <= x1 - y0 {
    let xa = calc.max(x0, y0 + c)
    let xb = calc.min(x1, y1 + c)
    if xb > xa {
      draw.line(P(xa, xa - c), P(xb, xb - c), stroke: 0.9pt + c-ink)
    }
    c += step
  }
}

// 带孔的剖面块：孔为白色矩形（底端可带锥尖），四周填剖面线
#let section-block(x0, x1, y0, y1, hx0, hx1, hy, cone: 0, thread: false) = {
  // 白色孔
  draw.rect(P(hx0, y0), P(hx1, hy), fill: white, stroke: none)
  // 左右剖面块
  hatch(x0, hx0, y0, y1)
  hatch(hx1, x1, y0, y1)
  // 孔下方剖面块
  if cone > 0 {
    // 先给整个底部铺剖面线，再用白色锥形覆盖孔内区域
    hatch(x0, x1, hy, y1)
    draw.line(..((hx0, hy), ((hx0 + hx1) / 2, hy + cone), (hx1, hy)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: none)
  } else {
    hatch(x0, x1, hy, y1)
  }
  // 外框
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 1.1pt + c-ink, fill: none)
  // 孔壁
  draw.line(P(hx0, y0), P(hx0, hy), stroke: 1.1pt + c-ink)
  draw.line(P(hx1, y0), P(hx1, hy), stroke: 1.1pt + c-ink)
  if cone > 0 {
    draw.line(P(hx0, hy), P(hx1, hy), stroke: 1.0pt + c-ink)
    draw.line(P(hx0, hy), P((hx0 + hx1) / 2, hy + cone), P(hx1, hy), stroke: 1.1pt + c-ink)
  } else {
    draw.line(P(hx0, hy), P(hx1, hy), stroke: 1.1pt + c-ink)
  }
  if thread {
    // 内螺纹示意：孔内两条细竖线 + 底部退刀纹
    draw.line(P(hx0 + 6, y0), P(hx0 + 6, hy - 8), stroke: 0.8pt + c-dark)
    draw.line(P(hx1 - 6, y0), P(hx1 - 6, hy - 8), stroke: 0.8pt + c-dark)
    draw.line(P(hx0, hy - 8), P(hx1, hy - 8), stroke: 0.8pt + c-dark)
  }
}

// 点划线中心线
#let centerline(x, y0, y1) = {
  draw.line(
    P(x, y0), P(x, y1),
    stroke: (paint: c-ink, thickness: 0.9pt, dash: (14pt, 4pt, 2pt, 4pt)),
  )
}

// 流程箭头外框：左端 x0，矩形段到 xr，尖端 (xt, ymid)，上下半高 hh
#let block-arrow(x0, xr, xt, ymid, hh) = {
  let pts = ((x0, ymid - hh), (xr, ymid - hh), (xt, ymid), (xr, ymid + hh), (x0, ymid + hh))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.0pt + c-ink)
}

#canvas({
  draw.rect(P(0, 0), P(997, 460), fill: white, stroke: none)

  // ======================= 1. 毛坯 =======================
  draw.rect(P(12, 152), P(118, 332), fill: white, stroke: 1.2pt + c-ink)
  centerline(65, 128, 352)
  draw.content(P(68, 128), text(size: 12pt)[毛坯], anchor: "center")

  // ======================= 2. 钻孔 =======================
  block-arrow(156, 285, 355, 240, 38)
  draw.content(P(223, 140), text(size: 12pt)[钻孔], anchor: "center")
  // 麻花钻示意（灰色杆体 + 螺旋槽）
  draw.line(..((166, 222), (255, 214), (276, 228), (280, 240), (276, 252), (255, 264), (166, 256)).map(p => P(p.at(0), p.at(1))), close: true, fill: c-mid, stroke: 0.8pt + c-dark)
  for k in range(4) {
    let xs = 180 + k * 26
    draw.line(P(xs, 220 + k * 1.5), P(xs + 18, 258 - k * 1.5), stroke: 2.2pt + c-light)
  }
  draw.line(P(258, 222), P(278, 240), stroke: 1.4pt + c-dark)
  draw.line(P(258, 258), P(278, 240), stroke: 1.4pt + c-dark)

  // ======================= 3. 预钻孔截面 =======================
  section-block(382, 487, 155, 335, 411, 459, 292, cone: 18)
  centerline(435, 120, 345)
  draw.content(P(433, 98), text(size: 12pt)[预钻], anchor: "center")
  draw.content(P(433, 130), text(size: 12pt)[孔], anchor: "center")

  // ======================= 4. 铰孔 =======================
  block-arrow(553, 682, 755, 166, 35)
  draw.content(P(612, 112), text(size: 12pt)[铰孔], anchor: "center")
  // 铰刀示意
  draw.rect(P(560, 152), P(672, 178), fill: c-light, stroke: 0.8pt + c-mid)
  draw.rect(P(640, 149), P(682, 181), fill: c-mid, stroke: 0.8pt + c-dark)
  for k in range(3) {
    draw.line(P(646 + k * 10, 150), P(646 + k * 10, 180), stroke: 1.3pt + c-dark)
  }
  draw.line(P(562, 158), P(640, 158), stroke: 1.0pt + c-light)
  draw.line(P(562, 171), P(640, 171), stroke: 1.0pt + c-light)
  // 铰后孔截面
  section-block(782, 888, 66, 246, 810, 860, 204, cone: 20)
  centerline(835, 40, 258)
  draw.content(P(900, 158), text(size: 11pt, style: "italic")[铰孔], anchor: "west")
  draw.content(P(900, 196), text(size: 11.5pt)[孔], anchor: "west")

  // ======================= 5. 攻螺纹 =======================
  block-arrow(553, 682, 755, 329, 35)
  draw.content(P(600, 280), text(size: 12pt)[攻螺纹], anchor: "center")
  // 丝锥示意（带螺纹牙的灰杆）
  draw.line(..((562, 318), (660, 314), (682, 329), (660, 344), (562, 340)).map(p => P(p.at(0), p.at(1))), close: true, fill: c-mid, stroke: 0.8pt + c-dark)
  for k in range(9) {
    let xs = 570 + k * 11
    draw.line(P(xs, 316), P(xs + 5, 342), stroke: 1.3pt + c-dark)
  }
  draw.line(P(566, 322), P(672, 322), stroke: 1.4pt + c-light)
  // 螺纹孔截面
  section-block(782, 888, 268, 448, 810, 860, 420, cone: 20, thread: true)
  centerline(835, 258, 458)
  draw.content(P(900, 350), text(size: 11.5pt)[螺纹], anchor: "west")
})
