// =====================================================================
// 图 11.13  EMMA 环及注/引出踢轨系统、15 MeV 轨道（四极透镜中粗蓝线）
// 原图：fig_11_12.png（886×812 px），zpop 输出风格（Y–X 平面）
// 环上 42 个四极透镜（小方框）沿半径分布，两处间隙为注入/引出 septum 与 kicker。
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(886, 812, wcm: 13)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "en")

#let blue = rgb("#1a3a9a")

#context canvas({
  rect(0, 0, 886, 812, fill: white, stroke: none)
  // 像素坐标（0 在中央竖线 x≈411；y 顶部约 25）
  let X(x) = 411 + x * 142
  let Y(y) = 25 + y * 134.5
  // 环几何：圆心 (0.08, 2.72)，半径 2.70
  let cx = 0.08
  let cy = 2.72
  let R = 2.70
  let pos(a) = (X(cx + R * calc.sin(a)), Y(cy + R * calc.cos(a)))

  // 坐标轴与边框
  ln((40, 25), (40, 770), stroke: 0.8pt)
  ln((40, 770), (885, 770), stroke: 0.8pt)
  ln((411, 25), (411, 770), stroke: 0.5pt)
  ln((40, 25), (885, 25), stroke: 0.5pt)
  ln((885, 25), (885, 770), stroke: 0.5pt)
  // y 轴刻度 0..5
  for i in range(0, 6) {
    let yy = Y(i)
    ln((40, yy), (150, yy), stroke: st(rgb("#888888"), 0.4pt, dash: "dashed"))
    txt(32, yy, str(i), size: 12pt, anchor: "right")
  }
  // x 轴刻度 -2..3
  for x in (-2, -1, 0, 1, 2, 3) {
    let xx = X(x)
    ln((xx, 770), (xx, 700), stroke: st(rgb("#888888"), 0.4pt, dash: "dashed"))
    txt(xx, 792, str(x), size: 12pt)
  }
  txt(60, 62, [Y], size: 17pt)
  txt(60, 92, [(m)], size: 14pt)
  txt(770, 745, [X], size: 17pt)
  txt(818, 745, [(m)], size: 14pt)

  // 环上 42 个四极透镜；在顶部 a≈0 附近留出注/引出间隙
  let n = 42
  for i in range(0, n) {
    let a = i / n * 2 * calc.pi
    // 顶部间隙跳过 2 个（a ∈ ±0.10 rad）
    if calc.abs(a - 0) > 0.09 and calc.abs(a - 2 * calc.pi) > 0.09 {
      let c = pos(a)
      // 切向角度（屏幕坐标）
      let ang = calc.atan2(calc.cos(a) * 134.5, -calc.sin(a) * 142)
      let wx = 11
      let hy = 15
      let cs = calc.cos(ang)
      let sn = calc.sin(ang)
      let corner(dx, dy) = (c.at(0) + dx * cs - dy * sn, c.at(1) + dx * sn + dy * cs)
      pl((corner(-wx, -hy), corner(wx, -hy), corner(wx, hy), corner(-wx, hy)),
         fill: white, stroke: st(ink, 0.9pt), close: true)
      // 四极内的蓝色短粗线（15 MeV 轨道）
      ln(corner(-wx + 3, 0), corner(wx - 3, 0), stroke: st(blue, 1.8pt))
    }
  }
  // 间隙处的轨道折线（septum/kicker 附近）
  pl(((X(0.0), Y(0.16)), (X(0.05), Y(0.03)), (X(0.35), Y(0.02))), stroke: st(ink, 1pt))
  pl(((X(0.0), Y(0.42)), (X(0.1), Y(0.04)), (X(0.42), Y(0.04))), stroke: st(ink, 1pt))
  // 踢轨方框
  pl(((X(0.42), Y(0.0)), (X(0.55), Y(0.0)), (X(0.55), Y(0.10)), (X(0.42), Y(0.10))), stroke: st(ink, 1pt), close: true)
  pl(((X(0.58), Y(0.05)), (X(0.75), Y(0.05)), (X(0.75), Y(0.22)), (X(0.58), Y(0.22))), stroke: st(ink, 1pt), close: true)

  // 文字标注与指向线
  txt(345, 172, [注入], size: 10pt, anchor: "right")
  txt(345, 194, [切割磁铁], size: 10pt, anchor: "right")
  ln((352, 180), (405, 80), stroke: st(ink, 0.8pt))
  txt(505, 82, [冲击磁铁], size: 10pt)
  txt(505, 102, [1], size: 10pt)
  txt(600, 92, [冲击磁铁], size: 10pt)
  txt(600, 112, [2], size: 10pt)
  txt(52, 555, [引出], size: 10pt)
  txt(52, 577, [切割磁铁], size: 10pt)
  txt(180, 442, [冲击磁铁], size: 10pt)
  txt(180, 462, [4], size: 10pt)
  txt(255, 500, [冲击磁铁], size: 10pt)
  txt(255, 520, [3], size: 10pt)
})
