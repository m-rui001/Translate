// 图 12.22 刚性球体置于均匀流场中的偶极流线（球外场线绕过球体）
#set page(width: 10.4cm, height: 12.4cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 543
#let H = 650
#let u = 10.4 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 由流函数值 C 求 r(θ)：r - a³/r² = C / sin²θ
#let solve_r(th, C, a: 110) = {
  let s2 = calc.sin(th) * calc.sin(th)
  if s2 < 1e-5 { return 600 }
  let rhs = C / s2
  let r = calc.max(a * 1.05, rhs)
  for j in range(18) {
    let f = r - a * a * a / (r * r) - rhs
    let fp = 1 + 2 * a * a * a / (r * r * r)
    r = r - f / fp
    if r < a { r = a + 0.01 }
  }
  r
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let cx = 268
  let cy = 350
  let a = 110
  // 中心竖直轴与箭头
  draw.line(P(cx, 620), P(cx, 15), stroke: 1.3pt + ink, mark: (end: "stealth", fill: ink, scale: 0.75))
  // 球体
  draw.circle(P(cx, cy), radius: a * u, fill: white, stroke: 1.5pt + ink)
  // 偶极流线族（左右对称）
  let Cs = (52, 74, 104, 142, 190, 248, 318, 400, 490)
  for C in Cs {
    for sgn in (-1, 1) {
      let seg = ()
      for i in range(241) {
        let th = 0.04 + (calc.pi - 0.08) * i / 240
        let r = solve_r(th, C * 1.55, a: a)
        // 屏幕 y 向上为负：θ 从 +x 轴逆时针
        let x = cx + sgn * r * calc.cos(th) * 0.92
        let y = cy + r * calc.sin(th) * 0.9
        if r <= 420 and y > 8 and y < 640 {
          seg.push(P(x, y))
        } else {
          if seg.len() > 1 { draw.line(..seg, stroke: 1.25pt + ink) }
          seg = ()
        }
      }
      if seg.len() > 1 { draw.line(..seg, stroke: 1.25pt + ink) }
      // 外侧几条流线上的方向箭头（指向球体上方汇入）
      if C in (104, 190, 318) {
        let th = 0.85rad
        let r = solve_r(th, C * 1.55, a: a)
        let x = cx + sgn * r * calc.cos(th) * 0.92
        let y = cy + r * calc.sin(th) * 0.9
        let dx = -sgn * 18
        let dy = 22
        draw.line(P(x - dx * 0.5, y - dy * 0.5), P(x, y), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.65))
      }
    }
  }
})
