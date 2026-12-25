// =====================================================================
// 图 12.13  μ 子束时间-动能密度（式 12.22，任意单位），s=30 m，
//            p_π∈[200,400] MeV/c
// 原图：fig_12_12.png（284×173 px）彩色等值线/曲面
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(284, 173, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5pt, lang: "en")

#context canvas({
  rect(0, 0, 284, 173, fill: white, stroke: none)
  let x0 = 34
  let x1 = 268
  let y0 = 14
  let y1 = 146
  let TX(t) = x0 + (t - 5) / 35 * (x1 - x0)
  let EY(e) = y1 - (e - 100) / 260 * (y1 - y0)
  // 彩色等值带（低→高：蓝、青、绿、黄、红）
  let bands = (
    (105, 130, rgb("#3a4ad0")), (130, 160, rgb("#3aa0c0")), (160, 195, rgb("#3ab070")),
    (195, 230, rgb("#c8d040")), (230, 265, rgb("#f0a020")), (265, 295, rgb("#e03020")),
  )
  for (ea, eb, col) in bands {
    let p1 = ((TX(6), EY(eb)), (TX(12), EY(eb + 6)), (TX(18), EY(eb + 5)), (TX(24), EY(eb)), (TX(30), EY(eb - 4)), (TX(40), EY(eb)))
    let p2 = ((TX(6), EY(ea)), (TX(12), EY(ea + 6)), (TX(18), EY(ea + 5)), (TX(24), EY(ea)), (TX(30), EY(ea - 4)), (TX(40), EY(ea)))
    curve(p1, stroke: st(rgb("#333333"), 0.4pt))
    curve(p2, stroke: st(rgb("#333333"), 0.4pt))
  }
  // 主带填充（红/粉）沿时间-能量相关线
  let ridge = ((TX(8), EY(205)), (TX(14), EY(232)), (TX(20), EY(248)), (TX(26), EY(250)), (TX(34), EY(240)), (TX(40), EY(232)))
  let ridge2 = ((TX(8), EY(165)), (TX(14), EY(192)), (TX(20), EY(208)), (TX(26), EY(210)), (TX(34), EY(200)), (TX(40), EY(192)))
  curve(ridge, stroke: st(rgb("#d02020"), 1.0pt))
  curve(ridge2, stroke: st(rgb("#d02020"), 0.8pt))
  // 轴框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 0.8pt)
  for t in (10, 15, 20, 25, 30, 35, 40) {
    ln((TX(t), y1), (TX(t), y1 - 5), stroke: 0.6pt)
    txt(TX(t), y1 + 10, str(t), size: 5.5pt)
  }
  for e in (100, 150, 200, 250, 300, 350) {
    ln((x0, EY(e)), (x0 + 5, EY(e)), stroke: 0.6pt)
    txt(x0 - 4, EY(e), str(e), size: 5.5pt, anchor: "right")
  }
  txt((x0 + x1) / 2, 168, [tμ (ns)], size: 6pt)
  txt(10, (y0 + y1) / 2, [Eμ (MeV)], size: 6pt, angle: -90deg)
  txt(x1 - 4, y0 + 12, [s = 30 m], size: 5pt, anchor: "right")
})
