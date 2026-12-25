// 图 12.7 蝙蝠体型（行：大/中/小）× 目标形状（列：圆钝/细长/极细长）的回声强度差异，底部为三种频率的波形示意
#set page(width: 11.5cm, height: 10.51cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 686
#let H = 627
#let u = 11.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 蝙蝠剪影（展开双翼，向上飞行）
#let bat(cx, cy, s: 1.0) = {
  // 左翼
  draw.line(..(P(cx, cy), P(cx - 38 * s, cy - 30 * s), P(cx - 66 * s, cy - 8 * s), P(cx - 40 * s, cy - 4 * s), P(cx - 50 * s, cy + 14 * s), P(cx - 18 * s, cy + 10 * s), P(cx, cy + 18 * s)), close: true, fill: ink, stroke: 0.8pt + ink)
  // 右翼
  draw.line(..(P(cx, cy), P(cx + 38 * s, cy - 30 * s), P(cx + 66 * s, cy - 8 * s), P(cx + 40 * s, cy - 4 * s), P(cx + 50 * s, cy + 14 * s), P(cx + 18 * s, cy + 10 * s), P(cx, cy + 18 * s)), close: true, fill: ink, stroke: 0.8pt + ink)
  // 身体
  draw.line(..(P(cx - 6 * s, cy - 8 * s), P(cx + 6 * s, cy - 8 * s), P(cx + 10 * s, cy + 24 * s), P(cx - 10 * s, cy + 24 * s)), close: true, fill: ink, stroke: 0.8pt + ink)
  // 耳
  draw.line(..(P(cx - 8 * s, cy - 8 * s), P(cx - 10 * s, cy - 24 * s), P(cx - 2 * s, cy - 12 * s)), close: true, fill: ink, stroke: none)
  draw.line(..(P(cx + 8 * s, cy - 8 * s), P(cx + 10 * s, cy - 24 * s), P(cx + 2 * s, cy - 12 * s)), close: true, fill: ink, stroke: none)
}

// 目标形状：kind = 0 圆钝 / 1 细长 / 2 极细长，带灰度渐变（用多层矩形近似）
#let target(cx, cy, s: 1.0, kind: 0) = {
  if kind == 0 {
    let body = ()
    for i in range(0, 25) {
      let a = i * 14.4deg
      body.push(P(cx + calc.cos(a) * 52 * s, cy + calc.sin(a) * 44 * s))
    }
    draw.line(..body, close: true, fill: rgb("#2a2a2a"), stroke: 1.0pt + ink)
    for k in range(1, 5) {
      let ex = 52 * s * (1 - k * 0.18)
      let ey = 44 * s * (1 - k * 0.18)
      let b2 = ()
      for i in range(0, 25) {
        let a = i * 14.4deg
        b2.push(P(cx - 8 * s + calc.cos(a) * ex, cy - 4 * s + calc.sin(a) * ey))
      }
      draw.line(..b2, close: true, fill: luma(45 + k * 45), stroke: none)
    }
  } else if kind == 1 {
    draw.line(..(P(cx - 62 * s, cy - 8 * s), P(cx + 46 * s, cy - 26 * s), P(cx + 62 * s, cy - 8 * s), P(cx + 40 * s, cy + 18 * s), P(cx - 18 * s, cy + 22 * s)), close: true, fill: luma(150), stroke: 1.0pt + ink)
    draw.line(..(P(cx - 44 * s, cy - 2 * s), P(cx + 32 * s, cy - 16 * s), P(cx + 40 * s, cy - 2 * s), P(cx + 8 * s, cy + 8 * s)), close: true, fill: luma(205), stroke: none)
  } else {
    draw.line(..(P(cx - 72 * s, cy - 2 * s), P(cx + 40 * s, cy - 18 * s), P(cx + 62 * s, cy - 8 * s), P(cx + 36 * s, cy + 6 * s), P(cx - 20 * s, cy + 12 * s)), close: true, fill: luma(170), stroke: 1.0pt + ink)
    draw.line(..(P(cx - 54 * s, cy - 1 * s), P(cx + 36 * s, cy - 10 * s), P(cx + 44 * s, cy - 4 * s), P(cx - 10 * s, cy + 4 * s)), close: true, fill: luma(225), stroke: none)
  }
}

// 底部波形（三种频率）
#let wave(cx, cy, w, cycles, amp, color) = {
  let pts = ()
  for i in range(0, 81) {
    let t = i / 80
    pts.push(P(cx - w / 2 + t * w, cy + amp * calc.sin(t * cycles * 360deg)))
  }
  draw.line(..pts, stroke: 1.4pt + color)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 分隔线
  draw.line(P(170, 20), P(170, 560), stroke: 2.6pt + ink)
  draw.line(P(170, 530), P(660, 530), stroke: 2.6pt + ink)
  // 三行蝙蝠
  bat(76, 94, s: 1.05)
  bat(76, 270, s: 0.82)
  bat(76, 430, s: 0.60)
  // 3×3 目标
  let kinds = (0, 1, 2)
  let rows = (90, 270, 450)
  for (ri, cy) in rows.enumerate() {
    for (ci, kind) in kinds.enumerate() {
      let cx = 286 + ci * 146
      // 随行缩小目标（体型）
      let s = 1.0 - ri * 0.12
      target(cx, cy, s: s, kind: kind)
    }
  }
  // 底部波形：低频（左，稀疏）/中频/高频（右，密集）
  wave(110, 596, 100, 1.5, 16, ink)
  wave(370, 596, 100, 4.0, 16, ink)
  wave(590, 596, 100, 9.0, 16, ink)
})
