// 图 11.6 浸出贱金属火山岩的流体 δ18O-δ13C 值及 HYC/Lady Loretta 流体演化
#import "iso_lib.typ": *
#set page(width: 15cm, height: 15cm * 743 / 1500, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1500
#let H = 743
#let u = 15cm / W
#let panel(x, tag) = {
  let y0 = 15; let w = 700; let h = 620
  frame(u, x, y0, w, h, sw: 1.8pt)
  let fx(v) = x + (v + 2) / 18 * w
  let fy(v) = y0 + h - (v + 10) / 10 * h
  for v in range(0, 17, step: 2) { ln(u, fx(v), y0 + h, fx(v), y0 + h - 12, w: 1.5pt); txt(u, fx(v), y0 + h + 32, str(v), size: 15pt) }
  for v in (-8, -6, -4, -2, 0) { ln(u, x + w, fy(v), x + w - 12, fy(v), w: 1.5pt); txt(u, x + w + 8, fy(v), str(v), size: 15pt, anchor: "west") }
  txt(u, x + w/2, y0 + h + 88, [$δ^(18)"O"_("SMOW")$ (‰)], size: 24pt)
  txt(u, x - 58, y0 + h/2, [$δ^(13)"C"_("PDB")$ (‰)], size: 22pt, rot: -90deg)
  rc(u, x + w - 70, y0 + 5, 60, 78, fill: rgb("#c8c8c8"), stroke: black, sw: 1.5pt)
  txt(u, x + w - 40, y0 + 44, tag, size: 24pt, weight: "bold")
  none
}
#context canvas({
  bg(u, W, H)
  panel(95, [a])
  panel(795, [b])
  let fx1(v) = 95 + (v + 2) / 18 * 700
  let fy1(v) = 15 + 620 - (v + 10) / 10 * 620
  let fx2(v) = 795 + (v + 2) / 18 * 700
  let fy2(v) = 15 + 620 - (v + 10) / 10 * 620
  // 面板 a
  rc(u, fx1(0), fy1(-5.0), fx1(10) - fx1(0), fy1(-7.2) - fy1(-5.0), fill: rgb("#f0a050"), stroke: black, sw: 1pt)
  rc(u, fx1(14.8), fy1(-4.2), fx1(15.4) - fx1(14.8), fy1(-6.0) - fy1(-4.2), fill: rgb("#f0a050"), stroke: black, sw: 1pt)
  rc(u, fx1(8.0), fy1(-4.35), fx1(8.4) - fx1(8.0), fy1(-5.3) - fy1(-4.35), fill: rgb("#d83030"), stroke: black, sw: 1pt)
  rc(u, fx1(8.0), fy1(-4.8), fx1(8.4) - fx1(8.0), fy1(-5.1) - fy1(-4.8), fill: rgb("#50c050"), stroke: black, sw: 1pt)
  rc(u, fx1(12.3), fy1(-2.4), fx1(12.7) - fx1(12.3), fy1(-3.0) - fy1(-2.4), fill: rgb("#d83030"), stroke: black, sw: 1pt)
  rc(u, fx1(5.3), fy1(-5.6), fx1(5.7) - fx1(5.3), fy1(-6.2) - fy1(-5.6), fill: rgb("#50c050"), stroke: black, sw: 1pt)
  dk(u, fx1(-1), fy1(-6.9), 17, fill: black)
  // 注释框
  rc(u, fx1(2.0), fy1(-0.8), fx1(8.8) - fx1(2.0), fy1(-2.2) - fy1(-0.8), fill: white, stroke: black, sw: 1pt)
  txt(u, fx1(5.4), fy1(-1.2), [HYC 流体], size: 14pt); txt(u, fx1(5.4), fy1(-1.8), [Rye & Williams (1981)], size: 14pt)
  ar(u, fx1(5.4), fy1(-2.2), fx1(12.4), fy1(-2.3), w: 1.8pt); txt(u, fx1(8.3), fy1(-2.25), [100-350°C], size: 12pt)
  ar(u, fx1(5.4), fy1(-2.2), fx1(8.2), fy1(-4.4), w: 1.8pt); txt(u, fx1(6.9), fy1(-3.0), [125-220°C], size: 12pt, rot: -78deg)
  rc(u, fx1(0.4), fy1(-2.4), fx1(5.8) - fx1(0.4), fy1(-4.3) - fy1(-2.4), fill: white, stroke: black, sw: 1pt)
  txt(u, fx1(1.2), fy1(-2.8), [Lady Loretta 流体], size: 14pt); txt(u, fx1(1.2), fy1(-3.6), [McGoldrick et al (1998)], size: 14pt)
  ar(u, fx1(3.6), fy1(-4.3), fx1(5.6), fy1(-5.6), w: 1.8pt)
  rc(u, fx1(0.0), fy1(-8.3), fx1(8.0) - fx1(0.0), fy1(-9.7) - fy1(-8.3), fill: white, stroke: black, sw: 1pt)
  txt(u, fx1(0.6), fy1(-8.7), [金属淋滤流体 (~100°C)], size: 14pt); txt(u, fx1(0.6), fy1(-9.5), [Cooke et al. (1998)], size: 14pt)
  ar(u, fx1(1.5), fy1(-8.3), fx1(-0.8), fy1(-7.2), w: 1.8pt)
  rc(u, fx1(9.8), fy1(-8.3), fx1(15.8) - fx1(9.8), fy1(-9.7) - fy1(-8.3), fill: white, stroke: black, sw: 1pt)
  txt(u, fx1(10.4), fy1(-8.7), [HYC 流体（大）], size: 14pt); txt(u, fx1(10.4), fy1(-9.5), [et al. (2001)], size: 14pt)
  ar(u, fx1(12.5), fy1(-8.3), fx1(14.9), fy1(-6.3), w: 1.8pt); txt(u, fx1(13.8), fy1(-7.0), [>200°C], size: 12pt, rot: -68deg)
  ar(u, fx1(12.5), fy1(-8.3), fx1(5.0), fy1(-6.4), w: 1.8pt); txt(u, fx1(7.8), fy1(-7.4), [50 - 120°C], size: 12pt)
  // 面板 b 演化箭头
  rc(u, fx2(0), fy2(-5.0), fx2(10) - fx2(0), fy2(-7.2) - fy2(-5.0), fill: rgb("#f0a050"), stroke: black, sw: 1pt)
  rc(u, fx2(14.8), fy2(-4.2), fx2(15.4) - fx2(14.8), fy2(-6.0) - fy2(-4.2), fill: rgb("#f0a050"), stroke: black, sw: 1pt)
  rc(u, fx2(8.0), fy2(-4.35), fx2(8.4) - fx2(8.0), fy2(-5.3) - fy2(-4.35), fill: rgb("#d83030"), stroke: black, sw: 1pt)
  rc(u, fx2(12.3), fy2(-2.4), fx2(12.7) - fx2(12.3), fy2(-3.0) - fy2(-2.4), fill: rgb("#d83030"), stroke: black, sw: 1pt)
  dk(u, fx2(-1), fy2(-6.9), 17, fill: black)
  ar(u, fx2(-1), fy2(-6.9), fx2(12.4), fy2(-2.4), w: 2pt)
  ar(u, fx2(-1), fy2(-6.9), fx2(8.2), fy2(-4.8), w: 2pt)
  ar(u, fx2(-1), fy2(-6.9), fx2(15.1), fy2(-5.6), w: 2pt)
  ar(u, fx2(-1), fy2(-6.9), fx2(5.4), fy2(-6.0), w: 2pt)
})
