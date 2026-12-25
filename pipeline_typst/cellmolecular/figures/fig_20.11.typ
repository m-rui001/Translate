// 图 20.11 从原核祖先到人类的复杂谱系（多次灭绝）
#import "_kit.typ": *

#fig(846, 750, (u, P) => {
  let fs(n) = fpt(n, u) * 0.4232
  txt(P(423, 48), "我们从原初生物演化而来", size: fs(56), weight: "bold")
  // 主树干
  seg(P(423, 570), P(423, 570 - 95), lw: 6pt, color: black)
  // 分枝
  seg(P(423, 490), P(320, 300), lw: 5pt, color: black)
  seg(P(423, 490), P(530, 300), lw: 5pt, color: black)
  // 左主枝上的小分叉
  seg(P(372, 392), P(310, 350), lw: 4pt, color: black)
  seg(P(372, 392), P(410, 340), lw: 4pt, color: black)
  seg(P(350, 355), P(280, 320), lw: 4pt, color: black)
  // 右主枝上的分叉
  seg(P(475, 395), P(545, 350), lw: 4pt, color: black)
  seg(P(475, 395), P(530, 420), lw: 4pt, color: black)
  // 向左延伸的主分支（灭绝）
  seg(P(320, 300), P(230, 265), lw: 4pt, color: black)
  // 顶部虚线到祖先细胞
  let dl = ()
  for k in range(7) {
    let y = 230 - k * 10
    seg(P(315, y), P(315, y - 5), lw: 3pt, color: black)
  }
  seg(P(315, 160), P(315, 230), lw: 4pt, color: black)
  txtl(P(250, 78), ("前导细胞", "对我们所有人"), size: fs(44), lh: 1.0, weight: "bold")
  // 右侧说明
  txtl(P(650, 320), ("多个", "消光"), size: fs(44), lh: 1.0, weight: "bold", anchor: "left")
  seg(P(545, 295), P(600, 320), lw: 4pt, color: black)
  seg(P(545, 340), P(600, 345), lw: 4pt, color: black)
  // 底部
  txt(P(423, 630), "原初生物", size: fs(50), weight: "bold")
})
