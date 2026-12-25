// =====================================================================
// 图 11.5 —— 碳表面上的燃烧（空气侧的 O2、CO 质量流与表面的碳消耗）
// 原图：figures/fig11-05.png（1192×1195）
// 说明：碳表面（下限 u，上限 s）上方为空气，标注 n_O2,s、n_CO,s、n_C,u
//       以及底部关于负号与 n_C,u = 20 g/m²s 的说明文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1192
#let H = 1195
#let wcm = 11.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "zh", region: "cn")

#let red = rgb("#8c1c1c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 碳区域内填充短线 =================
  for i in range(0, 380) {
    let xx = 60 + calc.rem(i * 83, 820)
    let yy = 110 + calc.rem(i * 47, 880)
    // 在边界曲线左侧才画（此处用简单阈值：边界大约 x_b(y) 递减）
    let xb = 850 - (yy - 100) * 0.52
    if xx < xb - 20 {
      pl(((xx, yy), (xx + 7, yy + 9)), stroke: st(rgb("#8a8a8a"), 0.8pt))
    }
  }
  // 空气中散点
  for i in range(0, 150) {
    let xx = 120 + calc.rem(i * 107, 1030)
    let yy = 60 + calc.rem(i * 61, 880)
    let xb = 850 - (yy - 100) * 0.52
    if xx > xb + 48 {
      draw.circle(P(xx, yy), radius: 2.4 * u, fill: ink, stroke: none)
    }
  }

  // ================= 两条界面曲线 =================
  // 实线 u（碳表面）
  let cu = ()
  let cs = ()
  for i in range(0, 32) {
    let t = i / 31
    let yy = 65 + t * 865
    let xx = 155 + 700 * t
    cu.push((xx + 45 * t * t, yy))
    cs.push((xx + 78 + 45 * t * t, yy))
  }
  pl(cu, stroke: st(ink, 5.5pt))
  pl(cs, stroke: st(ink, 2.4pt, dash: (12pt, 7pt)))

  // 曲线标签 u、s（顶部与底部）
  txt(255, 55, [$s$], size: 9pt)
  txt(175, 85, [$u$], size: 9pt)
  txt(840, 940, [$u$], size: 9pt)
  txt(900, 940, [$s$], size: 9pt)

  // 区域名称
  txt(230, 295, [碳], size: 10pt)
  txt(760, 60, [空气], size: 10pt)

  // ================= 通量箭头（暗红色） =================
  // n_O2,s：从空气侧指向表面
  arr((760, 235), (590, 385), t: 2.6pt, scale: 0.85)
  txt(620, 240, [$n_("O"_2 ",s")$], size: 11pt)
  // n_CO,s：离开表面进入空气
  arr((720, 520), (920, 395), t: 2.6pt, scale: 0.85)
  txt(820, 495, [$n_("CO,s")$], size: 11pt)
  // n_C,u：从固体内部指向表面
  arr((560, 610), (610, 480), t: 2.6pt, scale: 0.85)
  txt(505, 560, [$n_("C,u")$], size: 11pt)

  // ================= 底部说明文字（原图截选） =================
  txt(20, 1075, [The minus sign arises because the O#sub[2] flow is opposite], size: 10pt, anchor: "west")
  txt(90, 1150, [流动。给定 $n_("C,u") = 20 "g/m"^2 "s"$，得], size: 10pt, anchor: "west")
})
