// 图 2.18 —— 人类记忆系统的分类树（内存/声明式/非声明式及其脑区）
// 原图：figures/2.18.png（1763×827）
// 说明：黑色节点文字为记忆类型，红色为对应脑区/结构，青色箭头表示分类关系。
#import "hug13_kit.typ": *

#fig(1763, 827, wcm: 15.0, (u, P) => {
  let cyanl = rgb("#7fe8f0")
  let redt = rgb("#e00000")
  // 各节点位置（原图像素坐标）
  let N = (
    root: (871, 57), decl: (669, 216), nondecl: (1053, 216),
    fact: (527, 361), events: (669, 359), skill: (858, 411),
    prim: (1058, 411), simple: (1248, 411), nonassoc: (1584, 405),
    emo: (1245, 571), skel: (1430, 571),
    mtl: (562, 776), stri: (850, 772), neo: (1053, 770),
    amyg: (1250, 770), cereb: (1450, 770), reflex: (1673, 778),
  )
  // 青色连接箭头（从父节点下缘到子节点上缘）
  let edges = (
    ((871, 80), (720, 190)), ((890, 80), (1010, 190)),
    ((615, 236), (545, 330)), ((650, 236), (665, 330)),
    ((1060, 236), (905, 360)), ((1055, 236), (1055, 360)),
    ((1085, 236), (1200, 360)), ((1115, 236), (1470, 360)),
    ((540, 385), (560, 730)), ((650, 385), (585, 730)),
    ((850, 450), (835, 730)), ((1058, 450), (1050, 730)),
    ((1248, 465), (1245, 530)), ((1255, 465), (1400, 530)),
    ((1245, 600), (1250, 730)), ((1430, 600), (1445, 730)),
    ((1584, 440), (1660, 730)),
  )
  for e in edges {
    arr(u, e.at(0).at(0), e.at(0).at(1), e.at(1).at(0), e.at(1).at(1), color: cyanl, w: 1.4pt, head: 13)
  }
  // 黑色文字节点（支持多行）
  let node(pos, body, sz: 6pt, col: ink) = {
    txt(u, pos.at(0), pos.at(1), body, size: sz, color: col)
  }
  node(N.root, [内存])
  node(N.decl, [声明式])
  node(N.nondecl, [非声明式])
  node(N.fact, [事实])
  node(N.events, [事件])
  node(N.skill, [过程\ (技能 & 习惯)], sz: 5.5pt)
  node(N.prim, [启动与\ 感知\ 学习], sz: 5.5pt)
  node(N.simple, [简单\ 经典的\ 学习], sz: 5.5pt)
  node(N.nonassoc, [非结合\ 学习], sz: 5.5pt)
  node(N.emo, [情感])
  node(N.skel, [骨架])
  // 脑区（红色）
  node(N.mtl, [内侧颞叶\ 间脑], col: redt, sz: 5.5pt)
  node(N.stri, [纹状体], col: redt)
  node(N.neo, [新皮层], col: redt)
  node(N.amyg, [杏仁核], col: redt)
  node(N.cereb, [小脑], col: redt)
  node(N.reflex, [反射\ 路径], col: redt, sz: 5.5pt)

  // 左下角页脚横线与点列
  line(u, ((22, 812), (556, 812)), color: ink, w: 1.2pt)
  txt(u, 40, 820, "................", size: 6pt, color: ink)
})
