// =====================================================================
// p128_0 —— 生产阶段（生长/维持/妊娠/泌乳）与蛋白供需、日粮粗蛋白关系
// 原图：p128_0.jpg（933×470）
// 内容：左轴 Supply or demand for protein 5–40（自上而下递增，反序），
//       右轴 Dietary Crude Protein (%) 0–14；深红 U 形曲线 "protein demand"；
//       灰色阴影区为瘤胃可降解蛋白，y=235 水平虚线为 rumen microbial protein supply；
//       两条竖直双向箭头：rumen degradable protein（下）与 undegraded dietary protein（上）；
//       横轴为五个生产阶段（rapid growth … lactation）。
// 说明：几何与曲线由原图像素量取/追踪，左右轴刻度按原图反序/正序绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 933
#let H = 470
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, lang: "zh", region: "cn")

#let curve-col = rgb("#9e1b2c")
#let axis-col = rgb("#222222")

// 左轴：值 5 在 y=5，40 在 y=398（每 5 约 56.1px）；右轴：0 在 y=420，14 在 y=115
#let YL(v) = 5 + (v - 5) * 11.23
#let YR(v) = 420 - v * 305 / 14

// 需求曲线（像素坐标，由原图深红像素追踪）
#let pts = (
  (116, 8), (130, 15), (145, 25), (160, 38), (175, 50), (190, 62),
  (205, 74), (220, 88), (235, 104), (250, 123), (265, 141), (280, 165),
  (295, 195), (310, 219), (325, 240), (340, 260), (350, 275), (380, 308),
  (410, 326), (440, 334), (470, 340), (500, 342), (530, 343), (560, 340),
  (590, 325), (620, 295), (650, 253), (680, 202), (710, 139), (740, 73),
  (770, 26), (780, 10),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 灰色阴影区（瘤胃可降解蛋白） ----------------
  rect(105, 235, 780, 408, fill: rgb("#e6e6e6"), stroke: none)

  // ---------------- 坐标轴 ----------------
  draw.line(P(105, 5), P(105, 408), stroke: st(axis-col, 1pt))
  draw.line(P(105, 408), P(782, 408), stroke: st(axis-col, 1pt))
  draw.line(P(800, 30), P(800, 420), stroke: st(axis-col, 1pt))
  // 左轴刻度 5–40
  for i in range(0, 8) {
    let v = 5 + i * 5
    let y = YL(v)
    draw.line(P(98, y), P(105, y), stroke: st(axis-col, 0.8pt))
    txt(93, y, str(v), size: 6.4pt, anchor: "east")
  }
  // 右轴刻度 0–14
  for i in range(0, 8) {
    let v = i * 2
    let y = YR(v)
    draw.line(P(800, y), P(807, y), stroke: st(axis-col, 0.8pt))
    txt(813, y, str(v), size: 6.4pt, anchor: "west", weight: "bold")
  }
  // 轴标题
  txt(24, 200, [蛋白质供给或需求], size: 7.4pt, weight: "bold", angle: -90deg)
  txt(882, 200, [饲粮粗蛋白（%）], size: 7.4pt, weight: "bold", angle: -90deg)

  // ---------------- 水平虚线与阴影标签 ----------------
  draw.line(P(105, 235), P(780, 235), stroke: st(axis-col, 1.4pt, dash: (array: (5pt, 3pt))))
  txt(500, 223, [瘤胃微生物蛋白供给], size: 6.6pt, weight: "bold")

  // ---------------- 需求曲线 ----------------
  pl(pts, stroke: st(curve-col, 2pt))
  // 曲线斜向文字 "protein demand"
  txt(266, 104, [蛋白质需求], size: 7pt, fill: curve-col, angle: -52deg)

  // ---------------- 两条竖直双向箭头 ----------------
  // 左：rumen degradable protein
  draw.line(P(160, 246), P(160, 400), stroke: st(axis-col, 1pt), mark: (start: "stealth", end: "stealth", scale: 0.6, fill: axis-col))
  txt(182, 322, [瘤胃可降解], size: 6.6pt, weight: "bold", angle: -90deg)
  txt(203, 322, [蛋白质], size: 6.6pt, weight: "bold", angle: -90deg)
  // 右：undegraded dietary protein
  draw.line(P(645, 46), P(645, 233), stroke: st(axis-col, 1pt), mark: (start: "stealth", end: "stealth", scale: 0.6, fill: axis-col))
  txt(637, 140, [未降解饲粮], size: 6.6pt, weight: "bold", angle: -90deg)
  txt(658, 140, [蛋白质], size: 6.6pt, weight: "bold", angle: -90deg)

  // ---------------- 横轴生产阶段 ----------------
  let stages = ((170, "快速生长"), (310, "缓慢生长"), (485, "维持"), (630, "妊娠"), (725, "哺乳"))
  for s in stages {
    txt(s.at(0), 428, s.at(1), size: 7pt, weight: "bold")
  }
})
