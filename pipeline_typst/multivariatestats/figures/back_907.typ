// 附录表格页（由原书扫描页重排的矢量 Typst 表格；数值与排版逐项对应原书）
#set page(width: 14cm, height: 17.28cm, margin: 0pt, fill: white)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.2pt, lang: "en", fill: rgb("#111111"))
#let u = 1cm * 14.0 / 833.0

#place(top + left, dx: 1.20cm, dy: 0.25cm, block(width: 12.50cm)[
#text(size: 9.2pt)[*Table 1:* (continued): Standard normal probabilities]
#v(0.15cm)
#let hcell(c) = table.cell(stroke: (right: 0.35pt), inset: (x: 2pt, y: 3.4pt), c)
#let dcell(c) = table.cell(inset: (x: 2pt, y: 3.2pt), c)
#table(columns: (0.6cm, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), align: (left, right, right, right, right, right, right, right, right, right, right), stroke: none,
  table.hline(stroke: 0.6pt),
  table.header(
    hcell([$x$]),
    hcell([0.00]),
    hcell([0.01]),
    hcell([0.02]),
    hcell([0.03]),
    hcell([0.04]),
    hcell([0.05]),
    hcell([0.06]),
    hcell([0.07]),
    hcell([0.08]),
    hcell([0.09]),
  ),
  table.hline(stroke: 0.5pt),
  dcell([1.5]), dcell([0.4332]), dcell([0.4345]), dcell([0.4357]), dcell([0.4370]), dcell([0.4382]), dcell([0.4394]), dcell([0.4406]), dcell([0.4418]), dcell([0.4429]), dcell([0.4441]),
  dcell([1.6]), dcell([0.4452]), dcell([0.4463]), dcell([0.4474]), dcell([0.4484]), dcell([0.4495]), dcell([0.4505]), dcell([0.4515]), dcell([0.4525]), dcell([0.4535]), dcell([0.4545]),
  dcell([1.7]), dcell([0.4554]), dcell([0.4564]), dcell([0.4573]), dcell([0.4582]), dcell([0.4591]), dcell([0.4599]), dcell([0.4608]), dcell([0.4616]), dcell([0.4625]), dcell([0.4633]),
  dcell([1.8]), dcell([0.4641]), dcell([0.4649]), dcell([0.4656]), dcell([0.4664]), dcell([0.4671]), dcell([0.4678]), dcell([0.4686]), dcell([0.4693]), dcell([0.4699]), dcell([0.4706]),
  dcell([1.9]), dcell([0.4713]), dcell([0.4719]), dcell([0.4726]), dcell([0.4732]), dcell([0.4738]), dcell([0.4744]), dcell([0.4750]), dcell([0.4756]), dcell([0.4761]), dcell([0.4767]),
  dcell([2.0]), dcell([0.4772]), dcell([0.4778]), dcell([0.4783]), dcell([0.4788]), dcell([0.4793]), dcell([0.4798]), dcell([0.4803]), dcell([0.4808]), dcell([0.4812]), dcell([0.4817]),
  dcell([2.1]), dcell([0.4821]), dcell([0.4826]), dcell([0.4830]), dcell([0.4834]), dcell([0.4838]), dcell([0.4842]), dcell([0.4846]), dcell([0.4850]), dcell([0.4854]), dcell([0.4857]),
  dcell([2.2]), dcell([0.4861]), dcell([0.4864]), dcell([0.4868]), dcell([0.4871]), dcell([0.4875]), dcell([0.4878]), dcell([0.4881]), dcell([0.4884]), dcell([0.4887]), dcell([0.4890]),
  dcell([2.3]), dcell([0.4893]), dcell([0.4896]), dcell([0.4898]), dcell([0.4901]), dcell([0.4904]), dcell([0.4906]), dcell([0.4909]), dcell([0.4911]), dcell([0.4913]), dcell([0.4916]),
  dcell([2.4]), dcell([0.4918]), dcell([0.4920]), dcell([0.4922]), dcell([0.4925]), dcell([0.4927]), dcell([0.4929]), dcell([0.4931]), dcell([0.4932]), dcell([0.4934]), dcell([0.4936]),
  dcell([2.5]), dcell([0.4938]), dcell([0.4940]), dcell([0.4941]), dcell([0.4943]), dcell([0.4945]), dcell([0.4946]), dcell([0.4948]), dcell([0.4949]), dcell([0.4951]), dcell([0.4952]),
  dcell([2.6]), dcell([0.4953]), dcell([0.4955]), dcell([0.4956]), dcell([0.4957]), dcell([0.4959]), dcell([0.4960]), dcell([0.4961]), dcell([0.4962]), dcell([0.4963]), dcell([0.4964]),
  dcell([2.7]), dcell([0.4965]), dcell([0.4966]), dcell([0.4967]), dcell([0.4968]), dcell([0.4969]), dcell([0.4970]), dcell([0.4971]), dcell([0.4972]), dcell([0.4973]), dcell([0.4974]),
  dcell([2.8]), dcell([0.4974]), dcell([0.4975]), dcell([0.4976]), dcell([0.4977]), dcell([0.4977]), dcell([0.4978]), dcell([0.4979]), dcell([0.4979]), dcell([0.4980]), dcell([0.4981]),
  dcell([2.9]), dcell([0.4981]), dcell([0.4982]), dcell([0.4982]), dcell([0.4983]), dcell([0.4984]), dcell([0.4984]), dcell([0.4985]), dcell([0.4985]), dcell([0.4986]), dcell([0.4986]),
  dcell([3.0]), dcell([0.4987]), dcell([0.4987]), dcell([0.4987]), dcell([0.4988]), dcell([0.4988]), dcell([0.4989]), dcell([0.4989]), dcell([0.4989]), dcell([0.4990]), dcell([0.4990]),
  table.hline(stroke: 0.6pt),
)
])

