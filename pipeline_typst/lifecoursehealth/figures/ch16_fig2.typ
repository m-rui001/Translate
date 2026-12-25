// ============================================================
//  图 16.2（原 ch16_fig2.png） 生命历程特异性慢性肾病通路表：
//  按妊娠期、婴儿期、儿童期、青春期/成年期分列各阶段的
//  原发结局、修饰因素与继发结局，并以蓝线表示候选通路。
//  原图 1959×900；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1959
#let H = 900
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let blu = rgb("#1f5fa8")
  let ink = rgb("#111111")
  let gray = rgb("#ececec")

  // ---------- 标题 ----------
  txt(530, 22, [生命历程特异性慢性肾病通路], size: 7.2pt, weight: "bold")

  // ---------- 表头 ----------
  rect(9, 52, 1930, 104, fill: white, stroke: st(ink, 1.2pt))
  let groups = ((270, [妊娠期]), (645, [婴儿期]), (1144, [儿童期]), (1684, [青春期/成年期]))
  for (gx, lab) in groups {
    txt(gx, 66, lab, size: 6.0pt, weight: "bold")
  }
  let cols = (
    (101, [类型]), (262, [胎儿影响]), (385, [1° 结局]), (540, [修饰因素]), (745, [2° 结局]),
    (920, [1° 结局]), (1035, [修饰因素]), (1195, [2° 结局]), (1489, [1° 结局]),
    (1630, [修饰因素]), (1825, [2° 结局]),
  )
  for (cx, lab) in cols {
    txt(cx, 88, lab, size: 5.6pt, weight: "bold")
  }

  // ---------- 竖线与横线 ----------
  for xx in (9, 194, 441, 850, 989, 1438, 1930) {
    ln((xx, 104), (xx, 793), stroke: st(ink, 1.2pt))
  }
  // 浅分隔线
  for xx in (330, 640, 1080, 1260, 1540, 1720) {
    ln((xx, 104), (xx, 793), stroke: st(luma(170), 0.6pt))
  }
  for yy in (104, 172, 286, 367, 481, 559, 793) {
    ln((9, yy), (1930, yy), stroke: st(ink, 1.0pt))
  }
  // 修饰因素灰色底带
  for (x0, x1) in ((490, 590), (990, 1090), (1570, 1690)) {
    rect(x0, 104, x1, 793, fill: gray, stroke: none)
  }
  // 外框底部
  ln((9, 793), (1930, 793), stroke: st(ink, 1.2pt))

  // ---------- 通用小工具 ----------
  let b(x, y, t, size: 5.2pt) = txt(x, y, t, size: size, weight: "bold")
  let n(x, y, t, size: 5.2pt) = txt(x, y, t, size: size)
  let m(x, y, rows, dy: 12, size: 5.0pt, weight: "regular", anchor: "center") = mtext(x, y, rows, dy: dy, size: size, weight: weight, anchor: anchor)
  let modbox(cy, rows) = {
    rect(500, cy - 18, 578, cy + 18, fill: white, stroke: st(luma(140), 0.7pt))
    mtext(539, cy - 6, rows, dy: 12, size: 4.8pt)
  }

  // ============ 第 1 行：基因突变 ============
  b(24, 140, [基因突变])
  txt(262, 140, [CAKUT/PKD], size: 5.2pt)
  txt(385, 140, [CKD], size: 5.2pt)
  modbox(140, ([饮食], [生长速度]))
  m(745, 128, ([HTN], [Δ 生长/发育]), dy: 15)
  txt(920, 140, [CKD/ESRD], size: 5.2pt)
  m(1035, 128, ([生长速度],), dy: 15, size: 4.8pt)
  txt(1195, 140, [HTN/LVH], size: 5.2pt)
  txt(1489, 140, [CKD/ESRD], size: 5.2pt)
  txt(1825, 140, [高心血管风险\*\*], size: 5.0pt)

  // ============ 第 2 行：早产 ============
  b(24, 215, [早产])
  m(262, 190, ([肾单位数目↓], [肾小球发育异常], [NICU 损伤]), dy: 16, size: 5.0pt)
  // 括号
  pl(((345, 190), (355, 190), (355, 255), (345, 255)), stroke: st(ink, 0.8pt))
  m(385, 200, ([CKD], [? - 肾单位丢失], [? - 肾单位丢失]), dy: 18, size: 5.0pt)
  modbox(222, ([饮食], [生长速度]))
  m(745, 200, ([HTN], [Δ 生长/发育]), dy: 18)
  m(920, 200, ([CKD/ESRD], [?], [?]), dy: 18)
  txt(1035, 215, [?加速生长], size: 4.8pt)
  m(1195, 205, ([HTN], [高心血管风险\*\*]), dy: 18, size: 5.0pt)
  txt(1489, 200, [CKD/ESRD], size: 5.2pt)
  txt(1825, 200, [高心血管风险\*\*], size: 5.0pt)

  // ============ 第 3–4 行：母体/胎儿营养不良 ============
  b(24, 310, [母体/胎儿], size: 5.6pt)
  b(24, 330, [营养不良], size: 5.6pt)
  m(30, 385, ([– 肾单位数目↓], [– 节俭表型\*]), dy: 20, size: 4.8pt)

  m(262, 312, ([– 食欲/摄食效率], [  胰岛素敏感性]), dy: 18, size: 5.0pt)
  m(262, 390, ([– 对激素的过度反应], [– 对升压药的血管反应], [– HPA 反应], [– 中枢 SNS 流出]), dy: 20, size: 4.8pt)
  pl(((345, 300), (358, 300), (358, 440), (345, 440)), stroke: st(ink, 0.8pt))

  modbox(318, ([饮食], [生长速度]))
  modbox(438, ([环境应激], [SES]))

  // 加速生长框
  rect(905, 330, 1080, 374, fill: white, stroke: st(luma(140), 0.8pt))
  m(992, 342, ([加速生长], [（跨越百分位）]), dy: 14, size: 4.8pt)

  // 儿童期结局框
  rect(1170, 312, 1280, 345, fill: white, stroke: st(ink, 0.8pt))
  txt(1225, 328, [肾单位数目↓], size: 4.8pt)
  rect(1170, 352, 1280, 382, fill: white, stroke: st(ink, 0.8pt))
  txt(1225, 367, [肥胖], size: 4.8pt)
  rect(1170, 390, 1280, 420, fill: white, stroke: st(ink, 0.8pt))
  txt(1225, 405, [糖尿病], size: 4.8pt)
  txt(1489, 345, [CKD/ESRD], size: 5.2pt)

  // 高血压框
  rect(1225, 438, 1345, 470, fill: white, stroke: st(ink, 0.8pt))
  txt(1285, 454, [HTN 前/高血压], size: 4.8pt)
  txt(1489, 454, [HTN], size: 5.2pt)
  txt(1825, 345, [高心血管风险\*\*], size: 5.0pt)

  // 蓝色候选通路箭头
  arr((440, 350), (600, 350), ink: blu, t: 1.2pt, scale: 0.35)
  arr((440, 405), (590, 405), ink: blu, t: 1.2pt, scale: 0.35)
  arr((600, 350), (900, 350), ink: blu, t: 1.2pt, scale: 0.35)
  arr((600, 405), (1165, 405), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1080, 350), (1165, 350), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1080, 405), (1190, 405), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1280, 330), (1455, 330), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1345, 454), (1455, 454), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1390, 454), (1480, 454), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1140, 440), (1220, 454), ink: blu, t: 1.2pt, scale: 0.35)

  // ============ 第 5 行：胎儿编程 ============
  m(25, 500, ([胎儿编程], [足月出生胎儿的], [胎儿营养]), dy: 20, size: 5.2pt)

  // ============ 第 6 行：母体/胎儿高热量营养过剩 ============
  m(28, 585, ([母体/胎儿], [高热量营养过剩], [（母亲肥胖/妊娠期糖尿病], [节俭表型\*）]), dy: 17, size: 4.8pt)
  m(30, 675, ([– 应激反应\*], [?? 肾单位数目/肾小管功能], [?? 血管功能/结构]), dy: 20, size: 4.8pt)

  m(262, 585, ([– 食欲/加速生长], [  胰岛素敏感性], [– 应激反应\*], [?? 肾单位数目/肾小管功能], [?? 血管功能/结构]), dy: 20, size: 5.0pt)
  pl(((345, 580), (358, 580), (358, 720), (345, 720)), stroke: st(ink, 0.8pt))

  modbox(602, ([饮食], [生长速度]))
  modbox(602, ([饮食], [生长速度]))
  // 第二个修饰框在儿童期位置，单独绘制
  rect(1000, 575, 1080, 620, fill: white, stroke: st(luma(140), 0.7pt))
  m(1040, 590, ([饮食], [生长速度]), dy: 13, size: 4.8pt)

  // 婴儿期结局
  m(745, 605, ([肥胖], [糖尿病]), dy: 22, size: 5.4pt, weight: "bold")
  // 儿童期结局
  rect(1165, 590, 1290, 640, fill: white, stroke: st(ink, 0.8pt))
  m(1227, 604, ([肥胖], [糖尿病]), dy: 20, size: 5.0pt)
  txt(1365, 605, [CKD/ESRD], size: 5.2pt)
  rect(1175, 690, 1295, 720, fill: white, stroke: st(ink, 0.8pt))
  txt(1235, 705, [HTN], size: 5.0pt)
  rect(1020, 720, 1140, 748, fill: white, stroke: st(ink, 0.8pt))
  txt(1080, 734, [HTN 前/高血压], size: 4.8pt)
  txt(1489, 650, [CKD/ESRD], size: 5.2pt)
  txt(1825, 650, [高心血管风险\*\*], size: 5.0pt)

  // 蓝色箭头（实线与虚线）
  arr((440, 606), (520, 606), ink: blu, t: 1.2pt, scale: 0.35)
  arr((590, 606), (700, 606), ink: blu, t: 1.2pt, scale: 0.35)
  arr((760, 606), (1000, 606), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1080, 606), (1160, 606), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1080, 680), (1180, 680), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1080, 735), (1165, 735), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1295, 705), (1455, 705), ink: blu, t: 1.2pt, scale: 0.35)
  arr((1365, 650), (1455, 650), ink: blu, t: 1.2pt, scale: 0.35)
  ln((440, 680), (1020, 680), stroke: st(blu, 1.2pt, dash: "dashed"))
  ln((440, 710), (1020, 710), stroke: st(blu, 1.2pt, dash: "dashed"))
  arr((1295, 735), (1440, 735), ink: blu, t: 1.2pt, scale: 0.35)

  // ---------- 底部符号说明 ----------
  txt(520, 815, [符号：], size: 5.0pt)
  m(735, 815, ([? ? - 状态未知，需进一步研究], [? - 范围不明确], [\*\* - 机制未知，潜在治疗价值], [---- 候选通路，尚未确定]), dy: 21, size: 5.0pt, anchor: "west")
}, length: 1cm))
