// =====================================================================
// 图 30.2 —— 健康的广义理解与框架：机遇与挑战（CeTZ 手工重绘）
// 原图 1500×866 px。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 866
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 7.2pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  draw.rect(P(180, 20), P(1320, 75), fill: rgb("#4472C4"), stroke: none)
  draw.content(P(750, 47), text(size: 10pt, fill: white, weight: "bold")[对健康的广泛理解和框架], anchor: "center")
  let col(x0, x1, head, bullets) = {
    draw.rect(P(x0, 90), P(x1, 250), fill: rgb("#6F9BD1"), stroke: none)
    draw.content(P((x0 + x1) / 2, 170), block(width: (x1 - x0 - 20) * U * 1cm, align(center, text(size: 8pt, fill: white, weight: "bold", head))))
    draw.rect(P(x0, 250), P(x1, 760), fill: rgb("#EAF1FA"), stroke: none)
    let yy = 285
    for b in bullets {
      draw.content(P(x0 + 18, yy), text(size: 7.5pt)[•], anchor: "west")
      draw.content(P(x0 + 44, yy - 4), block(width: (x1 - x0 - 60) * U * 1cm, text(size: 7.5pt, b)), anchor: "north-west")
      yy += 35
    }
  }
  col(20, 360, [发展支持性文化&\\ 积极的学习环境\\ 增强健康、可持续性和\\ 社区联系], (
    [明确大学价值观], [了解并利用资产\\ 和良好的实践], [确定投资领域和重点],
  ))
  col(390, 730, [将健康融入并加入\\ 所有活动、工作领域和\\ 大学业务的各个方面], (
    [优先考虑健康，使其成为大学政策、活动和发展的核心标准], [认识到不同工作计划的相互关联性], [努力实现整体愿景，个人投入对整体做出贡献],
  ))
  col(760, 1100, [关注全体人口——\\ 促进健康和\\ 学生、教职员工和\\ 更广泛的社区], (
    [培养高层领导力和更广泛的利益相关者参与和所有权], [考虑并回应学生子群体的多样化需求], [在更广泛的系统内维护大学——并了解其公民责任和影响],
  ))
  // 底部机遇/挑战双向箭头
  draw.rect(P(310, 790), P(715, 840), fill: rgb("#8FAADC"), stroke: none)
  draw.content(P(512, 815), text(size: 8.5pt, fill: white, weight: "bold")[机会], anchor: "center")
  draw.line(P(718, 815), P(780, 815), stroke: stroke(thickness: 1.5pt), mark: (start: "stealth", end: "stealth", fill: rgb("#4472C4"), size: 4pt))
  draw.rect(P(785, 790), P(1190, 840), fill: rgb("#2F5597"), stroke: none)
  draw.content(P(988, 815), text(size: 8.5pt, fill: white, weight: "bold")[挑战], anchor: "center")
})
