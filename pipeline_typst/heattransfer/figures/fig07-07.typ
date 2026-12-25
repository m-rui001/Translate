// 图 7.7 圆管充分发展湍流中的速度与温度剖面（不同 Pr 数）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15.09cm, height: 5.42cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let pw = 1521
#let ph = 547
#let u = 15.0 / pw
#let P(x, y) = (x * u, -y * u)
#let L(x, y, s, size: 9pt, anchor: "center", rot: 0deg) = {
  let body = if rot == 0deg { text(size: size)[#s] } else { rotate(rot, reflow: true, text(size: size)[#s]) }
  draw.content(P(x, y), body, anchor: anchor)
}
#let arrow(a, b, stroke: 1.1pt, mark: "stealth") = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: mark, fill: black))
#context canvas({
  draw.rect(P(0, 0), P(pw, ph), fill: white, stroke: none)
  // 管壁（上下粗线）与中心线
  let yt = 65.0
  let yb = 370.0
  let yc = (yt + yb) / 2
  draw.line(P(150, yt), P(1420, yt), stroke: 6.0pt)
  draw.line(P(150, yb), P(1420, yb), stroke: 6.0pt)
  draw.line(P(35, yc), P(1500, yc), stroke: 1.8pt, dash: (34pt, 10pt))
  L(1518, yc, [ζ], size: 13pt)
  // ===== 左：速度剖面 =====
  // 中心线竖线
  draw.line(P(260, 40), P(260, 460), stroke: 2.2pt)
  draw.line(P(425, 40), P(425, 460), stroke: 2.2pt)
  draw.line(P(465, 40), P(465, 460), stroke: 2.2pt)
  // 近壁斜坡阴影
  let hatch_left = ((150, yt + 10), (200, yt + 30), (245, 165), (260, 230), (260, 205), (215, 150), (152, 130))
  let hl = ()
  for p in hatch_left { hl.push(P(p.at(0), p.at(1))) }
  draw.line(..hl, close: true, stroke: 1.6pt)
  for k in range(0, 8) {
    draw.line(P(165 + k * 8, 95 + k * 6), P(160 + k * 8, 122 + k * 5), stroke: 1.4pt)
  }
  // 速度剖面（钝平的核心 + 近壁陡降）
  let vprof = ()
  let vpts = ((150, 300), (160, 275), (190, 225), (240, 170), (300, 115), (370, 92), (455, 82), (550, 88), (600, 105), (635, 155), (650, 230), (650, 320), (620, 345), (540, 340), (470, 330), (400, 332), (300, 336), (200, 340), (150, 340))
  for p in vpts { vprof.push(P(p.at(0), p.at(1))) }
  draw.line(..vprof, stroke: 3.0pt)
  // 轴线与刻度 u、u_max
  L(245, 435, [0], size: 13pt)
  L(425, 435, $overline(u)$, size: 13pt)
  L(465, 438, $u_"max"$, size: 13pt)
  arrow((230, 410), (605, 410), stroke: 2.2pt)
  L(625, 408, [u], size: 13pt)
  // ===== 中：Pr ≫ 1 / Pr ~ 1 温度剖面 =====
  draw.line(P(665, 40), P(665, 460), stroke: 2.2pt)
  draw.line(P(835, 40), P(835, 460), stroke: 2.2pt)
  draw.line(P(985, 40), P(985, 460), stroke: 2.2pt)
  // 温度剖面（Pr order of one）：中心平坦，近壁变陡
  let tprof = ()
  let tpts = ((670, 300), (685, 250), (720, 195), (780, 150), (860, 125), (925, 135), (965, 180), (985, 250), (990, 330), (950, 345), (860, 338), (760, 342), (690, 340), (670, 340))
  for p in tpts { tprof.push(P(p.at(0), p.at(1))) }
  draw.line(..tprof, stroke: 3.0pt)
  // 边界层内极大/极薄剖面（Pr ≫ 1）：贴壁竖直曲线
  let ppr1 = ()
  let pp1 = ((672, 150), (680, 105), (720, 80), (800, 78), (900, 80), (960, 100), (985, 160), (990, 230), (900, 300), (790, 320), (725, 335), (672, 340))
  for p in pp1 { ppr1.push(P(p.at(0), p.at(1))) }
  draw.line(..ppr1, stroke: 3.0pt)
  // 标签：Pr >> 1 与 Pr = order of one
  L(815, 110, [$"Pr" >> 1$], size: 15pt, anchor: "start")
  draw.line(P(800, 120), P(760, 130), P(720, 90), stroke: 1.8pt)
  arrow((760, 130), (700, 105), stroke: 1.8pt)
  L(800, 270, [$"Pr" = "order of one"$], size: 15pt, anchor: "start")
  draw.line(P(780, 278), P(730, 278), P(690, 250), stroke: 1.8pt)
  arrow((730, 278), (690, 250), stroke: 1.8pt)
  // 温度轴
  L(665, 435, $T_b$, size: 13pt)
  L(835, 435, $T_w$, size: 13pt)
  arrow((650, 410), (900, 410), stroke: 2.2pt)
  L(920, 408, [T], size: 13pt)
  // ===== 右：Pr ≪ 1 温度剖面（近似直线） =====
  draw.line(P(1045, 40), P(1045, 460), stroke: 2.2pt)
  draw.line(P(1215, 40), P(1215, 460), stroke: 2.2pt)
  draw.line(P(1355, 40), P(1355, 460), stroke: 2.2pt)
  let ppl = ()
  let pplpts = ((1060, 320), (1065, 240), (1080, 170), (1105, 115), (1150, 88), (1220, 82), (1290, 98), (1335, 140), (1360, 220), (1370, 320), (1330, 340), (1200, 330), (1100, 340), (1060, 340))
  for p in pplpts { ppl.push(P(p.at(0), p.at(1))) }
  draw.line(..ppl, stroke: 3.0pt)
  L(1160, 250, [$"Pr" << 1$], size: 15pt, anchor: "start")
  draw.line(P(1145, 255), P(1100, 250), P(1075, 220), stroke: 1.8pt)
  arrow((1100, 250), (1075, 215), stroke: 1.8pt)
  L(1045, 435, $T_b$, size: 13pt)
  L(1215, 435, $T_w$, size: 13pt)
  arrow((1030, 410), (1280, 410), stroke: 2.2pt)
  L(1300, 408, [T], size: 13pt)
})
