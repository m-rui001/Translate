// 图 7.2（原图 645×1140 px）：原图为书页正文截图，未含曲线图；按原样重排其中的英文正文片段
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: (11 * 1140 / 645) * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 11.2pt, fill: black, lang: "en")

#let PW = 645
#let PH = 1140
#let u = 11 / PW
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let link = rgb("#1c3fb0")

// 在页面内按原行位置绘制一行文字（左右两侧按原图被页边裁切）
#let line(y, body, size: 11.2pt, x: -6) = {
  draw.content(P(x, y), text(size: size, body), anchor: "west")
}

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 顶部残留正文
  line(40, [原系统 #text(fill: link)[(7.82)] 的])
  draw.content(P(-10, 108), text(size: 10.5pt)[$\.5]^T, x_2(0) = [-1.38 1]^T, space dot(x)_2(0) = [-0.11 0]^T.$], anchor: "west")
  line(178, [如图 #text(fill: link)[7.2] 和 #text(fill: link)[7.3] 所示，所有状态])
  line(211, [原点，调节时间约 6 秒，且绝对])
  line(241, [全部低于 6。])

  // 小节标题（右侧）
  line(365, text(size: 12pt, weight: "bold")[参考文献])

  // 下方英文正文段落（左右两侧被原页边裁切）
  let lines = (
    [由多个三角结构子系统组成的系统],
    [已被广泛研究多年，并涌现出大量成果],
    [（仅举几例，Krstic 和 Bement #text(fill: link)[(2006)]、Pan 和],
    [Krstic #text(fill: link)[(2010)]，以及 Li 等 #text(fill: link)[(2020, 2021)]）。其中],
    [处理此类系统控制问题的方法之一是],
    [反步法。],
    [这是由 Petar V. Kokotović 于 20 世纪 90 年代开创的技术，],
    [最初旨在为 SFS 设计镇定控制器],
    [（例如 #text(fill: link)[1995]）。其基本思想是],
    [从已镇定的子系统出发，迭代推导],
    [逐步镇定后续子系统，直到实现],
    [全局镇定。虽然该方法假设],
    [子系统具有严格反馈形式（i = 1, 2, ..., $n$），实际系统往往具有非均匀或],
    [非三角结构。例子包括过驱动系统的级联（Meunier],
    [等，2006）以及欠驱动系统（Olfati-Saber, #text(fill: link)[2000]）。考虑具有],
    [非均匀维数的 SFS 使得更一般的理论得以发展，涵盖],
    [许多特殊情形。然而，为 SFS 设计控制器],
    [通过传统反步法进行镇定颇具挑战，],
    [因此，针对更一般的情形，其中],
    [子系统具有非均匀维数，需要创新方法。],
  )
  for (i, body) in lines.enumerate() {
    line(443 + i * 33.3, body)
  }
})
