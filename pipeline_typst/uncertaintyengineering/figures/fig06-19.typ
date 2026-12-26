// =====================================================================
// 图 6.19 —— 循环能力环：anticipating → monitoring → responding → learning
// 原图：figures/fig06-19.png（529×535）
// 说明：四段灰色环形箭头（顺时针），白色箭头缺口；中心留白；
//       中文标签置于圆环四向（白字）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 529
#let H = 535
#let wcm = 11.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, fill: black, rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, style: "italic", lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: "center", padding: 0pt,
)
#let cx = 264
#let cy = 272
// 极坐标（角度以屏幕顺时针为正：0 向右，90 向下）
#let pt(r, a) = (cx + r * calc.cos(a * 1deg), cy + r * calc.sin(a * 1deg))

// 一段带燕尾箭头的环形扇区：a0→a1（顺时针，屏幕角），外半径 ro，内半径 ri
#let ring-arrow(a0, a1, ro: 248, ri: 170, notch: 16) = {
  let n = 22
  let pts = ()
  // 外弧
  for i in range(n + 1) {
    let a = a0 + (a1 - a0) * i / n
    pts.push(P(..pt(ro, a)))
  }
  // 箭头燕尾尖端（外角向内收）
  pts.push(P(..pt(ro - 6, a1 + 1)))
  pts.push(P(..pt((ro + ri) / 2, a1 + 8)))
  pts.push(P(..pt(ri + 6, a1 + 1)))
  // 内弧返回
  for i in range(n + 1) {
    let a = a1 - (a1 - a0) * i / n
    pts.push(P(..pt(ri, a)))
  }
  // 起点处的燕尾缺口（与上一段箭头尖端重合，形成白色 V 形缺口）
  pts.push(P(..pt((ro + ri) / 2, a0 + 4)))
  draw.line(..pts, close: true, fill: rgb("#a8a8a8"), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 四段：每段约 90°，段间 3° 白缝
  ring-arrow(-84, 2)
  ring-arrow(6, 92)
  ring-arrow(96, 182)
  ring-arrow(186, 272)

  // 白色中心圆（保证中心留白）
  draw.circle(P(cx, cy), radius: 168 * u, fill: white, stroke: none)

  // ---------- 标签（置于圆环上/右/下/左四向，水平排布） ----------
  let place(label, a) = {
    let p = pt(208, a)
    txt(p.at(0), p.at(1), label, size: 17pt, fill: white, rot: 0deg)
  }
  place("预判", 270)
  place("监测", 0)
  place("响应", 90)
  place("学习", 180)
})
