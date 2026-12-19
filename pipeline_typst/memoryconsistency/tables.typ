// 自动生成的一致性协议与示例表格（由 tools/extract_tables.py + build_tables.py 从原书提取并翻译常用术语）

#let tbl-7x1() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[核 C1], table.cell(fill: rgb("#d8e8dc"))[核 C2], table.cell(fill: rgb("#d8e8dc"))[LLC\/内存],
  table.cell(fill: rgb("#d8e8dc"))[0], table.cell(fill: rgb("#d8e8dc"))[A:I], table.cell(fill: rgb("#d8e8dc"))[A:I], table.cell(fill: rgb("#d8e8dc"))[A:I \ （LLC\/内存是所有者）],
  [1], [A:GetM from 核 C1\/M], [A:GetM from 核 C1\/I], [A:GetM from 核 C1\/M \ （LLC\/内存不是所有者）],
  table.cell(fill: rgb("#d8e8dc"))[2], table.cell(fill: rgb("#d8e8dc"))[A:GetM from 核 C2\/I], table.cell(fill: rgb("#d8e8dc"))[A:GetM from 核 C2\/M], table.cell(fill: rgb("#d8e8dc"))[A:GetM from 核 C2\/M],
)
}

#let tbl-7x2() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[核 C1], table.cell(fill: rgb("#d8e8dc"))[核 C2], table.cell(fill: rgb("#d8e8dc"))[LLC\/内存],
  table.cell(fill: rgb("#d8e8dc"))[0], table.cell(fill: rgb("#d8e8dc"))[A:I], table.cell(fill: rgb("#d8e8dc"))[A:I], table.cell(fill: rgb("#d8e8dc"))[A:I \ （LLC\/内存是所有者）],
  [1], [A:GetM from 核 C1\/M], [A:GetM from 核 C2\/M], [A:GetM from 核 C1\/M \ （LLC\/内存不是所有者）],
  table.cell(fill: rgb("#d8e8dc"))[2], table.cell(fill: rgb("#d8e8dc"))[A:GetM from 核 C2\/I], table.cell(fill: rgb("#d8e8dc"))[A:GetM from 核 C1\/I], table.cell(fill: rgb("#d8e8dc"))[A:GetM from 核 C2\/M],
)
}

#let tbl-7x3() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[核 C1], table.cell(fill: rgb("#d8e8dc"))[核 C2], table.cell(fill: rgb("#d8e8dc"))[LLC\/内存],
  table.cell(fill: rgb("#d8e8dc"))[0], table.cell(fill: rgb("#d8e8dc"))[A:I \ B:M\[0\]], table.cell(fill: rgb("#d8e8dc"))[A:S\[0\] \ B:I], table.cell(fill: rgb("#d8e8dc"))[A:S\[0\] \ B:M],
  [1], [A:GetM from 核 C1\/M\[0\] \ store A = 1 \ B:M\[0\]], [A:S\[0\] \ B:I], [A:S\[0\] \ B:M],
  table.cell(fill: rgb("#d8e8dc"))[2], table.cell(fill: rgb("#d8e8dc"))[A:M\[1\] \ store B = 1 \ B:M\[1\]], table.cell(fill: rgb("#d8e8dc"))[A:S\[0\] \ B:I], table.cell(fill: rgb("#d8e8dc"))[A:GetM from 核 C1\/M \ B:M],
  [3], [A:M\[1\] \ B:GetS from 核 C2\/S\[1\]], [A:S\[0\] \ B:I], [A:M \ B:GetS from 核 C2\/S\[1\]],
  table.cell(fill: rgb("#d8e8dc"))[4], table.cell(fill: rgb("#d8e8dc"))[A:M\[1\] \ B:S\[1\]], table.cell(fill: rgb("#d8e8dc"))[A:S\[0\] \ B:GetS from 核 C2\/S\[1\] \ r1 = B\[1\]], table.cell(fill: rgb("#d8e8dc"))[A:M \ B:S\[1\]],
  [5], [A:M\[1\] \ B:S\[1\]], [A:S\[0\] \ r2 = A\[0\] \ B:S\[1\]], [A:M \ B:S\[1\]],
  table.cell(fill: rgb("#d8e8dc"))[6], table.cell(fill: rgb("#d8e8dc"))[A:M\[1\] \ B:S\[1\]], table.cell(fill: rgb("#d8e8dc"))[A:GetM from Core1\/I \ B:S\[1\]], table.cell(fill: rgb("#d8e8dc"))[A:M \ B:S\[1\]],
  table.cell(colspan: 4)[r1 = 1, r2 = 0 violates SC and TSO],
)
}

#let tbl-7x4() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[核 C1], table.cell(fill: rgb("#d8e8dc"))[核 C2], table.cell(fill: rgb("#d8e8dc"))[LLC\/内存],
  table.cell(fill: rgb("#d8e8dc"))[0], table.cell(fill: rgb("#d8e8dc"))[A:I \ B:M\[0\]], table.cell(fill: rgb("#d8e8dc"))[A:S\[0\] \ B:I], table.cell(fill: rgb("#d8e8dc"))[A:S\[0\] \ B:M],
  [1], [A:GetM from 核 C1\/M\[0\] \ store A = 1 \ B:M\[0\]], [A:S\[0\] \ B:I], [A:S\[0\] \ B:M],
  table.cell(fill: rgb("#d8e8dc"))[2], table.cell(fill: rgb("#d8e8dc"))[A:M\[1\] \ store B = 1 \ B:M\[1\]], table.cell(fill: rgb("#d8e8dc"))[A:S\[0\] \ B:I], table.cell(fill: rgb("#d8e8dc"))[A:GetM from 核 C1\/M \ B:M],
  [3], [A:M\[1\] \ B:GetS from 核 C2\/S\[1\]], [A:S\[0\] \ B:I], [A:M \ B:GetS from 核 C2\/S\[1\]],
  table.cell(fill: rgb("#d8e8dc"))[4], table.cell(fill: rgb("#d8e8dc"))[A:M\[1\] \ B:S\[1\]], table.cell(fill: rgb("#d8e8dc"))[A:GetM from Core1\/I \ B:I], table.cell(fill: rgb("#d8e8dc"))[A:M \ B:S\[1\]],
  [5], [A:M\[1\] \ B:S\[1\]], [A:I \ B:GetS from 核 C2\/S\[1\] \ r1 = B\[1\]], [A:M \ B:S\[1\]],
  table.cell(fill: rgb("#d8e8dc"))[6], table.cell(fill: rgb("#d8e8dc"))[A:GetS from 核 C2\/S\[1\] \ B:S\[1\]], table.cell(fill: rgb("#d8e8dc"))[A:GetS from 核 C2\/S\[1\] \ r2 = A\[1\] \ B:S\[1\]], table.cell(fill: rgb("#d8e8dc"))[A:GetS from 核 C2\/S\[1\] \ B:S\[1\]],
  table.cell(colspan: 4)[r1 = 1, r2 = 1 satisfi es SC and TSO],
)
}

#let tbl-7x5() = {
table(
  columns: 11,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(rowspan: 3)[状态], table.cell(rowspan: 2, colspan: 3)[处理器核事件], table.cell(colspan: 7)[总线事件],
  table.cell(colspan: 4)[本事务], table.cell(colspan: 3)[其他核事务],
  [加载], [存储], [替换], [Own-GetS], [Own-GetM], [Own-PutM], [Data], [Other-GetS], [Other-GetM], [Other-PutM],
  [I], [发出 \ GetS \ \/ISD], [发出 \ GetM \ \/IMD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [], [], [],
  [ISD], [停顿 \ 加载], [停顿 \ 存储], [停顿替换], [], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [复制数据 \ 进缓存， \ 加载命中 \ \/S], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)],
  [IMD], [停顿 \ 加载], [停顿 \ 存储], [停顿替换], table.cell(fill: rgb("#d8e8dc"))[], [], table.cell(fill: rgb("#d8e8dc"))[], [复制数据 \ 进缓存， \ 存储命中 \ \/M], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)],
  [S], [加载 \ hit], [发出 \ GetM \ \/SMD], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [], [-\/I], table.cell(fill: rgb("#d8e8dc"))[],
  [SMD], [加载 \ hit], [停顿 \ 存储], [停顿替换], table.cell(fill: rgb("#d8e8dc"))[], [], table.cell(fill: rgb("#d8e8dc"))[], [复制数据 \ 进缓存， \ 存储命中 \ \/M], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)],
  [M], [加载 \ hit], [存储 \ 命中], [发出 PutM, \ send Data to \ 内存 \/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 \ 给请求者和 \ 内存 \ \/S], [发送数据 \ 给请求者 \ \/I], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x6() = {
table(
  columns: 5,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(rowspan: 2)[状态], table.cell(colspan: 4)[总线事件],
  [GetS], [GetM], [PutM], [来自所有者的数据],
  [IorS], [发送数据 block in \ Data message to \ requestor\/IorS], [发送数据 block in \ Data message to \ requestor\/M], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IorSD], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[], [Update data block \ in 内存\/IorS],
  [M], [-\/IorSD], [], [-\/IorSD], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x7() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[周期], table.cell(fill: rgb("#d8e8dc"))[核 C1], table.cell(fill: rgb("#d8e8dc"))[核 C2], table.cell(fill: rgb("#d8e8dc"))[LLC\/内存], table.cell(fill: rgb("#d8e8dc"))[请求 on \ Bus], table.cell(fill: rgb("#d8e8dc"))[总线上的数据],
  table.cell(fill: rgb("#d8e8dc"))[Initial], table.cell(fill: rgb("#d8e8dc"))[I], table.cell(fill: rgb("#d8e8dc"))[I], table.cell(fill: rgb("#d8e8dc"))[IorS], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [1], [加载 miss; \ issue GetS\/ISD], [], [], [], [],
  table.cell(fill: rgb("#d8e8dc"))[2], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[GetS (C1)], table.cell(fill: rgb("#d8e8dc"))[],
  [3], [], [存储 miss; stall due to \ Atomic Transactions], [Send response \ to C1], [], [],
  table.cell(fill: rgb("#d8e8dc"))[4], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Data from LLC\/ \ mem],
  [5], [把数据复制进缓存; \ 执行加载\/S], [发出 GetM\/IMD], [], [], [],
  table.cell(fill: rgb("#d8e8dc"))[6], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[GetM (C2)], table.cell(fill: rgb("#d8e8dc"))[],
  [7], [-\/I], [], [Send response to \ C2\/M], [], [],
  table.cell(fill: rgb("#d8e8dc"))[8], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Data from LLC\/ \ mem],
  [9], [], [把数据复制进缓存; \ 执行存储\/M], [], [], [],
  table.cell(fill: rgb("#d8e8dc"))[10], table.cell(fill: rgb("#d8e8dc"))[加载 miss: \ issue GetS\/ISD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [11], [], [], [], [GetS (C1)], [],
  table.cell(fill: rgb("#d8e8dc"))[12], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[向 C1 发送数据 and \ to LLC\/mem\/S], table.cell(fill: rgb("#d8e8dc"))[-\/IorSD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [13], [], [], [], [], [来自 C2 的数据],
  table.cell(fill: rgb("#d8e8dc"))[14], table.cell(fill: rgb("#d8e8dc"))[从 C2 复制数据; \ 执行加载\/S], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[复制数据 from \ C2\/IorS], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x8() = {
table(
  columns: 11,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [加载], [存储], [替换], [Own-GetS], [Own-GetM], [Own-PutM], [Other-GetS], [Other-GetM], [Other-PutM], [Own Data \ 响应],
  [I], [发出 \ GetS\/ISAD], [发出 \ GetM\/ \ IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [ISAD], [停顿], [停顿], [停顿], [-\/ISD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [ISD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[], [-\/S],
  [IMAD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/IMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], [],
  [IMD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[], [-\/M],
  [S], [命中], [发出 \ GetM\/ \ SMAD], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/I], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [SMAD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/SMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/IMAD], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [SMD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[], [-\/M],
  [M], [命中], [命中], [发出 \ PutM\/ \ MIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 \ 给请求者 \ 并给 \ 内存\/S], [发送数据 to \ requestor\/I], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [MIA], [命中], [命中], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 to \ 内存\/I], [y \ 发送数据 \ 给请求者 \ 并给 \ 内存\/IIA], [发送数据 to \ requestor\/IIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send \ NoData to \ 内存\/I], [y \ -], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x9() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [GetS], [GetM], [PutM], [来自所有者的数据], [NoData],
  [IorS], [发送数据 to re-questor], [向请求者发送数据uest-or\/M], [-\/IorSD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IorSD], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[], [Write data to LLC\/ \ 内存\/IorS], [-\/IorS],
  [M], [-\/IorSD], [-], [-\/MD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [MD], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[], [Write data to LLC\/ \ IorS], [-\/M],
)
}

#let tbl-7x10() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [周期], [核 C1], [核 C2], [LLC\/内存], [请求 on \ Bus], [总线上的数据],
  [1], [发出 GetS\/ISAD], [], [], [], [],
  [2], [], [发出 GetM\/IMAD], [], [], [],
  [3], [], [], [], [GetS (C1)], [],
  [4], [-\/ISD], [], [发送数据 to \ C1\/IorS], [], [],
  [5], [], [], [], [], [Data from \ LLC\/mem],
  [6], [复制数据 from \ LLC\/mem\/S], [], [], [GetM (C2)], [],
  [7], [-\/I], [-\/IMD], [发送数据 to \ C2\/M], [], [],
  [8], [], [], [], [], [Data from \ LLC\/mem],
  [9], [], [复制数据 from \ LLC\/mem\/M], [], [], [],
  [10], [发出 GetS\/ISAD], [], [], [], [],
  [11], [], [], [], [GetS (C1)], [],
  [12], [-\/ISD], [向 C1 发送数据 and \ to LLC\/mem\/S], [-\/IorSD], [], [],
  [13], [], [], [], [], [Data from \ C2],
  [14], [复制数据 from \ C2\/S], [], [复制数据 \ from C2\/IorS], [], [],
)
}

#let tbl-7x11() = {
table(
  columns: 12,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [加载], [存储], [替换], [OwnGetS], [OwnGetM], [Own-PutM], [Other-GetS], [Other-GetM], [Other-PutM], [Own Data 响应], [Own Data 响应 \ (独占)],
  [I], [发出 \ GetS\/ \ ISAD], [发出 \ GetM\/ \ IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [ISAD], [停顿], [停顿], [停顿], [-\/ISD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [ISD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], [-\/S], [-\/E],
  [IMAD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/IMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IMD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], [-\/M], table.cell(fill: rgb("#d8e8dc"))[],
  [S], [命中], [发出 \ GetM\/ \ SMAD], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/I], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SMAD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/SMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/IMAD], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SMD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], table.cell(fill: rgb("#d8e8dc"))[],
  [E], [命中], [命中\/M], [发出 \ PutM\/ \ EIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 \ 给请求者 \ 并给 \ 内存\/S], [发送数据 \ to \ requestor\/I], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [M], [命中], [命中], [发出 \ PutM\/ \ MIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 \ 给请求者 \ 并给 \ 内存\/S], [发送数据 to \ requestor\/I], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [MIA], [命中], [命中], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 to \ 内存\/I], [y \ 发送数据 \ 给请求者 \ 并给 \ 内存\/IIA], [发送数据 to \ requestor\/ \ IIA], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [EIA], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send No-Data-E to \ 内存\/I], [y \ 发送数据 \ 给请求者 \ 并给 \ 内存\/IIA], [发送数据 to \ requestor\/ \ IIA], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send No-Data to \ 内存\/I], [y \ -], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x12() = {
table(
  columns: 7,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [GetS], [GetM], [PutM], [Data], [NoData], [NoData-E],
  [I], [向请求者发送数据 \ \/EorM], [向请求者发送数据 \ \/EorM], [-\/ID], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [S], [向请求者发送数据], [向请求者发送数据 \ \/EorM], [-\/SD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [EorM], [-\/SD], [-], [-\/EorMD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [ID], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], [Write data to \ 内存\/I], [-\/I], [-\/I],
  [SD], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], [Write data to \ 内存\/S], [-\/S], [-\/S],
  [EorMD], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], [Write data to \ 内存\/I], [-\/EorM], [-\/I],
)
}

#let tbl-7x13() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [周期], [核 C1], [核 C2], [LLC\/内存], [请求 on \ Bus], [总线上的数据],
  [1], [发出 GetS\/ISAD], [], [], [], [],
  [2], [], [发出 GetM\/IMAD], [], [], [],
  [3], [], [], [], [GetS (C1)], [],
  [4], [-\/ISD], [], [Send exclu-sive data to \ C1\/EorM], [], [],
  [5], [], [], [], [], [独占 \ data from \ LLC\/mem],
  [6], [复制数据 from \ LLC\/mem \/E], [], [], [GetM (C2)], [],
  [7], [向 C2 发送数据\/I], [-\/MD], [-\/EorM], [], [],
  [8], [], [], [], [], [来自 C1 的数据],
  [9], [], [复制数据 from \ C1\/M], [], [], [],
  [10], [发出 GetS\/ISAD], [], [], [], [],
  [11], [], [], [], [GetS (C1)], [],
  [12], [-\/ISD], [向 C1 发送数据 \ 并给 \ LLC\/mem \/S], [-\/SD], [], [],
  [13], [], [], [], [], [来自 C2 的数据],
  [14], [复制数据 from \ C2\/S], [], [复制数据 \ from C2\/S], [], [],
)
}

#let tbl-7x14() = {
table(
  columns: 11,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [加载], [存储], [替换], [Own-GetS], [Own-GetM], [Own-PutM], [Other-GetS], [Other-GetM], [Other-PutM], [Own Data 响应],
  [I], [发出 GetS \ \/ISAD], [发出 GetM \ \/IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [ISAD], [停顿], [停顿], [停顿], [-\/ISD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [ISD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], [-\/S],
  [IMAD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/IMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [IMD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], [-\/M],
  [S], [命中], [发出 GetM \ \/SMAD], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/I], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [SMAD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/SMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/IMAD], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [SMD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], [-\/M],
  [O], [命中], [发出 GetM \ \/OMA], [发出 PutM \ \/OIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 to \ requestor], [发送数据 to \ requestor\/I], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [OMA], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 to \ requestor], [发送数据 to \ requestor \ \/IMAD], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [M], [命中], [命中], [发出PutM \ \/MIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 to \ requestor\/O], [发送数据 to \ requestor\/I], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [MIA], [命中], [命中], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 \ 给内存 \ \/I], [发送数据 to \ requestor \ \/OIA], [发送数据 to \ requestor \/IIA], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [OIA], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 \ 给内存 \ \/I], [发送数据 to \ requestor], [发送数据 to \ requestor \ \/IIA], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [IIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send No-Data to \ 内存\/I], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x15() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [GetS], [GetM], [PutM], [来自所有者的数据], [NoData],
  [IorS], [发送数据 to \ requestor], [发送数据 to \ requestor\/MorO], [-\/IorSD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IorSD], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[], [Write data to \ 内存\/IorS], [-\/IorS],
  [MorO], [-], [-], [-\/MorOD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [MorOD], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[(A)], table.cell(fill: rgb("#d8e8dc"))[], [Write data to \ 内存\/IorS], [-\/MorO],
)
}

#let tbl-7x16() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [周期], [核 C1 (C1)], [核 C2 (C2)], [LLC\/内存], [请求 on \ Bus], [总线上的数据],
  [1], [发出 GetS\/ISAD], [], [], [], [],
  [2], [], [发出 GetM\/IMAD], [], [], [],
  [3], [], [], [], [GetS (C1)], [],
  [4], [-\/ISD], [], [发送数据 to \ C1\/IorS], [], [],
  [5], [], [], [], [], [Data from \ LLC\/mem],
  [6], [复制数据 from \ LLC\/mem \/S], [], [], [GetM (C2)], [],
  [7], [-\/I], [-\/IMD], [发送数据 to \ C2\/MorO], [], [],
  [8], [], [], [], [], [Data from \ LLC\/mem],
  [9], [], [复制数据 from \ LLC\/mem \/M], [], [], [],
  [10], [发出 GetS\/ISAD], [], [], [], [],
  [11], [], [], [], [GetS (C1)], [],
  [12], [-\/ISD], [向 C1 发送数据\/O], [-\/MorO], [], [],
  [13], [], [], [], [], [来自 C2 的数据],
  [14], [复制数据 from \ C2\/S], [], [], [], [],
)
}

#let tbl-7x17() = {
table(
  columns: 11,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [加载], [存储], [替换], [Own-GetS or \ Own-GetM], [Own-GetM], [Own-PutM], [Other-GetS], [Other-GetM], [Other-PutM], [Own Data 响应 \ (for own request)],
  [I], [发出 GetS \ \/ISAD], [发出 GetM \ \/IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [ISAD], [停顿], [停顿], [停顿], [-\/ISD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], [-\/ISA],
  [ISD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [加载 \ hit\/S],
  [ISA], [停顿], [停顿], [停顿], [加载 \ hit\/S], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IMAD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/IMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], [-\/IMA],
  [IMD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [存储 \ hit\/M],
  [IMA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [存储 \ hit\/M], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [S], [命中], [发出 GetM \ \/SMAD], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SMAD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/SMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/IMAD], table.cell(fill: rgb("#d8e8dc"))[], [-\/SMA],
  [SMD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [存储 \ hit\/M],
  [SMA], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [存储 \ hit\/M], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/IMA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [M], [命中], [命中], [发出 \ PutM \ \/MIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 to \ requestor and \ 给内存 \ \/S], [发送数据 to \ requestor \/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [MIA], [命中], [命中], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 \ to re-questor \/I], [发送数据 to \ requestor and \ 给内存 \ \/IIA], [发送数据 to \ requestor \ \/IIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x18() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [GetS], [GetM], [PutM from \ Owner], [PutM from \ Non-Owner], [Data],
  [IorS], [发送数据 to \ requestor], [发送数据 to \ requestor, set Owner \ 给请求者\/M], table.cell(fill: rgb("#d8e8dc"))[], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [M], [Clear Owner \ \/IorSD], [Set Owner to \ requestor], [Clear \ Owner\/IorSD], [-], [Write data to \ 内存\/IorSA],
  [IorSD], [停顿], [停顿], [停顿], [-], [Write data to \ 内存\/IorS],
  [IorSA], [Clear Owner \ \/IorS], [-], [Clear \ Owner\/IorS], [-], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x19() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [周期], [核 C1 (C1)], [核 C2 (C2)], [LLC\/内存], [请求 on \ Bus], [Data on \ Bus],
  [Initial], [X:I \ Y:I], [X:I \ Y:M], [X:I \ Y:M], [], [],
  [1], [X: store miss; issue \ GetM\/IMAD], [], [], [], [],
  [2], [], [], [], [X: GetM (C1)], [],
  [3], [X: process GetM (C1) \/ \ IMD], [X: process GetM (C1) \ - ignore], [X: process GetM \ (C1) - LLC miss, \ start accessing X \ from DRAM], [], [],
  [4], [], [X: store miss; issue \ GetM\/ IMAD], [], [], [],
  [5], [Y: store miss; issue \ GetM\/ IMAD], [], [], [X: GetM (C2)], [],
  [6], [X: stall on GetM (C2)], [X: process GetM (C2) \ \/ IMD], [X: process GetM \ (C2) - ignore], [Y: GetM (C1)], [],
  [7], [Y: queue GetM (C1)], [Y: process GetM (C1) \ - send data to C1\/I], [Y: process GetM \ (C1) - ignore], [], [],
  [8], [], [], [], [], [Y: data from \ C2],
  [9], [Y: write data 进缓存\/ \ IMA], [], [], [], [],
  [10], [], [], [X: LLC miss \ 完成, send \ data to C1], [], [],
  [11], [], [], [], [], [X: data from \ LLC],
  [12], [X: write data into \ cache\/M; \ 执行存储], [], [], [], [],
  [13], [X: (unstall) process \ GetM (C2) - send data \ to C2\/I], [], [], [], [],
  [14], [Y: process (in-order) \ GetM (C1)\/M ; per-form store], [], [], [], [X: data from \ C1],
  [15], [], [X: write data into \ cache\/M; 执行存储], [], [], [],
)
}

#let tbl-7x20() = {
table(
  columns: 11,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [加载], [存储], [替换], [Own-GetS], [Own-GetM], [Own-PutM], [Other-GetS], [Other-GetM], [Other-PutM], [Own Data \ 响应],
  [I], [发出 GetS \ \/ISAD], [发出 GetM \ \/IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [ISAD], [停顿], [停顿], [停顿], [-\/ISD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], [-\/ISA],
  [ISD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/ISDI], table.cell(fill: rgb("#d8e8dc"))[], [加载命中\/S],
  [ISA], [停顿], [停顿], [停顿], [加载 \ 命中\/S], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [.], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IS I \ D], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [.], table.cell(fill: rgb("#d8e8dc"))[], [加载命中\/I],
  [IMAD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/IMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [.], [-], [-\/IMA],
  [IMD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/IMDS], [-\/IMDI], table.cell(fill: rgb("#d8e8dc"))[], [存储命中\/M],
  [IMA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [存储 \ hit\/M], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [IMDI], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], [存储命中, send \ data to GetM \ requestor\/I],
  [IMDS], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/IMDSI], table.cell(fill: rgb("#d8e8dc"))[], [存储命中, send data \ to GetS requestor \ and mem\/S],
  [IMDSI], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], [存储命中, send \ data to GetS re-questor and mem\/I],
  [S], [命中], [发出 GetM\/ \ SMAD], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SMAD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/SMD], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/IMAD], table.cell(fill: rgb("#d8e8dc"))[], [-\/SMA],
  [SMD], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/SMDS], [-\/SMDI], table.cell(fill: rgb("#d8e8dc"))[], [存储命中\/M],
  [SMA], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [存储 \ hit\/M], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/IMA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SMDI], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], [存储命中, send \ data to GetM \ requestor\/I],
  [SMDS], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-\/SMDSI], table.cell(fill: rgb("#d8e8dc"))[], [存储命中, send data \ to GetS requestor \ and mem\/S],
  [SMDSI], [命中], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-], [-], table.cell(fill: rgb("#d8e8dc"))[], [存储命中, send \ data to GetS re-questor and mem\/I],
  [M], [命中], [命中], [发出 \ PutM\/ \ MIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 to \ requestor and \ 给内存\/S], [发送数据 to \ requestor\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [MIA], [命中], [命中], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send \ data to \ requestor \ \/I], [y \ 发送数据 to \ requestor and \ 给内存 \ \/IIA], [发送数据 to \ requestor\/IIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], [-], [-], [-], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x21() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [GetS], [GetM], [PutM from \ Owner], [PutM from \ Non-Owner], [Data],
  [IorS], [发送数据 to \ requestor], [向请求者发送数据, set \ Owner 给请求者\/M], table.cell(fill: rgb("#d8e8dc"))[], [-], table.cell(fill: rgb("#d8e8dc"))[],
  [M], [Clear Owner \ \/IorSD], [Set Owner 给请求者], [Clear Owner \ \/IorSD], [-], [Write data to \ 内存\/IorSA],
  [IorSD], [停顿], [停顿], [停顿], [-], [Write data to \ 内存\/IorS],
  [IorSA], [Clear Owner \ \/IorS], [-], [Clear Owner \ \/IorS], [-], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-7x22() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[状态], table.cell(fill: rgb("#d8e8dc"))[Permissions], table.cell(fill: rgb("#d8e8dc"))[Description],
  table.cell(fill: rgb("#d8e8dc"))[I], table.cell(fill: rgb("#d8e8dc"))[无], table.cell(fill: rgb("#d8e8dc"))[无效],
  [S], [Read-only], [共享],
  table.cell(fill: rgb("#d8e8dc"))[SL], table.cell(fill: rgb("#d8e8dc"))[Read-only], table.cell(fill: rgb("#d8e8dc"))[共享 local data source, but can respond with data 给请求者uests from \ processors in same node (sometimes referred to as F state, as in Intel \ QuickPath protocol (Section 8.8.4))],
  [S(S)], [Read-only], [共享],
  table.cell(fill: rgb("#d8e8dc"))[Me (E)], table.cell(fill: rgb("#d8e8dc"))[Read-write], table.cell(fill: rgb("#d8e8dc"))[独占],
  [M (M)], [Read-write], [Modifi ed],
  table.cell(fill: rgb("#d8e8dc"))[Mu], table.cell(fill: rgb("#d8e8dc"))[Read-write], table.cell(fill: rgb("#d8e8dc"))[Modifi ed \ read-write data in response to read-only request],
  [T], [Read-only], [T \ M, received GetS. T is sometimes described as being a \ read-write state, which violates the SWMR invariant since there are \ also blocks in state S. A better way to think of T is that it is like E: it \ can immediately transition to M. However, unlike E, this transition \ is not silent: a store to a block in T state immedidately transitions to \ M but (atomically) issues an invalidation message on the ring. Al-though other caches may race with this request, the T state has prior-ity, and thus is guaranteed to be ordered fi rst and thus does not need \ to wait for the invalidations to complete.],
)
}

#let tbl-8x1() = {
table(
  columns: 13,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [加载], [存储], [替换], [Fwd-GetS], [Fwd-GetM], [Inv], [Put-确认], [Data from \ Dir (ack=0)], [Data from \ Dir (ack>0)], [Data from \ Owner], [Inv-确认], [Last-Inv-确认],
  [I], [Send GetS \ to Dir\/ISD], [Send \ GetM to \ Dir\/IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [ISD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/S], [], [-\/S], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IMAD], [停顿], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], [-\/IMA], [-\/M], [ack--], table.cell(fill: rgb("#d8e8dc"))[],
  [IMA], [停顿], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [-\/M],
  [S], [命中], [Send \ GetM to \ Dir\/SMAD], [Send PutS \ to Dir\/SIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send Inv-确认 to \ Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SMAD], [命中], [停顿], [停顿], [停顿], [停顿], [q \ Send Inv-确认 to \ Req\/IMAD], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], [-\/SMA], table.cell(fill: rgb("#d8e8dc"))[], [ack--], table.cell(fill: rgb("#d8e8dc"))[],
  [SMA], [命中], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[q], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [-\/M],
  [M], [命中], [命中], [Send PutM \ +data to \ Dir\/MIA], [发送数据 \ to Req and \ Dir\/S], [发送数据 \ to Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [MIA], [停顿], [停顿], [停顿], [发送数据 \ to Req and \ Dir\/SIA], [发送数据 \ to Req\/IIA], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send Inv-确认 to \ Req\/IIA], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[q], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-8x2() = {
table(
  columns: 8,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [GetS], [GetM], [PutS-NotLast], [PutS-Last], [Put M+ \ data from \ Owner], [PutM+data \ from Non-Owner], [Data],
  [I], [发送数据 to \ Req, add Req \ to Sharers\/S], [发送数据 to \ Req, set Owner \ to Req\/M], [Send Put-确认 \ to Req], [Send Put-确认 \ to Req], table.cell(fill: rgb("#d8e8dc"))[], [Send Put-确认 \ to Req], table.cell(fill: rgb("#d8e8dc"))[],
  [S], [发送数据 to \ Req, add Req \ to Sharers], [发送数据 to \ Req, send Inv \ to Sharers, \ clear Sharers, \ set Owner to \ Req\/M], [Remove Req \ from Sharers, \ sent Put-确认 \ to Req], [Remove Req \ from Sharers, \ send Put-确认 \ to Req\/I], table.cell(fill: rgb("#d8e8dc"))[], [Remove Req \ from sharers, \ send Put-确认 \ to Req], table.cell(fill: rgb("#d8e8dc"))[],
  [M], [Send Fwd-GetS to \ Owner, add \ Req and \ Owner to \ Sharers, clear \ Owner\/SD], [Send Fwd-GetM to \ Owner, set \ Owner to Req], [Send Put-确认 \ to Req], [Send Put-确认 \ to Req], [复制数据 \ 给内存, \ clear Owner, \ send Put-确认 to Req\/I], [Send Put-确认 \ to Req], table.cell(fill: rgb("#d8e8dc"))[],
  [SD], [停顿], [停顿], [Remove Req \ from Sharers, \ send Put-确认 \ to Req], [Remove Req \ from Sharers, \ send Put-确认 \ to Req], table.cell(fill: rgb("#d8e8dc"))[], [Remove Req \ from Sharers, \ send Put-确认 \ to Req], [复制数据 to \ 内存\/S],
)
}

#let tbl-8x3() = {
table(
  columns: 14,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [加载], [存储], [替换], [Fwd-GetS], [Fwd-GetM], [Inv], [Put-确认], [独占 Data \ from Dir], [Data from Dir \ (ack=0)], [Data from Dir \ (ack>0)], [Data from \ Owner], [Inv-确认], [Last-Inv-确认],
  [I], [Sent GetS \ to Dir\/ISD], [Send \ GetM to \ Dir\/IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [ISD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/E], [-\/S], table.cell(fill: rgb("#d8e8dc"))[], [-\/S], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IMAD], [停顿], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], [-\/IMA], [-\/M], [ack--], table.cell(fill: rgb("#d8e8dc"))[],
  [IMA], [停顿], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [-\/M],
  [S], [命中], [Send \ GetM to \ Dir\/SMAD], [Send PutS \ to Dir\/SIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send Inv-确认 to \ Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SMAD], [命中], [停顿], [停顿], [停顿], [停顿], [q \ Send \ Inv-确认 \ to Req\/ \ IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], [-\/SMA], table.cell(fill: rgb("#d8e8dc"))[], [ack--], table.cell(fill: rgb("#d8e8dc"))[],
  [SMA], [命中], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [-\/M],
  [M], [命中], [命中], [Send PutM \ +data to \ Dir\/MIA], [发送数据 \ to Req and \ Dir\/S], [发送数据 \ to Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [E], [命中], [命中\/M], [Send PutE \ (no data) \ to Dir\/ \ EIA], [发送数据 \ to Req and \ Dir\/S], [发送数据 \ to Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [MIA], [停顿], [停顿], [停顿], [发送数据 \ to Req and \ Dir\/SIA], [发送数据 \ to Req\/IIA], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [EIA], [停顿], [停顿], [停顿], [发送数据 \ to Req and \ Dir\/SIA], [发送数据 \ to Req\/ \ IIA], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send Inv-确认 to \ Req\/IIA], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[q], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-8x4() = {
table(
  columns: 10,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [GetS], [GetM], [PutS-NotLast], [PutS-Last], [PutM+data \ from Owner], [PutM from \ Non-Owner], [PutE (no-data) from \ Owner], [PutE from \ Non-Owner], [Data],
  [I], [Send Ex-clusive data \ to Req, set \ Owner to \ Req\/E], [发送数据 \ to Req, set \ Owner to \ Req\/M], [Sent Put-确认 to Req], [向 Req 发送 Put-确认], table.cell(fill: rgb("#d8e8dc"))[], [向 Req 发送 Put-确认], table.cell(fill: rgb("#d8e8dc"))[], [向 Req 发送 Put-确认], table.cell(fill: rgb("#d8e8dc"))[],
  [S], [发送数据 \ to Req, \ add Req to \ Sharers], [发送数据 \ to Req, send \ Inv to Shar-ers, clear \ Sharers, set \ Owner to \ Req\/M], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], [Remove \ Req from \ Sharers, \ send Put-确认 to \ Req\/I], table.cell(fill: rgb("#d8e8dc"))[], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], table.cell(fill: rgb("#d8e8dc"))[], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], table.cell(fill: rgb("#d8e8dc"))[],
  [E], [Forward \ GetS to \ Owner, \ make \ Owner \ sharer, \ add Req \ to Shar-ers, clear \ Owner \/SD], [q \ Forward \ GetM to \ Owner, set \ Owner to \ Req\/M], [向 Req 发送 Put-确认], [向 Req 发送 Put-确认], [复制数据 \ to mem, \ send Put-确认 to Req, \ clear \ Owner\/I], [向 Req 发送 Put-确认], [向 Req 发送 Put-确认, \ clear \ Owner\/I], [向 Req 发送 Put-确认], table.cell(fill: rgb("#d8e8dc"))[],
  [M \ D], [Forward \ GetS to \ Owner, \ make \ Owner \ sharer, add \ Req to \ Sharers, \ clear Owner \ \/SD], [Forward \ GetM to \ Owner, set \ Owner to \ Req], [Sent Put-确认 to Req], [Sent Put-确认 to Req], [复制数据 \ to mem, \ send Put-确认 to Req, \ clear \ Owner\/I], [向 Req 发送 Put-确认], table.cell(fill: rgb("#d8e8dc"))[], [向 Req 发送 Put-确认], table.cell(fill: rgb("#d8e8dc"))[],
  [SD], [停顿], [停顿], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], table.cell(fill: rgb("#d8e8dc"))[], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], table.cell(fill: rgb("#d8e8dc"))[], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], [复制数据 \ to LLC\/ \ mem\/S],
)
}

#let tbl-8x5() = {
table(
  columns: 14,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [加载], [存储], [替换], [Fwd-GetS], [Fwd-GetM], [Inv], [Put-确认], [Data from Dir \ (ack=0)], [Data from Dir \ (ack>0)], [Data from \ Owner], [确认Count from \ Dir], [Inv-确认], [Last-Inv-确认],
  [I], [Sent GetS \ to Dir\/ \ ISD], [Send \ GetM to \ Dir\/IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [ISD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [停顿], table.cell(fill: rgb("#d8e8dc"))[], [-\/S], table.cell(fill: rgb("#d8e8dc"))[], [-\/S], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IMAD], [停顿], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], [-\/IMA], [-\/M], table.cell(fill: rgb("#d8e8dc"))[], [ack--], table.cell(fill: rgb("#d8e8dc"))[],
  [IMA], [停顿], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [-\/M],
  [S], [命中], [Send \ GetM \ to Dir\/ \ SMAD], [Send PutS \ to Dir\/ \ SIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send \ Inv-确认 \ to Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SMAD], [命中], [停顿], [停顿], [停顿], [停顿], [Send \ Inv-确认 \ to Req\/ \ IMAD], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], [-\/SMA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], table.cell(fill: rgb("#d8e8dc"))[],
  [SMA], [命中], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ac k--], [-\/M],
  [M], [命中], [命中], [Send \ PutM \ +data to \ Dir\/MIA], [发送数据 \ to Req\/O], [发送数据 \ to Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [MIA], [停顿], [停顿], [停顿], [发送数据 \ to Req\/ \ OIA], [发送数据 \ to Req\/IIA], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [O], [命中], [Send \ GetM \ to Dir\/ \ OMAC], [Send \ PutO \ +data to \ Dir\/OIA], [发送数据 \ to Req], [发送数据 \ to Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [OMAC], [命中], [停顿], [停顿], [发送数据 \ to Req], [发送数据 \ to Req\/ \ IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/OMA], [ack--], table.cell(fill: rgb("#d8e8dc"))[],
  [OMA], [命中], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [-\/M],
  [OIA], [停顿], [停顿], [停顿], [发送数据 \ to Req], [发送数据 \ to Req\/ \ IIA], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send \ Inv-确认 \ to Req\/ \ IIA], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-8x6() = {
table(
  columns: 10,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [GetS], [GetM from \ Owner], [GetM from \ NonOwner], [PutS-NotLast], [PutS-Last], [PutM+data \ from Owner], [PutM+data \ from \ Non-Owner], [PutO+data \ from Owner], [PutO+data \ from \ Non-Owner],
  [I], [发送数据 \ to Req, \ add Req to \ Sharer\/S], table.cell(fill: rgb("#d8e8dc"))[], [发送数据 \ to Req, set \ Owner to \ Req\/M], [向 Req 发送 Put-确认], [向 Req 发送 Put-确认], table.cell(fill: rgb("#d8e8dc"))[], [向 Req 发送 Put-确认], table.cell(fill: rgb("#d8e8dc"))[], [向 Req 发送 Put-确认],
  [S], [发送数据 \ to Req, \ add Req to \ Sharers], table.cell(fill: rgb("#d8e8dc"))[], [q \ 发送数据 \ to Req, \ send Inv to \ Sharers, set \ Owner to \ Req, clear \ Sharers\/M], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], [Remove \ Req from \ Sharers, \ send Put-确认 to \ Req\/I], table.cell(fill: rgb("#d8e8dc"))[], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], table.cell(fill: rgb("#d8e8dc"))[], [Remove \ Req from \ Sharers, \ send Put-确认 to Req],
  [O], [Forward \ GetS to \ Owner, \ add Req to \ Sharers], [Send 确认-Count to \ Req, send \ Inv to Shar-ers, clear \ Sharers\/M], [Forward \ GetM to \ Owner, \ send Inv to \ Sharers, set \ Owner to \ Req, clear \ Sharers, \ send 确认-Count to \ Req\/M], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], [Remove \ Req from \ Sharers, \ copy data to \ mem, send \ Put-确认 to \ Req, clear \ Owner\/S], [Remove \ Req from \ Sharers, \ send Put-确认 to Req], [复制数据 \ to mem, \ send Put-确认 to Req, \ clear Own-er\/S], [Remove \ Req from \ Sharers, \ send Put-确认 to Req],
  [M], [Forward \ GetS to \ Owner, \ add Req to \ Sharers\/O], table.cell(fill: rgb("#d8e8dc"))[], [Forward \ GetM to \ Owner, set \ Owner to \ Req], [Sent Put-确认 to Req], [Sent Put-确认 to Req], [复制数据 \ to mem, \ send Put-确认 to Req, \ clear Own-er\/I], [Sent Put-确认 to Req], table.cell(fill: rgb("#d8e8dc"))[], [Sent Put-确认 to Req],
)
}

#let tbl-8x7() = {
table(
  columns: 7,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [], table.cell(colspan: 4)[Inclusive Directory Caches (Section 8.6.2)], [],
  [], [Directory \ Cache Backed \ by DRAM \ Directory \ (Section 8.6.1)], table.cell(colspan: 2)[Inclusive Directory Cache \ Embedded in Inclusive LLC \ (Section 8.6.2)], table.cell(colspan: 2)[Standalone Inclusive Directory \ Cache (Section 8.6.2)], [Null \ Directory \ Cache \ (Section 8.6.3)],
  [], [], [No Recalls], [With Recalls], [No Recalls], [With Recalls], [],
  [Directory \ location], [DRAM], table.cell(colspan: 2)[LLC], table.cell(colspan: 2)[LLC], [无],
  [Uses DRAM], [Yes], table.cell(colspan: 2)[No], table.cell(colspan: 2)[No], [No],
  [Miss at direc-tory implies], [Must access \ DRAM], table.cell(colspan: 2)[Block must be I], table.cell(colspan: 2)[Block must be I], [Block could be \ in any state→ \ must broadcast],
  [Inclusion \ requirements], [无], table.cell(colspan: 2)[LLC includes L1s], table.cell(colspan: 2)[Directory cache includes L1s], [无],
  [Implementation \ costs], [DRAM plus \ separate on-chip cache], [Larger LLC \ blocks; highly \ associative LLC], [Larger LLC \ blocks], [Highly associa-tive storage for \ redundant tags], [Storage for \ redundant tags], [无],
  [替换 \ notifi cation], [无], [无], [Desirable], [Required], [Desirable], [无],
)
}

#let tbl-8x8() = {
table(
  columns: 13,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [加载], [存储], [替换], [Fwd-GetS], [Fwd-GetM], [Inv], [Put-确认], [Data from \ Dir (ack=0)], [Data from \ Dir (ack>0)], [Data from \ Owner], [Inv-确认], [Last-Inv-确认],
  [I], [Send \ GetS to \ Dir\/ISD], [Send \ GetM to \ Dir\/IMAD], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [ISD], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send Inv-确认 to Req \ \/ISDI], table.cell(fill: rgb("#d8e8dc"))[], [-\/S], table.cell(fill: rgb("#d8e8dc"))[], [-\/S], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IS I \ D], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IMAD], [停顿], [停顿], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], [-\/IMA], [-\/M], [ack--], table.cell(fill: rgb("#d8e8dc"))[],
  [IMA], [停顿], [停顿D], [停顿], [-\/IMAS], [-\/IMAI], [], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [-\/M],
  [IMAS], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send \ Inv-确认 \ to Req\/ \ IMASI], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [Send \ data to \ Req and \ Dir\/S],
  [IMASI], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [Send \ data to \ Req and \ Dir\/I],
  [IMAI], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [Send \ data to \ Req\/I],
  [S], [命中], [Send \ GetM \ to Dir\/ \ SMAD], [Send PutS \ to Dir \ \/SIA], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send Inv-确认 to \ Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SMAD], [命中], [停顿], [停顿], [停顿], [停顿], [Send Inv-确认 to Req\/ \ IMAD], table.cell(fill: rgb("#d8e8dc"))[], [-\/M], [-\/SMA], table.cell(fill: rgb("#d8e8dc"))[], [ack--], table.cell(fill: rgb("#d8e8dc"))[],
  [SMA], [命中], [停顿], [停顿], [-\/SMAS], [-\/SMAI], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [-\/M],
  [SMAS], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send \ Inv-确认 \ to Req\/ \ SMASI], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [Send \ data to \ Req and \ Dir\/S],
  [SMASI], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [Send \ data to \ Req and \ Dir\/I],
  [SMAI], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [ack--], [Send \ data to \ Req\/I],
  [M], [命中], [命中], [Send \ PutM \ +data to \ Dir\/MIA], [发送数据 \ to Req and \ Dir\/S], [发送数据 \ to Req\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [MIA], [停顿], [停顿], [停顿], [发送数据 \ to Req and \ Dir\/SIA], [发送数据 \ to Req\/IIA], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [SIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [Send Inv-确认 to Req\/ \ IIA], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [IIA], [停顿], [停顿], [停顿], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], [-\/I], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-8x9() = {
table(
  columns: 8,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  [], [GetS], [GetM from \ Owner], [PutS-NotLast], [PutS-Last], [PutM+data \ from Owner], [PutM+data \ from \ Non-Owner], [Data],
  [I], [发送数据 to \ Req, add Req to \ Sharer\/S], [发送数据 to \ Req, set Owner \ to Req\/M], [Send Put-确认 \ to Req], [Send Put-确认 \ to Req], table.cell(fill: rgb("#d8e8dc"))[], [Send Put-确认 \ to Req], table.cell(fill: rgb("#d8e8dc"))[],
  [S], [发送数据 to \ Req, add Req to \ Sharers], [q \ 发送数据 to \ Req, set Owner \ to Req, send Inv \ to Sharers, clear \ Sharers\/M], [Send Put-确认 \ to Req, remove \ Req from \ Sharers], [Send Put-确认 \ to Req, remove \ Req from Shar-ers\/I], table.cell(fill: rgb("#d8e8dc"))[], [Remove Req \ from Sharers, \ send Put-确认 \ to Req], table.cell(fill: rgb("#d8e8dc"))[],
  [M], [Forward GetS \ to Owner, add \ Req to Sharers, \ clear Owner\/SD], [Forward GetM \ to Owner, set \ Owner to Req], [Send Put-确认 \ to Req], [Send Put-确认 \ to Req], [复制数据 \ 给内存, \ send Put-确认 \ to Req, clear \ Owner\/I], [Send Put-确认 \ to Req], table.cell(fill: rgb("#d8e8dc"))[],
  [SD], [停顿], [停顿], [Sent Put-确认 \ to Req, remove \ Req from \ Sharers], [Sent Put-确认 \ to Req, remove \ Req from \ Sharers], table.cell(fill: rgb("#d8e8dc"))[], [Remove Req \ from Sharers, \ send Put-确认 \ to Req], [复制数据 to \ 内存\/S],
)
}

#let tbl-9x1() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[周期], table.cell(fill: rgb("#d8e8dc"))[Event (all for block B)], table.cell(fill: rgb("#d8e8dc"))[核 C1’s 状态 for B],
  table.cell(fill: rgb("#d8e8dc"))[0], table.cell(fill: rgb("#d8e8dc"))[Initial state], table.cell(fill: rgb("#d8e8dc"))[I],
  [1], [加载 request, issue GetS to bus], [ISAD],
  table.cell(fill: rgb("#d8e8dc"))[2], table.cell(fill: rgb("#d8e8dc"))[Observe Own-GetS on bus], table.cell(fill: rgb("#d8e8dc"))[ISD],
  [3], [Observe Other-GetM on bus], [ISDI],
  table.cell(fill: rgb("#d8e8dc"))[4], table.cell(fill: rgb("#d8e8dc"))[Receive data for Own-GetS], table.cell(fill: rgb("#d8e8dc"))[I],
  [5], [Re-issue GetS to bus], [ISAD],
  table.cell(fill: rgb("#d8e8dc"))[6], table.cell(fill: rgb("#d8e8dc"))[Observe Own-GetS on bus], table.cell(fill: rgb("#d8e8dc"))[ISD],
  [7], [Observe Other-GetM on bus], [ISDI],
  table.cell(fill: rgb("#d8e8dc"))[8], table.cell(fill: rgb("#d8e8dc"))[Receive data for Own-GetS], table.cell(fill: rgb("#d8e8dc"))[I],
  [9], [Etc. (never completing the load)], [],
)
}

#let tbl-9x2() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[Core C0 \ A = B = 0 initially \ 存储 A = 1 \ 存储 B = 1], table.cell(fill: rgb("#d8e8dc"))[核 C1 \ Prefetch A (prefetch for read-only access) \ 加载 r1 = B \ 加载 r2 = A],
  table.cell(fill: rgb("#d8e8dc"))[0], table.cell(fill: rgb("#d8e8dc"))[A:M\[0\] \ B:M\[0\]], table.cell(fill: rgb("#d8e8dc"))[A:I \ B:I],
  [1], [], [A: prefetchS miss, issue GetS\/ISD],
  table.cell(fill: rgb("#d8e8dc"))[2], table.cell(fill: rgb("#d8e8dc"))[A: Receive Fwd-GetS, send Data\[0\]\/S], table.cell(fill: rgb("#d8e8dc"))[],
  [3], [A: store miss; issue GetM\/SMAD], [],
  table.cell(fill: rgb("#d8e8dc"))[4], table.cell(fill: rgb("#d8e8dc"))[A: receive Data\[0\](ack=1)\/SMA], table.cell(fill: rgb("#d8e8dc"))[A: receive Inv, send Inv-确认\/ISDI],
  [5], [A: receive Inv-确认, 执行存储\/M\[1\]], [],
  table.cell(fill: rgb("#d8e8dc"))[6], table.cell(fill: rgb("#d8e8dc"))[B: 存储命中\/M\[1\]], table.cell(fill: rgb("#d8e8dc"))[],
  [7], [], [B: load miss, issue GetS\/ISD],
  table.cell(fill: rgb("#d8e8dc"))[8], table.cell(fill: rgb("#d8e8dc"))[B: receive Fwd-GetS, send Data\[1\]\/S\[1\]], table.cell(fill: rgb("#d8e8dc"))[],
  [9], [], [B: receive Data\[1\], 执行加载 r1=1\/S\[1\]],
  table.cell(fill: rgb("#d8e8dc"))[10], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[A: load miss, stall\/ISDI],
  [11], [], [A: receive Data\[0\], 执行加载 r2=0\/I],
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(colspan: 2, fill: rgb("#d8e8dc"))[核 C1 observes A = 0 and B = 1, eff ectively reordering the loads.],
)
}

#let tbl-10x1() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[线程 T1], table.cell(fill: rgb("#d8e8dc"))[线程 T2], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[St1: St data = NEW; \ FENCE; \ St2: St flag = SET;], table.cell(fill: rgb("#d8e8dc"))[Ld1: Ld r1 = flag; \ B1: if (r1 ≠ SET) goto Ld1; \ FENCE; \ Ld2: Ld r2 = data;], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时 data 与 flag 为 0. \ r2 能为 0 吗？],
)
}

#let tbl-10x2() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[线程 T1], table.cell(fill: rgb("#d8e8dc"))[线程 T2], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[St1: St.GPU data = NEW; \ FENCE; \ St2: St.GPU flag = SET;], table.cell(fill: rgb("#d8e8dc"))[Ld1: Ld.GPU r1 = flag; \ B1: if (r1 ≠ SET) goto Ld1; \ FENCE; \ Ld2: Ld.GPU r2 = data;], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时 data 与 flag 为 0. \ r2 能为 0 吗？],
)
}

#let tbl-10x3() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[线程 T1], table.cell(fill: rgb("#d8e8dc"))[线程 T2], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[St1: St data1 = NEW; \ St2: St data2 = NEW; \ FENCE; \ St3: St flag = SET;], table.cell(fill: rgb("#d8e8dc"))[Ld1: Ld r1 = flag; \ B1: if (r1 ≠ SET) goto Ld1; \ FENCE; \ Ld2: Ld r2 = data2;], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时所有变量为 0。 \ r2 能为 0 吗？],
)
}

#let tbl-10x4() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(colspan: 4)[\/\* T1 and T2 (belonging to diff erent CTAs) are mapped to SM1 and SM2, respectively. \ flag = 0 (lease = 35), data1 = 0 (lease = 30) and data2 = 0 (lease = 20) are cached in L1 of SM2 \*\/],
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[SM1], table.cell(fill: rgb("#d8e8dc"))[SM2], table.cell(fill: rgb("#d8e8dc"))[L2],
  [1], [St1 发出写请求], [], [],
  table.cell(fill: rgb("#d8e8dc"))[6], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[write for data1 停顿直到 \ lease for data1 (30)],
  [31], [], [], [data1 = NEW written; 确认 \ sent to SM1],
  table.cell(fill: rgb("#d8e8dc"))[36], table.cell(fill: rgb("#d8e8dc"))[St1 完成], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [37], [St2 发出写请求], [], [],
  table.cell(fill: rgb("#d8e8dc"))[42], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[data2 = NEW written with-out stalling since current \ time>lease for data2 (20); \ 向 SM1 发送 确认],
  [47], [St2 完成], [], [],
  table.cell(fill: rgb("#d8e8dc"))[48], table.cell(fill: rgb("#d8e8dc"))[St3 发出写请求], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [50], [], [L1 中 flag 的租约 (35) has \ expired, so Ld1 发出读请求 \ request], [],
  table.cell(fill: rgb("#d8e8dc"))[53], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[flag = SET written with-out stalling since current \ time>lease for flag (35); 确认 \ sent to SM1],
  [55], [], [], [flag = SET read; get new \ lease; sent to L1 of SM2],
  table.cell(fill: rgb("#d8e8dc"))[58], table.cell(fill: rgb("#d8e8dc"))[St3 完成], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [60], [], [Ld1 完成], [],
  table.cell(fill: rgb("#d8e8dc"))[61], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[L1 中 data2 的租约 (20) has \ expired, Ld2 发出读请求 re-quest], table.cell(fill: rgb("#d8e8dc"))[],
  [66], [], [], [data2 = NEW read; gets new \ lease; sent to L1 of SM2],
  table.cell(fill: rgb("#d8e8dc"))[71], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Ld2 完成], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-10x5() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[加载], table.cell(fill: rgb("#d8e8dc"))[存储], table.cell(fill: rgb("#d8e8dc"))[Eviction \ \/Expiry],
  [I], [send GetV(t) to L2 \ rec. Data from L2 \ \/V], [send Write to L2 \ rec. Write-确认 from L2], table.cell(fill: rgb("#d8e8dc"))[],
  [V], [读命中], [send WriteV(t) to L2 \ rec. Write-确认 from L2], [-\/I],
)
}

#let tbl-10x6() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[GetV(t)], table.cell(fill: rgb("#d8e8dc"))[Write], table.cell(fill: rgb("#d8e8dc"))[WriteV(t)], table.cell(fill: rgb("#d8e8dc"))[L2: Eviction], table.cell(fill: rgb("#d8e8dc"))[L2: \ Expiry],
  [I], [send Fetch to Mem \ rec. Data from Mem \ send Data to L1 \ TS←t \ \/P], [send Fetch to Mem \ rec. Data from Mem \ write \ send Write-确认 to L1 \ \/Exp], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [P], [send Data to L1 \ TS←max(TS,t) \ \/S], [stall (until expiry)], [if(t = TS) \ write \ send Write-确认 to L1 \ else \ stall (until expiry)], [stall \ (until expiry)], [\/Exp],
  [S], [send Data to L1 \ TS←max(TS,t)], [stall (until expiry)], [stall \ (until expiry)], [stall \ (until expiry)], [\/Exp],
  [Exp], [send Data to L1 \ TS←t \ \/P], [write \ send Write-确认 to L1], [write \ send Write-确认 to L1], [if(dirty) \ send Write-back to Mem \ rec. 确认 from Mem \ \/I], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-10x7() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(colspan: 4)[\/\* T1 and T2 (belonging to diff erent CTAs) are mapped to SM1 and SM2, respectively. \ flag = 0 (lease = 35), data1 = 0 (lease = 30), and data2 = 0 (lease = 20) are cached in L1 of SM2 \*\/],
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[SM1], table.cell(fill: rgb("#d8e8dc"))[SM2], table.cell(fill: rgb("#d8e8dc"))[L2],
  [1], [St1 发出写请求], [], [],
  table.cell(fill: rgb("#d8e8dc"))[6], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[data1=NEW written although \ current time \< lease for data1 \ (30); 向 SM1 发送 确认 with \ GWCT=30],
  [11], [St1 完成, stall-time \ ←30], [], [],
  table.cell(fill: rgb("#d8e8dc"))[12], table.cell(fill: rgb("#d8e8dc"))[St2 发出写请求], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [17], [], [], [data2=NEW written although \ current time \< lease for data2 \ (20); 向 SM1 发送 确认 with \ GWCT=20],
  table.cell(fill: rgb("#d8e8dc"))[22], table.cell(fill: rgb("#d8e8dc"))[St2 完成; GWCT \ (20)\< stall-time(30), so \ stall-time unchanged], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [23], [FENCE stalls thread \ until stall-time (30)], [], [],
  table.cell(fill: rgb("#d8e8dc"))[31], table.cell(fill: rgb("#d8e8dc"))[St3 发出写请求], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [36], [], [], [flag=SET written since current \ time > lease for flag (35); 确认 \ sent to SM1],
  table.cell(fill: rgb("#d8e8dc"))[40], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[L1 中 flag 的租约 (35) has ex-pired, so Ld1 发出读请求 re-quest], table.cell(fill: rgb("#d8e8dc"))[],
  [41], [St3 完成], [], [],
  table.cell(fill: rgb("#d8e8dc"))[45], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[flag=SET read; gets new lease; \ sent to L1 of SM2],
  [50], [], [Ld1 完成], [],
  table.cell(fill: rgb("#d8e8dc"))[51], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[L1 中 data2 的租约 (20) has \ expired so Ld1 发出读请求 \ request], table.cell(fill: rgb("#d8e8dc"))[],
  [56], [], [], [data2=NEW read; gets new \ lease; sent to L1 of SM2],
  table.cell(fill: rgb("#d8e8dc"))[57], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Ld2 完成], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-10x8() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[加载], table.cell(fill: rgb("#d8e8dc"))[存储], table.cell(fill: rgb("#d8e8dc"))[Eviction\/ \ Expiry],
  [I], [send GetV(t) to L2 \ rec. Data from L2 \ \/V], [send Write to L2 \ rec. Write-确认+GWCT from L2 \ stall-time←max(stall-time,GWCT)], table.cell(fill: rgb("#d8e8dc"))[],
  [V], [读命中], [send WriteV(t) to L2 \ rec. Write-确认+GWCT from L2 \ stall-time←max(stall-time,GWCT)], [-\/I],
)
}

#let tbl-10x9() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[GetV(t)], table.cell(fill: rgb("#d8e8dc"))[Write], table.cell(fill: rgb("#d8e8dc"))[WriteV(t)], table.cell(fill: rgb("#d8e8dc"))[L2: Eviction], table.cell(fill: rgb("#d8e8dc"))[L2: \ Expiry],
  [I], [send Fetch to Mem \ rec. Data from Mem \ send Data to L1 \ TS←t \ \/P], [send Fetch to Mem \ rec. Data from Mem Write \ send Write-确认 to L1 \ \/Exp], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [P], [send Data to L1 \ TS←max(TS,t) \ \/S], [stall \ write \ send Write-确认+GWCT to L1], [if(t = TS) \ write \ send Write-确认 to L1 \ else \ stall (until expiry)], [stall \ (until expiry)], [\/Exp],
  [S], [send Data to L1 \ TS←max(TS,t)], [stall \ write \ send Write-确认+GWCT to L1], [stall \ write \ send Write-确认+GWCT to L1], [stall \ (until expiry)], [\/Exp],
  [Exp], [send Data to L1 \ TS←t \ \/P], [write \ send Write-确认 to L1], [write \ send Write-确认 to L1], [if(dirty) \ send Write-back to Mem \ rec. 确认 from Mem \ \/I], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-10x10() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[线程 T1], table.cell(fill: rgb("#d8e8dc"))[线程 T2], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[St1: St data1 = NEW; \ St2: Rel St flag = SET;], table.cell(fill: rgb("#d8e8dc"))[Ld1: Acq Ld r1 = flag; \ B1: if (r1 ≠ SET) goto Ld1; \ Ld2: Ld r2 = data1], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时所有变量为 0。 \ r2 能为 0 吗？],
)
}

#let tbl-10x11() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[线程 T1], table.cell(fill: rgb("#d8e8dc"))[线程 T2], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[St1: St data1 = NEW; \ St2: GPU Rel St flag = SET;], table.cell(fill: rgb("#d8e8dc"))[Ld1: CTA Acq Ld r1 = flag; \ B1: if (r1 ≠ SET) goto Ld1; \ Ld2: Ld r2 = data1], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时所有变量为 0。 \ r2 能为 0 吗？ (could be 0, if \ T1 and T2 are from diff erent \ CTAs)],
)
}

#let tbl-10x12() = {
table(
  columns: 6,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[加载\/ \ Acq.scope = CTA], table.cell(fill: rgb("#d8e8dc"))[存储\/ \ Rel.scope = CTA], table.cell(fill: rgb("#d8e8dc"))[Acq.scope = GPU\/ \ Acq (no scope)], table.cell(fill: rgb("#d8e8dc"))[Rel.scope = GPU\/ \ Rel (no scope)], table.cell(fill: rgb("#d8e8dc"))[L1: \ Eviction],
  [I], [send GetV to L2 \ rec. Data from L2 \ read\/V], [send GetV to L2 \ rec. Data from L2 \ write\/V], [send GetV to L2 \ rec. Data from L2 \ read\/V \ forall dirty blocks \ send Write-back to L2 \ rec. 确认 from L2 \ forall other valid blocks \ 无效ate], [forall dirty blocks \ send Write-back to L2 \ rec. 确认 \ send GetV to L2 \ rec. Data from L2 \ write\/V \ send Write-back to L2 \ rec. 确认], table.cell(fill: rgb("#d8e8dc"))[],
  [V], [读命中], [写命中], [send GetV to L2 \ rec. Data from L2 \ read \ forall dirty blocks \ send Write-back to L2 \ rec. 确认 from L2 \ forall other valid blocks \ 无效ate], [forall dirty blocks \ send Write-back to L2 \ rec. 确认 \ 写命中 \ send Write-back to L2 \ rec. 确认], [if(dirty) \ send Write-back to L2 \ rec. 确认 from L2 \ \/I],
)
}

#let tbl-10x13() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[GetV], table.cell(fill: rgb("#d8e8dc"))[Write-back], table.cell(fill: rgb("#d8e8dc"))[L2: \ Eviction],
  [I], [send Fetch to Mem \ rec. Data from Mem \ send Data to L1 \ \/V], [allocate block \ write \ send 确认 to L1 \ \/V], table.cell(fill: rgb("#d8e8dc"))[],
  [V], [send Data to L1], [write \ send 确认 to L1], [if(dirty) \ send Write-back to Mem \ rec. 确认 from Mem \ \/I],
)
}

#let tbl-10x14() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(colspan: 4)[\/\* T1 and T2 (belonging to diff erent CTAs) are mapped to SM1 and SM2, respectively. \ flag = 0 and data1 = 0 are cached in L1s of both SM1 and SM2 \*\/],
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[SM1\/L1], table.cell(fill: rgb("#d8e8dc"))[SM2\/L1], table.cell(fill: rgb("#d8e8dc"))[L2],
  [t1], [St1 writes data1=NEW \ and 完成], [], [],
  table.cell(fill: rgb("#d8e8dc"))[t2], table.cell(fill: rgb("#d8e8dc"))[Rel St2 issues Write-back of data1], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [t3], [], [], [data1=NEW written and 确认 \ sent back to L1 of SM1],
  table.cell(fill: rgb("#d8e8dc"))[t4], table.cell(fill: rgb("#d8e8dc"))[确认 received; flag=SET \ written and its Write-back initiated], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [t5], [], [], [flag=SET written and 确认 sent \ back to L1 of SM1],
  table.cell(fill: rgb("#d8e8dc"))[t6], table.cell(fill: rgb("#d8e8dc"))[Rel St2 完成], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [t7], [], [Acq Ld1 发出读请求 for flag], [],
  table.cell(fill: rgb("#d8e8dc"))[t8], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[flag=SET read and sent to L1 \ of SM2],
  [t9], [], [value received; data1 self-invali-dated; Acq Ld1 完成], [],
  table.cell(fill: rgb("#d8e8dc"))[t10], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Ld2 发出读请求 for data1], table.cell(fill: rgb("#d8e8dc"))[],
  [t11], [], [], [data1=NE W read and sent to \ L1 of SM2],
  table.cell(fill: rgb("#d8e8dc"))[t12], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Ld2 完成], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-10x15() = {
table(
  columns: 7,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[加载\/ \ Acq.scope = CTA], table.cell(fill: rgb("#d8e8dc"))[存储\/ \ Rel.scope = CTA], table.cell(fill: rgb("#d8e8dc"))[Acq.scope = GPU\/ \ Acq (no scope)], table.cell(fill: rgb("#d8e8dc"))[Rel.scope = GPU\/ \ Rel (no scope)], table.cell(fill: rgb("#d8e8dc"))[L1: \ Eviction], table.cell(fill: rgb("#d8e8dc"))[From L2: \ Req-Write-back],
  [I], [send GetV to L2 \ rec. Data from L2 \ read\/V], [send GetO to L2 \ rec. Data from L2 \ write\/O], [send GetV to L2 \ rec. Data from L2 \ read\/V \ forall other valid non-O blocks \ 无效ate], [send GetO to L2 \ rec. Data from L2 \ write\/O], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [V], [读命中], [send GetO to L2 \ rec. Data from L2 \ write\/O], [send GetV to L2 \ rec. Data from L2 \ read \ forall other valid non-O blocks \ 无效ate], [send GetO to L2 \ rec. Data from L2 \ write\/O], [\/I], table.cell(fill: rgb("#d8e8dc"))[],
  [O], [读命中], [写命中], [读命中], [写命中], [send Write-back to L2 \ rec. 确认 from L2\/I], [send Data to L2\/V],
)
}

#let tbl-10x16() = {
table(
  columns: 5,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[GetV], table.cell(fill: rgb("#d8e8dc"))[GetO], table.cell(fill: rgb("#d8e8dc"))[Write-back], table.cell(fill: rgb("#d8e8dc"))[L2: Eviction],
  [I], [send Fetch to Mem \ rec. Data from Mem \ send Data to L1 \ \/V], [send Fetch to Mem \ rec. Data from Mem \ send Data to L1 \ set owner\/O], [allocate block \ write \ send 确认 to L1\/V], table.cell(fill: rgb("#d8e8dc"))[],
  [V], [send Data to L1], [send Data to L1 \ set owner\/O], [write \ send 确认 to L1], [\/I],
  [O], [send Req-Write-back to L1 (owner) \ rec. Data from L1 (owner) \ write\/V \ send Data to L1 (requestor)], [send Req-Write-back to L1 (owner) \ rec. Data from L1 (owner) \ send Data to L1 (requestor) \ update owner\/O], [write \ send 确认 to L1\/V], [send Req-Write-back to L1 (owner) \ rec. Data from L1 (owner) \ send Write-back to Mem \ rec. 确认 from Mem \ \/I],
)
}

#let tbl-10x17() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(colspan: 4)[\/\* T1 and T2 (belonging to diff erent CTAs) are mapped to SM1 and SM2, respectively. \ flag = 0 and data1 = 0 are cached in L1s of both SM1 and SM2 \*\/],
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[SM1\/L1], table.cell(fill: rgb("#d8e8dc"))[SM2\/L1], table.cell(fill: rgb("#d8e8dc"))[L2],
  [t1], [St1 writes data1=NEW \ and 完成], [], [],
  table.cell(fill: rgb("#d8e8dc"))[t2], table.cell(fill: rgb("#d8e8dc"))[Rel St2 issues ownership \ request for flag], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [t3], [], [], [ownership for flag obtained; \ and sent to SM1],
  table.cell(fill: rgb("#d8e8dc"))[t4], table.cell(fill: rgb("#d8e8dc"))[ownership received; \ flag=SET written and St2 \ 完成], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [t5], [], [Acq Ld1 发出读请求 for flag], [],
  table.cell(fill: rgb("#d8e8dc"))[t6], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[write-back request for flag \ issued to L1 of SM1 (since it \ owns flag)],
  [t7], [(before responding with \ flag) write-back of data1 \ initiated], [], [],
  table.cell(fill: rgb("#d8e8dc"))[t8], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[data1=NEW written and 确认 \ sent to L1 of SM1],
  [t9], [确认 received; flag=SET \ sent to L2], [], [],
  table.cell(fill: rgb("#d8e8dc"))[t10], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[flag value written and sent to \ L1 of SM2],
  [t11], [], [Acq Ld1 完成], [],
  table.cell(fill: rgb("#d8e8dc"))[t12], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Ld2 发出读请求 for data1], table.cell(fill: rgb("#d8e8dc"))[],
  [t13], [], [], [data1=NEW read; sent to L1 \ of SM2],
  table.cell(fill: rgb("#d8e8dc"))[t14], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Ld2 完成], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-10x18() = {
table(
  columns: 4,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(colspan: 4)[\/\* Both T1 and T2, belonging to the same CTAs, are mapped to SM1. \ flag = 0 and data1 = 0 are cached in SM1’s L1. \*\/],
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[T1 (SM1\/L1)], table.cell(fill: rgb("#d8e8dc"))[T2 (SM1\/L1)], table.cell(fill: rgb("#d8e8dc"))[L2],
  [t1], [St1 writes data1=NEW \ and 完成], [], [],
  table.cell(fill: rgb("#d8e8dc"))[t2], table.cell(fill: rgb("#d8e8dc"))[Rel St2 issues ownership \ request], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [t3], [], [], [ownership for flag obtained \ and sent to SM1],
  table.cell(fill: rgb("#d8e8dc"))[t4], table.cell(fill: rgb("#d8e8dc"))[ownership received; \ flag=SET written and St2 \ 完成], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [t5], [], [Acq Ld1 reads flag=SET from \ L1 and 完成], [],
  table.cell(fill: rgb("#d8e8dc"))[t6], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Ld2 reads data1=NEW from \ L1 and 完成], table.cell(fill: rgb("#d8e8dc"))[],
)
}

#let tbl-10x19() = {
table(
  columns: 7,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[加载\/ \ Acq.scope = CTA], table.cell(fill: rgb("#d8e8dc"))[存储\/ \ Rel.scope = CTA], table.cell(fill: rgb("#d8e8dc"))[Acq.scope = GPU\/ \ Acq (no scope)], table.cell(fill: rgb("#d8e8dc"))[Rel.scope = GPU\/ \ Rel (no scope)], table.cell(fill: rgb("#d8e8dc"))[L1: \ Eviction], table.cell(fill: rgb("#d8e8dc"))[From L2: \ Req-Write-back],
  [I], [send GetV to L2 \ rec. Data from L2 \ read\/V], [send GetV to L2 \ rec. Data from L2 \ write\/V], [send GetV to L2 \ rec. Data from L2 \ read\/V \ forall dirty non-O blocks \ send Write-back to L2 \ rec. 确认 from L2 \ forall other valid non-O blocks \ 无效ate], [send GetO to L2 \ rec. Data from L2 \ write\/O], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[],
  [V], [读命中], [写命中], [send GetV to L2 \ rec. Data from L2 \ read \ forall dirty non-O blocks \ send Write-back to L2 \ rec. 确认 from L2 \ forall other valid non-O blocks \ 无效ate], [send GetO to L2 \ rec. Data from L2 \ write\/O], [if(dirty) \ send Write-back to L2 \ rec. 确认 from L2 \ \/I], table.cell(fill: rgb("#d8e8dc"))[],
  [O], [读命中], [写命中], [读命中], [写命中], [for all other dirty non-O blocks \ send Write-back to L2 \ rec. 确认 from L2\/V \ send Write-back to L2 \ rec. 确认 from L2\/I], [for all other dirty non-O blocks \ send Write-back to L2 \ rec. 确认 from L2\/V \ send Data to L2\/V],
)
}

#let tbl-10x20() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[线程 T1（SC）], table.cell(fill: rgb("#d8e8dc"))[线程 T2（TSO）], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[St1: St1 flag1 = NEW; \ Ld1: Ld1 r1 = flag2;], table.cell(fill: rgb("#d8e8dc"))[St2: St flag2 = NEW; \  \ Ld2: Ld r2 = flag1;], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时所有变量为 0。 \ \/\/ r1 与 r2 都能读到 0 吗？ \ \/\/ 是！],
)
}

#let tbl-10x21() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[线程 T1（SC）], table.cell(fill: rgb("#d8e8dc"))[线程 T2（TSO）], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[St1: St flag1 = NEW; \ Ld1: Ld r1 = flag2;], table.cell(fill: rgb("#d8e8dc"))[St2: St flag2 = NEW; \  \ FENCE \ Ld2: Ld r2 = flag1;], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时所有变量为 0。 \ \/\/ r1 与 r2 都能读到 0 吗？ \ \/\/ 否！],
)
}

#let tbl-10x22() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[线程 T1（CPU）], table.cell(fill: rgb("#d8e8dc"))[线程 T2（GPU）], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[St1: St data1 = NEW; \ St2: St flag = SET;], table.cell(fill: rgb("#d8e8dc"))[Ld1: Acq Ld r1 = flag; \ B1: if(r1 ≠ SET) goto Ld1; \ Ld2: Ld r2 = data1], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时所有变量为 0。 \ r2 能为 0 吗？],
)
}

#let tbl-10x23() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[线程 T1（GPU）], table.cell(fill: rgb("#d8e8dc"))[线程 T2（CPU）], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[St1: St data1 = NEW; \ St2: Rel St flag = SET;], table.cell(fill: rgb("#d8e8dc"))[Ld1: Ld r1 = flag; \ B1: if(r1 ≠ SET) goto Ld1; \ Ld2: Ld r2 = data1], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时所有变量为 0。 \ r2 能为 0 吗？],
)
}

#let tbl-11x1() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[核 C1], table.cell(fill: rgb("#d8e8dc"))[核 C2], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[S1: St data = NEW; \ S2: St flag = SET;], table.cell(fill: rgb("#d8e8dc"))[L1: Ld r1 = flag; \ B1: if(r1 ≠ SET) goto L1; \ L2: Ld r2 = data;], table.cell(fill: rgb("#d8e8dc"))[\/\/ 初始时 data 与 flag 为 0. \ L1, B1 may repeat many times.],
)
}

#let tbl-11x2() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[时间], table.cell(fill: rgb("#d8e8dc"))[核 C1], table.cell(fill: rgb("#d8e8dc"))[核 C2],
  table.cell(fill: rgb("#d8e8dc"))[t0], table.cell(fill: rgb("#d8e8dc"))[Write-request (X,1)], table.cell(fill: rgb("#d8e8dc"))[],
  [t1], [Write-return (X,1)→ok], [],
  table.cell(fill: rgb("#d8e8dc"))[t2], table.cell(fill: rgb("#d8e8dc"))[], table.cell(fill: rgb("#d8e8dc"))[Read-request (X)],
  [t3], [], [Read-return (X)→0],
)
}

#let tbl-11x3() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[核 C1], table.cell(fill: rgb("#d8e8dc"))[核 C2], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[S1: St data = NEW; \ S2: St flag = SET;], table.cell(fill: rgb("#d8e8dc"))[L1: Ld r1 = flag; \ L2: Ld r2 = data;], table.cell(fill: rgb("#d8e8dc"))[L1 读到 SET \ L2 能读到初值 0 吗？],
)
}

#let tbl-11x4() = {
table(
  columns: 3,
  align: center,
  stroke: 0.4pt + luma(130),
  inset: 2.6pt,
  table.cell(fill: rgb("#d8e8dc"))[核 C1], table.cell(fill: rgb("#d8e8dc"))[核 C2], table.cell(fill: rgb("#d8e8dc"))[说明],
  table.cell(fill: rgb("#d8e8dc"))[S1: x = NEW;], table.cell(fill: rgb("#d8e8dc"))[L1: r1 = x;], table.cell(fill: rgb("#d8e8dc"))[\/\/ Initially x = 0],
  [], [L2: r2 = x], [],
)
}
