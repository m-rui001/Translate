// =====================================================================
// 图 11.9  纵向“天沟”运动等高线 H(φ, δ)=常数与稳定/不稳定固定点
// 原图：fig_11_8.png（706×656 px）
// 横轴 φ (rad)，纵轴 δ；颜色为等高线填充（由低到高：蓝→青→绿→黄→红→品红），
// 粗黑线为分界线，标出 PET1（鞍点）、PES1/PES2、PIT1。定性重绘。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(706, 656, wcm: 12)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("DejaVu Serif", "Times New Roman"), size: 9pt, lang: "en")

#context canvas({
  rect(0, 0, 706, 656, fill: white, stroke: none)
  let x0 = 30
  let x1 = 698
  let y0 = 18
  let y1 = 625
  let X(phi) = x0 + (phi + 5) / 10 * (x1 - x0)
  let Y(d) = y1 - (d + 2) / 3 * (y1 - y0)

  // 用分层色带近似等高线填充（上红/品红，下黄/红，中部蓝/青/绿）
  let bands = (
    (0.72, 1.0, rgb("#c020c0")), (0.58, 0.72, rgb("#e03070")), (0.46, 0.58, rgb("#7a3ab0")),
    (0.30, 0.46, rgb("#3a4ad0")), (0.12, 0.30, rgb("#3a6ad0")), (-0.15, 0.12, rgb("#3aa0c8")),
    (-1.05, -0.15, rgb("#3ac0c0")), (-1.25, -1.05, rgb("#3a9a4a")), (-1.6, -1.25, rgb("#58b85a")),
    (-1.75, -1.6, rgb("#a8d040")), (-1.88, -1.75, rgb("#f0a020")), (-2.0, -1.88, rgb("#e03020")),
  )
  // 每个色带的边界用带波动的横向曲线，近似原图等高线形状
  for (da, db, col) in bands {
    let p1 = ((X(-5), Y(db)), (X(-3), Y(db + 0.06 * (if db > 0 { -1 } else { 1 }))), (X(-1.5), Y(db - 0.03)),
              (X(0), Y(db + 0.05)), (X(1.5), Y(db - 0.04)), (X(3), Y(db + 0.06)), (X(5), Y(db)))
    let p2 = ((X(-5), Y(da)), (X(-3), Y(da - 0.05)), (X(-1.5), Y(da + 0.04)), (X(0), Y(da - 0.04)),
              (X(1.5), Y(da + 0.05)), (X(3), Y(da - 0.05)), (X(5), Y(da)))
    curve(p1, close: false)
    ln((X(-5), Y(db)), (X(5), Y(db)), stroke: st(rgb("#222222"), 0.6pt))
  }
  // 局部绿色/蓝色盆地（覆盖在色带上）
  curve(((X(-5), Y(-0.05)), (X(-3.5), Y(-0.02)), (X(-2.4), Y(-0.1)), (X(-1.9), Y(-0.4)), (X(-2.2), Y(-0.9)),
         (X(-3.5), Y(-1.1)), (X(-5), Y(-1.15))), fill: rgb("#3aa050"), stroke: st(rgb("#222222"), 0.6pt), close: true)
  curve(((X(1.2), Y(-0.05)), (X(2.2), Y(-0.15)), (X(2.8), Y(-0.4)), (X(2.6), Y(-0.9)), (X(1.6), Y(-1.1)),
         (X(0.6), Y(-0.9)), (X(0.8), Y(-0.4))), fill: rgb("#3ab060"), stroke: st(rgb("#222222"), 0.6pt), close: true)

  // 粗黑分界线：两个 X 点与上下边界曲线
  let sep = st(rgb("#111111"), 2.4pt)
  curve(((X(-5), Y(0.0)), (X(-3.2), Y(0.02)), (X(-1.5), Y(0.15)), (X(-0.6), Y(0.3)), (X(0.1), Y(0.45)),
         (X(1.0), Y(0.52)), (X(2.5), Y(0.53)), (X(5), Y(0.54))), stroke: sep)
  curve(((X(-5), Y(-0.02)), (X(-3.1), Y(0.0)), (X(-2.2), Y(-0.25)), (X(-1.0), Y(-0.55)), (X(0.2), Y(-0.9)),
         (X(1.8), Y(-0.98)), (X(3.1), Y(-1.04))), stroke: sep)
  curve(((X(-5), Y(-1.45)), (X(-3.2), Y(-1.3)), (X(-2.0), Y(-0.65)), (X(-1.1), Y(-0.1)), (X(0.0), Y(0.0)),
         (X(1.2), Y(0.1)), (X(2.0), Y(0.15)), (X(3.2), Y(0.05)), (X(5), Y(-0.55))), stroke: sep)
  curve(((X(-5), Y(-1.42)), (X(-3.2), Y(-1.42)), (X(0), Y(-1.45)), (X(1.5), Y(-1.3)), (X(3.1), Y(-1.06))), stroke: sep)
  curve(((X(-5), Y(-1.65)), (X(-3.2), Y(-1.45)), (X(-1.5), Y(-0.95)), (X(0), Y(-0.72)), (X(1.6), Y(-1.15)),
         (X(3.1), Y(-1.05)), (X(5), Y(-0.9))), stroke: sep)

  // 固定点标记与标签
  txt(X(-0.55), Y(0.12), [PET1], size: 10pt)
  txt(X(2.48), Y(-0.30), [PES1], size: 10pt)
  ln((X(2.85), Y(-0.28)), (X(2.98), Y(-0.28)), stroke: st(ink, 0.8pt))
  ln((X(2.915), Y(-0.33)), (X(2.915), Y(-0.23)), stroke: st(ink, 0.8pt))
  txt(X(0.3), Y(-1.15), [PES2], size: 10pt)
  ln((X(0.05), Y(-1.12)), (X(0.18), Y(-1.12)), stroke: st(ink, 0.8pt))
  ln((X(0.115), Y(-1.17)), (X(0.115), Y(-1.07)), stroke: st(ink, 0.8pt))
  txt(X(2.75), Y(-1.25), [PIT1], size: 10pt)

  // 方框与刻度
  rect(x0, y0, x1, y1, fill: none, stroke: 1pt)
  for i in range(0, 8) {
    let p = -5 + i * 1.25
    ln((X(p), y1), (X(p), y1 - 8), stroke: 1pt)
    txt(X(p), y1 + 22, calc.round(p, digits: 1), size: 11pt)
  }
  for i in range(0, 7) {
    let d = -2 + i * 0.5
    ln((x0, Y(d)), (x0 + 8, Y(d)), stroke: 1pt)
    txt(x0 - 10, Y(d), str(d), size: 11pt)
  }
  txt((x0 + x1) / 2, 646, [φ (rad)], size: 13pt)
  txt(14, (y0 + y1) / 2, [δ], size: 13pt, angle: -90deg)
})
