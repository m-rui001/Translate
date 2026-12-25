// 图 20.1 生命系统树（三域系统：Bacteria、Archaea、Eukaryota）
#import "_kit.typ": *

#fig(690, 501, (u, P) => {
  let fs(n) = fpt(n, u)
  let pur = rgb(100, 60, 160)
  let red = rgb(200, 20, 20)
  let brown = rgb(140, 100, 30)
  txt(P(345, 35), "生命进化树", size: fs(44), weight: "bold")
  txt(P(122, 85), "细菌", size: fs(36), weight: "bold", fill: pur)
  txt(P(360, 85), "古细菌", size: fs(36), weight: "bold", fill: red)
  txt(P(580, 85), "真核生物", size: fs(36), weight: "bold", fill: brown)
  // 树干与三域分枝
  let root = (255, 395)
  let bnode = (240, 330)
  let anode = (350, 300)
  let enode = (395, 330)
  // 主干
  seg(P(root.at(0), root.at(1)), P(bnode.at(0), bnode.at(1)), lw: 3pt, color: black)
  seg(P(240, 330), P(350, 300), lw: 3pt, color: black)
  seg(P(350, 300), P(395, 330), lw: 3pt, color: black)
  // ===== Bacteria 分枝 =====
  let bcol = pur
  let btaxa = (
    ("阿奎菲克斯", 30, 365),
    ("栖热袍菌属", 40, 335),
    ("噬细胞拟杆菌", 45, 305),
    ("浮霉菌属", 45, 280),
    ("蓝细菌", 45, 255),
    ("变形菌门", 65, 225),
    ("螺旋体", 115, 180),
    ("革兰氏阳性菌", 165, 200),
    ("绿色丝状细菌", 215, 170),
  )
  for (name, bx, by) in btaxa {
    seg(P(238, 315), P(bx, by), lw: 2pt, color: bcol)
  }
  // 标签字体
  // 鲜有重复；用较小字号
  txt(P(55, 370), "阿奎菲克斯", size: fs(14), weight: "bold", fill: bcol, style: "italic")
  txt(P(62, 337), "栖热袍菌属", size: fs(14), weight: "bold", fill: bcol, style: "italic")
  txtl(P(52, 285), ("拟杆菌属", "噬细胞"), size: fs(13), lh: 1.02, weight: "bold", fill: bcol, style: "italic", anchor: "left")
  txt(P(60, 262), "浮霉菌属", size: fs(13), weight: "bold", fill: bcol, style: "italic")
  txt(P(62, 237), "蓝细菌", size: fs(13), weight: "bold", fill: bcol, style: "italic")
  txt(P(95, 207), "变形菌门", size: fs(13), weight: "bold", fill: bcol, style: "italic")
  txt(P(118, 162), "螺旋体", size: fs(13), weight: "bold", fill: bcol, style: "italic")
  txt(P(172, 182), "克", size: fs(13), weight: "bold", fill: bcol, style: "italic")
  txt(P(172, 198), "阳性", size: fs(13), weight: "bold", fill: bcol, style: "italic")
  txtl(P(200, 132), ("绿色", "丝状的", "细菌"), size: fs(13), lh: 1.02, weight: "bold", fill: bcol, style: "italic")
  // ===== Archaea 分枝 =====
  let ar = red
  let ataxa = (
    ("火热菌属", 290, 255),
    ("嗜热变形杆菌", 305, 240),
    ("T.科勒", 330, 225),
    ("甲烷球菌属", 315, 205),
    ("甲烷杆菌", 290, 190),
    ("甲烷八叠球菌", 390, 175),
    ("嗜盐菌", 420, 205),
  )
  for (name, ax, ay) in ataxa {
    seg(P(335, 295), P(ax, ay), lw: 2pt, color: ar)
  }
  txt(P(250, 240), "火热菌属", size: fs(13), weight: "bold", fill: ar, style: "italic")
  txt(P(268, 225), "嗜热变形杆菌", size: fs(13), weight: "bold", fill: ar, style: "italic")
  txt(P(320, 212), "T.科勒", size: fs(13), weight: "bold", fill: ar, style: "italic")
  txt(P(285, 192), "甲烷球菌属", size: fs(13), weight: "bold", fill: ar, style: "italic")
  txt(P(240, 175), "甲烷杆菌", size: fs(13), weight: "bold", fill: ar, style: "italic")
  txt(P(355, 155), "甲烷八叠球菌", size: fs(13), weight: "bold", fill: ar, style: "italic")
  txt(P(405, 190), "嗜盐菌", size: fs(13), weight: "bold", fill: ar, style: "italic")
  // ===== Eukaryota 分枝 =====
  let eu = brown
  let etaxa = (
    ("变形虫", 460, 140),
    ("粘菌", 520, 120),
    ("动物", 600, 105),
    ("真菌", 625, 135),
    ("植物", 630, 165),
    ("纤毛虫", 610, 195),
    ("鞭毛虫", 595, 230),
    ("毛滴虫", 585, 265),
    ("微孢子虫", 575, 300),
    ("双鞭毛虫", 560, 335),
  )
  for (name, ex, ey) in etaxa {
    seg(P(405, 325), P(ex, ey), lw: 2pt, color: eu)
  }
  txt(P(438, 122), "内阿米巴（Entamoeba）", size: fs(13), weight: "bold", fill: eu, style: "italic")
  txtl(P(505, 95), ("粘液", "霉菌"), size: fs(13), lh: 1.02, weight: "bold", fill: eu, style: "italic")
  txt(P(625, 88), "动物", size: fs(13), weight: "bold", fill: eu, style: "italic")
  txt(P(640, 122), "真菌", size: fs(13), weight: "bold", fill: eu, style: "italic")
  txt(P(642, 152), "植物", size: fs(13), weight: "bold", fill: eu, style: "italic")
  txt(P(632, 182), "纤毛虫", size: fs(13), weight: "bold", fill: eu, style: "italic")
  txt(P(620, 218), "鞭毛虫", size: fs(13), weight: "bold", fill: eu, style: "italic")
  txt(P(608, 253), "毛滴虫", size: fs(13), weight: "bold", fill: eu, style: "italic")
  txt(P(595, 288), "微孢子虫", size: fs(13), weight: "bold", fill: eu, style: "italic")
  txt(P(585, 325), "双鞭毛虫", size: fs(13), weight: "bold", fill: eu, style: "italic")
  // 底部说明
  txt(P(210, 400), "异养", size: fs(26), weight: "bold")
  txt(P(430, 400), "异养", size: fs(26), weight: "bold")
  txt(P(320, 435), "自养 LUCA", size: fs(26), weight: "bold")
  // 底部大括号
  seg(P(145, 450), P(145, 478), lw: 3pt, color: black)
  seg(P(310, 465), P(310, 495), lw: 3pt, color: black)
  seg(P(475, 450), P(475, 478), lw: 3pt, color: black)
  seg(P(145, 465), P(310, 495), lw: 3pt, color: black)
  seg(P(310, 495), P(475, 465), lw: 3pt, color: black)
  txt(P(310, 525), "自养第一细胞...", size: fs(28), weight: "bold")
})
