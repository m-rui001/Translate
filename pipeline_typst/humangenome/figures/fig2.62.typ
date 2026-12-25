// 图 2.62 —— 全球人群等位基因频率分布：蓝/橙饼图表示各人群的等位基因比例
// 原图 654×408
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 654
#let H = 408
#let wcm = 13.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let g = rgb("#9a9a9a")
  let bl = rgb("#1f6fb5")
  let orange = rgb("#f0a030")
  // 地图边框（罗宾森式椭圆矩形）
  let border = ()
  for i in range(0, 41) { let t = -1 + i / 20; border.push((327 + 320 * t, 10 + 8 * (1 - t * t))) }
  for i in range(0, 11) { border.push((647, 20 + i * 37)) }
  for i in range(0, 41) { let t = 1 - i / 20; border.push((327 + 320 * t, 396 - 8 * (1 - t * t))) }
  for i in range(0, 11) { border.push((7, 396 - i * 37)) }
  pl(border, stroke: st(rgb("#555555"), 0.8pt), close: true)
  // 大洲简化轮廓
  let cont = (
    ((60, 80), (130, 70), (175, 105), (185, 150), (150, 170), (105, 145), (75, 140), (50, 110)),
    ((105, 165), (155, 175), (160, 215), (130, 265), (100, 240), (95, 200), (105, 175)),
    ((230, 100), (270, 85), (320, 90), (330, 115), (290, 130), (245, 140), (225, 125)),
    ((225, 160), (265, 150), (290, 190), (275, 235), (245, 270), (230, 235), (215, 200)),
    ((350, 95), (430, 80), (500, 95), (530, 130), (500, 165), (455, 180), (420, 210), (395, 200), (370, 170), (345, 140), (320, 120)),
    ((430, 205), (455, 200), (470, 230), (455, 250), (435, 240)),
    ((495, 220), (545, 230), (570, 270), (545, 300), (500, 290), (480, 260)),
    ((45, 210), (100, 215), (155, 230), (150, 280), (130, 320), (95, 310), (75, 280), (55, 250)),
    ((270, 320), (340, 310), (350, 345), (300, 365), (260, 345)),
  )
  for c in cont { pl(c, fill: g, stroke: st(rgb("#777777"), 0.5pt), close: true) }
  pl(((20, 370), (630, 370), (630, 390), (20, 390)), fill: rgb("#c8c8c8"), stroke: none, close: true)
  // 饼图助手：蓝底、橙扇区
  let pie(cx, cy, frac) = {
    circle(cx, cy, 11, fill: bl, stroke: st(white, 1pt))
    if frac > 0.05 {
      let pts = ((cx, cy),)
      let a0 = -90deg
      let a1 = a0 + frac * 360deg
      for i in range(0, 12) {
        let a = a0 + (a1 - a0) * i / 11
        pts.push((cx + 11 * calc.cos(a), cy + 11 * calc.sin(a)))
      }
      pl(pts, fill: orange, stroke: st(white, 0.6pt), close: true)
      circle(cx, cy, 11, fill: none, stroke: st(white, 1pt))
    }
  }
  // 美洲
  pie(490, 115, 0.5); pie(510, 125, 0.55); pie(515, 160, 0.80)
  pie(560, 150, 0.55); pie(565, 160, 0.55); pie(545, 185, 0.6)
  pie(555, 200, 0.5); pie(545, 225, 0.5)
  // 欧洲
  pie(95, 100, 0.5); pie(80, 115, 0.5); pie(65, 130, 0.6); pie(135, 85, 0.6); pie(140, 105, 0.5)
  // 非洲
  pie(25, 180, 0.75); pie(30, 200, 0.7); pie(55, 195, 0.6); pie(55, 210, 0.65); pie(120, 210, 0.5)
  // 西亚/中亚
  pie(195, 130, 0.7); pie(190, 142, 0.6); pie(205, 160, 0.55); pie(225, 170, 0.6); pie(250, 175, 0.55)
  pie(280, 130, 0.55); pie(300, 140, 0.5); pie(280, 160, 0.55); pie(255, 200, 0.5)
})
