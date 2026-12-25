// =====================================================================
// 图 13.6  SATURNE SPES II QDD 谱仪几何布局（目标、CONCORDE 四极、
//           偶极 A1/A2 与焦面；DP/D'P 为主束流逃逸轴）
// 原图：fig_13_5.png（284×197 px，单色线图）
// =====================================================================
#import "_kit_ch1114.typ": *

#let k = kit(284, 197, wcm: 9)
#let (P, rect, circle, ln, arr, pl, curve, txt, mono, u, w, h) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.mono, k.u, k.w, k.h)
#set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.5pt, lang: "en")

#context canvas({
  rect(0, 0, 284, 197, fill: white, stroke: none)
  // 参考光轴：从目标出发经过 CONCORDE、A1、A2 到达焦面
  curve(((16, 96), (40, 96), (58, 94), (76, 80), (100, 56), (130, 46), (160, 50), (190, 66), (220, 96), (246, 126), (268, 152)),
        stroke: st(ink, 0.7pt))
  // CONCORDE 四极：竖直透镜块 + 剖面线
  rect(48, 68, 68, 124, fill: rgb("#e8e8e8"), stroke: 0.8pt)
  for i in range(0, 9) {
    ln((50, 72 + i * 6), (66, 76 + i * 6), stroke: st(gray, 0.35pt))
  }
  // 偶极 A1：倾斜梯形极面（剖面线端点落在上下边上，避免越界）
  pl(((100, 34), (150, 28), (168, 62), (120, 74)), fill: rgb("#dcdcdc"), stroke: 0.8pt, close: true)
  for i in range(0, 8) {
    let t = (i + 0.5) / 8
    ln((100 + t * 50, 34 - t * 6), (120 + t * 48, 74 - t * 12), stroke: st(gray, 0.35pt))
  }
  // 偶极 A2：第二个梯形，关于光轴反射（同样把剖面线限制在极面内）
  pl(((196, 104), (246, 96), (262, 128), (214, 140)), fill: rgb("#dcdcdc"), stroke: 0.8pt, close: true)
  for i in range(0, 8) {
    let t = (i + 0.5) / 8
    ln((196 + t * 50, 104 - t * 8), (214 + t * 48, 140 - t * 12), stroke: st(gray, 0.35pt))
  }
  // 焦面
  ln((238, 160), (270, 132), stroke: st(ink, 1.0pt))
  arr((248, 170), (274, 146), col: dred, t: 0.8pt)
  // 主束流逃逸轴 DP、D'P
  ln((34, 126), (74, 126), stroke: st(ink, 0.6pt, dash: "dashed"))
  ln((112, 164), (156, 164), stroke: st(ink, 0.6pt, dash: "dashed"))
  txt(18, 110, [CIBLE], size: 5.5pt)
  txt(58, 144, [CONCORDE], size: 5.5pt)
  txt(132, 18, [A1], size: 7pt)
  txt(230, 150, [A2], size: 7pt)
  txt(78, 153, [DP], size: 5.5pt)
  txt(140, 174, [D'P], size: 5.5pt)
  txt(272, 114, [平面图], size: 5pt)
  txt(268, 162, [焦点], size: 5pt)
  txt(130, 188, ["QDD"], size: 5.5pt)
})
