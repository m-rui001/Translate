#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(39, "Fortran 协数组", "Coarray Fortran")

本章解释 CAF 的基本概念，并帮助你运行第一个程序。

#sec("39.1", "历史与设计")

见 https://en.wikipedia.org/wiki/Coarray_Fortran。

#sec("39.2", "编译与运行")

CAF 建立在与 MPI 相同的 SPMD 设计上。MPI 说进程或 rank 的地方，CAF 称程序运行实例为 image。

Intel 编译器使用标志 `-coarray=xxx`，值为 `single`、`shared`、`distributed`、`gpu`。

可以把 image 数量固化到可执行文件中，但默认不这样做，而在运行时由变量 `FOR_COARRAY_NUM_IMAGES` 决定。

CAF 不能与 OpenMP 混用。

#sec("39.3", "基础")

协数组除 `Dimension` 外还给出 `Codimension` 来定义：

```c
Complex,codimension(*) :: number
Integer,dimension(:,:,:),codimension[-1:1,*] :: grid
```

这意味着分别声明一个每个 image 上有一个数的数组，或分布在二维处理器网格上的三维网格。

也可以使用类似传统的语法：

```c
Complex :: number[*]
Integer :: grid(10,20,30)[-1:1,*]
```

与通常只支持线性进程编号的 MPI 不同，CAF 允许多维进程网格。最后一维总写为 `*`，表示运行时决定。

#subsec("39.3.1", "Image 标识")

与其他模型一样，CAF 中可以用 `num_images` 和 `this_image` 分别询问有多少 image/进程以及当前 image 编号。

```fortran
!! hello.F90
  write(*,*) "Hello from image ", this_image(), &
       "out of ", num_images()," total images"
```

如果用协数组作为参数调用 `this_image`，它返回 image 索引，作为 `cosubscript` 的元组而非线性索引。给定这样一组子脚本，`image_index` 返回线性索引。

函数 `lcobound` 和 `ucobound` 给出 image 子脚本的下界和上界，作为线性索引；若用协数组变量调用则返回元组。

#subsec("39.3.2", "远程操作")

CAF 的吸引力在于 image 间移动数据看起来（几乎）像普通复制操作：

```c
real :: x(2)[*]
integer :: p
p = this_image()
x(1)[ p+1 ] = x(2)[ p ]
```

交换网格边界可以用数组语法优雅地完成：

```c
Real,Dimension( 0:N+1,0:N+1 )[*] :: grid
grid( N+1,: )[p] = grid( 0,: )[p+1]
grid(   0,: )[p] = grid( N,: )[p-1]
```

#subsec("39.3.3", "同步")

Fortran 标准禁止*竞态条件*：

如果变量在某个 image 的一个段中定义，则在另一个 image 的段中不能引用、定义或变为未定义，除非这些段是有序的。

也就是说你不应让它们发生。语言和运行时当然不会帮你。

好在有一点：远程更新后可以用 `sync` 调用同步 image。最简单的变体是全局同步：

```c
sync all
```

与 MPI 非阻塞调用后的等待调用比较。

更细粒度地，可以与特定 image 同步：

```c
sync images( (/ p-1,p,p+1 /) )
```

虽然 CAF 中的远程操作是漂亮的单边的，同步却不是：如果 image `p` 发出调用 `sync(q)`，那么 `q` 也需要发出镜像调用才能与 `p` 同步。

作为说明，下面代码不是正确的 ping-pong 实现：

```fortran
!! pingpong.F90
  sync all
  if (procid==1) then
     number[procid+1] = number[procid]
  else if (procid==2) then
     number[procid-1] = 2*number[procid]
  end if
  sync all
```

可以用全局同步解决：

```fortran
sync all
if (procid==1) &
     number[procid+1] = number[procid]
sync all
if (procid==2) &
     number[procid-1] = 2*number[procid]
sync all
```

或局部同步：

```fortran
if (procid==1) &
     number[procid+1] = number[procid]
if (procid<=2) sync images( (/1,2/) )
if (procid==2) &
     number[procid-1] = 2*number[procid]
if (procid<=2) sync images( (/2,1/) )
```

注意局部同步调用在涉及的两个 image 上都执行。

如何同步集合操作的例子：

```c
if ( this_image() .eq. 1 ) sync images( * )
if ( this_image() .ne. 1 ) sync images( 1 )
```

这里 image 1 与所有其他 image 同步，但其他 image 彼此不同步。

```fortran
if (procid==1) then
   sync images( (/procid+1/) )
else if (procid==nprocs) then
   sync images( (/procid-1/) )
else
   sync images( (/procid-1,procid+1/) )
end if
```

#subsec("39.3.4", "集合操作")

截至 Fortran 2008 标准，集合操作还不是 CAF 的一部分。
