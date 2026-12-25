// =====================================================================
// 图 8.14 —— 福氏耐格里阿米巴(Naegleria fowleri)脑脊液涂片示意：
//   中性粒细胞为主的炎性背景中可见一个带单个细胞核的阿米巴滋养体
// 原图：8.14.jpg（540×258）；显微照片为矢量示意
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 540
#let H = 258
#let k = kit(W, H, wcm: 11.4)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 11.4cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let bg = rgb("#f6f0ea")
#let pmn = rgb("#f0dce4")
#let pmn-d = rgb("#c8a0b0")
#let nuc = rgb("#3a2a7a")
#let amc = rgb("#c8d4e0")
#let amc-d = rgb("#8a9ab0")

// 中性粒细胞（分叶核 + 淡粉胞质）
#let neutro(cx, cy, r: 16, seed: 1) = {
  circle(cx, cy, r, fill: pmn, stroke: st(pmn-d, 1.2pt))
  // 分叶核（3-4 个相连的深紫叶）
  let lobes = 3 + calc.rem(seed, 2)
  for i in range(lobes) {
    let a = i * 360 / lobes * 1deg + seed * 37deg
    let rr = r * 0.44
    circle(cx + rr * calc.cos(a), cy + rr * calc.sin(a), r * 0.34, fill: nuc, stroke: st(rgb("#22165a"), 0.8pt))
  }
  // 核间细桥
  circle(cx, cy, r * 0.18, fill: nuc, stroke: none)
  // 胞质细颗粒
  for i in range(7) {
    let a = i * 51deg + seed * 20deg
    circle(cx + r * 0.68 * calc.cos(a), cy + r * 0.68 * calc.sin(a), 1.4, fill: rgb("#d8b8c8"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 涂片底板（浅米色，仅左侧显微视野区域）
  draw.rect(P(0, 0), P(240, 258), fill: bg, stroke: none)

  // ================= 炎性细胞（中性粒细胞为主，散在）=================
  for (i, (cx, cy, r)) in ((28, 22, 15), (70, 28, 14), (130, 20, 15), (182, 24, 14), (222, 44, 14),
                            (36, 66, 15), (86, 62, 15), (128, 58, 16), (178, 66, 14), (228, 88, 13),
                            (22, 106, 14), (62, 102, 16), (106, 98, 15), (152, 104, 15),
                            (36, 148, 15), (78, 142, 16), (118, 146, 15), (198, 134, 15),
                            (22, 190, 15), (66, 186, 15), (104, 192, 16), (44, 228, 15),
                            (96, 228, 16), (150, 214, 14), (186, 196, 14), (214, 232, 14),
                            (30, 250, 12), (86, 252, 13), (140, 244, 13), (196, 250, 12),
                            (12, 130, 12), (224, 12, 13), (164, 250, 11)).enumerate() {
    neutro(cx, cy, r: r, seed: i + 1)
  }
  // 单核/淋巴细胞（较大的紫核细胞，左中）
  circle(40, 142, 17, fill: rgb("#e8d4e8"), stroke: st(rgb("#b89ac0"), 1.2pt))
  circle(40, 142, 11, fill: rgb("#6a3a9a"), stroke: st(rgb("#3a2060"), 1pt))
  circle(28, 128, 12, fill: rgb("#7a4aa8"), stroke: st(rgb("#3a2060"), 1pt))
  // 红细胞（淡粉圆盘，少量）
  for (cx, cy, r) in ((114, 128, 12), (86, 220, 11), (48, 250, 10), (210, 176, 11), (16, 74, 10)) {
    circle(cx, cy, r, fill: rgb("#e4b8b8"), stroke: st(rgb("#c09090"), 1pt))
    circle(cx, cy, r * 0.48, fill: rgb("#f0d0cc"), stroke: none)
  }

  // ================= 福氏耐格里阿米巴滋养体（中央，蓝灰色，含单个核）=================
  let amo = ((128, 132), (140, 120), (158, 116), (176, 120), (188, 132), (190, 148), (182, 162),
             (166, 170), (148, 172), (132, 164), (124, 148))
  curve(amo, fill: amc, stroke: st(amc-d, 2pt), close: true)
  // 胞质颗粒/空泡（小点）
  for (dx, dy) in ((136, 140), (144, 156), (156, 164), (174, 158), (182, 146), (170, 128), (150, 126)) {
    circle(dx, dy, 2.4, fill: rgb("#e8eef4"), stroke: st(rgb("#a8b4c4"), 0.8pt))
  }
  // 单个细胞核（中央偏左，圆核 + 大核仁）
  circle(154, 144, 9, fill: rgb("#f4f8fc"), stroke: st(rgb("#5a6a80"), 1.4pt))
  circle(154, 144, 4.6, fill: rgb("#8a9ab8"), stroke: st(rgb("#5a6a80"), 1.2pt))

  // ================= 标注 =================
  draw.line(P(204, 134), P(270, 128), stroke: st(ink, 1.6pt))
  txt(276, 128, text(size: 10pt)[#emph[福氏耐格里阿米巴]], anchor: "west")

  // ================= 比例尺 5 µm =================
  draw.line(P(202, 224), P(244, 224), stroke: st(ink, 2pt))
  draw.line(P(202, 216), P(202, 232), stroke: st(ink, 2pt))
  draw.line(P(244, 216), P(244, 232), stroke: st(ink, 2pt))
  txt(224, 246, [5 µm], size: 9.2pt)
})
