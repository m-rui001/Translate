// =====================================================================
// 图 1.23 —— 抗体与多价抗原交联形成免疫复合物（多个抗体结合不同表位）
// 原图：1.23.jpg（636×608）
// 说明：六个灰色抗原颗粒由绿色、橙粉色、金黄色抗体交联成网络；
//       抗原表面分布橙色球、绿色块、红色锥三种表位。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 636
#let H = 608
#let k = kit(W, H, wcm: 12.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let grey = rgb("#d6d6d6")
#let grey-d = rgb("#a0a0a0")
#let grey-l = rgb("#ececec")
#let orange = rgb("#f0b030")
#let orange-d = rgb("#c08418")
#let green = rgb("#a8cc74")
#let green-d = rgb("#6e8a3c")
#let red = rgb("#cc7660")
#let red-d = rgb("#964a38")
#let ab-green = rgb("#8ec85a")
#let ab-green-d = rgb("#4f7a2a")
#let ab-salmon = rgb("#f0a890")
#let ab-salmon-d = rgb("#a85a44")
#let ab-gold = rgb("#e8c060")
#let ab-gold-d = rgb("#9a7420")

// 抗原颗粒：灰色圆润胞体 + 表面表位（按局部坐标放置，再整体旋转）
#let antigen(cx, cy, rx, ry, rot: 0deg) = {
  let a = rot / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  // 胞体
  let pts = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    let r = 1 + 0.05 * calc.sin(3 * t + 0.5)
    rp(rx * r * calc.cos(t), ry * r * calc.sin(t))
  })
  curve(pts, fill: grey, stroke: st(grey-d, 1.6pt), close: true)
  // 高光
  let hl = range(12).map(i => {
    let t = -2.4 + i / 11 * 1.6
    rp(rx * 0.72 * calc.cos(t), ry * 0.72 * calc.sin(t))
  })
  curve(hl, stroke: st(grey-l, 3pt))
  // 表位：
  // 上/左橙色球
  for (px, py, r) in ((-rx * 0.42, -ry * 0.52, 15), (-rx * 0.62, ry * 0.30, 14)) {
    let c = rp(px, py)
    circle(c.at(0), c.at(1), r, fill: orange, stroke: st(orange-d, 1.4pt))
    circle(c.at(0) - 4, c.at(1) - 4, 5, fill: rgb("#f8d070"), stroke: none)
  }
  // 右侧/下方绿色方块
  for (px, py) in ((rx * 0.52, ry * 0.30), (-rx * 0.15, ry * 0.62)) {
    let c = rp(px, py)
    let q = (rp(px - 14, py - 9), rp(px + 14, py - 9), rp(px + 14, py + 9), rp(px - 14, py + 9))
    pl(q, fill: green, stroke: st(green-d, 1.3pt), close: true)
  }
  // 红色锥（左下与右上）
  for (px, py) in ((-rx * 0.72, -ry * 0.30), (rx * 0.60, -ry * 0.32)) {
    let c = rp(px, py)
    let q = (rp(px - 12, py + 10), rp(px + 2, py - 12), rp(px + 14, py + 6))
    curve(q, fill: red, stroke: st(red-d, 1.1pt), close: true)
  }
}

// 抗体 Y 形：ang 为两臂张开的方向（臂朝 ang），柄朝反向
#let antibody(cx, cy, ang, color, edge, s: 1.0) = {
  let a = ang / 1rad
  let arm = 34 * s
  let stem = 28 * s
  let passes = (
    (color, 9pt * s),
    (edge, 1.8pt * s),
  )
  // 先画深色轮廓再画亮色芯
  for (col, t) in ((edge, 10pt * s), (color, 6.4pt * s)) {
    for sgn in (-1, 1) {
      let aa = a + sgn * 0.62
      draw.line(P(cx, cy), P(cx + arm * calc.cos(aa), cy + arm * calc.sin(aa)),
                stroke: (paint: col, thickness: t, cap: "round"))
    }
    draw.line(P(cx, cy), P(cx - stem * calc.cos(a), cy - stem * calc.sin(a)),
              stroke: (paint: col, thickness: t, cap: "round"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 抗体（在抗原之间，先画或后画均可，此处先画抗原再让抗体搭在其上）----
  // 位置与朝向按原图大致布置
  // 1) 绿色抗体：左上抗原(B) 下方 → 中左抗原(D) 上方
  antibody(205, 245, 95deg, ab-green, ab-green-d)
  // 2) 绿色抗体：顶部抗原(A) 右下 → 中右抗原(C) 上方
  antibody(455, 160, -40deg, ab-green, ab-green-d)
  // 3) 橙粉色抗体：左上(B) 右 → 顶部(A) 左
  antibody(255, 150, 15deg, ab-salmon, ab-salmon-d)
  // 4) 橙粉色抗体：中左(D) 右 → 右下(E) 上
  antibody(345, 405, -70deg, ab-salmon, ab-salmon-d)
  // 5) 金黄色抗体：中左(D) 下 → 左下(F) 右
  antibody(180, 470, 150deg, ab-gold, ab-gold-d)

  // ---- 抗原颗粒 ----
  antigen(345, 60, 46, 46)   // A 顶部
  antigen(150, 160, 60, 50)  // B 左上
  antigen(510, 290, 50, 46)  // C 中右
  antigen(215, 395, 60, 50)  // D 中左
  antigen(445, 540, 60, 48)  // E 右下
  antigen(62, 500, 48, 44)   // F 左下

  // ---- 标注 ----
  // antigen：右侧括号指向 C
  txt(568, 268, [抗原], size: 8.2pt, anchor: "west")
  draw.line(P(534, 236), P(560, 236), P(560, 328), P(534, 328), stroke: st(ink, 1.4pt))
  draw.line(P(560, 282), P(568, 282), stroke: st(ink, 1.4pt))

  // antibody：指向中下橙粉色抗体
  txt(400, 404, [抗体], size: 8.6pt, anchor: "west")
  draw.line(P(396, 410), P(340, 410), stroke: st(ink, 1.2pt))

  // epitope：指向右下抗原 E 的表位
  txt(560, 496, [表位], size: 8.6pt, anchor: "west")
  draw.line(P(556, 500), P(516, 548), stroke: st(ink, 1.2pt))
  draw.line(P(580, 504), P(520, 562), stroke: st(ink, 1.2pt))
})
