#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(44, "计算机体系结构", "Computer architecture")

关于计算机体系结构可以说很多。但在并行编程语境中，我们主要关心：

- 有多少联网节点，网络是否有需要注意的结构？
- 在计算节点上，有多少 socket（或其他 NUMA 域）？
- 每个 socket 有多少核心和超线程？缓存是否共享？

== 发现工具

发现并行机器结构的简单方法是使用专门为此编写的工具。

=== Intel cpuinfo

Intel 编译器套件附带工具 `cpuinfo`，报告所运行节点的结构。它报告 package 数量，即 socket、核心和线程数。

=== hwloc

开源包 `hwloc` 做类似 cpuinfo 的报告，但已移植到许多平台。此外它可以生成体系结构的 ASCII 和 PDF 图形渲染。
