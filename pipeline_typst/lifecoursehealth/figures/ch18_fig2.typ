// ============================================================
//  图 18.2（原 ch18_fig2.png） 母亲微量营养素缺乏的代谢效应概念框架
//  （Christian and Stewart）：激素适应/表观遗传调控→胎儿生长受限→
//  五类器官功能受损→高血压/胰岛素抵抗→心血管代谢风险。
//  原图 1305×1174；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1305
#let H = 1174
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  let ink = rgb("#111111")
  let bx = st(ink, 1.0pt)
  let bx2 = st(ink, 1.8pt)
  let grey = rgb("#e6e6e6")
  let arrst = (ink: ink, t: 1.2pt, scale: 0.42)

  // ---------- 顶部：母亲微量营养素缺乏 ----------
  rect(447, 68, 855, 145, fill: white, stroke: bx)
  txt(651, 106, [母亲微量营养素缺乏], size: 11.4pt)
  arr((651, 145), (651, 175), ink: ink, t: 1.2pt, scale: 0.42)

  // ---------- 核心大框 ----------
  rect(283, 175, 1055, 552, fill: white, stroke: bx2)
  // 左：激素适应
  rect(350, 210, 618, 388, fill: grey, stroke: bx)
  txt(484, 242, [激素适应], size: 9.4pt, weight: "bold")
  txt(484, 268, [铁、锌、钙], size: 8.2pt, style: "italic")
  mtext(383, 296, ([• 应激激素增加], [• 生长激素减少], [（IGF、胰岛素）]), dy: 25, size: 8.0pt, anchor: "west")
  // 右：表观遗传基因调控
  rect(718, 210, 982, 388, fill: grey, stroke: bx)
  mtext(850, 242, ([表观遗传基因], [调控]), dy: 26, size: 9.4pt, weight: "bold")
  txt(850, 294, [叶酸、维生素 B-12], size: 8.2pt, style: "italic")
  // 双向箭头
  arr((620, 300), (716, 300), ink: ink, t: 1.2pt, scale: 0.42)
  arr((716, 300), (620, 300), ink: ink, t: 1.2pt, scale: 0.42)
  // 向下箭头
  arr((484, 388), (484, 432), ink: ink, t: 1.4pt, scale: 0.5)
  arr((850, 388), (850, 432), ink: ink, t: 1.4pt, scale: 0.5)
  // 胎儿生长与发育受限
  rect(432, 432, 918, 492, fill: white, stroke: bx)
  txt(675, 462, [胎儿生长与发育受限], size: 10.0pt)

  // ---------- 从大框到五个器官框的箭头 ----------
  let organs = (
    (8, 565, 217, 882), (283, 565, 485, 882), (545, 565, 757, 882),
    (812, 565, 1025, 882), (1085, 565, 1285, 882),
  )
  for (x0, y0, x1, y1) in organs {
    rect(x0, y0, x1, y1, fill: white, stroke: bx)
  }
  arr((300, 552), (120, 565), ink: ink, t: 1.2pt, scale: 0.45)
  arr((383, 552), (383, 565), ink: ink, t: 1.2pt, scale: 0.45)
  arr((651, 552), (651, 565), ink: ink, t: 1.2pt, scale: 0.45)
  arr((912, 552), (912, 565), ink: ink, t: 1.2pt, scale: 0.45)
  arr((1040, 552), (1180, 565), ink: ink, t: 1.2pt, scale: 0.45)

  // 器官1：肾功能
  txt(112, 590, [肾功能], size: 10.0pt, weight: "bold")
  mtext(112, 614, ([铁、锌、维生素 A、], [叶酸]), dy: 17, size: 8.0pt, style: "italic")
  mtext(22, 652, ([• 肾发生受损], [• 肾单位储备减少], [• 肾小球滤过率降低], [• 钠敏感性增加]), dy: 24, size: 8.0pt, anchor: "west")
  // 器官2：心血管功能
  txt(384, 590, [心血管功能], size: 10.0pt, weight: "bold")
  mtext(384, 618, ([铁、锌、维生素 A、], [叶酸]), dy: 17, size: 8.0pt, style: "italic")
  mtext(300, 676, ([• 血管化受损], [• 畸形], [• 心脏肥大]), dy: 24, size: 8.0pt, anchor: "west")
  // 器官3：胰腺/β细胞功能
  txt(651, 590, [胰腺/β 细胞功能], size: 9.8pt, weight: "bold")
  mtext(651, 622, ([铁、锌、叶酸、], [维生素 B-12]), dy: 17, size: 8.0pt, style: "italic")
  mtext(562, 676, ([• β 细胞数量和], [面积减少]), dy: 22, size: 8.0pt, anchor: "west")
  // 器官4：身体成分
  txt(918, 590, [身体成分], size: 10.0pt, weight: "bold")
  mtext(918, 614, ([镁、锌、铁、钙、叶酸、], [维生素 B-12]), dy: 17, size: 8.0pt, style: "italic")
  mtext(830, 660, ([• 瘦体重减少], [• 脂肪沉积或], [代谢改变], [• 久坐行为], [• 食欲调节改变]), dy: 23, size: 8.0pt, anchor: "west")
  // 器官5：肺功能
  txt(1185, 590, [肺功能], size: 10.0pt, weight: "bold")
  txt(1185, 614, [维生素 A、维生素 D], size: 8.0pt, style: "italic")
  mtext(1100, 646, ([• 支气管分支与], [肺泡减少], [• 弹性蛋白减少], [• VEGF 降低], [• 慢性呼吸道感染], [• 肺活量降低]), dy: 23, size: 8.0pt, anchor: "west")

  // ---------- 底部机制框 ----------
  // 肾功能/心血管 → 高血压
  pl(((112, 882), (112, 910), (384, 910), (384, 882)), stroke: st(ink, 1.0pt))
  arr((248, 910), (248, 930), ink: ink, t: 1.2pt, scale: 0.45)
  rect(143, 930, 348, 1008, fill: white, stroke: bx)
  txt(245, 969, [高血压], size: 10.0pt)
  // 胰腺/身体成分 → 胰岛素抵抗
  pl(((651, 882), (651, 910), (918, 910), (918, 882)), stroke: st(ink, 1.0pt))
  arr((785, 910), (785, 930), ink: ink, t: 1.2pt, scale: 0.45)
  rect(700, 930, 918, 1015, fill: white, stroke: bx)
  mtext(809, 955, ([胰岛素抵抗], [与 β 细胞功能障碍]), dy: 26, size: 9.6pt)
  // 心血管代谢风险
  rect(413, 1050, 635, 1130, fill: white, stroke: bx)
  mtext(524, 1072, ([心血管代谢], [风险]), dy: 26, size: 10.0pt)
  arr((348, 990), (413, 1080), ink: ink, t: 1.2pt, scale: 0.45)
  arr((700, 990), (635, 1080), ink: ink, t: 1.2pt, scale: 0.45)
}, length: 1cm))
