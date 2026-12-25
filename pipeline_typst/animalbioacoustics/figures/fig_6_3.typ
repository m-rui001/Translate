// 图 6.3 海豚声信号指向性：(A) 侧视（水平面）极坐标指向性 (B) 俯视（垂直面）极坐标指向性
#set page(width: 13cm, height: 6.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 451
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(25)
#let red = rgb("#d02020")
#let green = rgb("#2a9a2a")
#let blue = rgb("#1f3fa8")
#let grey = luma(150)

// 极坐标网格：半圆面板，角度从 -90..+90（A 图）或 -100..+100（B 图），单位 dB -30..0
#let polar-half(cx, cy, R, a0, a1, labels, tick-angles) = {
  // 同心半圆半径：-30,-20,-10,0 dB → r = R*(1 - k*0.25)
  for i in range(0, 5) {
    let r = R * (1 - i * 0.25)
    let pts = ()
    for k in range(0, 41) {
      let a = (a0 + (a1 - a0) * k / 40) * 1deg
      pts.push(P(cx + calc.sin(a) * r, cy - calc.cos(a) * r))
    }
    draw.line(..pts, stroke: (if i == 0 { 0.8pt } else { 0.45pt }) + grey)
  }
  // 辐条（每 10°）
  for ang in tick-angles {
    let a = ang * 1deg
    draw.line(P(cx, cy), P(cx + calc.sin(a) * R, cy - calc.cos(a) * R), stroke: 0.4pt + luma(180))
    // 角度数字
    if calc.rem(ang, 20) == 0 {
      draw.content(P(cx + calc.sin(a) * (R + 16), cy - calc.cos(a) * (R + 16)), anchor: "center", text(size: 8pt, fill: ink)[#ang])
    }
  }
  // dB 刻度文字（沿竖直向下/内向）
  for (k, s) in ((1, "-10 dB"), (2, "-20 dB"), (3, "-30 dB")) {
    let r = R * (1 - k * 0.25)
    draw.content(P(cx + 6, cy + r), anchor: "west", text(size: 8pt, fill: ink)[#s])
  }
}

// 海豚侧视剪影
#let dolphin(cx, cy, s: 1.0) = {
  let body = ()
  for i in range(30) {
    let a = i * 12deg
    body.push(P(cx + calc.cos(a) * 68 * s + calc.sin(a) * 6 * s, cy + calc.sin(a) * 20 * s))
  }
  draw.line(..body, close: true, fill: luma(200), stroke: 1.0pt + luma(70))
  // 吻
  draw.line(..(P(cx + 58 * s, cy - 10 * s), P(cx + 96 * s, cy - 4 * s), P(cx + 58 * s, cy + 6 * s)), close: true, fill: luma(200), stroke: 0.9pt + luma(70))
  // 背鳍
  draw.line(..(P(cx - 4 * s, cy - 14 * s), P(cx - 16 * s, cy - 34 * s), P(cx + 10 * s, cy - 14 * s)), close: true, fill: luma(190), stroke: 0.9pt + luma(70))
  // 胸鳍
  draw.line(..(P(cx + 6 * s, cy + 12 * s), P(cx - 12 * s, cy + 32 * s), P(cx + 16 * s, cy + 20 * s)), close: true, fill: luma(190), stroke: 0.8pt + luma(70))
  // 尾
  draw.line(..(P(cx - 58 * s, cy), P(cx - 92 * s, cy - 20 * s), P(cx - 80 * s, cy), P(cx - 92 * s, cy + 20 * s)), close: true, fill: luma(190), stroke: 0.9pt + luma(70))
  draw.circle(P(cx + 42 * s, cy - 3 * s), radius: 3.2 * s * u, fill: ink, stroke: none)
}

// 海豚俯视剪影（B 图）
#let dolphin-top(cx, cy, s: 1.0) = {
  let body = ()
  for i in range(32) {
    let a = i * 11.25deg
    body.push(P(cx + calc.sin(a) * 20 * s, cy + calc.cos(a) * 86 * s))
  }
  draw.line(..body, close: true, fill: luma(195), stroke: 1.0pt + luma(70))
  // 尾鳍（下方）
  draw.line(..(P(cx, cy + 80 * s), P(cx - 44 * s, cy + 112 * s), P(cx, cy + 100 * s), P(cx + 44 * s, cy + 112 * s)), close: true, fill: luma(190), stroke: 0.9pt + luma(70))
  // 胸鳍左右
  draw.line(..(P(cx - 16 * s, cy + 30 * s), P(cx - 46 * s, cy + 66 * s), P(cx - 10 * s, cy + 62 * s)), close: true, fill: luma(190), stroke: 0.9pt + luma(70))
  draw.line(..(P(cx + 16 * s, cy + 30 * s), P(cx + 46 * s, cy + 66 * s), P(cx + 10 * s, cy + 62 * s)), close: true, fill: luma(190), stroke: 0.9pt + luma(70))
  // 背鳍（中央椭圆）
  draw.circle(P(cx, cy + 6 * s), radius: 7 * s * u, fill: luma(175), stroke: 0.8pt + luma(80))
  // 吻（上方）
  draw.line(..(P(cx - 12 * s, cy - 84 * s), P(cx, cy - 110 * s), P(cx + 12 * s, cy - 84 * s)), close: true, fill: luma(195), stroke: 0.9pt + luma(70))
  // 眼
  draw.circle(P(cx - 13 * s, cy - 56 * s), radius: 2.6 * s * u, fill: ink, stroke: none)
  draw.circle(P(cx + 13 * s, cy - 56 * s), radius: 2.6 * s * u, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= A) 侧视 =================
  let cxA = 196
  let cyA = 245
  let RA = 216
  // 半圆范围 -120..+120 度？原图为 -100..100
  polar-half(cxA, cyA, RA, -100, 100, (), range(-100, 101).filter(a => calc.rem(a, 10) == 0))
  draw.content(P(110, 34), anchor: "west", text(size: 12pt, weight: "bold", fill: ink)[(A)])
  // 三条曲线（120 kHz 黑、60 kHz 绿、30 kHz 红）
  // 角度 θ：0 向右（鼻端方向为 0°），向下为负？原图 0° 在正右，负值向下、正值向上
  let curveA(amp-factor, angle-shift) = ()
  let curve(a-fac) = {
    let pts = ()
    for k in range(0, 201) {
      let ang = -100 + k * 1
      let a = ang * 1deg
      // 主瓣朝 0°，窄/宽由 a-fac 控制；旁瓣抑制
      let r0 = calc.pow(calc.max(0.0001, calc.cos(a / (1 + a-fac))), 3 + a-fac * 12)
      let r = RA * r0
      pts.push(P(cxA + calc.sin(a) * r, cyA - calc.cos(a) * r))
    }
    pts
  }
  // 120 kHz（黑）：窄波束、明显旁瓣
  let pts-b = curve(1.8)
  draw.line(..pts-b, stroke: 1.6pt + ink)
  // 60 kHz（绿）：中等宽
  let pts-g = curve(0.7)
  draw.line(..pts-g, stroke: 1.6pt + green)
  // 30 kHz（红）：最宽
  let pts-r = curve(-0.25)
  draw.line(..pts-r, stroke: 1.6pt + red)
  // 海豚（左侧，朝右发声）
  dolphin(155, 330, s: 0.92)
  // 图例
  draw.rect(P(362, 322), P(470, 426), fill: white, stroke: 0.8pt + ink)
  let legA = ((ink, "120 kHz"), (green, "60 kHz"), (red, "30 kHz"))
  for (i, (col, txt)) in legA.enumerate() {
    let y = 342 + i * 34
    draw.line(P(374, y), P(408, y), stroke: 1.8pt + col)
    draw.content(P(416, y), anchor: "west", text(size: 10pt, fill: ink)[#txt])
  }

  // ================= B) 俯视 =================
  let cxB = 676
  let cyB = 235
  let RB = 236
  polar-half(cxB, cyB, RB, -100, 100, (), range(-100, 101).filter(a => calc.rem(a, 10) == 0))
  draw.content(P(838, 34), anchor: "west", text(size: 12pt, weight: "bold", fill: ink)[(B)])
  // 曲线：以 0°（向上）为主方向？原图 0 在正上方，B 图 0° 朝上
  // 这里用 0° 向上（角度从正上方算起），范围 -100..100 顺时针
  let curveB(a-fac, col) = {
    let pts = ()
    for k in range(0, 201) {
      let ang = -100 + k * 1
      let a = ang * 1deg
      let r0 = calc.pow(calc.max(0.0001, calc.cos(a / (1 + a-fac))), 2 + a-fac * 8)
      let r = RB * r0
      pts.push(P(cxB + calc.sin(a) * r, cyB - calc.cos(a) * r))
    }
    draw.line(..pts, stroke: 1.6pt + col)
  }
  curveB(-0.2, red)
  curveB(0.35, green)
  curveB(0.95, ink)
  // 海豚俯视（在下方，头朝上）
  dolphin-top(cxB, 360, s: 0.86)
  // 图例
  draw.rect(P(552, 322), P(660, 426), fill: white, stroke: 0.8pt + ink)
  for (i, (col, txt)) in legA.enumerate() {
    let y = 342 + i * 34
    draw.line(P(564, y), P(598, y), stroke: 1.8pt + col)
    draw.content(P(606, y), anchor: "west", text(size: 10pt, fill: ink)[#txt])
  }
})
