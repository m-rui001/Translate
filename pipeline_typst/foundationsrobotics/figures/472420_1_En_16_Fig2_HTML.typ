// 图 16.2  “PPPP”模型：或然、似真、可能、更可取（probable, plausible, possible, preferable）
// 原图 884×472
#import "_kit.typ": *
#fig(884, 472, wcm: 13, h => {
  let (P, rect, txt, ln, pl) = (h.P, h.rect, h.txt, h.ln, h.pl)
  let blk = rgb("#111111")
  // 四个由“现在”向右展开的扇形/锥形
  let O = (148, 238)
  // Possible（最外层，灰蓝）
  pl((O, (748, 0), (748, 472)), fill: rgb("#9aaec2"), stroke: none, close: true)
  // Plausible（青蓝）
  pl((O, (748, 86), (748, 312)), fill: rgb("#2f8fa8"), stroke: none, close: true)
  // Probable（绿）
  pl((O, (748, 172), (748, 308)), fill: rgb("#3f9a6a"), stroke: none, close: true)
  // Preferable（浅橙，短一些向右上方）
  pl((O, (524, 100), (524, 152)), fill: rgb("#f0b49a"), stroke: none, close: true)
  pl((O, (524, 118), (524, 148)), fill: rgb("#e8d0c0"), stroke: none, close: true)
  // 右侧竖线
  ln((748, 0), (748, 472), stroke: st(rgb("#9a9a9a"), 3pt))
  // 文字（原图字号约 28px，按 13cm/884px 画布折算约 11.6pt）
  txt(15, 238, "当前", size: 11.5pt, anchor: "west")
  txt(760, 38, "可能", size: 11.5pt, anchor: "west")
  txt(760, 130, "似真", size: 11.5pt, anchor: "west")
  txt(760, 220, "或然", size: 11.5pt, anchor: "west")
  txt(532, 140, "更可取", size: 11.5pt, fill: rgb("#d2561a"), anchor: "west")
  // 连接线（左侧小三角指向 Present）
  ln((148, 238), (120, 238), stroke: st(rgb("#777777"), 2pt))
})
