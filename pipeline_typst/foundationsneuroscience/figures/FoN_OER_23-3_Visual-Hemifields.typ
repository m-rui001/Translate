// ============================================================
//  图：视觉半视野（FoN_OER_23-3_Visual-Hemifields，1281x~601）
//  左：左半视野（橙色）投射到双眼的鼻侧/颞侧视网膜；
//  右：右半视野（紫色）投射到另一侧视网膜。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 601 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 视野：外轮廓 + 半侧彩色 + 中央垂直分界
#let half-field(cx, cy, col, is-left: true) = {
  draw.circle(P(cx, cy), radius: (250 * u, 105 * u), fill: white, stroke: 1.6pt + black)
  draw.circle(P(cx + (if is-left { 120 } else { -120 }) * 1, cy), radius: (190 * u, 100 * u), fill: white, stroke: 1.6pt + black)
  // 彩色半侧（用矩形裁剪近似：画在左半/右半）
  if is-left {
    draw.rect(P(cx - 245, cy - 100), P(cx, cy + 100), fill: col.transparentize(20%), stroke: none)
  } else {
    draw.rect(P(cx, cy - 100), P(cx + 245, cy + 100), fill: col.transparentize(20%), stroke: none)
  }
  // 白色月牙（对侧未覆盖区）
  draw.circle(P(cx + (if is-left { 175 } else { -175 }), cy), radius: (150 * u, 85 * u), fill: white, stroke: none)
  // 重描
  draw.circle(P(cx, cy), radius: (250 * u, 105 * u), fill: none, stroke: 2.2pt + black)
  // 中央垂直分界线
  draw.line(P(cx, cy - 105), P(cx, cy + 105), stroke: 2.2pt + black)
}
// 眼睛（双色弧：鼻侧与颞侧）
#let eye-2col(cx, cy, left-col, right-col) = {
  draw.circle(P(cx, cy), radius: 46 * u, fill: white, stroke: 1.4pt + black)
  // 左半弧（180°-270°）和右半弧（270°-360°）
  draw.arc(P(cx, cy), start: 180deg, stop: 270deg, radius: 46 * u, stroke: 9pt + left-col)
  draw.arc(P(cx, cy), start: 270deg, stop: 360deg, radius: 46 * u, stroke: 9pt + right-col)
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 601), fill: white, stroke: none)

  let OR = rgb("#f0a050")
  let BL = rgb("#3f7fc0")

  // ---------- 左：左半视野（橙色） ----------
  T(P(300, 35), [左半视野], size: 11pt)
  half-field(300, 190, OR, is-left: true)
  eye-2col(260, 480, BL, OR)
  eye-2col(480, 480, BL, OR)
  T(P(185, 430), [L], size: 11pt)
  T(P(505, 430), [R], size: 11pt)
  // 标签：鼻侧/颞侧视网膜
  ARR(P(330, 560), P(300, 530), stroke: 1.2pt + black, scale: 0.45)
  T(P(345, 570), [鼻], size: 10pt, anchor: "start")
  T(P(345, 598), [视网膜], size: 10pt, anchor: "start")
  ARR(P(540, 560), P(500, 530), stroke: 1.2pt + black, scale: 0.45)
  T(P(555, 570), [颞], size: 10pt, anchor: "start")
  T(P(555, 598), [视网膜], size: 10pt, anchor: "start")
  // 投影连线
  draw.line(P(240, 285), P(255, 440), stroke: 1.4pt + black)
  draw.line(P(300, 290), P(450, 445), stroke: 1.4pt + black)

  // ---------- 右：右半视野（蓝紫） ----------
  T(P(900, 35), [右半视野], size: 11pt)
  half-field(900, 190, rgb("#8a8ad0"), is-left: false)
  eye-2col(830, 480, BL, OR)
  eye-2col(1050, 480, BL, OR)
  T(P(755, 430), [L], size: 11pt)
  T(P(1075, 430), [R], size: 11pt)
  ARR(P(820, 560), P(855, 530), stroke: 1.2pt + black, scale: 0.45)
  T(P(700, 570), [颞], size: 10pt, anchor: "end")
  T(P(700, 598), [视网膜], size: 10pt, anchor: "end")
  ARR(P(1010, 560), P(1045, 530), stroke: 1.2pt + black, scale: 0.45)
  T(P(1025, 570), [鼻], size: 10pt, anchor: "start")
  T(P(1025, 598), [视网膜], size: 10pt, anchor: "start")
  draw.line(P(960, 285), P(860, 440), stroke: 1.4pt + black)
  draw.line(P(900, 290), P(1045, 445), stroke: 1.4pt + black)
})
