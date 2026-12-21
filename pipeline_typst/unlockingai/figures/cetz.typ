// ============================================================
//  关键示意图 CeTZ 重绘（中文标注；带中文注释）
//  供各章以 #figc("1.1", [图题], cetz-1-1()) 方式调用
// ============================================================
#import "../template.typ": accent, accent2, accent-soft, gold
#import "@preview/cetz:0.5.3": canvas, draw

#let c-accent = rgb("#163b5c")
#let c-accent2 = rgb("#2d6a94")
#let c-soft = rgb("#edf3f8")
#let c-gold = rgb("#d7a642")
#let c-green = rgb("#2b7a55")
#let c-green-bg = rgb("#e8f5ee")
#let c-red = rgb("#b23a3a")
#let c-red-bg = rgb("#fbecec")
#let c-gray = luma(105)
#let c-gray-bg = rgb("#f2f2f2")

// 图 1.1  AutoML 在模型工程与评估阶段的范围
#let cetz-1-1() = canvas({
  import draw: *
  let box(x, y, w, h, title, sub: none, fill: c-soft, stroke: c-accent2) = {
    rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: fill, stroke: 0.8pt + stroke, radius: 3pt)
    if sub == none {
      content((x, y), text(size: 7.8pt, weight: "bold", fill: c-accent)[#title])
    } else {
      content((x, y + 0.22), text(size: 7.8pt, weight: "bold", fill: c-accent)[#title])
      content((x, y - 0.18), text(size: 6.8pt, fill: luma(70))[#sub])
    }
  }
  let arr(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.9pt + col, mark: (end: ">", fill: col, scale: 0.55))
  // 上排：数据到模型
  box(-4.0, 1.6, 2.0, 1.0, [数据与任务], sub: [数据理解 · 划分])
  box(-1.3, 1.6, 2.1, 1.0, [预处理], sub: [清洗 · 特征工程])
  box(1.5, 1.6, 2.3, 1.0, [模型选择], sub: [算法族 · 超参数])
  box(4.05, 1.6, 1.8, 1.0, [模型集成], sub: [堆叠 · 投票])
  arr(-3.0, 1.6, -2.35, 1.6); arr(-0.25, 1.6, 0.35, 1.6); arr(2.65, 1.6, 3.15, 1.6)
  // 下排：评估与部署
  box(4.05, -0.3, 1.8, 0.9, [评估与部署], sub: [验证 · 监控], fill: rgb("#eef7f2"), stroke: c-green)
  box(1.5, -0.3, 2.3, 0.9, [超参数优化], sub: [贝叶斯优化 · 进化搜索])
  box(-1.3, -0.3, 2.1, 0.9, [搜索空间], sub: [数值 · 类别 · 条件])
  box(-4.0, -0.3, 2.0, 0.9, [元学习], sub: [迁移 · 热启动])
  arr(4.05, 1.1, 4.05, 0.15); arr(3.15, -0.3, 2.65, -0.3); arr(0.35, -0.3, -0.25, -0.3); arr(-2.35, -0.3, -3.0, -0.3)
  // 中心闭环
  line((-4.0, -0.75), (-4.0, -1.35), (4.05, -1.35), (4.05, -0.75), stroke: 0.9pt + c-gold, mark: (end: ">", fill: c-gold, scale: 0.55))
  content((0, -1.55), text(size: 7.3pt, fill: luma(65))[AutoML 闭环：在给定预算内自动搜索并评估最优机器学习流水线])
  content((0, 2.55), text(size: 7.3pt, fill: c-accent2)[模型工程阶段（本图重点）])
  content((0, 0.65), text(size: 6.8pt, fill: luma(60))[↑ 模型评估与迭代反馈贯穿全过程])
})

// 图 2.2  时间序列处理流水线
#let cetz-2-2() = canvas({
  import draw: *
  let stage(x, w, title, lines, fill: c-soft) = {
    rect((x - w/2, -0.75), (x + w/2, 0.95), fill: fill, stroke: 0.8pt + c-accent2, radius: 3pt)
    content((x, 0.58), text(size: 7.6pt, weight: "bold", fill: c-accent)[#title])
    content((x, -0.15), text(size: 6.6pt, fill: luma(65))[#lines])
  }
  let arr(x1, x2) = line((x1, 0.1), (x2, 0.1), stroke: 1pt + c-accent2, mark: (end: ">", fill: c-accent2, scale: 0.55))
  stage(-4.45, 1.65, [数据采集], [传感器信号#linebreak()多模态时间序列])
  stage(-2.35, 1.65, [预处理], [同步 · 去噪#linebreak()归一化 · 加窗])
  stage(-0.25, 1.65, [特征表示], [时域 / 频域#linebreak()深度表示])
  stage(1.95, 1.75, [预测建模], [回归 · 分类#linebreak()预测 · 异常检测], fill: rgb("#eef7f2"))
  stage(4.25, 1.65, [后处理], [阈值 · 平滑#linebreak()决策输出], fill: rgb("#fdf5e6"))
  arr(-3.6, -1.5); arr(-1.5, -1.1); arr(0.6, 1.05); arr(2.86, 3.4)
  content((0, -1.28), text(size: 7pt, fill: luma(60))[数据流从左向右：每一步的输出作为下一步的输入，并保留时间戳与窗口元数据])
})

// 图 2.7  Transformer 编码器—解码器结构（简化）
#let cetz-2-7() = canvas({
  import draw: *
  let blk(x, y, w, title, fill: c-soft, stroke: c-accent2) = {
    rect((x - w/2, y - 0.25), (x + w/2, y + 0.25), fill: fill, stroke: 0.7pt + stroke, radius: 2pt)
    content((x, y), text(size: 6.8pt, fill: c-accent)[#title])
  }
  let arr(x1, y1, x2, y2) = line((x1, y1), (x2, y2), stroke: 0.85pt + c-accent2, mark: (end: ">", fill: c-accent2, scale: 0.5))
  content((-2.9, 3.0), text(size: 8pt, weight: "bold", fill: c-accent)[编码器])
  content((2.25, 3.0), text(size: 8pt, weight: "bold", fill: c-accent)[解码器])
  blk(-2.9, 2.35, 2.4, [输入嵌入 + 位置编码])
  blk(-2.9, 1.45, 2.4, [多头自注意力])
  blk(-2.9, 0.55, 2.4, [前馈网络])
  blk(-2.9, -0.35, 2.4, [编码器输出表示], fill: rgb("#e8f5ee"), stroke: c-green)
  arr(-2.9, 2.05, -2.9, 1.72); arr(-2.9, 1.15, -2.9, 0.82); arr(-2.9, 0.25, -2.9, -0.08)
  blk(2.25, 2.35, 2.6, [输出嵌入（右移）+ 位置编码])
  blk(2.25, 1.45, 2.6, [掩码多头自注意力])
  blk(2.25, 0.55, 2.6, [编码器—解码器注意力])
  blk(2.25, -0.35, 2.6, [前馈网络 + 线性层])
  blk(2.25, -1.2, 2.6, [Softmax 输出分布], fill: rgb("#fdf5e6"), stroke: c-gold)
  arr(2.25, 2.05, 2.25, 1.72); arr(2.25, 1.15, 2.25, 0.82); arr(2.25, 0.25, 2.25, -0.08); arr(2.25, -0.62, 2.25, -0.93)
  arr(-1.65, -0.35, 0.92, 0.55)
  content((-0.55, -0.12), text(size: 6.2pt, fill: c-green)[键、值])
  content((-2.9, -1.0), text(size: 6.6pt, fill: luma(65))[源序列])
  content((2.25, -1.65), text(size: 6.6pt, fill: luma(65))[目标序列（逐步生成）])
  content((0, -2.0), text(size: 6.7pt, fill: luma(60))[图中仅保留核心模块；残差连接、层归一化与位置前馈细节从略])
})

// 图 3.3  在线策略、离策略与离线强化学习
#let cetz-3-3() = canvas({
  import draw: *
  let node(x, y, w, t, fill: c-soft, stroke: c-accent2, fs: 6.8pt) = {
    rect((x - w/2, y - 0.25), (x + w/2, y + 0.25), fill: fill, stroke: 0.7pt + stroke, radius: 2pt)
    content((x, y), text(size: fs, fill: c-accent)[#t])
  }
  let arr(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.8pt + col, mark: (end: ">", fill: col, scale: 0.5))
  // 左上：On-policy
  content((-2.75, 2.25), text(size: 7.8pt, weight: "bold", fill: c-accent)[同策略（On-Policy）])
  node(-3.7, 1.55, 1.2, [策略 π]); node(-1.8, 1.55, 1.2, [环境]); node(-2.75, 0.75, 1.8, [轨迹 / 回合], fill: rgb("#fdf5e6"), stroke: c-gold)
  arr(-3.1, 1.55, -2.4, 1.55); arr(-1.8, 1.25, -2.2, 1.0); arr(-3.3, 1.0, -3.6, 1.28)
  content((-2.75, 0.2), text(size: 6.4pt, fill: luma(60))[执行当前策略并立即更新])
  // 右上：Off-policy
  content((2.25, 2.25), text(size: 7.8pt, weight: "bold", fill: c-accent)[离策略（Off-Policy）])
  node(1.25, 1.55, 1.2, [行为策略]); node(3.3, 1.55, 1.2, [环境])
  node(2.25, 0.75, 1.8, [经验回放缓冲区], fill: rgb("#e8f5ee"), stroke: c-green)
  node(2.25, 0.0, 1.4, [目标策略])
  arr(1.85, 1.55, 2.65, 1.55); arr(3.3, 1.25, 2.7, 1.0); arr(2.25, 0.48, 2.25, 0.28); arr(2.25, 0.25, 2.25, 0.28)
  content((2.25, -0.48), text(size: 6.4pt, fill: luma(60))[可重用旧数据，策略可与行为策略不同])
  // 下方：Offline RL
  content((-3.55, -1.05), text(size: 7.8pt, weight: "bold", fill: c-accent)[离线强化学习（Offline RL）])
  node(-3.55, -1.8, 2.1, [历史数据集 D], fill: rgb("#e8f5ee"), stroke: c-green)
  node(-1.1, -1.8, 1.5, [学习算法]); node(1.6, -1.8, 1.6, [策略 π]); node(3.8, -1.8, 1.5, [离线评估], fill: rgb("#fdf5e6"), stroke: c-gold)
  arr(-2.48, -1.8, -1.87, -1.8); arr(-0.33, -1.8, 0.78, -1.8); arr(2.42, -1.8, 3.03, -1.8)
  content((0, -2.4), text(size: 6.6pt, fill: luma(60))[学习期间不与环境交互；部署时再冻结策略并在线执行])
})

// 图 4.2  主动学习闭环
#let cetz-4-2() = canvas({
  import draw: *
  let nd(x, y, w, t, fill: c-soft, stroke: c-accent2) = {
    rect((x - w/2, y - 0.3), (x + w/2, y + 0.3), fill: fill, stroke: 0.8pt + stroke, radius: 3pt)
    content((x, y), text(size: 7pt, fill: c-accent)[#t])
  }
  let ar(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.85pt + col, mark: (end: ">", fill: col, scale: 0.5))
  // 中央：人工标注者（标签预言机）
  circle((0, 0.1), radius: 0.95, fill: rgb("#fdf5e6"), stroke: 0.9pt + c-gold)
  content((0, 0.28), text(size: 7pt, weight: "bold", fill: c-accent)[人工标注者])
  content((0, -0.06), text(size: 6.2pt, fill: luma(60))[标签预言机])
  // 外圈：五个环节
  nd(-3.65, 1.35, 2.15, [未标注样本池], fill: rgb("#e8f5ee"), stroke: c-green)
  nd(0, 2.35, 2.4, [查询策略（AL）])
  nd(3.65, 1.35, 2.15, [已标注训练集], fill: rgb("#e8f5ee"), stroke: c-green)
  nd(3.0, -1.2, 2.15, [模型训练与更新])
  nd(-3.0, -1.2, 2.15, [模型性能评估], fill: rgb("#fdf5e6"), stroke: c-gold)
  // 顺时针主循环
  ar(-2.9, 1.65, -1.2, 2.2)
  ar(1.2, 2.2, 2.9, 1.65)
  ar(3.65, 1.0, 3.2, -0.85)
  ar(1.9, -1.2, -1.9, -1.2)
  ar(-3.65, -0.9, -3.65, 1.0)
  // 人工标注者与查询策略、已标注集之间的双向交互
  line((0, 1.08), (0, 2.0), stroke: 0.7pt + c-gold, mark: (end: ">", fill: c-gold, scale: 0.5))
  line((0.8, 0.38), (2.55, 1.1), stroke: 0.7pt + c-gold, mark: (end: ">", fill: c-gold, scale: 0.5))
  content((-0.9, 1.65), text(size: 6.2pt, fill: luma(60))[查询样本])
  content((1.95, 2.12), text(size: 6.2pt, fill: luma(60))[交人工标注])
  content((2.55, 0.0), text(size: 6.2pt, fill: luma(60))[加入标签])
  content((0, -1.95), text(size: 6.7pt, fill: luma(60))[核心：以尽可能少的标注代价迭代提升模型；人工始终位于回路中心])
})

// 图 6.1  预测性流程挖掘的定位
#let cetz-6-1() = canvas({
  import draw: *
  rect((-4.6, -1.65), (4.6, 1.75), fill: rgb("#f7f9fb"), stroke: 0.8pt + c-gray, radius: 6pt)
  content((-4.15, 1.42), text(size: 7pt, fill: c-gray)[业务流程管理（BPM）])
  rect((-3.45, -1.1), (3.85, 1.05), fill: c-soft, stroke: 0.9pt + c-accent2, radius: 5pt)
  content((-3.0, 0.75), text(size: 7.6pt, weight: "bold", fill: c-accent)[流程挖掘])
  content((-2.35, 0.42), text(size: 6.4pt, fill: luma(65))[从历史事件日志中提取过程知识])
  rect((-2.85, -0.8), (2.95, 0.05), fill: rgb("#e8f5ee"), stroke: 0.9pt + c-green, radius: 4pt)
  content((0.05, -0.18), text(size: 7.3pt, weight: "bold", fill: c-green)[预测性流程挖掘])
  content((0.05, -0.48), text(size: 6.3pt, fill: luma(60))[过程发现 · 一致性检查 · 模型增强 + 预测分析])
  rect((-3.45, -1.5), (3.85, -1.0), fill: white, stroke: 0.5pt + luma(180), radius: 2pt)
  content((0.2, -1.25), text(size: 6.2pt, fill: luma(60))[机器学习 / 流程 AI：预测下一活动、剩余时间与结果])
})

// 图 7.1  分支定界树
#let cetz-7-1() = canvas({
  import draw: *
  let nd(x, y, label, sub, fill: white, stroke: c-accent2, r: 0.27) = {
    circle((x, y), radius: r, fill: fill, stroke: 0.8pt + stroke)
    content((x, y + 0.03), text(size: 5.8pt, fill: c-accent)[#label])
    content((x, y - 0.55), text(size: 5.7pt, fill: luma(65))[#sub])
  }
  let edge(x1, y1, x2, y2, pruned: false) = line((x1, y1), (x2, y2), stroke: (if pruned { 0.7pt + luma(160) } else { 0.85pt + c-accent2 }))
  nd(0, 1.8, [根], [下界 12.0])
  nd(-2.1, 0.85, [1], [下界 9.5]); nd(2.1, 0.85, [2], [下界 8.0])
  nd(-3.1, -0.1, [3], [可行 7.2], fill: rgb("#e8f5ee"), stroke: c-green)
  nd(-1.1, -0.1, [4], [下界 10.2], fill: c-gray-bg, stroke: luma(160))
  nd(1.2, -0.1, [5], [下界 8.6]); nd(3.1, -0.1, [6], [下界 7.8])
  nd(0.3, -1.05, [7], [剪枝], fill: c-red-bg, stroke: c-red)
  nd(2.3, -1.05, [8], [剪枝], fill: c-red-bg, stroke: c-red)
  edge(0, 1.55, -2.1, 1.12); edge(0, 1.55, 2.1, 1.12)
  edge(-2.1, 0.6, -3.1, 0.17); edge(-2.1, 0.6, -1.1, 0.17)
  edge(2.1, 0.6, 1.2, 0.17); edge(2.1, 0.6, 3.1, 0.17)
  edge(1.2, -0.35, 0.3, -0.8, pruned: true); edge(3.1, -0.35, 2.3, -0.8, pruned: true)
  // 当前最优解标记
  line((-3.45, -0.1), (-2.75, -0.1), stroke: 1.2pt + c-green)
  content((-2.9, -2.02), text(size: 6.3pt, fill: c-green)[绿色：当前最优可行解（上界 7.2）])
  content((1.55, -2.02), text(size: 6.3pt, fill: c-red)[红色：下界劣于上界，剪枝])
  content((2.95, 1.6), text(size: 6.3pt, fill: luma(60))[节点内为搜索序号#linebreak()节点下为下界 / 可行值])
})

// 图 8.8  人机回环生成训练数据
#let cetz-8-8() = canvas({
  import draw: *
  let bx(x, y, w, t, fill: c-soft, stroke: c-accent2) = {
    rect((x - w/2, y - 0.28), (x + w/2, y + 0.28), fill: fill, stroke: 0.8pt + stroke, radius: 3pt)
    content((x, y), text(size: 7pt, fill: c-accent)[#t])
  }
  let ar(x1, y1, x2, y2) = line((x1, y1), (x2, y2), stroke: 0.85pt + c-accent2, mark: (end: ">", fill: c-accent2, scale: 0.5))
  bx(-3.7, 1.0, 2.1, [输入数据流], fill: rgb("#e8f5ee"), stroke: c-green)
  bx(-0.9, 1.0, 2.1, [模型预测 / 筛选])
  bx(2.3, 1.0, 2.0, [人工审核与标注], fill: rgb("#fdf5e6"), stroke: c-gold)
  bx(3.9, 0.0, 1.8, [标注结果])
  bx(1.4, -0.9, 2.4, [加入训练集], fill: rgb("#e8f5ee"), stroke: c-green)
  bx(-1.5, -0.9, 2.3, [重新训练 / 微调模型])
  bx(-3.85, 0.0, 1.7, [更新模型])
  ar(-2.6, 1.0, -2.0, 1.0); ar(0.2, 1.0, 1.25, 1.0); ar(2.9, 0.7, 3.5, 0.32)
  ar(3.9, -0.32, 2.8, -0.72); ar(0.15, -0.9, -0.3, -0.9); ar(-2.7, -0.9, -3.5, -0.32)
  ar(-3.85, 0.32, -3.85, 0.68)
  content((1.85, 1.42), text(size: 6.5pt, fill: luma(60))[人机回环 HITL])
  content((-0.4, -1.65), text(size: 6.7pt, fill: luma(60))[人工反馈持续修正模型盲区，使系统在真实数据分布上迭代改进])
})

// 图 9.1  可靠感知流水线与安全回退
#let cetz-9-1() = canvas({
  import draw: *
  let bx(x, y, w, h, t, fill: c-soft, stroke: c-accent2, fs: 6.9pt) = {
    rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: fill, stroke: 0.8pt + stroke, radius: 3pt)
    content((x, y), text(size: fs, fill: c-accent)[#t])
  }
  let ar(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.85pt + col, mark: (end: ">", fill: col, scale: 0.5))
  bx(-4.2, 1.0, 1.5, 0.9, [摄像头输入], fill: rgb("#e8f5ee"), stroke: c-green)
  bx(-2.1, 1.0, 1.9, 0.9, [目标检测器], fill: c-soft)
  bx(0.35, 1.0, 2.1, 0.9, [不确定性估计], fill: c-soft)
  bx(2.85, 1.0, 2.1, 0.9, [可靠性管理], fill: rgb("#fdf5e6"), stroke: c-gold)
  bx(2.85, -0.55, 2.25, 0.95, [常规下游控制], fill: rgb("#e8f5ee"), stroke: c-green)
  bx(-0.25, -0.55, 3.25, 0.95, [低性能安全路径], fill: rgb("#fbecec"), stroke: c-red, fs: 6.8pt)
  content((2.85, -0.82), text(size: 6pt, fill: luma(60))[不确定性低])
  content((-0.25, -0.82), text(size: 6pt, fill: luma(60))[不确定性高：减速或接管])
  ar(-3.45, 1.0, -3.05, 1.0); ar(-1.15, 1.0, -0.7, 1.0); ar(1.4, 1.0, 1.8, 1.0)
  ar(2.85, 0.55, 2.85, -0.06)
  ar(0.35, 0.55, -0.25, -0.06, col: c-red)
  content((0.35, 1.68), text(size: 6.2pt, fill: luma(60))[置信度 · 熵 · 集成方差])
  content((-0.2, -1.58), text(size: 6.6pt, fill: luma(60))[将不确定性纳入动态可靠性管理，在性能与安全之间自适应切换])
})

// 图 9.5  OOD 模块对预测框的分类
#let cetz-9-5() = canvas({
  import draw: *
  let bx(x, y, w, t, fill: c-soft, stroke: c-accent2) = {
    rect((x - w/2, y - 0.3), (x + w/2, y + 0.3), fill: fill, stroke: 0.8pt + stroke, radius: 3pt)
    content((x, y), text(size: 7pt, fill: c-accent)[#t])
  }
  let ar(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.85pt + col, mark: (end: ">", fill: col, scale: 0.5))
  bx(-3.8, 1.15, 1.7, [输入图像], fill: rgb("#e8f5ee"), stroke: c-green)
  bx(-1.8, 1.15, 2.2, [目标检测器], fill: c-soft)
  bx(0.6, 1.15, 2.1, [预测框裁剪])
  bx(3.0, 1.15, 2.1, [OOD 分类模块], fill: rgb("#fdf5e6"), stroke: c-gold)
  bx(3.0, 0.05, 2.1, [分布内（ID）], fill: rgb("#e8f5ee"), stroke: c-green)
  bx(3.0, -1.0, 2.1, [分布外（OOD）], fill: rgb("#fbecec"), stroke: c-red)
  ar(-2.95, 1.15, -2.9, 1.15); ar(-0.7, 1.15, -0.45, 1.15); ar(1.65, 1.15, 1.95, 1.15)
  ar(3.0, 0.85, 3.0, 0.36)
  line((2.05, 0.85), (1.45, 0.85), (1.45, -0.95), (1.9, -0.95), stroke: 0.85pt + c-red, mark: (end: ">", fill: c-red, scale: 0.5))
  content((-1.6, 1.72), text(size: 6.2pt, fill: luma(60))[类别 · 置信度 · 边界框])
  content((0.5, -1.55), text(size: 6.3pt, fill: luma(60))[低置信度或高马氏距离 → 拒绝并标记为未知目标])
})

// 图 12.6  原型少样本分类
#let cetz-12-6() = canvas({
  import draw: *
  let bx(x, y, w, h, t, sub: none, fill: c-soft, stroke: c-accent2, fs: 6.8pt) = {
    rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: fill, stroke: 0.8pt + stroke, radius: 2pt)
    if sub == none {
      content((x, y), text(size: fs, fill: c-accent)[#t])
    } else {
      content((x, y + 0.16), text(size: fs, weight: "bold", fill: c-accent)[#t])
      content((x, y - 0.16), text(size: 5.9pt, fill: luma(60))[#sub])
    }
  }
  let ar(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.8pt + col, mark: (end: ">", fill: col, scale: 0.5))
  // 支持样本（用色块示意组织切片）
  rect((-4.5, 1.0), (-3.85, 1.65), fill: rgb("#6baed6"), stroke: none, radius: 1pt)
  rect((-4.5, 0.15), (-3.85, 0.8), fill: rgb("#fdae6b"), stroke: none, radius: 1pt)
  rect((-4.5, -0.7), (-3.85, -0.05), fill: rgb("#74c476"), stroke: none, radius: 1pt)
  content((-4.2, -1.05), text(size: 6pt, fill: luma(60))[支持图像])
  // 查询样本
  rect((2.55, -0.95), (3.15, -0.4), fill: rgb("#9e9ac8"), stroke: none, radius: 1pt)
  content((2.85, -1.16), text(size: 6pt, fill: luma(60))[查询图像])
  bx(-2.55, 1.1, 1.75, 0.9, [共享特征提取], sub: [EfficientNet-B0], fill: c-soft)
  bx(-0.45, 1.1, 1.75, 0.9, [计算类原型], sub: [k-means 聚类], fill: rgb("#e8f5ee"), stroke: c-green)
  bx(1.55, 1.1, 1.55, 0.9, [最近原型], sub: [最小欧氏距离], fill: rgb("#fdf5e6"), stroke: c-gold)
  bx(3.85, 1.1, 1.3, 0.9, [类别标签], fill: rgb("#eef7f2"), stroke: c-green)
  ar(-4.0, 1.25, -3.45, 1.25); ar(-1.65, 1.1, -1.35, 1.1); ar(0.45, 1.1, 0.75, 1.1); ar(2.35, 1.1, 3.18, 1.1)
  // 原型与查询向量示意
  content((-2.55, 0.08), text(size: 6pt, fill: luma(55))[支持特征向量])
  circle((-1.9, -0.62), radius: 0.15, fill: rgb("#6baed6"), stroke: none)
  circle((-1.2, -0.62), radius: 0.15, fill: rgb("#fdae6b"), stroke: none)
  circle((-0.5, -0.62), radius: 0.15, fill: rgb("#74c476"), stroke: none)
  content((-1.2, -0.98), text(size: 6.1pt, fill: luma(55))[三类原型])
  ar(-1.2, -0.3, -1.2, 0.6, col: c-green)
  circle((3.85, -0.62), radius: 0.15, fill: rgb("#9e9ac8"), stroke: none)
  ar(3.2, -0.68, 3.68, -0.63, col: c-gold)
  ar(3.85, -0.44, 3.85, 0.6, col: c-gold)
  content((3.85, -1.16), text(size: 6pt, fill: luma(55))[查询特征])
  content((0.2, -1.72), text(size: 6.4pt, fill: luma(60))[查询图像经同一主干得到特征，分配给距离最近的原型类别；仅需少量支持样本即可适应新任务])
})

// 图 13.3  自主驾驶可靠强化学习流水线
#let cetz-13-3() = canvas({
  import draw: *
  let bx(x, y, w, t, fill: c-soft, stroke: c-accent2, fs: 6.8pt) = {
    rect((x - w/2, y - 0.36), (x + w/2, y + 0.36), fill: fill, stroke: 0.8pt + stroke, radius: 3pt)
    content((x, y), text(size: fs, fill: c-accent)[#t])
  }
  let ar(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.85pt + col, mark: (end: ">", fill: col, scale: 0.5))
  // 上排：训练阶段
  bx(-4.2, 1.35, 1.4, [场景], fill: c-gray-bg, stroke: c-gray)
  bx(-2.35, 1.35, 1.9, [Driver Dojo], fill: c-soft)
  bx(-0.2, 1.35, 1.7, [驾驶环境], fill: c-gray-bg, stroke: c-gray)
  bx(1.95, 1.35, 1.65, [SafeDQN], fill: rgb("#f3eef8"), stroke: rgb("#7a5aa6"))
  bx(4.05, 1.35, 1.25, [安全策略], fill: rgb("#fdf5e6"), stroke: c-gold)
  ar(-3.5, 1.35, -3.3, 1.35); ar(-1.4, 1.35, -1.05, 1.35); ar(0.65, 1.35, 1.12, 1.35); ar(2.78, 1.35, 3.42, 1.35)
  // 折线到下一排
  line((4.05, 0.99), (4.05, 0.45), (-4.2, 0.45), (-4.2, 0.2), stroke: 0.85pt + c-accent2, mark: (end: ">", fill: c-accent2, scale: 0.5))
  // 下排：策略提取与验证
  bx(-4.2, -0.25, 1.6, [安全策略], fill: rgb("#fdf5e6"), stroke: c-gold)
  bx(-2.0, -0.25, 1.9, [SafeVIPER], fill: rgb("#eef7f2"), stroke: c-green)
  bx(0.2, -0.25, 1.6, [安全决策树], fill: c-gray-bg, stroke: c-gray)
  bx(2.55, -0.25, 2.2, [形式化验证], fill: rgb("#eef7f2"), stroke: c-green)
  ar(-3.4, -0.25, -2.95, -0.25); ar(-1.05, -0.25, -0.6, -0.25); ar(1.0, -0.25, 1.45, -0.25)
  content((0.2, 1.92), text(size: 6.8pt, fill: c-accent)[训练阶段：在多样化场景中学习安全且高效的策略])
  content((0.2, -0.92), text(size: 6.8pt, fill: c-accent)[提取与验证阶段：把神经网络策略蒸馏为可验证的决策树])
})

// 图 14.4  直流微电网稳定性优化路线
#let cetz-14-4() = canvas({
  import draw: *
  let col(x, w, title, lines, headfill, boxfill) = {
    rect((x - w/2, -1.65), (x + w/2, 1.65), fill: boxfill, stroke: none, radius: 2pt)
    rect((x - w/2, 1.05), (x + w/2, 1.65), fill: headfill, stroke: none, radius: 2pt)
    content((x, 1.35), text(size: 7.3pt, weight: "bold", fill: white)[#title])
    content((x, -0.3), block(width: 1.72cm, text(size: 6.5pt, fill: luma(45), lines)))
  }
  col(-3.55, 2.05, [数字孪生], [- 自动计算小信号直流网络阻抗与稳定裕度#linebreak() - 依据阻抗测量精化物理模型#linebreak() - 生成稳定性状态标签], rgb("#22a7c4"), rgb("#f2fbfd"))
  col(-1.15, 2.05, [代理模型], [- 用随机森林学习电网参数与稳定状态映射#linebreak() - 识别影响稳定的关键输入参数#linebreak() - 为优化提供快速基础模型], rgb("#155d86"), rgb("#eff7fb"))
  col(1.25, 2.05, [稳定性优化], [- 将随机森林决策重构为混合整数非线性规划#linebreak() - 构建鲁棒或最小调整优化目标#linebreak() - 在直流网络中求解稳定运行点], rgb("#1a8a8a"), rgb("#eefafa"))
  col(3.65, 2.05, [实验评估], [- 在四端直流网络测试平台部署#linebreak() - 集成稳定性测量系统与改进 PID 控制#linebreak() - 开展实验验证与结果分析], rgb("#2b8a5a"), rgb("#eff9f3"))
  content((0, -1.98), text(size: 6.7pt, fill: luma(60))[从数据生成、代理建模、优化求解到实验验证的完整闭环])
})

// 图 17.3  被动无线监测与重构误差检测
#let cetz-17-3() = canvas({
  import draw: *
  let bx(x, y, w, h, t, sub: none, fill: c-soft, stroke: c-accent2, fs: 6.8pt) = {
    rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: fill, stroke: 0.8pt + stroke, radius: 3pt)
    if sub == none {
      content((x, y), text(size: fs, fill: c-accent)[#t])
    } else {
      content((x, y + 0.2), text(size: fs, fill: c-accent)[#t])
      content((x, y - 0.22), text(size: 5.8pt, fill: luma(65))[#sub])
    }
  }
  let ar(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.85pt + col, mark: (end: ">", fill: col, scale: 0.5))
  bx(-4.2, 1.35, 1.7, 0.85, [数据采集], sub: [无线帧], fill: rgb("#e8f5ee"), stroke: c-green)
  bx(-4.2, 0.05, 1.7, 0.95, [预处理], sub: [清洗 · 特征选择], fill: c-soft)
  bx(-1.8, 0.55, 2.25, 2.0, [LSTM 自编码器], sub: [编码 → 隐向量 → 解码], fill: c-soft)
  bx(0.95, 1.35, 1.75, 0.85, [潜在向量], sub: [Latent Vector])
  bx(3.15, 1.35, 2.0, 0.85, [解码重构], sub: [重构序列])
  bx(1.65, -0.25, 2.65, 0.75, [重构误差 ε], fill: rgb("#fdf5e6"), stroke: c-gold)
  bx(1.65, -1.2, 3.0, 0.75, [异常 / 数据采集缺口], fill: rgb("#fbecec"), stroke: c-red)
  ar(-4.2, 0.9, -4.2, 0.58); ar(-3.3, 0.25, -2.95, 0.55); ar(-0.65, 0.55, 0.05, 1.2)
  ar(0.95, 0.9, 0.95, 0.15); ar(2.65, 0.2, 1.85, -0.0); ar(3.15, 0.9, 2.15, 0.12)
  ar(1.65, -0.65, 1.65, -0.8)
  content((-0.6, 1.85), text(size: 6.4pt, fill: c-accent)[序列重构误差用于检测采集缺口])
  content((2.0, -1.92), text(size: 6.2pt, fill: luma(60))[重构误差超过阈值即报警并定位采集缺口])
})

// 图 18.8  U-Net 初始架构（编码器—瓶颈—解码器拓扑）
#let cetz-18-8() = canvas({
  import draw: *
  let enc(x, y, lines) = {
    rect((x - 1.0, y - 0.27), (x + 1.0, y + 0.27), fill: rgb("#2a9d7c"), stroke: 0.4pt + rgb("#1e7a61"), radius: 2pt)
    content((x, y), text(size: 5.9pt, fill: white)[#lines])
  }
  let dec(x, y, lines, out: false) = {
    rect((x - 1.0, y - 0.27), (x + 1.0, y + 0.27), fill: (if out { rgb("#e8b84a") } else { rgb("#3b82b4") }), stroke: 0.4pt + luma(30), radius: 2pt)
    content((x, y), text(size: 5.9pt, fill: (if out { luma(20) } else { white }))[#lines])
  }
  let ar(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.8pt + col, mark: (end: ">", fill: col, scale: 0.45))
  content((0, 3.18), text(size: 7.2pt, weight: "bold", fill: c-accent)[U-Net 编码器—解码器结构（初始版本）])
  // 编码器（左列，自上而下）
  content((-3.35, 2.78), text(size: 6.2pt, weight: "bold", fill: c-accent)[编码器])
  enc(-3.35, 2.2, [570² · 64 / 568² · 64])
  enc(-3.35, 1.4, [284² · 128 / 280² · 128])
  enc(-3.35, 0.6, [140² · 256 / 136² · 256])
  enc(-3.35, -0.2, [68² · 512 / 64² · 512])
  // 瓶颈
  rect((-0.95, -1.17), (0.95, -0.63), fill: rgb("#1b6e59"), stroke: 0.4pt + rgb("#134d3e"), radius: 2pt)
  content((0, -0.9), text(size: 5.9pt, fill: white)[32² · 1024])
  content((0, -1.42), text(size: 5.8pt, fill: luma(55))[瓶颈层])
  // 解码器（右列，自下而上）
  content((3.35, 2.78), text(size: 6.2pt, weight: "bold", fill: c-accent)[解码器])
  dec(3.35, -0.9, [54² · 1024 / 52² · 512])
  dec(3.35, -0.1, [102² · 512 / 100² · 256])
  dec(3.35, 0.7, [198² · 256 / 196² · 128])
  dec(3.35, 1.5, [390² · 128 / 388² · 64])
  dec(3.35, 2.25, [388² · 2（输出）], out: true)
  // 编码器下采样（红色）
  ar(-3.35, 1.9, -3.35, 1.7, col: c-red); ar(-3.35, 1.1, -3.35, 0.9, col: c-red); ar(-3.35, 0.3, -3.35, 0.1, col: c-red)
  ar(-3.35, -0.5, -1.2, -0.82, col: c-red)
  // 瓶颈到解码器（蓝色）
  ar(1.2, -0.82, 2.32, -0.88)
  // 解码器上采样（蓝色）
  ar(3.35, -0.6, 3.35, -0.4, col: rgb("#2d6a94")); ar(3.35, 0.2, 3.35, 0.4, col: rgb("#2d6a94"))
  ar(3.35, 1.0, 3.35, 1.2, col: rgb("#2d6a94")); ar(3.35, 1.8, 3.35, 1.95, col: rgb("#2d6a94"))
  // 跳跃连接（灰色虚线箭头）
  line((-2.3, 2.2), (2.3, 2.2), stroke: (paint: luma(110), thickness: 0.7pt, dash: "dashed")); ar(2.0, 2.2, 2.32, 1.55, col: luma(110))
  line((-2.3, 1.4), (2.3, 1.4), stroke: (paint: luma(110), thickness: 0.7pt, dash: "dashed")); ar(2.0, 1.4, 2.32, 0.75, col: luma(110))
  line((-2.3, 0.6), (2.3, 0.6), stroke: (paint: luma(110), thickness: 0.7pt, dash: "dashed")); ar(2.0, 0.6, 2.32, -0.05, col: luma(110))
  line((-2.3, -0.2), (2.3, -0.2), stroke: (paint: luma(110), thickness: 0.7pt, dash: "dashed")); ar(2.0, -0.2, 2.32, -0.82, col: luma(110))
  content((-0.2, 1.83), text(size: 5.8pt, fill: luma(55))[复制裁剪（跳跃连接）])
  content((-4.0, 2.2), text(size: 5.8pt, fill: luma(55))[输入#linebreak()572² · 1])
  content((0, -1.78), text(size: 6.2pt, fill: luma(60))[编码器逐级提取语义，解码器逐级恢复分辨率；虚线跳跃连接保留精细空间信息])
})

// 图 19.1  边缘 AI 的资源优化设计
#let cetz-19-1() = canvas({
  import draw: *
  let bx(x, y, w, h, t, sub: none, fill: c-soft, stroke: c-accent2) = {
    rect((x - w/2, y - h/2), (x + w/2, y + h/2), fill: fill, stroke: 0.8pt + stroke, radius: 3pt)
    if sub == none { content((x, y), text(size: 7pt, fill: c-accent)[#t]) }
    else {
      content((x, y + 0.22), text(size: 7pt, weight: "bold", fill: c-accent)[#t])
      content((x, y - 0.2), text(size: 5.7pt, fill: luma(65))[#sub])
    }
  }
  let ar(x1, y1, x2, y2, col: c-accent2) = line((x1, y1), (x2, y2), stroke: 0.85pt + col, mark: (end: ">", fill: col, scale: 0.5))
  bx(0.35, 0.2, 1.75, 1.0, [边缘设备], sub: [MCU / 嵌入式 SoC], fill: rgb("#fdf5e6"), stroke: c-gold)
  bx(-3.35, 1.45, 2.6, 1.0, [经典机器学习], sub: [预处理 → 特征 → 模型], fill: c-soft)
  bx(-3.35, -1.0, 2.6, 1.05, [深度学习], sub: [端到端卷积 / 循环网络], fill: rgb("#eef7f2"), stroke: c-green)
  bx(3.35, 1.45, 2.45, 1.0, [资源约束], sub: [内存 · 算力 · 能耗 · 时延], fill: rgb("#fbecec"), stroke: c-red)
  bx(3.35, -1.0, 2.45, 1.0, [优化手段], sub: [剪枝 · 量化 · 搜索], fill: rgb("#f2f6fa"), stroke: c-accent2)
  ar(-2.0, 1.25, -0.45, 0.55, col: c-accent2); ar(-2.0, -0.8, -0.45, -0.15, col: c-green)
  ar(1.25, 0.55, 2.1, 1.15, col: c-red); ar(1.25, -0.15, 2.1, -0.75, col: c-accent2)
  content((0, 2.35), text(size: 7.5pt, weight: "bold", fill: c-accent)[在资源受限的边缘端部署人工智能])
  content((0, -2.25), text(size: 6.7pt, fill: luma(60))[面向目标硬件的资源优化贯穿模型设计、训练压缩与部署推理全过程])
})

// 图 4.1  有限标注数据下的半监督学习与主动学习示意
#let cetz-4-1() = canvas({
  import draw: *
  let gray = luma(185)
  let gr = rgb("#1a8a6a")
  let oc = rgb("#e08a1e")
  let bl = rgb("#2f86c8")
  // 左图：初始决策边界
  rect((-4.9, -1.9), (-0.15, 1.85), fill: rgb("#fbfcfd"), stroke: 0.5pt + luma(200), radius: 4pt)
  content((-2.55, 1.55), text(size: 7pt, weight: "bold", fill: c-accent)[(a) 初始决策边界])
  let pts-l = ((-4.3,1.0),(-3.9,0.75),(-4.4,0.45),(-3.8,0.25),(-4.1,-0.15),(-3.5,-0.35),(-2.9,0.95),(-2.4,0.65),(-1.9,0.35),(-2.7,-0.1),(-2.1,-0.35),(-1.5,-0.65),(-3.35,-0.8),(-2.8,-1.05),(-1.1,0.9),(-0.75,0.35),(-1.4,0.15),(-0.9,-0.25),(-1.7,-0.9),(-2.2,-1.25),(-0.65,-0.95),)
  for p in pts-l { circle(p, radius: 0.075, fill: gray, stroke: none) }
  // 标记样本
  circle((-4.15, 0.9), radius: 0.17, fill: none, stroke: 1.1pt + gr)
  for p in ((-4.3,1.05),(-4.05,0.8),(-4.25,0.6)) { circle(p, radius: 0.075, fill: gr, stroke: none) }
  circle((-0.95, -0.95), radius: 0.17, fill: none, stroke: 1.1pt + oc)
  for p in ((-1.0,-0.88),(-0.82,-0.95),(-0.98,-1.12)) { circle(p, radius: 0.075, fill: oc, stroke: none) }
  // 决策边界与间隔
  line((-4.6, -1.25), (-0.4, 1.05), stroke: (paint: luma(110), thickness: 0.5pt, dash: "dashed"))
  line((-4.75, -0.95), (-0.55, 1.35), stroke: (paint: rgb("#c0392b"), thickness: 0.5pt, dash: "dotted"))
  line((-4.45, -1.55), (-0.25, 0.75), stroke: (paint: rgb("#c0392b"), thickness: 0.5pt, dash: "dotted"))
  for p in ((-2.75, -0.05), (-2.1, 0.3), (-1.55, 0.64)) { circle(p, radius: 0.085, fill: bl, stroke: none) }
  content((-2.55, -2.15), text(size: 6pt, fill: luma(50))[灰：未标注　绿 / 橙：少量已标注])
  // 右图：最终决策边界
  rect((0.15, -1.9), (4.95, 1.85), fill: rgb("#fbfcfd"), stroke: 0.5pt + luma(200), radius: 4pt)
  content((2.55, 1.55), text(size: 7pt, weight: "bold", fill: c-accent)[(b) 最终决策边界])
  // 邻近传播区域
  rect((1.0, 0.25), (3.55, 1.52), fill: rgb("#e3f1f8"), stroke: 0.6pt + rgb("#a6cde0"), radius: 4pt)
  content((2.28, 1.36), text(size: 6pt, fill: c-accent2)[邻近传播（半监督假设）])
  // 右图散点
  let pts-r = ((0.55,0.65),(0.8,0.95),(1.0,0.55),(1.35,0.9),(1.7,0.6),(2.05,0.85),(2.4,0.55),(2.75,0.85),(3.1,0.6),(3.5,0.9),(3.85,0.55),(4.35,0.85),(0.45,-0.05),(0.95,-0.3),(1.4,-0.1),(1.75,-0.5),(2.1,-0.15),(2.45,-0.55),(2.8,-0.2),(3.2,-0.55),(3.6,-0.25),(3.95,-0.65),(4.4,-0.35),(1.05,-0.9),(1.6,-1.0),(2.3,-0.95),(2.95,-1.0),(3.55,-1.1),(4.2,-1.0),)
  for p in pts-r { circle(p, radius: 0.07, fill: gray, stroke: none) }
  // 已标注聚类与传播圈
  for (cx, cy) in ((1.35, 0.72), (2.1, 0.67), (2.85, 0.64)) {
    circle((cx, cy), radius: 0.46, fill: none, stroke: 1pt + gr)
    for (dx, dy) in ((-0.12, 0.08), (0.1, -0.05), (-0.02, -0.15)) {
      circle((cx + dx, cy + dy), radius: 0.07, fill: gr, stroke: none)
    }
  }
  // 预言机标注样本
  rect((1.0, -1.02), (1.82, -0.25), fill: rgb("#fdf3e3"), stroke: 0.7pt + oc, radius: 3pt)
  for p in ((1.22,-0.58),(1.55,-0.46),(1.38,-0.78)) { circle(p, radius: 0.07, fill: oc, stroke: none) }
  content((1.4, -1.18), text(size: 5.9pt, fill: luma(50))[由预言机标注])
  // 最终边界
  line((0.35, -1.15), (1.1, -0.55), (1.9, -0.55), (2.6, -0.75), (3.2, -0.5), (3.8, 0.0), (4.3, 0.8), stroke: (paint: luma(90), thickness: 0.7pt, dash: "dashed"))
  content((2.55, -2.15), text(size: 6pt, fill: luma(50))[绿：邻近传播　橙：主动查询标注])
})

// 图 13.2  自动驾驶车辆流水线
#let cetz-13-2() = canvas({
  import draw: *
  let bx(x, w, t, sub, fill, stroke) = {
    rect((x - w/2, 0.72), (x + w/2, 2.12), fill: fill, stroke: 0.8pt + stroke, radius: 4pt)
    content((x, 1.78), text(size: 7pt, weight: "bold", fill: c-accent)[#t])
    content((x, 1.14), block(width: 1.82cm, text(size: 5.7pt, fill: luma(55), align(center)[#sub])))
  }
  let ar(x1, x2) = line((x1, 1.42), (x2, 1.42), stroke: 1pt + c-accent2, mark: (end: ">", fill: c-accent2, scale: 0.55))
  bx(-3.65, 2.0, [感知], [摄像头 · 激光雷达#linebreak()检测车辆与障碍], rgb("#e8f5ee"), c-green)
  bx(-1.22, 2.0, [行为规划], [强化学习 / 监督学习#linebreak()车道选择与决策], rgb("#f3eef8"), rgb("#7a5aa6"))
  bx(1.22, 2.0, [运动规划], [强化学习 / MPC#linebreak()轨迹 · 速度 · 避障], rgb("#fdf5e6"), c-gold)
  bx(3.65, 2.0, [执行器], [转向 · 油门 · 制动#linebreak()执行规划动作], rgb("#eef3fa"), c-accent2)
  ar(-2.63, -2.23); ar(-0.2, 0.2); ar(2.23, 2.63)
  // 简化的车辆与道路示意
  line((-4.5, -0.42), (4.5, -0.42), stroke: 0.7pt + luma(175))
  rect((-1.15, -0.42), (1.15, 0.05), fill: rgb("#d9a441"), stroke: 0.7pt + luma(70), radius: 3pt)
  rect((-0.68, 0.05), (0.62, 0.35), fill: rgb("#f2c96d"), stroke: 0.7pt + luma(70), radius: 2pt)
  circle((-0.68, -0.42), radius: 0.16, fill: luma(55), stroke: none)
  circle((0.68, -0.42), radius: 0.16, fill: luma(55), stroke: none)
  content((0, 0.57), text(size: 5.8pt, fill: luma(50))[自主车辆：感知 → 决策 → 规划 → 控制])
  content((0, -0.95), text(size: 6.2pt, fill: luma(60))[感知通常由监督学习处理；行为规划是强化学习的关键应用；运动规划可采用强化学习或模型预测控制（MPC）])
})
