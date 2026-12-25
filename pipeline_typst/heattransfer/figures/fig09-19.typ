// =====================================================================
// 图 9.19 —— 管内沸腾的热流密度 q 沿管长/干度 x 的分区示意
// 原图：figures/fig09-19.png（1931×1469）
// 说明：分为过冷区、饱和区与过热区，标出 A–H 各区、燃毁点、干涸点及典型曲线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st

#let W = 1931
#let H = 1469
#let wcm = 14.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部区域标题框 =================
  rect(470, 20, 720, 80, fill: white, stroke: st(ink, 1.2pt))
  txt(595, 50, [过冷], size: 6.4pt)
  rect(1070, 20, 1310, 80, fill: white, stroke: st(ink, 1.2pt))
  txt(1190, 50, [饱和], size: 6.4pt)
  rect(1550, 20, 1840, 80, fill: white, stroke: st(ink, 1.2pt))
  txt(1695, 50, [过热], size: 6.4pt)

  // ================= 坐标轴 =================
  arr((790, 1180), (790, 15), t: 1.2pt, scale: 0.6)
  txt(795, 35, [$q$], size: 7pt)
  pl(((110, 1195), (1900, 1195)), stroke: st(ink, 1.6pt))
  txt(120, 1220, [$q = 0$], size: 6pt)
  // x=0 与 x=1 竖线
  pl(((790, 100), (790, 1260)), stroke: st(ink, 0.9pt, dash: (6pt, 4pt)))
  pl(((1630, 95), (1630, 1260)), stroke: st(ink, 0.9pt))
  txt(800, 1260, [$x = 0$], size: 6.4pt)
  txt(1690, 1260, [$x = 1$], size: 6.4pt)

  // ================= 曲线 =================
  // 过冷区 B：过冷沸腾
  pl(((170, 640), (790, 1150)), stroke: st(ink, 1.2pt))
  // 过冷膜态沸腾（两条平行线，向上游延伸）
  pl(((480, 300), (1010, 820)), stroke: st(ink, 1.3pt))
  pl(((510, 285), (1040, 810)), stroke: st(ink, 1.3pt))
  // 饱和膜态沸腾（曲线）
  curve(((800, 560), (900, 650), (1000, 740), (1120, 815), (1220, 850), (1320, 845),
    (1420, 805), (1520, 755), (1620, 725)), stroke: st(ink, 1.3pt))
  // 饱和核态沸腾（C&D）至燃毁
  pl(((790, 1150), (1160, 860)), stroke: st(ink, 1.1pt))
  // 两相强制对流（E,F）：从燃毁点到干涸点
  pl(((1150, 900), (1630, 1195)), stroke: st(ink, 1.2pt))
  // 典型物理燃毁轨迹（点划线）
  pl(((1165, 300), (1165, 800)), stroke: st(ink, 0.9pt, dash: (4pt, 4pt, 10pt, 4pt)))
  pl(((1165, 800), (1210, 830)), stroke: st(ink, 0.9pt, dash: (4pt, 4pt, 10pt, 4pt)))
  // 干涸点标记与虚线
  draw.circle(P(1160, 860), radius: 5 * u, fill: ink, stroke: none)
  pl(((1160, 990), (1160, 1195)), stroke: st(ink, 0.8pt, dash: (6pt, 4pt)))
  draw.circle(P(1630, 1195), radius: 5 * u, fill: ink, stroke: none)

  // ================= 标注文字 =================
  // 过冷膜态与过冷燃毁
  txt(680, 300, [过冷], size: 6.2pt)
  txt(680, 340, [膜态沸腾], size: 6.2pt)
  txt(560, 460, rotate(-45deg, reflow: true)[过冷], size: 6pt)
  txt(600, 540, rotate(-45deg, reflow: true)[烧毁], size: 6pt)
  // 过冷沸腾区 B
  txt(300, 510, [过冷], size: 6.2pt)
  txt(300, 550, [沸腾], size: 6.2pt)
  txt(300, 590, [B 区], size: 6.2pt)
  // 饱和膜态沸腾
  txt(960, 470, [饱和], size: 6.2pt)
  txt(960, 510, [膜态沸腾], size: 6.2pt)
  // 饱和燃毁
  txt(540, 760, [饱和], size: 6.2pt, anchor: "east")
  txt(540, 800, [烧毁], size: 6.2pt, anchor: "east")
  arr((560, 780), (850, 690), t: 0.8pt, scale: 0.5)
  // 饱和核态沸腾区 C&D
  txt(880, 900, [饱和], size: 6.2pt, anchor: "west")
  txt(880, 935, [核态], size: 6.2pt, anchor: "west")
  txt(880, 970, [沸腾], size: 6.2pt, anchor: "west")
  txt(880, 1005, [区域], size: 6.2pt, anchor: "west")
  txt(880, 1040, [C & D], size: 6.2pt, anchor: "west")
  // 单相强制对流 A
  txt(380, 1020, [单相], size: 6.2pt)
  txt(380, 1055, [强迫对流], size: 6.2pt)
  txt(380, 1090, [传热], size: 6.2pt)
  txt(380, 1125, [至液体], size: 6.2pt)
  txt(380, 1160, [A 区], size: 6.2pt)
  // 典型物理燃毁轨迹
  txt(1360, 600, [典型], size: 6.2pt)
  txt(1360, 640, [物理], size: 6.2pt)
  txt(1360, 680, [烧毁], size: 6.2pt)
  txt(1360, 720, [轨迹], size: 6.2pt)
  arr((1360, 760), (1215, 825), t: 0.8pt, scale: 0.5)
  // 两相强制对流 E,F
  txt(1240, 1030, [两相], size: 6.2pt)
  txt(1240, 1065, [强迫对流], size: 6.2pt)
  txt(1240, 1100, [传热], size: 6.2pt)
  txt(1240, 1135, [E、F 区], size: 6.2pt)
  // 液膜缺乏区 G
  txt(1420, 930, [液体], size: 6.2pt)
  txt(1420, 965, [不足], size: 6.2pt)
  txt(1420, 1000, [G 区], size: 6.2pt)
  // 单相强制对流至蒸汽区 H
  txt(1740, 300, [单相], size: 6.2pt)
  txt(1740, 335, [强迫], size: 6.2pt)
  txt(1740, 370, [对流], size: 6.2pt)
  txt(1740, 405, [换热至], size: 6.2pt)
  txt(1740, 440, [蒸气], size: 6.2pt)
  txt(1740, 475, [H 区], size: 6.2pt)
  // 干涸点
  txt(1750, 1060, [干涸], size: 6.4pt, anchor: "west")
  arr((1740, 1085), (1640, 1180), t: 0.8pt, scale: 0.5)

  // ================= 底部距离/干度尺寸线 =================
  arr((540, 1300), (790, 1300), t: 0.9pt, scale: 0.5)
  txt(520, 1300, [$x = 0$], size: 6.2pt, anchor: "east")
  arr((1640, 1300), (1900, 1300), t: 0.9pt, scale: 0.5)
  txt(1660, 1280, [$x = 1$], size: 6.2pt, anchor: "west")
  arr((120, 1340), (1900, 1340), t: 1.0pt, scale: 0.6)
  txt(1000, 1405, [距离 $x$（中图横轴为干度 $x$）], size: 7pt)
})
