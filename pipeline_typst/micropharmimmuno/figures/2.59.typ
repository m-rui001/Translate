// =====================================================================
// 图 2.59 —— 吸虫/绦虫形态示意：
//   (a) 麝猫后睾吸虫(Opisthorchis viverrini)成虫：叶状体、口吸盘、分支子宫；
//   (b) 猪带绦虫(Taenia solium)头节：吸盘、小钩与颈部
// 原图：2.59.jpg（936×542）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 542
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.4pt, lang: "zh")

// ================= (a) 后睾吸虫 =================
#let fluke = rgb("#f4c0e0")
#let fluke-d = rgb("#d070b8")
#let fluke-l = rgb("#fbe4f4")
#let ut = rgb("#5a2060")
#let ut-l = rgb("#9a4aa8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 虫体轮廓（细长叶状，上端尖、下端圆）----
  let cx = 96
  curve(((cx, 46), (cx + 16, 70), (cx + 28, 120), (cx + 34, 180), (cx + 38, 240), (cx + 36, 300),
         (cx + 30, 360), (cx + 18, 400), (cx, 416), (cx - 18, 400), (cx - 30, 360), (cx - 36, 300),
         (cx - 38, 240), (cx - 34, 180), (cx - 28, 120), (cx - 16, 70)),
        fill: fluke, stroke: st(fluke-d, 1.8pt), close: true)
  // 体表渐变高光
  curve(((cx - 16, 90), (cx - 22, 200), (cx - 16, 330)), stroke: st(fluke-l, 10pt))
  curve(((cx + 18, 110), (cx + 24, 220), (cx + 18, 340)), stroke: st(rgb("#e898d0"), 6pt))

  // 口吸盘（顶端）
  circle(cx, 62, 9, fill: rgb("#e888c8"), stroke: st(rgb("#a04080"), 1.4pt))
  circle(cx, 62, 4, fill: rgb("#b858a0"), stroke: none)

  // 分支子宫（中央深紫褐色，高度盘曲分支）
  for i in range(22) {
    let t = i / 21
    let yy = 128 + t * 180
    let w = 14 * calc.sin(t * calc.pi) + 4
    curve(((cx - w, yy), (cx - w * 0.4, yy + 5), (cx + w * 0.4, yy - 4), (cx + w, yy + 2)),
          stroke: st(ut, 3.4pt))
    curve(((cx - w * 0.8, yy + 4), (cx, yy + 9), (cx + w * 0.8, yy + 2)), stroke: st(ut-l, 1.8pt))
    if calc.rem(i, 2) == 0 {
      draw.line(P(cx - w * 0.5, yy + 4), P(cx - w * 0.9 - 5, yy + 10), stroke: st(ut, 2.4pt))
      draw.line(P(cx + w * 0.5, yy), P(cx + w * 0.9 + 5, yy - 6), stroke: st(ut, 2.4pt))
    }
  }
  // 两侧卵黄腺（小滤泡点，体侧）
  for i in range(12) {
    let yy = 140 + i * 14
    for sx in (-1, 1) {
      circle(cx + sx * 28, yy, 2.4, fill: rgb("#8a4a9a"), stroke: none)
    }
  }
  // 生殖腺（后部：分叶状深紫）
  circle(cx - 8, 344, 11, fill: rgb("#7a3a8a"), stroke: st(rgb("#4a1a5a"), 1.2pt))
  circle(cx + 8, 344, 11, fill: rgb("#7a3a8a"), stroke: st(rgb("#4a1a5a"), 1.2pt))
  circle(cx, 368, 10, fill: rgb("#8a4498"), stroke: st(rgb("#4a1a5a"), 1.2pt))
  circle(cx, 392, 9, fill: rgb("#7a3a8a"), stroke: st(rgb("#4a1a5a"), 1.2pt))

  // 标注：oral sucker
  txt(8, 18, [口吸盘], size: 10pt, anchor: "west")
  draw.line(P(96, 34), P(96, 52), stroke: st(ink, 1.4pt))

  // 图注 (a)
  txt(6, 496, text(size: 10pt)[(a) #emph[后睾吸虫]], anchor: "west")
  txt(6, 524, text(size: 10pt)[#emph[麝猫后睾吸虫]], anchor: "west")

  // ================= (b) 猪带绦虫头节（显微照片示意）=================
  // 橘黄色显微照片底
  draw.rect(P(212, 60), P(838, 470), fill: rgb("#e8a04a"), stroke: none)
  draw.rect(P(212, 60), P(838, 470), fill: rgb("#e8a04a"), stroke: none)
  // 背景深浅纹理（模拟显微光照）
  for i in range(18) {
    curve(((220 + i * 34, 66), (240 + i * 34, 200), (228 + i * 34, 350), (250 + i * 34, 466)),
          stroke: st(rgb("#d88a30"), 6pt))
  }
  // 头节（浅桃色，梯形/铲形，上窄下宽）
  let scx = 524
  curve(((scx - 70, 96), (scx - 34, 80), (scx, 76), (scx + 34, 80), (scx + 70, 96),
         (scx + 108, 160), (scx + 140, 260), (scx + 162, 360), (scx + 174, 470),
         (scx - 174, 470), (scx - 162, 360), (scx - 140, 260), (scx - 108, 160)),
        fill: rgb("#f0b478"), stroke: st(rgb("#c07838"), 2pt), close: true)
  // 头节内部细颗粒
  for i in range(40) {
    let px = scx - 150 + calc.rem(i * 67, 300)
    let py = 120 + calc.rem(i * 53, 330)
    circle(px, py, 1.3, fill: rgb("#d89450"), stroke: none)
  }
  // 顶突（rostellum，顶部椭圆，着生小钩）
  curve(((scx - 76, 96), (scx - 52, 78), (scx, 72), (scx + 52, 78), (scx + 76, 96),
         (scx + 66, 110), (scx, 106), (scx - 66, 110)),
        fill: rgb("#e89858"), stroke: st(rgb("#b06830"), 1.6pt), close: true)
  // 小钩（12 个，深褐色，环状排列，向两侧弯）
  for i in range(13) {
    let t = i / 12
    let a = 200deg + t * 140deg
    let hx = scx + 66 * calc.cos(a) * 0.98
    let hy = 118 + 22 * -calc.sin(a) * 0 - 12 * t * 0
    // 钩：沿弧线从左到右排布，钩尖向下外弯
    let px = scx - 72 + t * 144
    let py = 112 - 8 * calc.sin(t * calc.pi)
    let dir = if t < 0.5 { -1 } else { 1 }
    curve(((px, py), (px + dir * 5, py + 15), (px + dir * 13, py + 26), (px + dir * 24, py + 30)),
          stroke: st(rgb("#3a2010"), 5.2pt))
    curve(((px, py), (px + dir * 5, py + 15), (px + dir * 13, py + 26), (px + dir * 24, py + 30)),
          stroke: st(rgb("#6a3c1c"), 2.6pt))
  }
  // 四个吸盘（圆形杯状，橙褐色）
  for (sx, sy) in ((372, 366), (480, 396), (636, 392), (748, 348)) {
    circle(sx, sy, 36, fill: rgb("#e89858"), stroke: st(rgb("#b06830"), 2pt))
    circle(sx, sy, 24, fill: rgb("#f0b478"), stroke: st(rgb("#c07838"), 1.6pt))
    curve(((sx - 18, sy - 4), (sx - 4, sy - 14), (sx + 14, sy - 8)), stroke: st(rgb("#d08444"), 2pt))
  }
  // 标注：sucker / hook / scolex 括线
  txt(364, 16, [吸盘], size: 10pt)
  draw.line(P(392, 30), P(374, 328), stroke: st(ink, 1.5pt))
  txt(620, 16, [钩], size: 10pt)
  draw.line(P(638, 30), P(580, 132), stroke: st(ink, 1.5pt))
  // scolex 右括号
  draw.line(P(852, 66), P(862, 66), P(862, 466), P(852, 466), stroke: st(ink, 1.8pt))
  draw.line(P(862, 266), P(874, 266), stroke: st(ink, 1.8pt))
  txt(880, 266, [头节], size: 10pt, anchor: "west")
  // 图注 (b)
  txt(470, 496, text(size: 10pt)[(b) #emph[猪带绦虫]], anchor: "west")
})
