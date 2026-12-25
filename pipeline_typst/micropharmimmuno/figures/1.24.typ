// =====================================================================
// 图 1.24 —— 抗体（免疫球蛋白）的结构：(a) 结构域示意图；(b) 三维飘带模型
// 原图：1.24.jpg（936×364）
// 说明：(b) 为蛋白质三维结构的矢量示意近似（保留两臂与 Fc 的折叠轮廓与配色）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 364
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let dome = rgb("#7a4a94")      // 重链恒定区（深紫）
#let dome-d = rgb("#4e2c62")
#let lvar = rgb("#e6d6ec")      // 重链可变区（浅紫）
#let lvar-d = rgb("#a98cba")
#let cvar = rgb("#cfe2a8")      // 轻链可变区（浅绿）
#let cvar-d = rgb("#8ea864")
#let ccon = rgb("#7a9a3a")      // 轻链恒定区（深绿）
#let ccon-d = rgb("#4e6820")

// 圆角矩形（带深色描边）
#let rrect(x0, y0, x1, y1, fill, edge, r: 9pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st(edge, 1.4pt), radius: r)
}
// 旋转的圆角矩形（四个角点经旋转）
#let rot-rect(cx, cy, w, h, ang, fill, edge, r: 9pt) = {
  let a = ang / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  // 用 8 点近似圆角
  let pts = ()
  for (sx, sy) in ((-1, -1), (1, -1), (1, 1), (-1, 1)) {
    pts.push(rp(sx * w / 2, sy * h / 2))
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: st(edge, 1.4pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 结构域示意图 =================
  // ---- 重链（紫色）：两臂上半段（可变）+ 两臂下半段（CH1）+ 两条 Fc 柱 ----
  // 左臂（自铰链向左上方倾斜约 -45°）
  rot-rect(154, 106, 40, 72, -45deg, dome, dome-d)   // CH1 左
  rot-rect(122, 74, 40, 72, -45deg, lvar, lvar-d)    // VH 左
  // 右臂
  rot-rect(228, 106, 40, 72, 45deg, dome, dome-d)   // CH1 右
  rot-rect(260, 74, 40, 72, 45deg, lvar, lvar-d)    // VH 右
  // Fc：两根竖直柱，每根分上下两节
  rrect(158, 160, 188, 243, dome, dome-d)  // 左 CH2
  rrect(158, 249, 188, 336, dome, dome-d)  // 左 CH3
  rrect(194, 160, 224, 243, dome, dome-d)  // 右 CH2
  rrect(194, 249, 224, 336, dome, dome-d)  // 右 CH3

  // ---- 轻链（绿色）：每臂外侧两节 ----
  rot-rect(136, 124, 40, 72, -45deg, ccon, ccon-d)    // CL 左
  rot-rect(104, 92, 40, 72, -45deg, cvar, cvar-d)    // VL 左
  rot-rect(246, 124, 40, 72, 45deg, ccon, ccon-d)    // CL 右
  rot-rect(278, 92, 40, 72, 45deg, cvar, cvar-d)    // VL 右

  // ---- 铰链区二硫键（黑色短线）----
  draw.line(P(170, 140), P(170, 160), stroke: st(ink, 1.8pt))
  draw.line(P(212, 140), P(212, 160), stroke: st(ink, 1.8pt))
  draw.line(P(176, 146), P(206, 146), stroke: st(ink, 1.4pt))
  draw.line(P(176, 154), P(206, 154), stroke: st(ink, 1.4pt))
  // 轻链-重链间二硫键
  draw.line(P(122, 132), P(134, 140), stroke: st(ink, 1.6pt))
  draw.line(P(260, 132), P(248, 140), stroke: st(ink, 1.6pt))

  // ---- 左侧括号：Fab region / Fc region ----
  draw.line(P(46, 48), P(32, 48), P(32, 192), P(40, 192), stroke: st(ink, 1.3pt))
  txt(18, 108, [Fab], size: 8.2pt)
  txt(16, 126, [区], size: 8.2pt)
  draw.line(P(46, 224), P(32, 224), P(32, 342), P(46, 342), stroke: st(ink, 1.3pt))
  txt(16, 274, [Fc], size: 8.2pt)
  txt(14, 292, [区], size: 8.2pt)

  // ---- 右侧括号：variable region / constant region ----
  draw.line(P(380, 44), P(398, 44), P(398, 150), P(386, 150), stroke: st(ink, 1.3pt))
  txt(412, 78, [可变], size: 8pt)
  txt(412, 96, [区], size: 8pt)
  draw.line(P(386, 170), P(398, 170), P(398, 340), P(380, 340), stroke: st(ink, 1.3pt))
  txt(412, 238, [恒定], size: 8pt)
  txt(412, 256, [区], size: 8pt)

  // ---- 内部标注 ----
  txt(340, 190, [轻], size: 8pt)
  txt(340, 208, [链], size: 8pt)
  draw.line(P(326, 196), P(274, 156), stroke: st(ink, 1pt))
  txt(238, 246, [重], size: 8pt, anchor: "west")
  txt(238, 264, [链], size: 8pt, anchor: "west")
  draw.line(P(236, 254), P(224, 254), stroke: st(ink, 1pt))

  // ---- 顶部：disulfide bonds 与 antigen-binding site ----
  txt(200, 42, [二硫键], size: 8.4pt)
  draw.line(P(190, 50), P(170, 140), stroke: st(ink, 1pt))
  draw.line(P(214, 50), P(212, 140), stroke: st(ink, 1pt))
  txt(190, 12, [抗原结合位点], size: 8.4pt)
  // 两条弯箭头指向两臂末端
  curve(((148, 26), (130, 44), (108, 56), (92, 62)), stroke: st(ink, 1.3pt))
  pl(((86, 64), (100, 56), (96, 72)), fill: ink, stroke: none, close: true)
  curve(((234, 26), (252, 44), (274, 56), (290, 62)), stroke: st(ink, 1.3pt))
  pl(((296, 64), (286, 72), (282, 56)), fill: ink, stroke: none, close: true)

  txt(200, 356, [(a)], size: 9pt)

  // ================= (b) 三维飘带模型（矢量示意近似） =================
  let p1 = rgb("#8a4aa8")   // 紫
  let p2 = rgb("#c8a8d8")   // 浅紫
  let p3 = rgb("#8aa84a")   // 绿
  let p4 = rgb("#b8d888")   // 浅绿
  let p5 = rgb("#d8a8c8")   // 粉紫
  // 左下结构域（重链 Fc，紫色）
  for (pts, col, t) in (
    (((540, 160), (556, 140), (600, 132), (640, 146), (656, 170)), p1, 16pt),
    (((540, 170), (560, 196), (604, 202), (644, 192), (668, 168)), p1, 14pt),
    (((604, 150), (590, 170), (600, 188)), p2, 8pt),
    (((636, 152), (628, 174), (640, 190)), p2, 8pt),
    (((548, 230), (566, 214), (600, 216), (636, 232), (650, 256)), p1, 16pt),
    (((560, 256), (590, 272), (630, 270), (660, 252)), p1, 14pt),
    (((600, 232), (616, 248), (612, 262)), p2, 8pt),
    (((580, 244), (598, 238), (622, 252)), p2, 8pt),
    // 中间连接段（两条长链向上伸展）
    (((604, 130), (590, 112), (610, 96), (636, 84), (650, 60)), p2, 7pt),
    (((616, 140), (640, 110), (668, 94), (676, 66)), p1, 7pt),
    // 左上结构域（绿色 + 紫）
    (((590, 84), (560, 62), (530, 44), (506, 42), (492, 58)), p2, 13pt),
    (((498, 42), (522, 36), (548, 48), (556, 66)), p1, 12pt),
    (((530, 78), (544, 96), (566, 98), (584, 86), (592, 68)), p3, 13pt),
    (((536, 58), (548, 72), (566, 68)), p4, 8pt),
    (((520, 90), (540, 106), (558, 106)), p3, 9pt),
    // 右上结构域（浅紫 + 绿）
    (((690, 86), (712, 66), (742, 50), (772, 48), (786, 64)), p2, 14pt),
    (((700, 70), (724, 84), (752, 84), (774, 70)), p5, 12pt),
    (((740, 52), (762, 58), (778, 78)), p5, 8pt),
    (((790, 80), (812, 62), (842, 50), (876, 52), (890, 68)), p3, 14pt),
    (((800, 96), (826, 104), (854, 98), (878, 82)), p4, 12pt),
    (((826, 66), (836, 82), (858, 86)), p3, 9pt),
    (((872, 62), (882, 80), (876, 96)), p3, 9pt),
    (((736, 102), (756, 106), (778, 98), (792, 82)), p1, 11pt),
  ) {
    curve(pts, stroke: (paint: col, thickness: t, cap: "round", join: "round"))
  }

  txt(682, 356, [(b)], size: 9pt)
})
