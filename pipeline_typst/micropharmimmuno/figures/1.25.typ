// =====================================================================
// 图 1.25 —— 抗体中和病原体的三种方式：病毒表面结合、毒素结合、细菌鞭毛结合
// 原图：1.25.jpg（802×196）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 802
#let H = 196
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let purple = rgb("#7a5aa8")
#let green = rgb("#8ac85a")
#let spike = rgb("#5a4a3a")

// 小号抗体 Y：ang 为两臂方向
#let ab(cx, cy, ang, s: 1.0) = {
  let a = ang / 1rad
  let arm = 17 * s
  let stem = 15 * s
  // 重链（紫）
  for sgn in (-1, 1) {
    let aa = a + sgn * 0.6
    draw.line(P(cx, cy), P(cx + arm * calc.cos(aa), cy + arm * calc.sin(aa)),
              stroke: (paint: purple, thickness: 3.6pt * s, cap: "round"))
  }
  draw.line(P(cx, cy), P(cx - stem * calc.cos(a), cy - stem * calc.sin(a)),
            stroke: (paint: purple, thickness: 3.6pt * s, cap: "round"))
  // 轻链（绿，位于两臂外侧）
  for sgn in (-1, 1) {
    let aa = a + sgn * 0.6
    let nx = -calc.sin(aa) * sgn
    let ny = calc.cos(aa) * sgn
    draw.line(P(cx + 7 * s * calc.cos(aa) + 4.5 * s * nx, cy + 7 * s * calc.sin(aa) + 4.5 * s * ny),
              P(cx + arm * calc.cos(aa) + 4.5 * s * nx, cy + arm * calc.sin(aa) + 4.5 * s * ny),
              stroke: (paint: green, thickness: 2.4pt * s, cap: "round"))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：病毒颗粒 + 周围抗体 =================
  circle(105, 100, 30, fill: rgb("#f0e8d8"), stroke: st(spike, 1.8pt))
  circle(96, 92, 10, fill: rgb("#fbf6ea"), stroke: none)
  for i in range(10) {
    let a = i * 36deg + 8deg
    let x0 = 105 + 28 * calc.cos(a)
    let y0 = 100 + 28 * calc.sin(a)
    let x1 = 105 + 50 * calc.cos(a)
    let y1 = 100 + 50 * calc.sin(a)
    draw.line(P(x0, y0), P(x1, y1), stroke: st(spike, 3.2pt))
    circle(x1, y1, 5, fill: spike, stroke: none)
  }
  // 周围抗体（臂朝向病毒颗粒）
  ab(48, 56, -35deg)
  ab(180, 44, 150deg)
  ab(48, 146, 35deg)
  ab(168, 146, -145deg)
  ab(200, 98, 175deg)
  ab(20, 100, 0deg)
  // 标注
  txt(40, 128, [病毒], size: 8.8pt)
  draw.line(P(64, 124), P(92, 110), stroke: st(ink, 1.2pt))

  // ================= 中：白喉毒素（A/B 亚基）+ 抗体 =================
  txt(288, 62, [白喉], size: 8.6pt)
  txt(288, 82, [毒素], size: 8.6pt)
  // 括号
  draw.line(P(366, 26), P(380, 26), P(380, 72), P(389, 80), P(380, 88), P(380, 124), P(366, 124),
            stroke: st(ink, 1.3pt))
  // A 亚基（橙色球）
  circle(444, 46, 17, fill: rgb("#f0c080"), stroke: st(rgb("#b08040"), 1.4pt))
  txt(444, 46, [A], size: 9pt, weight: "bold")
  // B 亚基（橙色圆角块）
  draw.rect(P(426, 64), P(462, 124), fill: rgb("#f0c080"), stroke: st(rgb("#b08040"), 1.4pt), radius: 4pt)
  txt(444, 98, [B], size: 9pt, weight: "bold")
  // 抗体结合在 B 亚基下方两侧
  ab(418, 160, 78deg)
  ab(492, 156, 112deg)
  txt(548, 60, [抗体], size: 8.8pt)
  draw.line(P(544, 66), P(508, 104), stroke: st(ink, 1.2pt))

  // ================= 右：细菌（胶囊形）与鞭毛，抗体结合鞭毛 =================
  // 胶囊：长轴椭圆，倾斜 -24°
  let cx = 668
  let cy = 70
  let a = -24deg / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let cap = ()
  for i in range(8) {
    let t = -calc.pi / 2 + i / 7 * calc.pi
    cap.push(rp(64 * calc.cos(t) + 64, 34 * calc.sin(t)))
  }
  for i in range(8) {
    let t = calc.pi / 2 + i / 7 * calc.pi
    cap.push(rp(64 * calc.cos(t) - 64, 34 * calc.sin(t)))
  }
  curve(cap, fill: rgb("#cdb894"), stroke: st(rgb("#8a7450"), 1.6pt), close: true)
  // 高光带
  curve((rp(-30, -18), rp(0, -24), rp(34, -20), rp(56, -10)), stroke: st(rgb("#e8dcc0"), 5pt))

  // 鞭毛（橙褐色波浪线，自细菌左下端伸出）
  let fl = ((616, 104), (640, 128), (612, 146), (642, 160), (682, 150), (700, 168), (732, 170),
            (752, 152), (772, 164), (792, 140), (780, 118))
  curve(fl, stroke: st(rgb("#c8683a"), 3.2pt))

  // 沿鞭毛结合的抗体（小 Y）
  ab(624, 150, 130deg, s: 0.9)
  ab(676, 152, 200deg, s: 0.9)
  ab(710, 174, 100deg, s: 0.9)
  ab(748, 162, 250deg, s: 0.9)
  ab(786, 152, 80deg, s: 0.9)
  ab(792, 118, 260deg, s: 0.9)
})
