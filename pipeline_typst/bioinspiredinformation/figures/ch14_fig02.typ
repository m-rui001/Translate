// =====================================================================
//  图 ch14_fig02 —— 蝙蝠回声定位的三种声信号类型（a、b、c）
//  (a) 短促宽带脉冲串（竖条表示脉冲组）+ 多回波；
//  (b) 窄带调频（FM）下扫脉冲 + 回波；(c) 更宽带的 FM 脉冲 + 多回波
//  原图：figures/ch14_fig02.png（685×129），横轴为时间方向（隐含）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 129, wcm: 14.0)
#let (P, rect, txt, pl, curve, u) = (kit.P, kit.rect, kit.txt, kit.pl, kit.curve, kit.u)
#set page(width: 14.0cm, height: 129 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")

// 调频下扫脉冲：频率由低到高（波形变密）、振幅由大到小，画成一条连续折线
#let fm-call(x0, y0, w, h, col: ink, t: 2pt) = {
  let pts = ()
  let n = 160
  for i in range(n) {
    let s = i / (n - 1)
    let phase = 3.14159 * (2 * 5 * s + 32 * s * s) // 瞬时频率随 s 线性上升
    let amp = 1 - 0.55 * s
    pts.push((x0 + s * w, y0 + amp * (h / 2) * calc.sin(phase)))
  }
  pl(pts, stroke: st(col, t))
}

// 虚线回波箭头（细、朝左/右下）
#let echo-arrow(a, b, scale: 1.0) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(rgb("#333333"), 0.9pt, dash: (3pt, 2pt)), mark: (end: "stealth", scale: 0.45 * scale, fill: rgb("#333333")))
}
// 回波小波形（虚线细调频线）
#let echo(x0, y0, w, h) = {
  let pts = ()
  for i in range(60) {
    let s = i / 59
    let phase = 3.14159 * (2 * 5 * s + 26 * s * s)
    pts.push((x0 + s * w, y0 + 0.45 * (h / 2) * calc.sin(phase)))
  }
  pl(pts, stroke: st(rgb("#666666"), 0.8pt))
}

#context canvas({
  draw.rect(P(0, 0), P(685, 129), fill: white, stroke: none)

  // ================= (a) 短促脉冲组 =================
  txt(4, 16, [(a)], size: 12pt)
  // 三个短脉冲组：每组若干细竖条
  for g in range(3) {
    let gx = 12 + g * 26
    for k in range(4) {
      let x = gx + k * 4.5
      draw.line(P(x, 22), P(x, 86), stroke: st(ink, 2.2pt))
    }
  }
  // 回波（右下方向小箭头与细波形）
  echo-arrow((90, 38), (120, 42))
  echo-arrow((98, 56), (126, 52))
  echo-arrow((88, 74), (118, 70))
  echo(128, 48, 42, 30)
  echo(136, 72, 44, 28)

  // ================= (b) 窄带 FM =================
  txt(188, 16, [(b)], size: 12pt)
  fm-call(200, 56, 64, 62, col: ink, t: 1.8pt)
  echo-arrow((272, 40), (304, 44))
  echo-arrow((278, 58), (308, 54))
  echo-arrow((270, 76), (300, 72))
  echo(312, 54, 44, 30)
  echo(320, 80, 42, 26)

  // ================= (c) 宽带 FM =================
  txt(404, 16, [(c)], size: 12pt)
  fm-call(416, 56, 72, 66, col: ink, t: 1.8pt)
  echo-arrow((496, 32), (540, 46))
  echo-arrow((500, 44), (556, 62))
  echo-arrow((498, 58), (548, 86))
  echo-arrow((502, 68), (566, 100))
  echo-arrow((494, 76), (520, 106))
  echo(560, 54, 54, 32)
  echo(568, 84, 54, 32)
})