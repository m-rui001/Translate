#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(55, "缩写词表", "List of acronyms")

#let acr(a, zh, en) = [*#a* #zh （#en）]

#columns(2, gutter: 1.4em)[
#set par(first-line-indent: 0pt, justify: false, leading: 0.72em, spacing: 0.55em)
#set text(size: 8.6pt)
#acr("ABI", "应用程序二进制接口", "Application Binary Interface") \
#acr("ADL", "实参依赖查找", "Argument-Dependent Lookup") \
#acr("AMG", "代数多重网格", "Algebraic MultiGrid") \
#acr("AMR", "自适应网格细化", "Adaptive Mesh Refinement") \
#acr("AOS", "结构数组", "Array-Of-Structures") \
#acr("API", "应用程序编程接口", "Application Programmer Interface") \
#acr("AVX", "高级向量扩展", "Advanced Vector Extensions") \
#acr("BCD", "二进码十进数", "Binary Coded Decimal") \
#acr("BEM", "边界元方法", "Boundary Element Method") \
#acr("BFS", "广度优先搜索", "Breadth-First Search") \
#acr("BLAS", "基本线性代数子程序", "Basic Linear Algebra Subprograms") \
#acr("BM", "Bowers–Moore", "Bowers-Moore") \
#acr("BSP", "批量同步并行", "Bulk Synchronous Parallel") \
#acr("BVP", "边值问题", "Boundary Value Problem") \
#acr("CAF", "协数组 Fortran", "Co-array Fortran") \
#acr("CCS", "压缩列存储", "Compressed Column Storage") \
#acr("CG", "共轭梯度法", "Conjugate Gradients") \
#acr("CGS", "经典 Gram–Schmidt", "Classical Gram-Schmidt") \
#acr("COO", "坐标存储", "Coordinate Storage") \
#acr("CPP", "C 预处理器", "C Preprocessor") \
#acr("CPU", "中央处理单元", "Central Processing Unit") \
#acr("CRS", "压缩行存储", "Compressed Row Storage") \
#acr("CSP", "通信顺序进程", "Communicating Sequential Processes") \
#acr("CSV", "逗号分隔值", "comma-separated values") \
#acr("CTAD", "类模板实参推导", "Class Template Argument Deduction") \
#acr("TAD", "模板实参推导", "Template Argument Deduction") \
#acr("CUDA", "统一计算设备架构", "Compute-Unified Device Architecture") \
#acr("DAG", "有向无环图", "Directed Acyclic Graph") \
#acr("DFS", "深度优先搜索", "Depth First Search") \
#acr("DL", "深度学习", "Deep Learning") \
#acr("DPCPP", "数据并行 C++", "Data Parallel C++") \
#acr("DRAM", "动态随机存取存储器", "Dynamic Random-Access Memory") \
#acr("DSP", "数字信号处理", "Digital Signal Processing") \
#acr("FD", "有限差分", "Finite Difference") \
#acr("FDM", "有限差分方法", "Finite Difference Method") \
#acr("FE", "有限元", "Finite Elements") \
#acr("FEM", "有限元方法", "Finite Element Method") \
#acr("FMA", "融合乘加", "Fused Multiply-Add") \
#acr("FIFO", "先进先出", "First-in-first-out") \
#acr("FMM", "快速多极方法", "Fast Multipole Method") \
#acr("FOM", "完全正交化方法", "Full Orthogonalization Method") \
#acr("FPGA", "现场可编程门阵列", "Field Programmable Gate Array") \
#acr("FPU", "浮点单元", "Floating Point Unit") \
#acr("FFT", "快速 Fourier 变换", "Fast Fourier Transform") \
#acr("FSA", "有限状态自动机", "Finite State Automaton") \
#acr("FSB", "前端总线", "Front-Side Bus") \
#acr("GMRES", "广义最小残差法", "Generalized Minimum Residual") \
#acr("GPU", "图形处理单元", "Graphics Processing Unit") \
#acr("GPGPU", "通用图形处理单元", "General Purpose Graphics Processing Unit") \
#acr("GS", "Gram–Schmidt", "Gram-Schmidt") \
#acr("GSL", "指南支持库", "Guideline Support Library") \
#acr("GnuSL", "GNU 科学库", "GNU Scientific Library") \
#acr("GUI", "图形用户界面", "Graphical User Interface") \
#acr("HDFS", "Hadoop 文件系统", "Hadoop File System") \
#acr("HPC", "高性能计算", "High-Performance Computing") \
#acr("HPF", "高性能 Fortran", "High Performance Fortran") \
#acr("HPL", "高性能 Linpack", "High Performance Linpack") \
#acr("IBVP", "初边值问题", "Initial Boundary Value Problem") \
#acr("ICV", "内部控制变量", "Internal Control Variable") \
#acr("IDE", "集成开发环境", "Integrated Development Environment") \
#acr("ILP", "指令级并行", "Instruction Level Parallelism") \
#acr("ILU", "不完全 LU 分解", "Incomplete LU") \
#acr("IMP", "并行性集成模型", "Integrative Model for Parallelism") \
#acr("IVP", "初值问题", "Initial Value Problem") \
#acr("LAPACK", "线性代数包", "Linear Algebra Package") \
#acr("LAN", "局域网", "Local Area Network") \
#acr("LBM", "格子 Boltzmann 方法", "Lattice Boltzmann Method") \
#acr("LRU", "最近最少使用", "Least Recently Used") \
#acr("MG", "多重网格", "Multigrid") \
#acr("MGS", "修正 Gram–Schmidt", "Modified Gram-Schmidt") \
#acr("MIC", "众核集成核", "Many Integrated Cores") \
#acr("MIMD", "多指令多数据", "Multiple Instruction Multiple Data") \
#acr("MKL", "数学核心库", "Math Kernel Library") \
#acr("ML", "机器学习", "Machine Learning") \
#acr("MPI", "消息传递接口", "Message Passing Interface") \
#acr("MPL", "消息传递库", "Message Passing Library") \
#acr("MPMD", "多程序多数据", "Multiple Programm Multiple Data") \
#acr("MSI", "修改-共享-无效协议", "Modified-Shared-Invalid") \
#acr("MTA", "多线程架构", "Multi-Threaded Architecture") \
#acr("MTSP", "多旅行商问题", "Multiple Traveling Salesman Problem") \
#acr("NCCL", "NVidia 集合通信库", "NVidia Collective Communication Library") \
#acr("NIC", "网络接口卡", "Network Interface Card") \
#acr("NTTP", "非类型模板参数", "Non-Type Template Parameter") \
#acr("NUMA", "非一致内存访问", "Non-Uniform Memory Access") \
#acr("ODE", "常微分方程", "Ordinary Differential Equation") \
#acr("OO", "面向对象", "Object-Oriented") \
#acr("OOP", "面向对象编程", "Object-Oriented Programming") \
#acr("OS", "操作系统", "Operating System") \
#acr("PGAS", "分区全局地址空间", "Partitioned Global Address Space") \
#acr("PDE", "偏微分方程", "Partial Differential Equation") \
#acr("PRAM", "并行随机存取机", "Parallel Random Access Machine") \
#acr("RDMA", "远程直接内存访问", "Remote Direct Memory Access") \
#acr("RMA", "远程内存访问", "Remote Memory Access") \
#acr("RNG", "随机数生成器", "Random Number Generator") \
#acr("RVO", "返回值优化", "Return Value Optimization") \
#acr("SAN", "存储区域网络", "Storage Area Network") \
#acr("SAS", "软件即服务", "Software As a Service") \
#acr("SCS", "最短公共超集", "Shortest Common Superset") \
#acr("SFC", "空间填充曲线", "Space-Filling Curve") \
#acr("SGD", "随机梯度下降", "Stochastic Gradient Descent") \
#acr("SIMD", "单指令多数据", "Single Instruction Multiple Data") \
#acr("SIMT", "单指令多线程", "Single Instruction Multiple Thread") \
#acr("SLURM", "简单 Linux 资源管理实用程序", "Simple Linux Utility for Resource Management") \
#acr("SM", "流多处理器", "Streaming Multiprocessor") \
#acr("SMP", "对称多处理", "Symmetric Multi Processing") \
#acr("SMT", "对称多线程", "Symmetric Multi Threading") \
#acr("SOA", "数组结构", "Structure-Of-Arrays") \
#acr("SOR", "逐次超松弛", "Successive Over-Relaxation") \
#acr("SSOR", "对称逐次超松弛", "Symmetric Successive Over-Relaxation") \
#acr("SP", "流处理器", "Streaming Processor") \
#acr("SPMD", "单程序多数据", "Single Program Multiple Data") \
#acr("SPD", "对称正定", "symmetric positive definite") \
#acr("SRAM", "静态随机存取存储器", "Static Random-Access Memory") \
#acr("SSE", "SIMD 流扩展", "SIMD Streaming Extensions") \
#acr("SSSP", "单源最短路", "Single Source Shortest Path") \
#acr("STL", "标准模板库", "Standard Template Library") \
#acr("TBB", "线程构建块", "Threading Building Blocks") \
#acr("TDD", "测试驱动开发", "Test-Driven Development") \
#acr("TLB", "转换后备缓冲器", "Translation Look-aside Buffer") \
#acr("TSP", "旅行商问题", "Traveling Salesman Problem") \
#acr("UB", "未定义行为", "Undefined Behavior") \
#acr("UMA", "一致内存访问", "Uniform Memory Access") \
#acr("UPC", "统一并行 C", "Unified Parallel C") \
#acr("URI", "统一资源标识符", "Uniform Resource Identifier") \
#acr("WAN", "广域网", "Wide Area Network") \
]
