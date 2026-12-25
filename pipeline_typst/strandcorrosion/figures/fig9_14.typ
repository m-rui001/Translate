// 图 9.14 计算流程：基于黏结—滑移模型的锈蚀 PC 梁承载力分析流程
#set page(width: 11.0cm, height: 20.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 5.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11.0, 20.2)
  let bw = 6.2
  let cx = 5.2
  let nodes = (
    [开始],
    [输入：几何、材料参数与锈蚀损失],
    [将梁离散为若干分段，确定滑移区 $L_s$],
    [由 $τ$-$s$ 模型计算黏结应力 $τ$ 与有效黏结长度 $L_e$],
    [假定沿截面的应变分布],
    [由本构关系计算钢绞线应力 $σ_p$、钢筋应力 $σ_s$ 与混凝土应力 $σ_c$],
    [检验力平衡 $Σ F = 0$],
    [计算截面弯矩与曲率],
    [对曲率积分求挠度],
    [提高荷载水平 $P$],
    [检验极限状态（$ε_("cu")$、$σ_("pu")$ 或钢丝断裂）],
    [输出：荷载—挠度曲线、裂缝形态与极限承载力],
    [结束],
  )
  let h = 1.05
  let step = 1.35
  let y = 19.7
  let prev = none
  let topOf(i) = y - i * step
  let midOf(i) = topOf(i) - h / 2
  let backY = midOf(4)
  for (i, n) in nodes.enumerate() {
    let yi = topOf(i)
    let isEnd = i == 0 or i == nodes.len() - 1
    let isDiamond = i == 6 or i == 10
    if isDiamond {
      poly(((cx - bw / 2, yi - h / 2), (cx, yi), (cx + bw / 2, yi - h / 2), (cx, yi - h)), fill: white, col: ink, th: 0.55pt, close: true)
    } else if isEnd {
      rect((cx - 1.5, yi - h * 0.75), (cx + 1.5, yi - h * 0.15), radius: 0.25, fill: rgb("#eef4fa"), stroke: 0.55pt + ink)
    } else {
      rect((cx - bw / 2, yi - h), (cx + bw / 2, yi), fill: white, stroke: 0.55pt + ink)
    }
    content((cx, yi - h / 2), anchor: "center", text(size: 5.2pt, n))
    if prev != none { arrow((cx, prev), (cx, yi), th: 0.5pt) }
    if isDiamond {
      // 是：继续向下；否：沿左侧回到“假定沿截面的应变分布”
      content((cx + 0.16, yi - h - 0.02), anchor: "west", text(size: 4.8pt, [是]))
      line((cx - bw / 2, yi - h / 2), (cx - bw / 2 - 0.85, yi - h / 2), stroke: 0.5pt + ink)
      line((cx - bw / 2 - 0.85, yi - h / 2), (cx - bw / 2 - 0.85, backY), stroke: 0.5pt + ink)
      arrow((cx - bw / 2 - 0.85, backY), (cx - bw / 2, backY), th: 0.5pt)
      content((cx - bw / 2 - 0.4, yi - h / 2 + 0.14), anchor: "south", text(size: 4.8pt, [否]))
    }
    prev = yi - h
  }
  // 右侧附加说明框
  rect((8.65, 8.6), (10.75, 15.8), fill: rgb("#fafaf6"), stroke: 0.45pt + luma(140))
  content((8.8, 15.5), anchor: "north", text(size: 5.2pt, [说明：]))
  content((8.8, 15.1), anchor: "north", block(width: 1.75cm, text(size: 5.0pt)[黏结应力分布随滑移迭代更新；极限状态由混凝土压碎、钢绞线屈服或钢丝断裂确定。]))
})
