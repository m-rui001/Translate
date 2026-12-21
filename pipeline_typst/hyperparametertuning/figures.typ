// ============================================================
//  CeTZ 重绘的示意图（中文标注，对照原书 Figure 绘制）
//  原书：Hyperparameter Tuning for Machine and Deep Learning with R
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let _ink = luma(32)
#let _muted = luma(105)
#let _blue = rgb("#1f4e79")
#let _blue-soft = rgb("#eef3f8")
#let _green-soft = rgb("#eef6f1")
#let _gray-fill = luma(243)

// ---------- 基础绘图助手 ----------
#let _box(x0, y0, x1, y1, fill: _blue-soft, stroke: luma(120), r: 0.09, dash: none) = {
  let st = if dash == none { (paint: stroke, thickness: 0.75pt) } else { (paint: stroke, thickness: 0.75pt, dash: dash) }
  draw.rect((x0, y0), (x1, y1), fill: fill, stroke: st, radius: r)
}

#let _lbl(x, y, body, size: 8.2pt, fill: _ink, weight: "regular", anchor: "center", style: "normal") = {
  draw.content((x, y), text(size: size, fill: fill, weight: weight, style: style, body), anchor: anchor)
}

#let _arr(a, b, col: luma(70), th: 0.85pt, dash: none, mark: true) = {
  let st = if dash == none { (paint: col, thickness: th) } else { (paint: col, thickness: th, dash: dash) }
  if mark {
    draw.line(a, b, stroke: st, mark: (end: "stealth", scale: 0.62, fill: col))
  } else {
    draw.line(a, b, stroke: st)
  }
}

#let _pic3(header, body) = {
  // 三行式节点：顶部小标题、中部主名称、底部说明（供流程图使用，暂未调用）
  body
}

// =====================================================================
// 图 1.1：HPT 过程的要素（数据科学家居中，模型、数据、评估三组）
// =====================================================================
#let cetz-1-1() = canvas({
  import draw: *
  let gs = (paint: luma(155), thickness: 0.7pt)
  // 三组外框
  rect((2.8, 5.35), (7.2, 7.05), fill: luma(248), stroke: gs, radius: 0.12)
  _lbl(5.0, 6.82, [模型], size: 8.6pt, weight: "bold")
  _box(2.95, 5.55, 4.85, 6.45, fill: _blue-soft)
  _lbl(3.9, 6.0, [选择模型], size: 8pt)
  _box(5.15, 5.55, 7.05, 6.45, fill: _blue-soft)
  _lbl(6.1, 6.0, [选择超参数], size: 8pt)

  rect((0.25, 2.55), (2.75, 5.05), fill: luma(248), stroke: gs, radius: 0.12)
  _lbl(1.5, 4.82, [数据], size: 8.6pt, weight: "bold")
  _box(0.42, 3.65, 2.58, 4.55, fill: _blue-soft)
  _lbl(1.5, 4.1, [选择数据集], size: 8pt)
  _box(0.42, 2.78, 2.58, 3.48, fill: _blue-soft)
  _lbl(1.5, 3.13, [准备数据集], size: 8pt)

  rect((2.8, 0.25), (7.2, 1.95), fill: luma(248), stroke: gs, radius: 0.12)
  _lbl(5.0, 1.72, [评估], size: 8.6pt, weight: "bold")
  _box(2.95, 0.45, 4.85, 1.35, fill: _blue-soft)
  _lbl(3.9, 0.9, [选择损失函数], size: 8pt)
  _box(5.15, 0.45, 7.05, 1.35, fill: _blue-soft)
  _lbl(6.1, 0.9, [构建模型], size: 8pt)

  // 中心：数据科学家
  circle((5.0, 3.62), radius: 0.82, fill: rgb("#fdf6e3"), stroke: (paint: rgb("#b98a2e"), thickness: 0.9pt))
  _lbl(5.0, 3.62, [数据科学家], size: 8.6pt, weight: "bold", fill: rgb("#6b4a12"))

  // 连线
  _arr((5.0, 4.5), (5.0, 5.25), col: luma(95))
  _arr((4.15, 3.35), (2.9, 3.6), col: luma(95))
  _arr((5.0, 2.75), (5.0, 2.05), col: luma(95))
}, length: 1cm)

// =====================================================================
// 图 2.1：数据集三分（训练/验证/测试）
// =====================================================================
#let cetz-2-1() = canvas({
  import draw: *
  rect((0, 0.15), (5.6, 1.25), fill: rgb("#dce8f3"), stroke: luma(90), radius: 0.04)
  rect((5.6, 0.15), (7.85, 1.25), fill: rgb("#e8ecf0"), stroke: luma(90), radius: 0.04)
  rect((7.85, 0.15), (10, 1.25), fill: rgb("#d8dde3"), stroke: luma(90), radius: 0.04)
  _lbl(2.8, 0.7, [训练集 $(X, Y)^("train")$], size: 8.6pt, weight: "bold")
  _lbl(6.72, 0.7, [验证集 $(X, Y)^("val")$], size: 8.2pt, weight: "bold")
  _lbl(8.92, 0.7, [测试集 $(X, Y)^("test")$], size: 8.2pt, weight: "bold")
}, length: 1cm)

// =====================================================================
// 图 2.2：HPT 过程（外循环：调优器；内循环：算法训练）
// =====================================================================
#let cetz-2-2() = canvas({
  import draw: *
  // 外循环深灰背景、内循环浅灰/白背景
  rect((0.1, 1.0), (13.9, 9.9), fill: rgb("#d9dde2"), stroke: (paint: luma(130), thickness: 0.8pt), radius: 0.15)
  _lbl(0.85, 1.32, [外循环：超参数优化], size: 8.2pt, weight: "bold", fill: luma(50), anchor: "west")
  rect((0.9, 1.75), (9.7, 5.65), fill: white, stroke: (paint: luma(140), thickness: 0.8pt), radius: 0.14)
  _lbl(1.55, 2.02, [内循环：模型训练], size: 8.2pt, weight: "bold", fill: luma(50), anchor: "west")

  // 超参数空间 Λ
  _box(0.55, 7.95, 3.1, 9.05, fill: _blue-soft)
  _lbl(1.82, 8.5, [超参数空间 $Lambda$], size: 8.6pt)
  // 调优器 T
  circle((5.3, 8.45), radius: 0.55, fill: rgb("#fff3d6"), stroke: (paint: rgb("#a9761b"), thickness: 0.9pt))
  _lbl(5.3, 8.45, [T], size: 10pt, weight: "bold", fill: rgb("#6b4a12"))
  _lbl(5.3, 9.34, [调优器], size: 8pt, fill: luma(55))
  _arr((3.15, 8.45), (4.7, 8.45), col: luma(70))
  _lbl(3.95, 8.72, [$lambda$], size: 9pt)

  // 损失 L
  _box(9.9, 7.7, 13.4, 9.25, fill: _blue-soft)
  _lbl(11.65, 8.85, [损失 $L(Y, hat(Y))$], size: 8.6pt, weight: "bold")
  _lbl(11.65, 8.18, [$psi^("train")$, $psi^("val")$, $psi^("test")$], size: 8pt, fill: luma(70))
  _arr((5.9, 8.45), (9.8, 8.45), col: luma(70))
  _lbl(7.8, 8.72, [超参数配置 $lambda$ 与性能反馈], size: 7.8pt, fill: luma(55))

  // 内循环：算法 A_lambda、模型 f_hat
  circle((2.55, 4.35), radius: 0.55, fill: _green-soft, stroke: (paint: rgb("#3d7a5a"), thickness: 0.9pt))
  _lbl(2.55, 4.35, [$A_lambda$], size: 8.6pt, fill: rgb("#24503a"))
  _lbl(2.55, 3.58, [算法（模型/方法）], size: 7.8pt, fill: luma(55))
  circle((2.55, 2.65), radius: 0.5, fill: _green-soft, stroke: (paint: rgb("#3d7a5a"), thickness: 0.9pt))
  _lbl(2.55, 2.65, [$hat(f)$], size: 9pt, fill: rgb("#24503a"))
  _lbl(2.55, 2.05, [拟合模型], size: 7.8pt, fill: luma(55))
  _arr((2.55, 3.72), (2.55, 3.22), col: luma(70))
  _lbl(2.98, 3.45, [训练], size: 7.6pt, fill: luma(55))
  // 调优器向算法传递 λ
  _arr((4.95, 7.95), (2.85, 4.98), col: luma(70), dash: "dashed")
  _lbl(4.35, 6.55, [$lambda$（超参数配置）], size: 7.8pt, fill: luma(55))

  // 数据 X（训练/验证/测试）
  _box(0.3, 2.15, 1.45, 4.95, fill: luma(248))
  _lbl(0.88, 4.45, [数据], size: 8pt, weight: "bold")
  _lbl(0.88, 3.85, [$(X, Y)^("train")$], size: 7.6pt)
  _lbl(0.88, 3.25, [$(X, Y)^("val")$], size: 7.6pt)
  _lbl(0.88, 2.65, [$(X, Y)^("test")$], size: 7.6pt)
  _arr((1.5, 3.3), (2.0, 3.15), col: luma(85))
  _lbl(1.42, 3.65, [$x$], size: 8pt, fill: luma(55))

  // 输出 Ŷ
  _box(3.75, 2.25, 4.95, 3.05, fill: luma(248))
  _lbl(4.35, 2.65, [$hat(Y) = hat(f)(X)$], size: 7.8pt)
  _arr((3.1, 2.65), (3.68, 2.65), col: luma(70))
  _lbl(3.38, 2.92, [$hat(y)$], size: 8pt, fill: luma(55))

  // 观测 y 与损失：Y 到 L
  _box(9.9, 2.6, 12.0, 3.45, fill: luma(248))
  _lbl(10.95, 3.02, [输出数据 $Y$], size: 8.4pt)
  _arr((5.02, 2.95), (9.8, 3.02), col: luma(70))
  _lbl(7.4, 3.3, [$y$（真实标签）], size: 7.8pt, fill: luma(55))
  _arr((10.95, 3.52), (11.65, 7.62), col: luma(70))
  _lbl(11.62, 5.4, [真实标签 $y$ 与预测 $hat(y)$], size: 7.6pt, fill: luma(55))

  // 验证/测试误差反馈
  _arr((9.55, 8.45), (9.1, 8.45), col: luma(70), mark: false)
}, length: 1cm)

// =====================================================================
// 图 4.1：基于模型的搜索（SPOT）流程
// =====================================================================
#let cetz-4-1() = canvas({
  import draw: *
  // 中心循环：拟合代理 → 优化填充准则 → 评估候选点
  _box(1.05, 6.95, 4.25, 8.25, fill: _blue-soft)
  _lbl(2.65, 7.78, [拟合代理模型 $S$], size: 8.8pt, weight: "bold")
  _lbl(2.65, 7.28, [buildKriging / buildRandomForest], size: 7.2pt, fill: luma(70))
  _box(5.3, 6.95, 8.5, 8.25, fill: rgb("#fff3d6"), stroke: rgb("#a9761b"))
  _lbl(6.9, 7.78, [优化填充准则（EI）], size: 8.8pt, weight: "bold")
  _lbl(6.9, 7.28, [获得下一个候选超参数 $lambda_("next")$], size: 7.2pt, fill: luma(70))
  _box(1.05, 4.55, 4.25, 5.85, fill: _green-soft, stroke: rgb("#3d7a5a"))
  _lbl(2.65, 5.38, [评估候选点 $f(lambda)$], size: 8.8pt, weight: "bold")
  _lbl(2.65, 4.88, [训练与验证（内循环）], size: 7.2pt, fill: luma(70))

  // 开始 / 初始设计
  _box(0.45, 9.35, 2.0, 9.95, fill: luma(248))
  _lbl(1.22, 9.65, [开始], size: 8pt, weight: "bold")
  _box(2.55, 9.2, 6.6, 10.05, fill: luma(248))
  _lbl(4.58, 9.78, [生成初始设计（designLHD）], size: 8.2pt)
  _lbl(4.58, 9.42, [并在目标函数上评估初始点], size: 7.4pt, fill: luma(70))
  _arr((2.05, 9.65), (2.5, 9.65), col: luma(70))
  _arr((4.58, 9.18), (4.58, 8.85), col: luma(70))
  // 初始点写入代理
  _arr((4.58, 8.85), (2.65, 8.3), col: luma(70))
  _lbl(3.75, 8.72, [初始样本 $(x, y)$], size: 7.6pt, fill: luma(55))

  // 循环箭头
  _arr((4.3, 7.6), (5.25, 7.6), col: luma(70))
  _arr((6.9, 6.9), (4.25, 5.65), col: luma(70))
  _lbl(6.25, 6.35, [$lambda_("next")$], size: 8pt)
  _arr((2.65, 4.5), (2.65, 4.0), col: luma(70))
  _box(1.05, 3.1, 4.25, 4.05, fill: luma(248))
  _lbl(2.65, 3.73, [更新代理模型（加入新样本）], size: 8pt)
  _arr((4.3, 3.55), (5.55, 3.55), col: luma(70))
  _arr((5.55, 3.55), (5.55, 6.9), col: luma(70))
  _lbl(5.85, 5.3, [循环直到预算耗尽], size: 7.6pt, fill: luma(55))
  _arr((2.65, 3.05), (2.65, 2.55), col: luma(70))

  // 结果
  _box(0.75, 1.45, 5.1, 2.5, fill: rgb("#fff3d6"), stroke: rgb("#a9761b"))
  _lbl(2.92, 2.2, [返回结果], size: 8.8pt, weight: "bold")
  _lbl(2.92, 1.75, [最优配置 $lambda^(*)$、最优值 $y^(*)$ 与调优日志 logInfo], size: 7.2pt, fill: luma(60))
}, length: 1cm)

// =====================================================================
// 图 4.2：spot 函数的步骤、函数与变量
// =====================================================================
#let cetz-4-2() = canvas({
  import draw: *
  let steps = (
    ([初始化], [读取并检查 control]),
    ([生成初始设计], [designLHD]),
    ([评估初始设计], [目标函数 $f$（批量评估）]),
    ([拟合代理模型], [buildKriging / buildRandomForest]),
    ([优化填充准则], [optimizer（如 EI）]),
    ([评估候选点], [目标函数 $f$]),
    ([更新代理模型], [加入新样本并重新拟合]),
    ([检查预算/终止条件], [spotLoop 判断]),
    ([返回结果], [整理最优解与日志]),
  )
  let ys = (9.7, 8.55, 7.4, 6.25, 5.1, 3.95, 2.8, 1.65, 0.5)
  // 中列函数框
  let funcs = (
    [spot],
    [designLHD],
    [evalDesign],
    [buildKriging],
    [optimizer],
    [evalCandidate],
    [updateSurrogate],
    [spotLoop],
    [return],
  )
  let vars = (
    [control],
    [x, lower, upper],
    [y],
    [surrogate $S$, modelFit],
    [xnew],
    [ynew],
    [x, y, modelFit],
    [count, budget, msg],
    [xbest, ybest, logInfo],
  )
  for i in range(9) {
    let y = ys.at(i)
    // 左列：步骤（圆角框）
    rect((-4.7, y - 0.36), (-1.75, y + 0.36), fill: rgb("#eef3f8"), stroke: (paint: _blue, thickness: 0.7pt), radius: 0.08)
    content((-3.22, y), text(size: 7.4pt, weight: "bold", fill: _ink, steps.at(i).at(0)), anchor: "center")
    // 箭头向下
    if i < 8 {
      let y2 = ys.at(i + 1)
      line((-3.22, y - 0.36), (-3.22, y2 + 0.36), stroke: (paint: luma(95), thickness: 0.7pt), mark: (end: "stealth", scale: 0.55, fill: luma(95)))
    }
    // 中列：函数（浅灰框）
    rect((-1.35, y - 0.31), (1.45, y + 0.31), fill: rgb("#f3f4f6"), stroke: (paint: luma(140), thickness: 0.65pt), radius: 0.07)
    content((-2.05, y), text(size: 7.2pt, fill: luma(75))[调用], anchor: "center")
    content((0.05, y), text(size: 7.4pt, fill: _ink, funcs.at(i)), anchor: "center")
    // 右列：变量（虚线框）
    rect((2.15, y - 0.31), (4.95, y + 0.31), fill: white, stroke: (paint: luma(150), thickness: 0.65pt, dash: "dashed"), radius: 0.07)
    content((3.55, y), text(size: 7.2pt, fill: luma(55), vars.at(i)), anchor: "center")
    line((-1.3, y), (-1.75, y), stroke: (paint: luma(150), thickness: 0.55pt), mark: (end: "stealth", scale: 0.45, fill: luma(150)))
    line((1.5, y), (2.1, y), stroke: (paint: luma(150), thickness: 0.55pt), dash: "dashed", mark: (end: "stealth", scale: 0.45, fill: luma(150)))
  }
  // 循环：从检查预算回到优化填充准则
  line((-4.72, 1.65), (-5.15, 1.65), stroke: (paint: luma(95), thickness: 0.7pt))
  line((-5.15, 1.65), (-5.15, 5.1), stroke: (paint: luma(95), thickness: 0.7pt))
  line((-5.15, 5.1), (-4.72, 5.1), stroke: (paint: luma(95), thickness: 0.7pt), mark: (end: "stealth", scale: 0.55, fill: luma(95)))
  content((-5.95, 3.4), text(size: 6.8pt, fill: luma(70))[预算未耗尽：\ 继续迭代], anchor: "center")
  // 列标题
  content((-3.22, 10.38), text(size: 8pt, weight: "bold", fill: _blue)[步骤], anchor: "center")
  content((0.05, 10.38), text(size: 8pt, weight: "bold", fill: _blue)[spot 函数 / 方法], anchor: "center")
  content((3.55, 10.38), text(size: 8pt, weight: "bold", fill: _blue)[主要变量], anchor: "center")
}, length: 1cm)

// =====================================================================
// 图 8.1：超参数调优流水线总览（Ranger 案例）
// =====================================================================
#let _flow-node(y, title, sub, w: (2.6, 3.4), fill: _blue-soft, stroke: luma(120), h: 0.72, title-size: 8pt, sub-size: 7.2pt) = {
  let (x0, x1) = w
  _box(x0, y - h, x1, y + h, fill: fill, stroke: stroke)
  if sub == none {
    _lbl((x0 + x1) / 2, y, title, size: title-size, weight: "bold")
  } else {
    _lbl((x0 + x1) / 2, y + 0.24, title, size: title-size, weight: "bold")
    _lbl((x0 + x1) / 2, y - 0.24, sub, size: sub-size, fill: luma(65))
  }
}

#let cetz-8-1() = canvas({
  import draw: *
  // 垂直流水线
  circle((0, 3.3), radius: 0.12, fill: luma(85))
  _lbl(1.1, 3.3, [开始], size: 8pt, weight: "bold", anchor: "west")
  _arr((0, 3.15), (0, 2.7), col: luma(95))

  _flow-node(2.0, [0 算法设计], [getModelConf：定义学习任务与模型配置], w: (-2.3, 2.3))
  _arr((0, 1.25), (0, 1.08), col: luma(95), th: 0.7pt)
  _flow-node(0.35, [1 数据获取], [getDataCensus：获得 CID 数据子集 dfCensus], w: (-2.3, 2.3))
  _arr((0, -0.4), (0, -0.58), col: luma(95), th: 0.7pt)
  _flow-node(-1.32, [2 目标函数（模型性能）], [getObjf：定义损失函数与评估指标], w: (-2.3, 2.3))
  _arr((0, -2.06), (0, -2.24), col: luma(95), th: 0.7pt)
  _flow-node(-3.0, [3 超参数调优（内层优化循环）], [spot：调用代理模型与 EI 产生新超参数配置 $lambda$], w: (-2.3, 2.3), fill: rgb("#fff3d6"), stroke: rgb("#a9761b"))
  _arr((0, -3.74), (0, -3.92), col: luma(95), th: 0.7pt)
  _flow-node(-4.65, [4 模型评估], [evalParamCensus：在测试集比较默认与调优参数], w: (-2.3, 2.3))
  _arr((0, -5.39), (0, -5.57), col: luma(95), th: 0.7pt)
  _flow-node(-6.3, [5 结果分析], [置换变量重要性、敏感性分析与回归树], w: (-2.3, 2.3))
  _arr((0, -7.04), (0, -7.3), col: luma(95))
  circle((0, -7.45), radius: 0.12, fill: luma(85))
  _lbl(1.1, -7.45, [结束], size: 8pt, weight: "bold", anchor: "west")

  // 右侧注释：迭代
  _box(3.05, -2.0, 5.55, 0.7, fill: luma(248), stroke: luma(155))
  _lbl(4.3, 0.25, [迭代过程], size: 8pt, weight: "bold", fill: _blue)
  _lbl(4.3, -0.35, [步骤 3 中，spot 反复调用], size: 7pt, fill: luma(55))
  _lbl(4.3, -0.82, [目标函数（内层循环训练模型），], size: 7pt, fill: luma(55))
  _lbl(4.3, -1.29, [直到计算预算耗尽。], size: 7pt, fill: luma(55))
  _arr((2.35, -1.0), (3.0, -1.0), col: luma(150), dash: "dashed", th: 0.65pt)
}, length: 1cm)

// =====================================================================
// 图 8.3：流水线第 2 步——配置（getMlConfig）及其控制台输出
// =====================================================================
#let cetz-8-3() = canvas({
  import draw: *
  circle((0, 2.55), radius: 0.12, fill: luma(85))
  _lbl(1.0, 2.55, [开始], size: 8pt, weight: "bold", anchor: "west")
  _arr((0, 2.4), (0, 2.0), col: luma(95))
  _flow-node(1.35, [2.1 getMlConfig], [配置随机森林（Ranger）模型], w: (-2.15, 2.15), h: 0.65)
  _arr((0, 0.7), (0, 0.5), col: luma(95), th: 0.7pt)
  _box(-2.15, -0.35, 2.15, 0.5, fill: luma(248), stroke: luma(140))
  _lbl(0, 0.2, [2.1.1 getMlrTask：任务与数据定义], size: 7.6pt)
  _lbl(0, -0.08, [2.1.2 getModelConf：Ranger 超参数配置], size: 7.6pt)
  _arr((0, -0.36), (0, -0.56), col: luma(95), th: 0.7pt)
  _box(-2.15, -1.41, 2.15, -0.56, fill: luma(248), stroke: luma(140))
  _lbl(0, -0.86, [2.1.3 getMlrResample：训练/测试划分], size: 7.6pt)
  _lbl(0, -1.14, [生成 cfg 配置列表与重采样对象], size: 7.2pt, fill: luma(65))
  _arr((0, -1.42), (0, -1.62), col: luma(95), th: 0.7pt)
  _flow-node(-2.3, [2.2 下一步：评估目标函数], [cfg 作为输入传入 getObjf / spot], w: (-2.15, 2.15), fill: rgb("#fff3d6"), stroke: rgb("#a9761b"))
}, length: 1cm)

// =====================================================================
// 图 8.4：流水线第 3 步——目标函数（getObjf）
// =====================================================================
#let cetz-8-4() = canvas({
  import draw: *
  circle((0, 2.0), radius: 0.12, fill: luma(85))
  _lbl(0.95, 2.0, [开始], size: 8pt, weight: "bold", anchor: "west")
  _arr((0, 1.85), (0, 1.45), col: luma(95))
  _flow-node(0.8, [2.2.1 getObjf], [目标函数：训练模型并返回 MMCE], w: (-1.9, 1.9), h: 0.65)
  _arr((0, 0.15), (0, -0.25), col: luma(95))
  _flow-node(-0.95, [3 spot：超参数调优], [在每个候选 $lambda$ 上调用 getObjf], w: (-1.9, 1.9), h: 0.65, fill: rgb("#fff3d6"), stroke: rgb("#a9761b"))
  _lbl(2.6, 0.4, [每次评估包括：], size: 7.2pt, weight: "bold", anchor: "west", fill: luma(55))
  _lbl(2.6, 0.0, [数据预处理 + 缺失值插补], size: 7pt, anchor: "west", fill: luma(55))
  _lbl(2.6, -0.38, [5 折交叉验证训练], size: 7pt, anchor: "west", fill: luma(55))
  _lbl(2.6, -0.76, [返回验证集 MMCE], size: 7pt, anchor: "west", fill: luma(55))
  _arr((1.95, -0.95), (2.35, -0.3), col: luma(150), dash: "dashed", th: 0.6pt)
}, length: 1cm)

// =====================================================================
// 图 8.5：调用 spot 的输入与输出
// =====================================================================
#let cetz-8-5() = canvas({
  import draw: *
  _lbl(0, 6.15, [cfg（配置列表）、objf（目标函数）], size: 8.2pt)
  _arr((0, 5.85), (0, 5.15), col: luma(95))
  _box(-2.1, 4.25, 2.1, 5.05, fill: luma(246), stroke: luma(140))
  _lbl(0, 4.83, [3 超参数调优], size: 7.6pt, weight: "bold")
  line((-2.1, 4.62), (2.1, 4.62), stroke: (paint: luma(150), thickness: 0.6pt))
  _lbl(0, 4.4, [spot], size: 12pt, weight: "bold")
  _arr((0, 4.2), (0, 2.7), col: luma(95))
  // 结果框
  _box(-3.9, -4.35, 3.9, 2.55, fill: luma(246), stroke: luma(140))
  _lbl(0, 2.22, [result（列表）], size: 8.4pt, weight: "bold")
  _lbl(0, 1.86, [List of 12], size: 8pt, weight: "bold")
  let lines = (
    [\$ xbest: num [1, 1:5] 6.566 19 0.116 2 2],
    [\$ ybest: num [1, 1] 0.174],
    [\$ x: num [1:35, 1:5] 2.16 7.31 4.62 5.89 10.46 ...],
    [\$ xf: logi NA],
    [\$ y: num [1:35, 1] 0.205 0.19 0.199 0.182 0.216 ...],
    [\$ logInfo: num [1:35, 1:4] 0.085 0.282 0.162 0.208 3 ...],
    [\$ count: int 35],
    [\$ msg: chr "budget exhausted"],
    [\$ modelFit: List of 33],
    [\$ ybestVec: num [1:35] 0.182 0.182 0.182 0.182 0.182 ...],
    [\$ ySurr: num [1:35] NA NA NA NA NA NA NA ...],
    [\$ control: List of 35],
  )
  for (i, ln) in lines.enumerate() {
    draw.content((-3.72, 1.5 - i * 0.51), text(size: 6.8pt, font: ("Consolas", "DejaVu Sans Mono"), fill: luma(35), ln), anchor: "west")
  }
}, length: 1cm)

// =====================================================================
// 图 10.1：深度神经网络案例的 HPT 流水线总览
// =====================================================================
#let cetz-10-1() = canvas({
  import draw: *
  circle((0, 4.2), radius: 0.12, fill: luma(85))
  _lbl(1.0, 4.2, [开始], size: 8pt, weight: "bold", anchor: "west")
  _arr((0, 4.05), (0, 3.7), col: luma(95))
  _flow-node(3.2, [1 数据获取], [getDataCensus（OpenML CID）], w: (-2.2, 2.2), h: 0.58)
  _arr((0, 2.42), (0, 2.12), col: luma(95), th: 0.7pt)
  _flow-node(1.65, [2.1 数据划分与预处理], [getGenericTrainValTestData → genericDataPrep], w: (-2.2, 2.2), h: 0.58)
  _arr((0, 0.87), (0, 0.57), col: luma(95), th: 0.7pt)
  _flow-node(0.1, [2.2 keras 配置], [getKerasConf：tensorflow / keras 设置], w: (-2.2, 2.2), h: 0.58)
  _arr((0, -0.68), (0, -0.98), col: luma(95), th: 0.7pt)
  _flow-node(-1.45, [2.3 神经网络与目标函数], [getModelConf、buildModel、funKerasGeneric], w: (-2.2, 2.2), h: 0.58)
  _arr((0, -2.23), (0, -2.53), col: luma(95), th: 0.7pt)
  _flow-node(-3.0, [3 超参数调优], [spot：调用 funKerasGeneric，内层循环用 keras::fit 训练], w: (-2.2, 2.2), h: 0.58, fill: rgb("#fff3d6"), stroke: rgb("#a9761b"))
  _arr((0, -3.78), (0, -4.08), col: luma(95), th: 0.7pt)
  _flow-node(-4.55, [4 模型评估], [evalParamCensus：在测试集比较默认与调优参数], w: (-2.2, 2.2), h: 0.58)
  _arr((0, -5.33), (0, -5.6), col: luma(95))
  circle((0, -5.75), radius: 0.12, fill: luma(85))
  _lbl(1.0, -5.75, [结束], size: 8pt, weight: "bold", anchor: "west")
  _lbl(3.15, 0.15, [keras::fit], size: 7.4pt, fill: luma(55), anchor: "west")
  _lbl(3.15, -0.2, [（内层训练）], size: 7.2pt, fill: luma(55), anchor: "west")
  _arr((2.3, -0.05), (3.05, 0.0), col: luma(150), dash: "dashed", th: 0.6pt)
}, length: 1cm)

// =====================================================================
// 图 10.2：简单深度神经网络结构
// =====================================================================
#let cetz-10-2() = canvas({
  import draw: *
  _box(-2.0, 3.75, 2.0, 4.65, fill: luma(248), stroke: luma(150))
  _lbl(0, 4.38, [dense_features_1], size: 8pt, weight: "bold")
  _lbl(0, 4.02, [DenseFeatures], size: 7.6pt)
  _arr((0, 3.68), (0, 3.3), col: luma(150))
  _box(-1.25, 2.15, 1.25, 3.3, fill: luma(248), stroke: luma(150))
  _lbl(0, 3.0, [dense_3], size: 8pt, weight: "bold")
  _lbl(0, 2.7, [Dense], size: 7.6pt)
  _lbl(0, 2.4, [relu], size: 7.6pt)
  _arr((0, 2.08), (0, 1.7), col: luma(150))
  _box(-1.25, 0.55, 1.25, 1.7, fill: luma(248), stroke: luma(150))
  _lbl(0, 1.4, [dense_2], size: 8pt, weight: "bold")
  _lbl(0, 1.1, [Dense], size: 7.6pt)
  _lbl(0, 0.8, [sigmoid], size: 7.6pt)
}, length: 1cm)

// =====================================================================
// 图 10.4：深度学习 HPT 的数据工作流
// =====================================================================
#let cetz-10-4() = canvas({
  import draw: *
  _box(-1.5, 11.65, 1.5, 12.45, fill: luma(248), stroke: luma(150))
  _lbl(0, 12.18, [OpenML / CID], size: 7.6pt, weight: "bold")
  _lbl(0, 11.82, [$(cal(X), cal(Y))$], size: 8pt)
  _arr((0, 11.58), (0, 11.25), col: luma(95), th: 0.75pt)
  _box(-1.75, 10.25, 1.75, 11.3, fill: _green-soft, stroke: luma(140))
  _lbl(0, 11.08, [1 数据获取], size: 7.2pt, weight: "bold")
  _lbl(0, 10.75, [getDataCensus], size: 8.4pt, weight: "bold")
  _lbl(0, 10.43, [$(X, Y)$], size: 8pt)
  _arr((0, 10.18), (0, 9.8), col: luma(95), th: 0.75pt)
  _box(-2.6, 7.55, 2.6, 9.85, fill: _green-soft, stroke: luma(140))
  _lbl(0, 9.58, [2.1.1 数据框准备], size: 7pt, weight: "bold")
  _lbl(0, 9.15, [getGenericTrainValTestData], size: 8.2pt, weight: "bold")
  _lbl(0, 8.75, [data:], size: 7pt)
  _lbl(0, 8.42, [trainGeneric: $(X, Y)^("train")$], size: 7.4pt)
  _lbl(0, 8.1, [valGeneric: $(X, Y)^("val")$], size: 7.4pt)
  _lbl(0, 7.8, [testGeneric: $(X, Y)^("test")$], size: 7.4pt)
  _arr((0, 7.48), (0, 7.1), col: luma(95), th: 0.75pt)
  _box(-2.6, 4.75, 2.6, 7.15, fill: _green-soft, stroke: luma(140))
  _lbl(0, 6.88, [2.1.2 数据集准备], size: 7pt, weight: "bold")
  _lbl(0, 6.45, [genericDataPrep], size: 8.2pt, weight: "bold")
  _lbl(0, 6.02, [train_ds_generic: $(X, Y)^("train")$], size: 7.4pt)
  _lbl(0, 5.7, [val_ds_generic: $(X, Y)^("val")$], size: 7.4pt)
  _lbl(0, 5.38, [test_ds_generic: $(X, Y)^("test")$], size: 7.4pt)
  _lbl(0, 5.0, [（含缺失值插补与预处理）], size: 6.8pt, fill: luma(65))

  // 三分支
  _arr((-2.0, 4.68), (-5.1, 3.85), col: luma(95), th: 0.75pt)
  _arr((0, 4.68), (0, 3.85), col: luma(95), th: 0.75pt)
  _arr((2.0, 4.68), (5.1, 3.85), col: luma(95), th: 0.75pt)

  // keras::fit
  _box(-7.3, 2.05, -2.95, 3.8, fill: _blue-soft, stroke: luma(140))
  _lbl(-5.12, 3.55, [keras], size: 7pt, weight: "bold")
  _lbl(-5.12, 3.1, [keras::fit], size: 8.6pt, weight: "bold")
  _lbl(-5.12, 2.55, [train_ds_generic: $(X, Y)^("train")$], size: 7.2pt)
  _lbl(-5.12, 1.5, [模型优化], size: 8.2pt, weight: "bold", fill: _blue)
  // funKerasGeneric
  _box(-1.8, 2.05, 1.8, 3.8, fill: _blue-soft, stroke: luma(140))
  _lbl(0, 3.55, [spot], size: 7pt, weight: "bold")
  _lbl(0, 3.1, [funKerasGeneric], size: 8.6pt, weight: "bold")
  _lbl(0, 2.55, [val_ds_generic: $(X, Y)^("val")$], size: 7.2pt)
  _lbl(0, 1.5, [模型选择], size: 8.2pt, weight: "bold", fill: _blue)
  // evalParamCensus
  _box(2.95, 2.05, 7.3, 3.8, fill: _blue-soft, stroke: luma(140))
  _lbl(5.12, 3.55, [spot], size: 7pt, weight: "bold")
  _lbl(5.12, 3.1, [evalParamCensus], size: 8.6pt, weight: "bold")
  _lbl(5.12, 2.55, [test_ds_generic: $(X, Y)^("test")$], size: 7.2pt)
  _lbl(5.12, 1.5, [模型评估], size: 8.2pt, weight: "bold", fill: _blue)
}, length: 1cm)

// =====================================================================
// 图 11.1：二维倒立摆的初始状态与目标状态
// =====================================================================
#let cetz-11-1() = canvas({
  import draw: *
  // 左图：初始状态（摆杆向下倾斜）
  circle((-3.4, 0.9), radius: 0.17, fill: luma(30))
  line((-3.4, 0.9), (-2.35, -2.35), stroke: (paint: luma(25), thickness: 3.2pt))
  _lbl(-4.55, 0.95, [关节点], size: 8pt, anchor: "east")
  line((-3.62, 1.0), (-4.32, 1.0), stroke: (paint: luma(90), thickness: 0.6pt, dash: "dashed"))
  // 施加力矩的弧形箭头
  arc((-4.1, 1.0), start: 100deg, delta: 150deg, stroke: (paint: luma(30), thickness: 1.1pt), mark: (end: "stealth", scale: 0.6, fill: luma(30)))
  _lbl(-4.95, 1.85, [施加力矩], size: 8pt, weight: "bold", anchor: "east")
  _lbl(-2.9, -0.4, [摆杆：], size: 8pt, anchor: "west")
  _lbl(-2.9, -0.8, [可能的初始位置], size: 8pt, anchor: "west")
  line((-2.75, -1.55), (-2.3, -1.0), stroke: (paint: luma(90), thickness: 0.6pt, dash: "dashed"))
  _lbl(-3.05, 1.75, [初始状态], size: 8.4pt, weight: "bold", fill: _blue)

  // 右图：目标状态（摆杆竖直向上）
  circle((2.6, 0.9), radius: 0.17, fill: luma(30))
  line((2.6, 0.9), (2.6, 3.9), stroke: (paint: luma(25), thickness: 3.2pt))
  _lbl(3.05, 3.4, [摆杆：目标位置], size: 8pt, anchor: "west")
  line((2.62, 3.55), (3.0, 3.55), stroke: (paint: luma(90), thickness: 0.6pt, dash: "dashed"))
  _lbl(3.05, 0.95, [关节点], size: 8pt, anchor: "west")
  line((2.77, 0.92), (3.05, 0.92), stroke: (paint: luma(90), thickness: 0.6pt, dash: "dashed"))
  // 小力矩双向箭头
  line((2.25, 0.35), (2.95, 0.35), stroke: (paint: luma(30), thickness: 1.0pt), mark: (end: "stealth", scale: 0.55, fill: luma(30)))
  line((2.95, 0.35), (2.25, 0.35), stroke: (paint: luma(30), thickness: 1.0pt), mark: (end: "stealth", scale: 0.55, fill: luma(30)))
  _lbl(2.6, -0.35, [施加力矩（较小）], size: 8pt)
  _lbl(2.6, 4.45, [目标状态], size: 8.4pt, weight: "bold", fill: _blue)
}, length: 1cm)
