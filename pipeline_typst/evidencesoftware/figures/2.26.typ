// 图 2.26 —— 数字 1—6 对应的字母搜索列示意
// 原图：figures/2.26.png（594×637）
// 说明：红色为数字与字母，青色箭头表示横向序列与列内向下搜索方向。
#import "hug13_kit.typ": *

#fig(594, 637, wcm: 9.0, (u, P) => {
  let redt = rgb("#ee0000")
  let cyanl = rgb("#00d0e0")
  // 顶部数字
  let nums = ((1, 36), (2, 141), (3, 240), (4, 345), (5, 447), (6, 552))
  for n in nums {
    txt(u, n.at(1), 42, str(n.at(0)), size: 9.5pt, color: redt)
  }
  // 数字之间的横向箭头
  for i in range(nums.len() - 1) {
    let x0 = nums.at(i).at(1) + 22
    let x1 = nums.at(i + 1).at(1) - 26
    arr(u, x0, 42, x1, 42, color: cyanl, w: 1.6pt, head: 10)
  }
  // 各列字母
  let cols = (
    (42, ("A", 120), ("B", 200), ("C", 280), ("D", 355), ("E", 435), ("F", 512), ("G", 592)),
    (144, ("H", 118), ("I", 198), ("J", 278), ("K", 352)),
    (242, ("L", 118), ("M", 197), ("N", 276), ("O", 350), ("P", 432)),
    (345, ("Q", 118), ("R", 197), ("S", 276), ("T", 350)),
    (450, ("U", 118), ("V", 192)),
    (552, ("W", 118), ("X", 197), ("Y", 276), ("Z", 350)),
  )
  for col in cols {
    let x = col.at(0)
    for i in range(1, col.len()) {
      let item = col.at(i)
      txt(u, x, item.at(1), item.at(0), size: 9.5pt, color: redt)
      if i < col.len() - 1 {
        let nxt = col.at(i + 1)
        arr(u, x, item.at(1) + 24, x, nxt.at(1) - 26, color: cyanl, w: 1.6pt, head: 10)
      }
    }
  }
})
