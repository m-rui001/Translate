// =====================================================================
// 图 5.15 —— 变更管理环：企业资源、变更过程阶段与客户
// 原图：figures/fig05-15.png（1012×623）
// 说明：极坐标环图。外环为企业资源（3 段弧形，右侧留缺口），
//       中环为 9 个变更阶段扇区，中心为客户。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1012
#let H = 623
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7pt, anchor: "center", fill: black, rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)

// 极坐标 → 像素坐标（y 向下；角度逆时针为正，0 指向右）
#let cx = 323
#let cy = 312
#let pol(r, a) = (cx + r * calc.cos(a * 1deg), cy - r * calc.sin(a * 1deg))
// 环形扇区多边形
#let sector(r0, r1, a0, a1, fill, n: 8) = {
  let pts = ()
  for i in range(n + 1) {
    pts.push(P(..pol(r1, a0 + (a1 - a0) * i / n)))
  }
  for i in range(n + 1) {
    let k = n - i
    pts.push(P(..pol(r0, a0 + (a1 - a0) * k / n)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

#let g-dark = rgb("#9a9a9a")
#let g-mid = rgb("#cccccc")
#let g-pale = rgb("#efefef")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 外环：企业资源（3 段弧形）----------
  sector(278, 326, 12, 76, g-dark, n: 10)
  sector(278, 326, 282, 344, g-dark, n: 8)
  sector(278, 326, 104, 252, g-dark, n: 16)
  // 外弧文字
  txt(455, 46, [人力资源], size: 9pt, fill: white, rot: -38deg)
  txt(36, 310, [管理与组织], size: 8.5pt, fill: white, rot: 87deg)
  txt(455, 565, [方法与辅助工具], size: 9pt, fill: white, rot: 38deg)

  // ---------- 中环：9 个阶段扇区 ----------
  let stages = (
    (120, [变更], [评审]), (78, [偏差], [分析]), (38, [编写], [请求]),
    (-12, [评估], [请求]), (-56, [应用], [决策]), (-100, [发现], [解决方案]),
    (-143, [评估], [解决方案]), (180, [变更], [决策]), (147, [变更], [实施]),
  )
  for (ang, l1, l2) in stages {
    sector(118, 232, ang - 18, ang + 18, g-mid, n: 6)
    let c = pol(176, ang)
    let rot = if ang > 90 and ang < 270 { 0deg } else if ang < 0 { if ang < -125 { 0deg } else { -ang * 1deg } } else if ang > 60 { 0deg } else { -ang * 1deg }
    txt(c.at(0), c.at(1) - 12, l1, size: 8pt, rot: rot)
    txt(c.at(0), c.at(1) + 12, l2, size: 8pt, rot: rot)
  }
  // 顶部两个楔形的分隔缝
  draw.line(P(305, 52), P(318, 118), stroke: st(2pt, white))
  draw.line(P(342, 50), P(332, 118), stroke: st(2pt, white))

  // ---------- 中心：客户 ----------
  draw.circle(P(cx, cy), radius: 108 * u, fill: rgb("#f4f4f4"), stroke: st(6pt, rgb("#ececec")))
  draw.circle(P(cx, cy), radius: 90 * u, fill: g-pale, stroke: none)
  txt(cx, cy, [客户], size: 11pt)

  // ---------- 右侧图例 ----------
  draw.rect(P(638, 506), P(692, 520), fill: g-dark, stroke: none)
  txt(745, 520, [企业资源], size: 9pt, anchor: "west")
  draw.rect(P(638, 545), P(692, 559), fill: g-mid, stroke: none)
  txt(745, 558, [变更过程的阶段], size: 9pt, anchor: "west")
  draw.rect(P(638, 588), P(692, 602), fill: g-pale, stroke: none)
  txt(745, 600, [客户], size: 9pt, anchor: "west")
})
