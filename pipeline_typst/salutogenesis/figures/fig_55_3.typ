// =====================================================================
// 图 55.3 —— 自我调谐（self-tuning）的实践结构（CeTZ 手工重绘）
// 原图：pipeline_typst/salutogenesis/figures/fig_55_3.png（1500×894 px）
//
// 上方蓝框：正念在场、共情关切、真诚；下方蓝框：接纳、不评判、
// 无条件积极关注；中间长条：内省—敏感—反思—扩展体验—行动范围—适应应对。
// 四角浅蓝双向粗箭头连接上下框与中间长条。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15.0
#let pw = 1500
#let ph = 894
#let u = W / pw
#set page(width: W * 1cm, height: ph * u * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)

#let c-box = rgb("#4A7EBB")
#let c-edge = rgb("#2E4E8C")
#let c-arrow = rgb("#C5D6F5")

// 双向粗块箭头：沿 (x0,y0) → (x1,y1)，两端各一个三角头
#let dbl-block-arrow(x0, y0, x1, y1, tw: 34, hw: 74, hl: 42) = {
  let dx = x1 - x0
  let dy = y1 - y0
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let vx = -uy
  let vy = ux
  let b0x = x0 + ux * hl
  let b0y = y0 + uy * hl
  let b1x = x1 - ux * hl
  let b1y = y1 - uy * hl
  let pts = (
    (x0, y0),
    (b0x + vx * hw / 2, b0y + vy * hw / 2),
    (b0x + vx * tw / 2, b0y + vy * tw / 2),
    (b1x + vx * tw / 2, b1y + vy * tw / 2),
    (b1x + vx * hw / 2, b1y + vy * hw / 2),
    (x1, y1),
    (b1x - vx * hw / 2, b1y - vy * hw / 2),
    (b1x - vx * tw / 2, b1y - vy * tw / 2),
    (b0x - vx * tw / 2, b0y - vy * tw / 2),
    (b0x - vx * hw / 2, b0y - vy * hw / 2),
  )
  draw.line(
    ..pts.map(p => P(p.at(0), p.at(1))),
    close: true, fill: c-arrow,
    stroke: stroke(paint: c-edge, thickness: 1.5pt),
  )
}

#canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)

  // ---- 上方蓝框 ----
  draw.rect(P(495, 5), P(925, 195), radius: 38 * u, fill: c-box, stroke: stroke(paint: c-edge, thickness: 1.6pt))
  let white-txt(body) = text(font: ("Calibri", "Arial"), size: 11.5pt, fill: white, body)
  draw.content(P(710, 58), white-txt[正念存在], anchor: "center")
  draw.content(P(710, 96), white-txt[强烈关注], anchor: "center")
  draw.content(P(710, 134), white-txt[真实性], anchor: "center")

  // ---- 中间长条 ----
  draw.rect(P(0, 365), P(1495, 535), radius: 40 * u, fill: c-box, stroke: stroke(paint: c-edge, thickness: 1.6pt))
  draw.content(
    P(747.5, 450),
    text(font: ("Calibri", "Arial"), size: 11.5pt, fill: white)[
      introspection-sensibility-reflection-broadened experienced scope of action-adaptive coping
    ],
    anchor: "center",
  )

  // ---- 下方蓝框 ----
  draw.rect(P(495, 670), P(925, 890), radius: 38 * u, fill: c-box, stroke: stroke(paint: c-edge, thickness: 1.6pt))
  draw.content(P(710, 720), white-txt[接受], anchor: "center")
  draw.content(P(710, 758), white-txt[不评判的态度], anchor: "center")
  draw.content(P(710, 796), white-txt[无条件积极], anchor: "center")
  draw.content(P(710, 834), white-txt[尊重], anchor: "center")

  // ---- 四个浅蓝双向块状箭头 ----
  dbl-block-arrow(225, 285, 430, 100)    // 左上
  dbl-block-arrow(980, 90, 1200, 290)    // 右上
  dbl-block-arrow(225, 605, 430, 790)    // 左下
  dbl-block-arrow(980, 790, 1200, 600)   // 右下
})
