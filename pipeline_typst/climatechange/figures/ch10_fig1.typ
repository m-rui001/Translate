// =====================================================================
// 图 10-1 —— 气候系统过程的时间尺度与空间尺度（对数坐标）
// 原图：figures/ch10_fig1.png（1200×855）
// 横轴：秒 → 十亿年；纵轴：局地 → 全球（1 km² → 10⁴ km²）。
// 淡蓝色楔形表示气候系统过程可能占据的时空范围；
// 各过程文字按原图位置逐项放置。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 855
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 淡蓝色楔形区域
  pl(((140, 710), (432, 4), (1198, 4), (1198, 262)), fill: rgb("#cfe0ee"), stroke: none, close: true)

  // 坐标轴
  draw.line(P(140, 40), P(140, 710), stroke: st(ink, 2.4pt))
  draw.line(P(140, 710), P(1198, 710), stroke: st(ink, 2.4pt))
  // 纵轴刻度
  for (y, lab) in ((40, "全球"), (160, "10,000 km²"), (288, "1000 km²"), (392, "100 km²"), (497, "10 km²"), (602, "1 km²"), (710, "局地")) {
    draw.line(P(128, y), P(152, y), stroke: st(ink, 2.2pt))
    if lab == "局地" {
      txt(112, 718, lab, size: 9.2pt, anchor: "east")
    } else if lab == "全球" {
      txt(100, 42, lab, size: 9.2pt, anchor: "east")
    } else {
      txt(120, y, lab, size: 9pt, anchor: "east")
    }
  }
  txt(4, 430, [空间尺度（km²）], size: 10pt, angle: 90deg)
  // 横轴刻度与标签
  for (x, lab, rows) in ((138, "秒", 1), (232, "分", 1), (438, "日", 1), (600, "年份", 1), (745, "世纪", 1), (860, "千年", 1), (990, "百万", 2), (1140, "十亿", 2)) {
    draw.line(P(x, 700), P(x, 722), stroke: st(ink, 2.2pt))
    if rows == 1 { txt(x, 750, lab, size: 9pt) }
    if rows == 2 {
      txt(x, 742, lab, size: 9pt)
      txt(x, 766, "年份", size: 9pt)
    }
  }
  txt(620, 822, [时间尺度（对数）], size: 10.5pt)

  // 过程文字标注（各条按原图空间位置）
  txt(195, 652, [大气], size: 5.6pt, weight: "bold", style: "italic")
  txt(195, 669, [湍流], size: 5.6pt, weight: "bold", style: "italic")
  txt(245, 575, [大气], size: 5.6pt, weight: "bold", style: "italic")
  txt(245, 592, [对流], size: 5.6pt, weight: "bold", style: "italic")
  txt(300, 420, [中尺度天气], size: 6.2pt, weight: "bold", style: "italic")
  txt(300, 440, [系统], size: 6.2pt, weight: "bold", style: "italic")
  txt(300, 460, [（例如雷暴）], size: 6.2pt, weight: "bold", style: "italic")
  txt(480, 360, [热浪], size: 6.2pt, weight: "bold", style: "italic")
  txt(480, 488, [季节性], size: 6.2pt, weight: "bold", style: "italic")
  txt(480, 508, [植被循环], size: 6.2pt, weight: "bold", style: "italic")
  txt(345, 255, [天气尺度系统], size: 6.2pt, weight: "bold", style: "italic")
  txt(345, 275, [（例如温带], size: 6.2pt, weight: "bold", style: "italic")
  txt(345, 295, [气旋；飓风）], size: 6.2pt, weight: "bold", style: "italic")
  txt(420, 145, [季节性], size: 5.8pt, weight: "bold", style: "italic")
  txt(420, 163, [气候变化], size: 5.8pt, weight: "bold", style: "italic")
  txt(420, 181, [（例如季风）], size: 5.8pt, weight: "bold", style: "italic")
  txt(430, 30, [爆炸性], size: 5.8pt, weight: "bold", style: "italic")
  txt(430, 46, [火山], size: 5.8pt, weight: "bold", style: "italic")
  txt(430, 62, [喷发], size: 5.8pt, weight: "bold", style: "italic")
  txt(528, 30, [短期], size: 5.8pt, weight: "bold", style: "italic")
  txt(528, 46, [碳循环], size: 5.8pt, weight: "bold", style: "italic")
  txt(635, 24, [年代际气候], size: 5.8pt, weight: "bold", style: "italic")
  txt(635, 40, [变化], size: 5.8pt, weight: "bold", style: "italic")
  txt(635, 56, [（例如太阳黑子], size: 5.8pt, weight: "bold", style: "italic")
  txt(635, 72, [周期）], size: 5.8pt, weight: "bold", style: "italic")
  txt(555, 210, [年际], size: 5.6pt, weight: "bold", style: "italic")
  txt(555, 228, [区域], size: 5.6pt, weight: "bold", style: "italic")
  txt(555, 246, [气候], size: 5.6pt, weight: "bold", style: "italic")
  txt(555, 264, [变化], size: 5.6pt, weight: "bold", style: "italic")
  txt(555, 282, [（例如 ENSO）], size: 5.6pt, weight: "bold", style: "italic")
  txt(650, 130, [表层海洋], size: 5.6pt, weight: "bold", style: "italic")
  txt(650, 148, [洋流/环流], size: 5.6pt, weight: "bold", style: "italic")
  txt(750, 88, [深海], size: 5.6pt, weight: "bold", style: "italic")
  txt(750, 106, [洋流/], size: 5.6pt, weight: "bold", style: "italic")
  txt(750, 124, [环流], size: 5.6pt, weight: "bold", style: "italic")
  txt(820, 24, [轨道周期], size: 5.8pt, weight: "bold", style: "italic")
  txt(820, 40, [（冰期—间冰期], size: 5.8pt, weight: "bold", style: "italic")
  txt(820, 56, [周期）], size: 5.8pt, weight: "bold", style: "italic")
  txt(920, 24, [长期], size: 5.8pt, weight: "bold", style: "italic")
  txt(920, 40, [碳循环], size: 5.8pt, weight: "bold", style: "italic")
  txt(1060, 24, [增加], size: 5.8pt, weight: "bold", style: "italic")
  txt(1060, 40, [太阳], size: 5.8pt, weight: "bold", style: "italic")
  txt(1060, 56, [光度], size: 5.8pt, weight: "bold", style: "italic")
  txt(930, 58, [板块构造], size: 5.8pt, weight: "bold", style: "italic")
  txt(930, 74, [过程], size: 5.8pt, weight: "bold", style: "italic")
  txt(780, 254, [岩石风化与], size: 5.8pt, weight: "bold", style: "italic")
  txt(780, 272, [土壤发育], size: 5.8pt, weight: "bold", style: "italic")
  txt(950, 204, [山], size: 5.8pt, weight: "bold", style: "italic")
  txt(950, 222, [建筑], size: 5.8pt, weight: "bold", style: "italic")
  txt(900, 308, [岩层], size: 5.8pt, weight: "bold", style: "italic")
})
