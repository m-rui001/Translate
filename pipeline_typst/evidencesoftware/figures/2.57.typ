// 图 2.57 —— 35 个项目的左右区间估计（红=左段，蓝=右段，绿圈=端点）
// 原图：figures/2.57.png（730×757）
// 说明：每行一个案例，红线段连接左端点与中点，蓝线段连接中点与右端点，
// 段端用绿色圆圈标出；纵轴为案例序号 1—35，横轴为 0—200 的估计值。
#import "hug13_kit.typ": *

#fig(730, 757, wcm: 10.5, (u, P) => {
  let redc = rgb("#ff2020")
  let bluec = rgb("#2020ff")
  let grnc = rgb("#00e000")
  let X(v) = 95 + v * 2.57
  let Y(i) = 675 - i * 18.06
  line(u, ((90, 43), (90, 675)), color: ink, w: 1.5pt)
  line(u, ((90, 675), (612, 675)), color: ink, w: 1.5pt)
  for v in (0, 50, 100, 150, 200) {
    line(u, ((X(v), 675), (X(v), 667)), color: ink, w: 1.3pt)
    txt(u, X(v), 706, str(v), size: 9.75pt)
  }
  for i in (0, 5, 10, 15, 20, 25, 30, 35) {
    line(u, ((90, Y(i)), (82, Y(i))), color: ink, w: 1.3pt)
    txt(u, 72, Y(i), str(i), size: 8.5pt, anchor: "east")
  }
  // 每行的左端点、中点、右端点
  let rows = ()
  for i in range(1, 36) {
    let l = 50 + calc.rem(i * 13, 38)
    let m = 88 + calc.rem(i * 7, 30)
    let r = 105 + calc.rem(i * 17, 45)
    // 少数案例具有较长的右区间或左区间
    if i == 6 or i == 20 or i == 21 or i == 22 or i == 34 or i == 35 { r = 200 }
    if i == 30 or i == 31 or i == 32 { r = 168 }
    if i == 29 or i == 28 { r = 145 }
    if i == 25 { r = 190 }
    if i == 27 or i == 26 { r = 190 }
    rows.push((l, m, r))
  }
  for i in range(rows.len()) {
    let rr = rows.at(i)
    let y = Y(i + 1)
    let lx = X(rr.at(0))
    let mx = X(rr.at(1))
    let rx = X(rr.at(2))
    line(u, ((lx, y), (mx, y)), color: redc, w: 2.0pt)
    line(u, ((mx, y), (rx, y)), color: bluec, w: 2.0pt)
    circle(u, lx, y, 6, fill: none, color: grnc, w: 1.8pt)
    circle(u, mx, y, 6, fill: none, color: grnc, w: 1.8pt)
    circle(u, rx, y, 6, fill: none, color: grnc, w: 1.8pt)
  }
  txt(u, 360, 748, [值之间], size: 11pt)
})
