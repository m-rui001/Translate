// =====================================================================
// 图 11.26  1000 个粒子从直线加速器入口到出口的跟踪（u=Y 与 u=Z）
//            初始横向相空间椭圆 γu²+2αuu'+βu'²=ε/π；ε_Y=ε_Z=25 mm mrad
// 原图：fig_11_29.png（327×108 px，左右两个小面板）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(327, 108, wcm: 11)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.5pt, lang: "en")

#context canvas({
  rect(0, 0, 327, 108, fill: white, stroke: none)
  let panel(x0, x1, lab) = {
    let y0 = 12
    let y1 = 94
    rect(x0, y0, x1, y1, fill: none, stroke: 0.5pt)
    let cx = (x0 + x1) / 2
    let cy = (y0 + y1) / 2
    // 椭圆边界（黑色）
    pl(((cx - 52, cy), (cx, cy - 30), (cx + 52, cy), (cx, cy + 30)), stroke: st(rgb("#111111"), 0.7pt), close: true)
    // 1000 个粒子散布（确定性伪随机，落在椭圆内）
    for i in range(0, 140) {
      let a = i * 2.399963
      let rr = calc.sqrt((i + 0.5) / 140)
      let px = cx + 50 * rr * calc.cos(a)
      let py = cy + 28 * rr * calc.sin(a)
      circle(px, py, 0.9, fill: rgb("#222222"), stroke: none)
    }
    txt((x0 + x1) / 2, 4, lab, size: 5.5pt)
    ln((cx - 55, cy), (cx + 55, cy), stroke: 0.4pt)
    ln((cx, y0), (cx, y1), stroke: 0.4pt)
  }
  panel(12, 155, [Y' (rad) 随 Y (m) 变化])
  panel(178, 322, [Z' (rad) 随 Z (m) 变化])
  txt(4, 55, [Y'], size: 4.5pt, angle: -90deg)
  txt(170, 55, [Z'], size: 4.5pt, angle: -90deg)
})
