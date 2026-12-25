// ============================================================
// 练习题图(p143 第 1 题)-- 体验形成环形概念模型
// 中心深色圆 Expectations(期望),上方深色圆 Anticipation(预期)有粗箭头向下;
// 下方灰色半环带 + 黑色粗弧带(双箭头)表示 Emotional Attachment /
// Functional Dependency / Familiarity 三条路径;周围标注 Identification、
// Incorporation、Orientation、Experience → Judgement 及外围分类词。
// 原图:figures/fig_ex_p143_1.png(815×897 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 815
#let H = 897
#let wcm = 12
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1f1f1f")
#let dark = rgb("#1f1f1f")
#let light = rgb("#e4e4e4")
#let serif = ("Times New Roman", "Liberation Serif", "Noto Serif SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: serif, lang: "en", size: 9pt)

// 极坐标(视觉角度: 0°=右, 90°=上)
#let pol(cx, cy, r, a) = (cx + r * calc.cos(a * 1deg), cy - r * calc.sin(a * 1deg))
// 环形扇形(角度 a0→a1 逆时针/按视觉坐标, 由 a0 到 a1)
#let band(cx, cy, r0, r1, a0, a1, fill: light, th: 1.2pt, paint: ink) = {
  let n = 48
  let pts = ()
  for i in range(0, n + 1) {
    let a = a0 + (a1 - a0) * i / n
    pts.push(pol(cx, cy, r1, a))
  }
  for i in range(0, n + 1) {
    let a = a1 + (a0 - a1) * i / n
    pts.push(pol(cx, cy, r0, a))
  }
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: (paint: paint, thickness: th), close: true)
}
// 沿指定角度的文字
#let arctext(cx, cy, r, a, ang, body, size: 11pt, fill: ink, bold: false) = {
  let (x, y) = pol(cx, cy, r, a)
  draw.content(P(x, y), anchor: "center", angle: ang * 1deg,
    text(size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body))
}
// 大箭头(在角度 a 处沿切线方向, tip 位于半径 r 处)
#let arrowhead(cx, cy, r, a, dir: 1, size: 40, fill: dark) = {
  let tip = pol(cx, cy, r, a)
  // 切线方向(视觉): 增大角度方向
  let tx = -calc.sin(a * 1deg) * dir
  let ty = -calc.cos(a * 1deg) * dir
  let nx = calc.cos(a * 1deg)
  let ny = -calc.sin(a * 1deg)
  let base = (tip.at(0) - tx * size, tip.at(1) - ty * size)
  let p1 = (base.at(0) + nx * size * 0.62, base.at(1) + ny * size * 0.62)
  let p2 = (base.at(0) - nx * size * 0.62, base.at(1) - ny * size * 0.62)
  draw.line(P(..tip), P(..p1), P(..p2), fill: fill, stroke: none, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 408
  let cy = 478

  // ================= 外圈灰色半环带 =================
  // 从 137° 顺时针经过下方到 43°(即 137° → -317°)
  band(cx, cy, 332, 405, 137, 403, fill: light, th: 1.3pt, paint: ink)
  // 环带上的径向分隔线
  for a in (137, 172, 200, 320, 350, 403) {
    let p1 = pol(cx, cy, 332, a)
    let p2 = pol(cx, cy, 405, a)
    draw.line(P(..p1), P(..p2), stroke: (paint: ink, thickness: 1.1pt))
  }

  // ================= 黑色粗弧带(下半环) =================
  // 左段(从下到上)、底部、右段
  band(cx, cy, 300, 334, 218, 145, fill: dark, th: 0pt, paint: dark)
  band(cx, cy, 300, 334, 216, 320, fill: dark, th: 0pt, paint: dark)
  band(cx, cy, 300, 334, 322, 40, fill: dark, th: 0pt, paint: dark)
  // 箭头(四个): 左上(沿切线向上/右)、左下、右下、右上
  arrowhead(cx, cy, 334, 147, dir: -1, size: 52)
  arrowhead(cx, cy, 334, 219, dir: 1, size: 52)
  arrowhead(cx, cy, 334, 318, dir: -1, size: 52)
  arrowhead(cx, cy, 334, 39, dir: 1, size: 52)

  // ================= 中心与顶部圆 =================
  draw.circle(P(cx, 128), radius: 124 * u, fill: dark, stroke: none)
  draw.content(P(cx, 128), anchor: "center",
    text(size: 21pt, fill: white, weight: "bold")[Anticipation])
  draw.circle(P(cx, cy), radius: 128 * u, fill: dark, stroke: none)
  draw.content(P(cx, cy), anchor: "center",
    text(size: 21pt, fill: white, weight: "bold")[Expectations])
  // 向下粗箭头(顶部圆 → 中心圆)
  draw.line(P(cx, 256), P(cx, 306), stroke: (paint: dark, thickness: 7pt))
  draw.line(P(cx - 17, 300), P(cx, 344), P(cx + 17, 300), fill: dark, stroke: none, close: true)

  // ================= 细连接线 =================
  // 中心圆到环带的两条斜线(左下、右下)
  draw.line(P(..pol(cx, cy, 128, 228)), P(..pol(cx, cy, 332, 224)),
    stroke: (paint: ink, thickness: 1.6pt))
  draw.line(P(..pol(cx, cy, 128, 312)), P(..pol(cx, cy, 332, 318)),
    stroke: (paint: ink, thickness: 1.6pt))
  // 中心圆到右上环带的两条细线(Experience → Judgement)
  draw.line(P(..pol(cx, cy, 128, 47)), P(..pol(cx, cy, 332, 43)),
    stroke: (paint: ink, thickness: 1.5pt))
  draw.line(P(..pol(cx, cy, 362, 45)), P(..pol(cx, cy, 405, 42)),
    stroke: (paint: ink, thickness: 1.5pt))

  // ================= 环带上的白色粗体文字 =================
  arctext(cx, cy, 317, 185, -90, [Emotional Attachment], size: 8.4pt, fill: white, bold: true)
  arctext(cx, cy, 317, 269, 2, [Functional Dependency], size: 8.4pt, fill: white, bold: true)
  arctext(cx, cy, 317, 354, 88, [Familiarity], size: 8.4pt, fill: white, bold: true)

  // ================= 内部文字 =================
  arctext(cx, cy, 232, 199, -70, [Identification], size: 10.5pt, bold: true)
  arctext(cx, cy, 228, 269, 2, [Incorporation], size: 10.5pt, bold: true)
  arctext(cx, cy, 236, 346, 76, [Orientation], size: 10.5pt, bold: true)

  // ================= 外圈文字 =================
  arctext(cx, cy, 370, 163, -90, [Social], size: 9pt)
  arctext(cx, cy, 370, 144, -90, [personal], size: 9pt)
  arctext(cx, cy, 374, 236, 26, [Long-term Usability], size: 9pt)
  arctext(cx, cy, 374, 306, -28, [Usefulness], size: 9pt)
  arctext(cx, cy, 374, 21, 68, [Stimulation], size: 9pt)
  arctext(cx, cy, 372, 8, 80, [Learnability], size: 9pt)

  // 右上斜线两侧的斜排文字
  draw.content(P(581, 302), anchor: "center", angle: 42deg,
    text(size: 9.5pt, fill: ink)[Experience])
  draw.content(P(738, 184), anchor: "center", angle: 42deg,
    text(size: 9.5pt, fill: ink)[Judgement])
  // 线上的小箭头
  let a1 = pol(cx, cy, 300, 45)
  let a2 = pol(cx, cy, 336, 44)
  draw.line(P(..a1), P(..a2), stroke: (paint: ink, thickness: 2.2pt))
  draw.line(P(a2.at(0) - 12, a2.at(1) + 4), P(..a2), P(a2.at(0) + 4, a2.at(1) + 12),
    stroke: (paint: ink, thickness: 2.2pt))
  let b1 = pol(cx, cy, 368, 44)
  let b2 = pol(cx, cy, 425, 41)
  draw.line(P(..b1), P(..b2), stroke: (paint: ink, thickness: 2.2pt))
  draw.line(P(b2.at(0) - 12, b2.at(1) + 4), P(..b2), P(b2.at(0) + 4, b2.at(1) + 12),
    stroke: (paint: ink, thickness: 2.2pt))
}, length: 1cm)
