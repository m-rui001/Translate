// =====================================================================
// 图 3.5 —— 用注射器演示空气与水的可压缩性（含 14 名学生头像分组）
// 原图：figures/fig3.5.png（1245×680）
// 上部为绿色文本框，下部左为注射器受压示意，右为学生姓名分组。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1245
#let H = 680
#let k = kit(W, H, wcm: 14.0)
#let (P, arr, txt, u) = (k.P, k.arr, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let greenbg = rgb("#89997a")
#let waterbg = rgb("#cfe6f2")
#let faceblue = rgb("#1f9ed8")
#let waterline = rgb("#0b6fb8")

// 笑脸（复用图 3.4 的造型）
#let face(cx, cy, r: 44) = {
  draw.circle(P(cx, cy), radius: r * u, stroke: st(ink, 2.6pt))
  for dx in (-18, 18) {
    draw.circle(P(cx + dx, cy - 14), radius: 6.5 * u, fill: faceblue, stroke: st(ink, 0.8pt))
  }
  let pts = ()
  for i in range(25) {
    let a = (22 + 136 * i / 24) * calc.pi / 180
    pts.push(P(cx + 25 * calc.cos(a), cy + 4 + 23 * calc.sin(a)))
  }
  draw.line(..pts, stroke: st(ink, 2.6pt))
}

// 文本框逐行内容
#let lines = (
  "用无针头的注射器即可演示可压缩性。",
  "将空气吸入注射器，用手指封住开口。",
  "向下推活塞，空气体积被压缩；活塞会",
  "一直移动，直到空气无法再被压缩。",
  "换用水作试验介质重复实验，注意不要",
  "截留空气。此时几乎无法将活塞推入",
  "针筒，因为水的可压缩性远小于空气，",
  "因而具有更大的弹性模量。",
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 上方绿色文本框 ============
  draw.rect(P(45, 12), P(1212, 270), fill: greenbg, stroke: none)
  for (i, ln) in lines.enumerate() {
    txt(70, 34 + i * 30, ln, size: 9.5pt, anchor: "west")
  }

  // ============ 左下：注射器 ============
  // 筒壁（U 形）
  draw.line(P(25, 493), P(25, 655), P(240, 655), P(240, 493), stroke: st(ink, 2.0pt))
  // 水（浅蓝填充）
  draw.rect(P(26, 538), P(239, 654), fill: waterbg, stroke: none)
  // 水面线
  draw.line(P(25, 538), P(240, 538), stroke: st(waterline, 2.0pt))
  // 活塞（虚线）
  draw.line(P(25, 493), P(240, 493), stroke: st(waterline, 1.8pt, dash: (5pt, 3pt)))
  // 受压箭头（4 支向下）
  for x in (67, 122, 177, 232) {
    arr((x, 452), (x, 487), t: 1.7pt, scale: 0.85)
  }
  // 水符号（蓝色倒三角 + 短横线）
  draw.line(P(48, 556), P(76, 556), P(62, 574), close: true, stroke: st(waterline, 1.5pt))
  draw.line(P(44, 566), P(80, 566), stroke: st(waterline, 1.2pt))
  draw.line(P(46, 580), P(78, 580), stroke: st(waterline, 1.2pt))
  // 标注
  txt(118, 430, [Δp], size: 14pt)
  txt(118, 517, [ΔV], size: 14pt)
  txt(120, 582, [V-ΔV], size: 14pt)

  // ============ 右下：头像与姓名 ============
  // 头像行
  for cx in (451, 542, 633) { face(cx, 439) }
  for cx in (405, 496, 587, 678) { face(cx, 515) }
  for cx in (451, 542, 633) { face(cx, 582) }
  for cx in (405, 496, 587, 678) { face(cx, 636) }
  // 姓名
  txt(770, 436, [安娜、安东尼娅和阿努克], size: 9.5pt, anchor: "west")
  txt(770, 487, [芭芭拉、贝琳达、布鲁克和伯纳黛特], size: 9.5pt, anchor: "west")
  txt(770, 540, [卡伦、卡洛塔和克拉拉], size: 9.5pt, anchor: "west")
  txt(770, 628, [多萝西娅、戴安娜、丹尼斯和丹妮拉], size: 9.5pt, anchor: "west")
})
