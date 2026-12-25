// =====================================================================
// 图 10-10 —— 格陵兰冰芯记录的温度与积雪积累速率（0–17 kyr BP）
// 原图：figures/ch10_fig10.png（1063×961）
// 粉线：气温（左轴，°C）；蓝线：积雪与冰积累速率（右轴，m/yr）。
// 虚线标出小冰期、中世纪暖期、新仙女木事件及全新世/更新世界线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1063
#let H = 961
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh", region: "cn")

#let c-pink = rgb("#c8287a")
#let c-blue = rgb("#2c9ad0")

#let X(k) = 100 + k * (930 - 100) / 17.0
#let YT(t) = 80 + (-25 - t) * (860 - 80) / 35.0
#let YA(a) = 860 - (a - 0.05) * (860 - 80) / 0.25

#let interp(pts, k) = {
  let v = pts.at(0).at(1)
  for i in range(pts.len() - 1) {
    let (a0, v0) = pts.at(i)
    let (a1, v1) = pts.at(i + 1)
    if k >= a0 and k <= a1 { v = v0 + (v1 - v0) * (k - a0) / (a1 - a0) }
  }
  v
}

// 温度（°C）与积累速率（m/yr）控制点（据原图走向重建）
#let temp = ((0, -31.5), (0.5, -32), (1, -30.6), (1.3, -30.5), (1.8, -29.5), (2.5, -29.8), (3, -29.4), (3.6, -29.5), (4.2, -30.8), (4.8, -30.6), (5.3, -30.0), (5.8, -29.4), (6.3, -30.0), (6.8, -30.5), (7.3, -30.0), (7.8, -28.5), (8.3, -29.5), (8.7, -28.4), (9.2, -29.5), (9.7, -29.2), (10.2, -30.5), (10.7, -32.5), (11.0, -34.2), (11.3, -35.0), (11.5, -38.5), (11.8, -44.5), (12.1, -47.5), (12.4, -46.5), (12.6, -48.5), (12.8, -51.0), (13.1, -44.0), (13.4, -42.0), (13.7, -41.0), (14.0, -40.5), (14.4, -39.5), (14.9, -32.0), (15.0, -43.0), (15.4, -44.0), (15.8, -45.2), (16.2, -44.0), (16.5, -46.5), (16.8, -47.0), (17.0, -48.0))
#let acc = ((0, 0.235), (0.5, 0.24), (1, 0.245), (1.3, 0.248), (1.8, 0.232), (2.3, 0.236), (2.8, 0.225), (3.2, 0.250), (3.6, 0.236), (4.0, 0.228), (4.6, 0.242), (5.2, 0.238), (5.8, 0.226), (6.3, 0.240), (6.8, 0.230), (7.3, 0.238), (7.8, 0.230), (8.3, 0.233), (8.8, 0.240), (9.2, 0.225), (9.6, 0.240), (10.0, 0.215), (10.4, 0.200), (10.8, 0.182), (11.2, 0.170), (11.5, 0.158), (11.7, 0.130), (12.0, 0.075), (12.4, 0.070), (12.7, 0.070), (13.0, 0.080), (13.3, 0.115), (13.7, 0.130), (14.1, 0.120), (14.5, 0.140), (14.9, 0.165), (15.0, 0.090), (15.4, 0.082), (15.8, 0.075), (16.2, 0.080), (16.6, 0.072), (17.0, 0.078))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 图框
  rect(100, 80, 930, 860, stroke: st(ink, 1.6pt))
  // 左轴温度刻度
  for t in range(-60, -24, step: 5) {
    ln((100, YT(t)), (112, YT(t)), stroke: st(ink, 1.2pt))
    txt(88, YT(t), str(t), size: 11pt, anchor: "east")
  }
  txt(32, 470, [气温（摄氏度）], size: 12pt, angle: 90deg)
  // 右轴积累速率刻度
  for i in range(1, 7) {
    let a = i * 0.05
    ln((918, YA(a)), (930, YA(a)), stroke: st(ink, 1.2pt))
    txt(942, YA(a), str(calc.round(a, digits: 2)), size: 11pt, anchor: "west")
  }
  txt(1000, 470, [积累量（米/年）], size: 12pt, angle: 90deg)
  // 横轴 0..17
  for k in range(0, 18) {
    ln((X(k), 848), (X(k), 860), stroke: st(ink, 1.2pt))
    if k in (0, 5, 10, 15, 17) {
      txt(X(k), 884, str(k), size: 11pt)
    }
  }
  for i in range(0, 34) {
    let k = i * 0.5
    ln((X(k), 852), (X(k), 860), stroke: st(ink, 0.8pt))
  }
  txt(515, 922, [距今千年], size: 12pt)

  // 垂直虚线（小冰期、中世纪暖期、新仙女木、全新世/更新世）
  for k in (1.3, 1.6, 11.8, 13.0) {
    draw.line(P(X(k), 80), P(X(k), 860), stroke: st(luma(110), 1.2pt, dash: "dashed"))
  }
  // 顶部标注
  txt(230, 24, [小冰期], size: 11pt, anchor: "west")
  draw.line(P(190, 14), P(220, 34), P(138, 34), stroke: st(ink, 1.4pt))
  draw.line(P(138, 34), P(138, 46), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.line(P(220, 34), P(220, 46), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(290, 52, [中世纪暖期], size: 11pt, anchor: "west")
  txt(650, 24, [全新世], size: 11pt, anchor: "east")
  txt(650, 48, [世], size: 11pt, anchor: "east")
  txt(790, 24, [更新世], size: 11pt, anchor: "west")
  txt(790, 48, [世], size: 11pt, anchor: "west")
  draw.line(P(720, 34), P(670, 34), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  draw.line(P(735, 34), P(785, 34), stroke: st(ink, 1.4pt), mark: (end: "stealth", scale: 0.7, fill: ink))
  txt(745, 138, [新仙女木期], size: 11pt, angle: 90deg)

  // 温度曲线（粉红）
  let tp = ()
  for i in range(0, 1701) {
    let k = i * 0.01
    let t = interp(temp, k) + 0.35 * calc.sin(k * 17.0) + 0.28 * calc.sin(k * 37.0 + 0.5) + 0.18 * calc.sin(k * 73.0 + 1.2)
    tp.push((X(k), YT(calc.max(-59, calc.min(-26, t)))))
  }
  pl(tp, stroke: st(c-pink, 1.8pt))
  // 积累曲线（蓝色）
  let ap = ()
  for i in range(0, 1701) {
    let k = i * 0.01
    let a = interp(acc, k) + 0.004 * calc.sin(k * 15.0 + 0.4) + 0.003 * calc.sin(k * 33.0 + 1.1)
    ap.push((X(k), YA(calc.max(0.05, calc.min(0.30, a)))))
  }
  pl(ap, stroke: st(c-blue, 2.4pt))

  // 曲线名称
  txt(290, 145, [温度], size: 15pt, fill: c-pink)
  txt(320, 380, [积累], size: 15pt, fill: c-blue)
  txt(320, 412, [积雪与冰], size: 15pt, fill: c-blue)
})
