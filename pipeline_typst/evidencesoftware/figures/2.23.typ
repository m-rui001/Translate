// 图 2.23 —— 汉语嵌套句法结构树（S1 右分支与 S4 左分支）
// 原图：figures/2.23.png（742×1425）
// 说明：绿色连线为句法树边，蓝色圆点为内部节点，蓝色小字为节点类别
// （动词短语/名词短语/cl/S），红色文字为词语叶子。
#import "hug13_kit.typ": *

#fig(742, 1425, wcm: 10.0, (u, P) => {
  let grn = rgb("#00e000")
  let bluec = rgb("#0000cc")
  let redt = rgb("#ee0000")
  let edge(p, q) = {
    line(u, (p, q), color: grn, w: 1.5pt)
    dot(u, p.at(0), p.at(1), r: 3.4, color: bluec)
  }
  let word(x, y, s, sz: 19pt) = {
    txt(u, x, y, s, size: sz, color: redt)
  }
  let cat(x, y, s, sz: 11pt) = {
    txt(u, x, y, s, size: sz, color: bluec)
  }

  // ============ 上图 S1：右分支链 ============
  txt(u, 142, 66, [S1], size: 11pt, color: bluec)
  // 内部节点沿右下对角线排列
  let nodes = ()
  for k in range(14) {
    nodes.push((131 + k * 34.5, 92 + k * 43.5))
  }
  // 每个内部节点向左下连接到词叶子，向右下连接下一节点
  let leaves = (
    (72, 133, "她"), (99, 178, "喜欢"), (134, 222, "那个人"),
    (174, 266, "已访问"), (189, 311, "珠宝商"), (260, 343, "那个"),
    (287, 388, "制作"), (302, 433, "戒指"), (363, 464, "那个"),
    (390, 509, "赢"), (405, 555, "奖品"), (466, 586, "那个"),
    (480, 631, "被给予"), (610, 674, "在集市"),
  )
  for k in range(13) {
    let p = nodes.at(k)
    let q = nodes.at(k + 1)
    edge(p, q)
    let lf = leaves.at(k)
    edge(p, (lf.at(0) + 16, lf.at(1) - 6))
    word(lf.at(0), lf.at(1), lf.at(2))
  }
  // 最后一个叶子
  let last = leaves.at(13)
  edge(nodes.at(13), (last.at(0), last.at(1) - 20))
  word(last.at(0), last.at(1), last.at(2))
  // 节点类别标签
  for k in range(13) {
    let p = nodes.at(k)
    if calc.rem(k, 2) == 0 {
      cat(p.at(0) + 22, p.at(1) - 12, [动词短语])
    } else {
      cat(p.at(0) + 26, p.at(1) - 10, [名词短语])
    }
  }
  for k in (2, 5, 8, 11) {
    let p = nodes.at(k)
    txt(u, p.at(0) + 26, p.at(1) - 8, [cl], size: 8.5pt, color: bluec)
  }

  // ============ 下图 S4：左分支链 ============
  txt(u, 360, 768, [S4], size: 11pt, color: bluec)
  let root = (360, 792)
  dot(u, root.at(0), root.at(1), r: 3.6, color: bluec)
  // 根节点：左接“奖品”分支，右接“在集市上被给予”
  let n1 = (215, 835)
  let nr = (505, 900)
  line(u, (root, n1), color: grn, w: 1.5pt)
  line(u, (root, nr), color: grn, w: 1.5pt)
  dot(u, n1.at(0), n1.at(1), r: 3.4, color: bluec)
  dot(u, nr.at(0), nr.at(1), r: 3.4, color: bluec)
  word(105, 875, [奖品])
  word(180, 912, [那个])
  line(u, (n1, (120, 870)), color: grn, w: 1.5pt)
  line(u, (n1, (205, 905)), color: grn, w: 1.5pt)
  cat(178, 822, [名词短语])
  line(u, (nr, (585, 872)), color: grn, w: 1.5pt)
  word(560, 874, [在集市上被给予])
  cat(480, 862, [动词短语])

  // 重复的左分支层级：cl 节点 + S 节点 + 右侧动词短语
  let levels = (
    (868, "戒指", "赢", 940),
    (1036, "珠宝商", "制作", 1105),
    (1204, "那个人", "已访问", 1270),
    (1364, "她喜欢", none, 1360),
  )
  for i in range(levels.len()) {
    let (yy, word-left, word-right, ry) = levels.at(i)
    // 蓝色节点 cl 与 S
    let cln = (320, yy)
    let sn = (392, yy)
    cat(298, yy - 12, [名词短语])
    cat(330, yy + 6, [cl], sz: 18pt)
    cat(380, yy + 6, [S], sz: 18pt)
    if i > 0 {
      let prev-s = (392, levels.at(i - 1).at(0) + 12)
      line(u, (prev-s, cln), color: grn, w: 1.5pt)
      line(u, (prev-s, (500, yy + 24)), color: grn, w: 1.5pt)
      dot(u, prev-s.at(0), prev-s.at(1), r: 3.4, color: bluec)
    }
    line(u, (cln, (165, yy + 36)), color: grn, w: 1.5pt)
    word(110, yy + 38, word-left)
    line(u, (cln, (215, yy + 46)), color: grn, w: 1.5pt)
    word(180, yy + 48, [那个])
    dot(u, cln.at(0), cln.at(1), r: 3.2, color: bluec)
    dot(u, sn.at(0), sn.at(1), r: 3.2, color: bluec)
    line(u, (cln, sn), color: grn, w: 1.5pt)
    let rn = (505, ry)
    line(u, (sn, rn), color: grn, w: 1.5pt)
    dot(u, rn.at(0), rn.at(1), r: 3.2, color: bluec)
    cat(475, ry - 14, [动词短语])
    if word-right != none {
      line(u, (rn, (610, ry + 25)), color: grn, w: 1.5pt)
      word(625, ry + 28, word-right)
    }
  }
  // 最后一级的右叶“她喜欢”
  line(u, ((392, 1376), (455, 1376)), color: grn, w: 1.5pt)
  word(445, 1376, [她喜欢])
})
