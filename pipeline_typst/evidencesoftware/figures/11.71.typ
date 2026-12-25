// =====================================================================
// 图 11.71 —— 2005 年下半年 Linux 内核及其 Kconfig 文件的每周提交次数
// 原图：figures/11.71.png（773×1760，含上方 11.70 互相关小图及图注）
// 上：互相关 ACF（周），下：每周提交次数（对数纵轴）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 773
#let H = 1700
#let oy = 15
#let wcm = 10.2
#let K = kit(W, H, wcm, ox: 0, oy: oy)
#let (P, L, line, rect, txt, axes, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.axes, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(32), lang: "zh", region: "cn")

#context canvas({
  bg()
  let oc = rgb("#c86050")
  let blu = rgb("#1020c0")
  let cyan = rgb("#18d0e8")
  // ---- 上方互相关小图 ----
  let x0 = 148
  let x1 = 736
  let yb = 590
  let yt = 40
  let X(v) = x0 + (v + 25) / 50 * (x1 - x0)
  let Y(v) = yb - v / 0.86 * (yb - yt)
  axes(x0, yb, x1, yt,
    xt: ((X(-20), "-20"), (X(-10), "-10"), (X(0), "0"), (X(10), "10"), (X(20), "20")),
    yt: ((Y(0), "0.0"), (Y(0.2), "0.2"), (Y(0.4), "0.4"), (Y(0.6), "0.6"), (Y(0.8), "0.8")),
    w: 3.2, tick: 10, px: 30, xlabel: [周], ylabel: [ACF])
  draw.line(P(x0, Y(0.065)), P(x1, Y(0.065)), stroke: st(c: blu, w: 3.2, dash: "dashed"))
  let acf = ((-10, 0.08), (-5, 0.04), (-4, 0.06), (-3, 0.03), (-2, 0.05), (-1, 0.03), (0, 0.86), (1, 0.19), (2, 0.05), (3, 0.03), (4, 0.04), (5, 0.02), (8, 0.19), (9, 0.04), (11, 0.03), (16, 0.03), (24, 0.02))
  for (k, v) in acf {
    draw.line(P(X(k), Y(0)), P(X(k), Y(v)), stroke: st(c: oc, w: 3.4))
  }
  // 图注文字（原图内含）
  txt(168, 660, [图 11.70:], px: 30, anchor: "west")
  txt(420, 660, [互相关], px: 30, anchor: "west")
  txt(560, 660, [的], px: 30, anchor: "west")
  txt(340, 706, [源代码 线条], px: 30, anchor: "west")
  txt(168, 750, [glibc 库每周添加/删除量。数据来源], px: 30, anchor: "west")
  txt(168, 796, [González-Barahona.], px: 30, anchor: "west")
  txt(455, 780, [704], px: 18, anchor: "west")
  txt(505, 796, [Github–Local], px: 30, c: rgb("#c02880"), anchor: "west")

  // ---- 下方每周提交次数 ----
  let px0 = 148
  let px1 = 740
  let pyb = 1610
  let pyt = 900
  let PX(v) = px0 + v / 130 * (px1 - px0)
  let PY(v) = pyb - (calc.log(v, base: 10) - calc.log(50, base: 10)) / (calc.log(1500, base: 10) - calc.log(50, base: 10)) * (pyb - pyt)
  axes(px0, pyb, px1, pyt,
    xt: ((PX(20), "7月"), (PX(75), "9月"), (PX(122), "11月")),
    yt: ((PY(50), "50"), (PY(100), "100"), (PY(200), "200"), (PY(500), "500"), (PY(1000), "1000")),
    w: 3.2, tick: 10, px: 30, xlabel: [日期], ylabel: [提交])
  // 红线：Kconfig
  let kc = ((0, 70), (4, 95), (8, 200), (12, 1000), (16, 300), (20, 75), (24, 200), (26, 480), (30, 110), (34, 90), (38, 190), (42, 210), (44, 170), (48, 60), (50, 50), (54, 250), (58, 340), (62, 360), (66, 850), (70, 760), (76, 150), (80, 130), (86, 90), (90, 85), (94, 85), (98, 100), (102, 820), (106, 900), (110, 960), (114, 700), (118, 400), (122, 350), (128, 300))
  line(kc.map(p => (PX(p.at(0)), PY(p.at(1)))), c: red, w: 3.0)
  // 青线：Linux 内核
  let ln = ((0, 75), (4, 200), (8, 650), (12, 1000), (16, 420), (20, 200), (24, 300), (28, 420), (32, 320), (36, 170), (40, 150), (44, 520), (48, 860), (52, 980), (58, 400), (62, 480), (66, 300), (70, 240), (76, 200), (80, 210), (86, 250), (90, 1100), (94, 1200), (98, 1050), (102, 700), (106, 500), (110, 380), (114, 450), (118, 600), (122, 500), (128, 400))
  line(ln.map(p => (PX(p.at(0)), PY(p.at(1)))), c: cyan, w: 3.0)
  // 图例
  rect(560, 1480, 590, 1500, fill: red, c: black, w: 2.0)
  txt(602, 1490, [Kconfig], px: 30, anchor: "west")
  rect(560, 1532, 590, 1552, fill: cyan, c: black, w: 2.0)
  txt(602, 1542, [Linux内核], px: 30, anchor: "west")
})
