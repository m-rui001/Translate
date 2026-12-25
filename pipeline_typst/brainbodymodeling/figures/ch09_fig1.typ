// =============================================================
// 图 ch09_fig1 —— 圆形两层、圆形四层及 8 字形微线圈模型与手臂放置
// 原图：ch09_fig1.jpg（1200×852）
// 说明：沿脊柱 z 轴的归一化电场剖面按原图曲线形状手工量取。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 852
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.4pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  // 三只半透明手（白色背景、肤色轮廓 + 血管线条）
  let skin = rgb("#ead7c3"); let vein = rgb("#b68a7a")
  for (i, lab) in ((0, "圆形双层线圈"), (1, "圆形四层线圈"), (2, "8 字形线圈")) {
    let ox = 20 + i * 400
    // 手掌与手指轮廓
    pl(((ox+40,220),(ox+75,90),(ox+120,70),(ox+150,100),(ox+185,80),(ox+220,115),(ox+240,160),(ox+245,250),(ox+230,380),(ox+225,470),(ox+45,470),(ox+30,330)), fill: skin, stroke: st(rgb("#cbb39b"), 0.8pt), close: true)
    // 手指
    for (dx, dy) in ((10,0),(45,-15),(80,-10),(115,0)) { ell(k, ox+85+dx, 110+dy, 12, 48, fill: rgb("#f0e0cf"), stroke: st(rgb("#cbb39b"), 0.7pt)) }
    // 骨干/血管分支
    for j in range(5) { draw.catmull((k.P)(ox+75+j*32, 170), (k.P)(ox+95+j*20, 280), (k.P)(ox+75+j*28, 450), stroke: st(vein, 0.7pt)) }
    // 线圈贴片（金色圆盘）
    ell(k, ox+230, 360, 9, 14, fill: rgb("#a38b3a"), stroke: st(rgb("#6f5b20"), 0.8pt))
    txt(ox+145, 585, lab, size: 10.5pt, weight: "bold")
  }
  // 右侧三种线圈三维结构示意（轴向圆盘 + 柱体）
  let gold = rgb("#9d8a3a"); let dark = rgb("#555555")
  // 2 层
  for z in range(2) { ell(k, 1000, 150+z*14, 35, 12, fill: gold, stroke: st(rgb("#6b5a20"), 0.8pt)) }
  ell(k, 1010, 160, 12, 16, fill: dark, stroke: st(ink, 0.8pt))
  // 4 层
  for z in range(4) { ell(k, 1010, 310+z*10, 36, 12, fill: gold, stroke: st(rgb("#6b5a20"), 0.8pt)) }
  ell(k, 1025, 330, 14, 18, fill: dark, stroke: st(ink, 0.8pt))
  // 8 字形：两片圆盘
  for (cx,cy) in ((980,470),(1060,470)) { for z in range(4) { ell(k, cx, cy+z*9, 34, 11, fill: gold, stroke: st(rgb("#6b5a20"), 0.8pt)) } }
  ell(k, 1020, 480, 12, 16, fill: dark, stroke: st(ink, 0.8pt))
  // 蓝色箭头指向对应结构
  arr((900, 200), (950, 160), col: rgb("#2f8fd0"), t: 2pt, scale: 1.0)
  arr((900, 330), (960, 320), col: rgb("#2f8fd0"), t: 2pt, scale: 1.0)
  arr((900, 455), (960, 475), col: rgb("#2f8fd0"), t: 2pt, scale: 1.0)
})
