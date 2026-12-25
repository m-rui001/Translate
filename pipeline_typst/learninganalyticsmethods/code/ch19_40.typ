// 原图：code/ch19_40.png（866×311px，底部被原截图裁切）；补全 NCT() 调用的末尾参数与右括号。
#set page(width: 311.76pt, height: auto, margin: 2pt, fill: white)
#set text(font: "DejaVu Sans Mono", size: 8pt)
#show raw: set text(size: 8pt, font: "DejaVu Sans Mono")

#raw(block: true, lang: "r", "set.seed(1337)
Compared <- NCT(
  finlandNetwork,         # network 1
  austriaNetwork,         # network 2
  verbose = FALSE,        # hide warnings and progress bar
  it = 1000,              # number of iterations
  abs = T,
  binary.data = FALSE,    # set data distribution
  test.edges = TRUE,      # test edge differences
  edges = 'all',          # which edges to test
  test.centrality = TRUE, # test centrality differences
)")
