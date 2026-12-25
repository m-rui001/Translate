// =====================================================================
// 图 1.1 —— 云端数据存储/计算服务的信任问题示意图
// 原图：figures/fig1.1.png（686×527）
// 结构：左侧云（Cloud Provider，内含 Data），右侧笔记本（Data Summary），
//       中间 Question/Answer、Challenge/Response 往复箭头，左下橙色问题列表。
// 说明：原图为带阴影/渐变的剪贴画，矢量版按语义用扁平色块与轮廓近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_figkit.typ": kit, st, ink

#let W = 686
#let H = 527
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, arr, pl, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.txt)

#set page(width: 12.5cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("DejaVu Sans", "Arial", "Noto Sans SC"), size: 11pt, lang: "zh", region: "cn")

#let cloudfill = rgb("#e6f1fb")
#let cloudline = rgb("#2f4a63")
#let orange = rgb("#f5821f")
#let barfill = rgb("#87b8e8")
#let barline = rgb("#4f86bf")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 顶部标题
  txt(185, 112, [云服务商], size: 15pt)
  txt(525, 113, [企业/机构/科研人员], size: 15pt)

  // ---------------- 云朵轮廓 ----------------
  // 用一条闭合平滑折线描出云的外形，内部浅蓝填充
  let cloud = (
    (55, 252), (46, 232), (49, 210), (65, 193), (79, 183),
    (78, 165), (88, 149), (105, 141), (116, 140), (120, 126),
    (132, 120), (150, 120), (162, 126), (168, 145), (180, 158),
    (197, 170), (204, 195), (218, 204), (238, 220), (247, 242),
    (246, 262), (237, 280), (225, 292), (218, 312), (206, 326),
    (190, 333), (172, 330), (157, 318), (145, 306), (132, 320),
    (115, 329), (97, 327), (80, 318), (70, 299), (78, 282),
    (61, 270), (55, 252),
  )
  pl(cloud, fill: cloudfill, stroke: st(cloudline, 1.1pt), close: true)

  // 云中的 Data 标签
  rect(160, 227, 228, 267, fill: orange, stroke: none)
  txt(194, 247, [数据], size: 14pt)

  // ---------------- 左下橙色问题列表 ----------------
  rect(60, 375, 360, 478, fill: orange, stroke: none)
  let bq = ("数据丢失？", "故障未纠正？", "云恶意行为？")
  for (i, q) in bq.enumerate() {
    let y = 402 + i * 33
    circle(87, y, 3.2, fill: ink, stroke: none)
    txt(104, y, [#q], size: 13pt, anchor: "west")
  }
  // 红色粗箭头（问题 → 云）
  pl(((177, 375), (177, 352), (164, 352), (194, 328), (224, 352), (203, 352), (203, 375)),
    fill: red, stroke: st(red, 0.6pt), close: true)

  // ---------------- 中间六条蓝色往返箭头 ----------------
  // 左向/右向块箭头绘制函数
  let bleft(x0, x1, yc) = {
    let hh = 12
    let hw = 20
    pl(((x0, yc), (x0 + hw, yc - 17), (x0 + hw, yc - hh), (x1, yc - hh), (x1, yc + hh),
        (x0 + hw, yc + hh), (x0 + hw, yc + 17)), fill: barfill, stroke: st(barline, 0.8pt), close: true)
  }
  let bright(x0, x1, yc) = {
    let hh = 12
    let hw = 20
    pl(((x1, yc), (x1 - hw, yc - 17), (x1 - hw, yc - hh), (x0, yc - hh), (x0, yc + hh),
        (x1 - hw, yc + hh), (x1 - hw, yc + 17)), fill: barfill, stroke: st(barline, 0.8pt), close: true)
  }
  bleft(270, 610, 160)
  txt(400, 160, [问题], size: 15pt)
  bright(290, 622, 204)
  txt(420, 204, [回答], size: 15pt)
  bleft(280, 610, 256)
  txt(400, 256, [挑战], size: 15pt)
  bright(285, 622, 302)
  txt(420, 302, [响应], size: 15pt)
  bleft(275, 610, 356)
  txt(400, 356, [挑战], size: 15pt)
  bright(285, 622, 397)
  txt(420, 397, [响应], size: 15pt)

  // 省略号（后续多轮）
  circle(334, 431, 7, fill: barfill, stroke: st(barline, 0.6pt))
  circle(352, 443, 7, fill: barfill, stroke: st(barline, 0.6pt))
  circle(369, 455, 7, fill: barfill, stroke: st(barline, 0.6pt))

  // ---------------- 右侧笔记本电脑 ----------------
  // 屏幕外框
  rect(460, 132, 641, 292, fill: ink, stroke: none, radius: 5pt)
  rect(470, 142, 631, 281, fill: white, stroke: none)
  // 屏幕内橙色 Data Summary
  rect(480, 172, 611, 244, fill: orange, stroke: none)
  txt(545, 195, [数据], size: 15pt)
  txt(545, 222, [摘要], size: 15pt)
  // 键盘底座（透视梯形）
  pl(((460, 292), (641, 292), (682, 325), (452, 325)), fill: rgb("#b9b9b9"), stroke: st(ink, 0.8pt), close: true)
  pl(((468, 294), (636, 294), (668, 318), (458, 318)), fill: rgb("#d8d8d8"), stroke: st(ink, 0.5pt), close: true)
  // 键盘行列细线
  for i in range(1, 4) {
    let t = i / 4
    ln((468 + (458 - 468) * t, 294 + 24 * t), (636 + (668 - 636) * t, 294 + 24 * t), stroke: st(ink, 0.4pt))
  }
})
