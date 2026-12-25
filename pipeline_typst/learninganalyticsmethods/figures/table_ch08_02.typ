// 原图：tables/ch08_02.png（510×283px）。表 2：选定附加分类人口统计变量预览。
#import "_hug_l3_tab.typ": tab
#set page(width: 183.60pt, height: 101.88pt, margin: 0pt, fill: white)
#place(top + left, dx: 1pt, dy: 1pt, tab(
  fs: 8.6pt,
  cols: (0.75fr, 0.85fr, 1.45fr, 1.15fr, 1.35fr),
  align: center + horizon,
  head: ([], [UID], [Experience], [Gender], [Region]),
  rows: (
    ([1], [1], [1], [Female], [South]),
    ([2], [2], [1], [Female], [South]),
    ([3], [3], [2], [Female], [Northeast]),
    ([4], [4], [2], [Female], [South]),
    ([5], [5], [3], [Female], [South]),
    ([6..444], [], [], [], []),
    ([445], [445], [3], [Female], [South]),
  ),
))
