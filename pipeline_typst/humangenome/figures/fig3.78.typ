// 图 3.78 —— 古 DNA 实验室流程：样本→骨粉→DNA 提取→加条形码→扩增→测序→读段比对→QC
// 原图 1568×597 手绘
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1568
#let H = 597
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#2a3ad8")
  let red = rgb("#e0502a")
  let gy = rgb("#c8c8c8")
  let w = 4pt
  let hd = ("Segoe Print", "Comic Sans MS")
  let label(x, y, s, size: 6.3pt, anchor: "center") = txt(x, y, s, size: size, anchor: anchor, font: hd)
  // 顶部流程文字
  label(70, 30, "进入", size: 8.2pt, anchor: "west"); label(70, 80, "洁净", size: 8.2pt, anchor: "west"); label(70, 130, "实验室！", size: 8.2pt, anchor: "west")
  label(340, 20, "紫外处理", size: 7.2pt, anchor: "west"); label(340, 60, "外表面", size: 7.2pt, anchor: "west")
  label(340, 110, "钻取内部", size: 7.2pt, anchor: "west"); label(340, 150, "骨粉", size: 7.2pt, anchor: "west")
  label(650, 20, "DNA", size: 8.2pt, anchor: "west"); label(680, 60, "提取", size: 8.2pt, anchor: "west")
  label(1010, 20, "添加", size: 8.2pt, anchor: "west"); label(1010, 60, "条形码", size: 8.2pt, anchor: "west")
  // 骨头图标
  pl(((80, 80), (120, 60), (150, 70), (155, 130), (140, 170), (110, 165), (85, 180), (70, 140)), fill: rgb("#d8d8d8"), stroke: st(o, w), close: true)
  for i in range(5) { ln((95 + i * 8, 100), (95 + i * 8, 145), stroke: st(o, 2pt)) }
  label(110, 205, "古", size: 7.2pt); label(110, 245, "样本", size: 7.2pt)
  // 箭头
  arr((180, 115), (440, 115), col: o, t: 4pt, scale: 0.8)
  // 骨粉
  for i in range(9) {
    let x = 480 + 10 * calc.rem(i * 7, 5); let y = 80 + i * 8
    curve(((x, y), (x + 20, y - 10), (x + 35, y + 5), (x + 22, y + 14)), stroke: st(o, 3pt))
  }
  label(500, 210, "骨", size: 7.2pt); label(500, 250, "粉", size: 7.2pt)
  arr((580, 115), (790, 115), col: o, t: 4pt, scale: 0.8)
  // 离心管
  pl(((820, 40), (900, 40), (900, 150), (880, 190), (840, 190), (820, 150)), fill: rgb("#e8f0f8"), stroke: st(o, w), close: true)
  // 蓝色 DNA 弯曲线
  for i in range(6) {
    let y = 80 + i * 12
    curve(((838, y), (850, y - 8), (860, y + 8), (872, y), (884, y - 8)), stroke: st(blue, 3pt))
  }
  label(850, 215, "DNA", size: 7.2pt); label(880, 250, "提取物", size: 7.2pt)
  arr((930, 115), (1080, 115), col: o, t: 4pt, scale: 0.8)
  // 条形码文库
  for (i, yy) in (50, 90, 130, 170).enumerate() {
    let x = 1170 + (calc.rem(i, 2)) * 20
    curve(((x, yy), (x + 30, yy - 10), (x + 60, yy + 10), (x + 100, yy - 8), (x + 140, yy + 4)), stroke: st(if calc.rem(i, 2) == 0 { blue } else { red }, 4pt))
    curve(((x + 50, yy + 30), (x + 90, yy + 20), (x + 120, yy + 35)), stroke: st(red, 4pt))
  }
  label(1130, 220, "带条形码", size: 7.2pt); label(1160, 260, "文库", size: 7.2pt)
  // 折返箭头
  pl(((1270, 230), (1270, 280), (150, 280), (150, 330)), stroke: st(o, 5pt))
  arr((150, 330), (150, 345), col: o, t: 5pt, scale: 0.8)
  // 左下扩增
  for (i, yy) in (350, 390, 430, 480).enumerate() {
    for j in range(3) {
      let x = 40 + j * 70 + (calc.rem(i, 2)) * 20
      curve(((x, yy), (x + 25, yy - 10), (x + 45, yy + 8), (x + 70, yy)), stroke: st(if j == 1 { red } else { blue }, 3pt))
    }
  }
  label(130, 570, "扩增", size: 7.2pt)
  // 测序箭头与仪器
  arr((300, 430), (520, 430), col: o, t: 4pt, scale: 0.8)
  label(360, 360, "DNA", size: 7.6pt, anchor: "west"); label(360, 400, "测序", size: 7.6pt, anchor: "west")
  pl(((390, 480), (470, 480), (480, 520), (470, 560), (390, 560)), fill: rgb("#f0f0f0"), stroke: st(o, w), close: true)
  txt(430, 520, "ACGT", size: 6.3pt, font: hd)
  // 读段
  for (i, yy) in (340, 380, 420, 460, 500, 540).enumerate() {
    let x0 = 560 + (calc.rem(i, 3)) * 30
    let len = 80 + (calc.rem(i, 4)) * 30
    ln((x0, yy), (x0 + len, yy), stroke: st(blue, 5pt))
  }
  txt(710, 350, "ACTTGACT", size: 6.3pt, font: hd, fill: blue)
  label(600, 585, "序列", size: 6.6pt); label(600, 625, "读段", size: 6.6pt)
  // 比对
  label(880, 420, "读段", size: 7.2pt, anchor: "west"); label(880, 460, "比对", size: 7.2pt, anchor: "west")
  arr((830, 450), (1000, 420), col: o, t: 4pt, scale: 0.8)
  arr((830, 470), (1000, 510), col: o, t: 4pt, scale: 0.8)
  // 人基因组
  ln((1010, 380), (1260, 380), stroke: st(o, 5pt))
  for (i, xx) in ((0, 1030), (1, 1090), (2, 1140), (3, 1200), (4, 1250)) {
    let yy = 330 + (calc.rem(i, 2)) * 15
    ln((xx, yy), (xx + 55, yy), stroke: st(blue, 5pt))
  }
  label(1150, 430, "人类", size: 6.6pt); label(1150, 470, "基因组", size: 6.6pt)
  arr((1290, 400), (1380, 400), col: o, t: 4pt, scale: 0.8)
  label(1420, 400, "QC", size: 8.2pt)
  arr((1420, 430), (1420, 500), col: o, t: 4pt, scale: 0.8)
  label(1410, 530, "数据", size: 7.2pt); label(1410, 570, "分析", size: 7.2pt)
  // 未比对读段
  for (i, yy) in (470, 500, 530, 560).enumerate() {
    let x0 = 1030 + (calc.rem(i, 2)) * 20
    ln((x0, yy), (x0 + 70 + i * 10, yy), stroke: st(blue, 5pt))
  }
  label(1150, 590, "未比对读段", size: 6.6pt); label(1150, 625, "（丢弃）", size: 6.6pt)
})
