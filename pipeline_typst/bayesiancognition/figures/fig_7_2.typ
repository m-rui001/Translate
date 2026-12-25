// 图 7.2 —— 随机点运动刺激与漂移扩散证据累积（原图 1040×479）
#import "_kit.typ": *
#let W = 1040
#let H = 479
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, arr) = (K.rect, K.txt, K.ln, K.circle, K.arr)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // (a) 随机点视场
    txt(28, 30, [(一只)], size: 10pt)
    rect(40, 48, 220, 256, fill: rgb("#e8e8e8"), stroke: st(ink, 1.0pt))
    for i in range(110) {
      let x = 46 + calc.rem(i * 37 + 11, 168)
      let y = 54 + calc.rem(i * 53 + 7, 196)
      circle(x, y, 1.6, fill: ink, stroke: none)
    }
    // 箭头（右移方向）
    for i in range(9) {
      let x = 66 + i * 17; let y = 92 + calc.rem(i * 3, 5) * 34
      arr((x - 8, y), (x + 8, y), col: rgb("#555555"), t: 0.8pt, scale: 0.35)
    }
    txt(130, 280, [随机 dot 运动], size: 8.5pt)
    txt(130, 298, [刺激], size: 8.5pt)
    // (b) 证据累积轨迹
    txt(300, 30, [(b)], size: 10pt)
    let x0 = 360; let x1 = 1000; let yc = 168; let h = 108
    ln((x0, yc), (x1, yc), stroke: st(ink, 0.9pt))
    ln((x0, yc - h), (x1, yc - h), stroke: (paint: ink, thickness: 0.9pt, dash: (2pt, 3pt)))
    ln((x0, yc + h), (x1, yc + h), stroke: (paint: ink, thickness: 0.9pt, dash: (2pt, 3pt)))
    txt(x1 + 10, yc - h, [Upper], size: 8pt, anchor: "west"); txt(x1 + 10, yc - h + 14, [边界], size: 8pt, anchor: "west")
    txt(x1 + 10, yc + h - 12, [Lower], size: 8pt, anchor: "west"); txt(x1 + 10, yc + h + 2, [边界], size: 8pt, anchor: "west")
    txt(680, 320, [时间在决策过程], size: 9pt)
    txt(322, 168, [证据], size: 9pt, angle: -90deg)
    // 四条轨迹
    let paths = (
      ((380, 168), (440, 150), (500, 142), (560, 120), (620, 112), (680, 86), (740, 78), (800, 54), (850, 46)),
      ((380, 168), (440, 182), (500, 176), (560, 192), (620, 184), (680, 198), (740, 210), (800, 224), (860, 238), (900, 270)),
      ((380, 168), (440, 158), (500, 176), (560, 162), (620, 172), (680, 158), (740, 150), (800, 142), (850, 120), (890, 110), (930, 60)),
      ((380, 168), (440, 178), (500, 190), (560, 200), (620, 212), (680, 206), (740, 220), (800, 232), (860, 260), (900, 276))
    )
    for (i, p) in paths.enumerate() {
      draw.line(..p.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(if i == 0 or i == 2 { rgb("#222222") } else { rgb("#666666") }, 1.1pt))
    }
    txt(636, 56, [正确], size: 8pt); txt(880, 294, [误差], size: 8pt)
  })
}
