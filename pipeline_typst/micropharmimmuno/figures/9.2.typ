// =====================================================================
// 图 9.2 —— 给药途径与血药浓度-时间曲线：
//   口服(oral)、肌内注射(IM)、静脉注射(IV)的血浆药物浓度随时间变化
// 原图：9.2.jpg（540×450）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 540
#let H = 450
#let k = kit(W, H, wcm: 11.2)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 11.2cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let cblue = rgb("#4a6a9c")
#let cgreen = rgb("#8ab850")
#let cred = rgb("#b8503a")
#let axc = rgb("#3a3a3a")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 标题 =================
  txt(268, 16, [药物血浆浓度随], size: 10.4pt, weight: "bold")
  txt(268, 34, [应答时间], size: 10.4pt, weight: "bold")

  // ================= 坐标轴 =================
  // y 轴（带箭头）
  draw.line(P(42, 406), P(42, 72), stroke: st(axc, 2pt), mark: (end: "triangle", fill: axc, scale: 2.2))
  // x 轴
  draw.line(P(42, 406), P(516, 406), stroke: st(axc, 2pt))
  // y 轴标题（沿轴旋转）
  txt(14, 240, [药物血浆浓度], size: 9.6pt, angle: 90deg)
  // x 轴标题
  txt(236, 434, [时间], size: 10.4pt, weight: "bold")
  // 刻度（t0..t4）
  let tks = ((62, "t", "0"), (188, "t", "1"), (304, "t", "2"), (404, "t", "3"), (502, "t", "4"))
  for (x, base, sb) in tks {
    draw.line(P(x, 406), P(x, 414), stroke: st(axc, 1.8pt))
    txt(x, 422, [#base#sub[#sb]], size: 9.6pt)
  }

  // ================= 曲线 =================
  // ---- 静脉 IV（红）：t0 后在 1-2 分钟内骤升到峰值，随后快速下降（分布+消除）----
  let iv = ((48, 300), (54, 200), (62, 140), (68, 112), (74, 96), (80, 94), (86, 100),
            (96, 122), (110, 146), (130, 174), (155, 202), (184, 230), (216, 256),
            (250, 284), (288, 312), (326, 338), (366, 360), (410, 380), (452, 394), (500, 402))
  curve(iv, stroke: st(cred, 2.8pt), close: false)

  // ---- 肌内 IM（绿）：迅速吸收，于 t1 附近达峰，之后较快下降至 t3 前回到基线 ----
  let im = ((44, 315), (60, 300), (80, 284), (104, 268), (130, 252), (156, 238), (180, 228),
            (202, 226), (226, 232), (252, 244), (280, 260), (310, 282), (338, 308), (360, 336),
            (378, 362), (392, 384), (402, 396), (408, 402))
  curve(im, stroke: st(cgreen, 2.8pt), close: false)

  // ---- 口服 oral（蓝）：吸收较慢，峰较低而宽（t1 之后），消除较慢拖尾到 t4 ----
  let oral = ((46, 400), (58, 390), (70, 360), (84, 322), (100, 292), (120, 270), (144, 254),
              (168, 244), (190, 240), (212, 242), (238, 250), (270, 262), (305, 280), (344, 300),
              (384, 322), (424, 346), (460, 370), (490, 390), (510, 400))
  curve(oral, stroke: st(cblue, 2.8pt), close: false)

  // ================= 图例 =================
  txt(360, 76, [给药途径], size: 9.6pt, anchor: "west")
  draw.line(P(358, 100), P(388, 100), stroke: st(cblue, 2.8pt))
  txt(396, 100, [口], size: 9.4pt, anchor: "west")
  draw.line(P(358, 130), P(388, 130), stroke: st(cgreen, 2.8pt))
  txt(396, 130, [IM（肌内注射）], size: 9.4pt, anchor: "west")
  draw.line(P(358, 160), P(388, 160), stroke: st(cred, 2.8pt))
  txt(396, 160, [IV（静脉注射）], size: 9.4pt, anchor: "west")
})
