#import "../template.typ": *
#import "../figures.typ": *
#chapter-head(49, "Mandelbrot 集", "Mandelbrot set")

即使没听过 Mandelbrot 集这个名字，你大概也认识那张图；图49.1。

#figbox("49.1", image("../figures/img/mandelbrot.png", width: 60%), [Mandelbrot 集])

其正式定义如下：

复平面中的点 $c$ 属于 Mandelbrot 集，如果由 $x_0=0$、$x_(n+1)=x_n^2+c$ 定义的序列 $x_n$ 满足对所有 $n$ 有 $|x_n| <= 2$。

容易看出只有包围圆 $|c|<2$ 中的点符合，但除此之外不多思考很难说更多。或者计算；这就是我们要做的。

在这组练习中，取示例程序 `mandel_main.cxx` 并扩展为使用各种 MPI 编程构造。该程序设置成管理器-工作者模型：有一个管理器处理器（这次是最后一个处理器而非零）向工作处理器分发工作并接受结果，然后把结果构造成图像文件。

== MPI 解

=== 调用

`mandel_main` 程序调用方式：

```text
mpirun -np 123 mandel_main steps 456 iters 789
```

其中 `steps` 参数表示图像 $x,y$ 方向步数，`iters` 给出 `belong` 测试中最大迭代数。

如果忘了参数，可用：

```text
mandel_serial -h
```

它打印用法信息。

=== 工具

Mandelbrot 程序驱动部分很简单。有一个可生成坐标的 circle 对象：

```c
// mandel.h
class circle {
 public :
  circle(int pxls,int bound,int bs);
  void next_coordinate(struct coordinate& xy);
  int is_valid_coordinate(struct coordinate xy);
  void invalid_coordinate(struct coordinate& xy);
```

以及一个测试坐标是否属于集合（至少在迭代上界内）的全局例程。若给定起点序列尚未发散返回零，否则返回发散时的迭代号：

```c
int belongs(struct coordinate xy,int itbound) {
  double x=xy.x, y=xy.y; int it;
  for (it=0; it<itbound; it++) {
    double xx,yy;
    xx = x*x - y*y + xy.x;
    yy = 2*x*y + xy.y;
    x = xx; y = yy;
    if (x*x+y*y>4.) {
      return it;
    }
  }
  return 0;
}
```

前一种情况点可能在 Mandelbrot 集中，我们染成黑色；后一种情况根据迭代号着色：

```c
if (iteration==0)
  memset(colour,0,3*sizeof(float));
else {
  float rfloat = ((float) iteration) / workcircle->infty;
  colour[0] = rfloat;
  colour[1] = MAX((float)0,(float)(1-2*rfloat));
  colour[2] = MAX((float)0,(float)(2*(rfloat-.5)));
}
```

工作进程使用相当简单的代码：执行等待输入、处理、返回结果的循环：

```c
void queue::wait_for_work(MPI_Comm comm,circle *workcircle) {
  MPI_Status status; int ntids;
  MPI_Comm_size(comm,&ntids);
  int stop = 0;

  while (!stop) {
    struct coordinate xy;
    int res;

    MPI_Recv(&xy,1,coordinate_type,ntids-1,0, comm,&status);
    stop = !workcircle->is_valid_coordinate(xy);
    if (stop) break; //res = 0;
    else {
      res = belongs(xy,workcircle->infty);
    }
    MPI_Send(&res,1,MPI_INT,ntids-1,0, comm);
  }
  return;
}
```

下面给出管理器中用阻塞发送的非常简单的解：

```c
// mandel_serial.cxx
class serialqueue : public queue {
private :
  int free_processor;
public :
  serialqueue(MPI_Comm queue_comm,circle *workcircle)
    : queue(queue_comm,workcircle) {
    free_processor=0;
  };
  /**
      The `addtask' routine adds a task to the queue. In this
      simple case it immediately sends the task to a worker
      and waits for the result, which is added to the image.

      This routine is only called with valid coordinates;
      the calling environment will stop the process once
      an invalid coordinate is encountered.
  */
  int addtask(struct coordinate xy) {
    MPI_Status status; int contribution, err;

    err = MPI_Send(&xy,1,coordinate_type,
	     free_processor,0,comm); CHK(err);
    err = MPI_Recv(&contribution,1,MPI_INT,
	     free_processor,0,comm, &status); CHK(err);

    coordinate_to_image(xy,contribution);
    total_tasks++;
    free_processor = (free_processor+1)%(ntids-1);

    return 0;
  };
```

#exercise-box("49.1", [
解释为什么这个解非常低效。生成其执行 trace 以证明。
])

#figbox("49.2", image("../figures/img/mandelserial.png", width: 80%), [串行 Mandelbrot 计算的 trace])

=== 批量任务调度

上一节展示非常低效的解，但主要是为了建立代码基础。如果所有任务耗时大致相同，可以给每个进程一个任务，然后等待它们全部完成。第一种方式是用非阻塞发送。

#exercise-box("49.2", [
编写解：用非阻塞发送接收给所有工作进程分配任务，然后用 `MPI_Waitall` 等待这些任务完成，再给所有工作者下一轮数据。生成执行 trace 并报告总时间。
可以写继承自 `queue` 并提供自己 `addtask` 方法的新类：
```c
// mandel_bulk.cxx
class bulkqueue : public queue {
public :
  bulkqueue(MPI_Comm queue_comm,circle *workcircle)
    : queue(queue_comm,workcircle) {
```
还需要重写 `complete` 方法：当 circle 对象表明所有坐标已生成时，并非所有工作者忙碌，所以需要提供合适的 `MPI_Waitall` 调用。
])

#figbox("49.3", image("../figures/img/mandelbulk.png", width: 80%), [批量 Mandelbrot 计算的 trace])

=== 集合任务调度

上一节批量调度的另一种实现是使用集合操作。

#exercise-box("49.3", [
编写使用 scatter 把数据分发给工作任务、用 gather 收集结果的解。这个解比上一个更高效还是更低效？
])

=== 异步任务调度

在第49.1.3节开头说批量调度主要在所有任务耗时相近时有意义。Mandelbrot 情况显然不是。

#exercise-box("49.4", [
编写使用 `MPI_Probe` 或 `MPI_Waitany` 的完全动态解。生成执行 trace 并报告总运行时间。
])

#figbox("49.4", image("../figures/img/mandelasync.png", width: 80%), [异步 Mandelbrot 计算的 trace])

=== 单边解

来推理是否可能（或可取）用单边解计算 Mandelbrot 集。用主动目标同步，可以在主机上有一个暴露窗口供工作任务写入。为防止冲突，分配一个数组并让每个工作者写到不同位置。问题在于由于计算时间不同，工作者可能没有充分同步。

考虑被动目标同步。现在工作任务有结果报告时可写入管理器窗口；锁定窗口防止其他任务干扰。工作者写入结果后，可从管理器上所有坐标的数组获取新数据。

要在结果可用时放入图像很难：管理器需要持续扫描结果数组。因此图像最容易在所有任务结束后构造。

== OpenMP 解

=== 基于循环

可以对所有坐标做双重循环，并使用动态或 guided 调度。

=== 生产者-消费者

也可以用生产者-消费者模型：一个线程生成坐标，其他线程处理。为尽可能异步，保留单个 FIFO 对象（C++ 中可用 `deque`）并加锁：读写线程都锁定 FIFO。

持续锁可能意味着线程部分时间互相妨碍有用工作。可以一次用一块值读写 FIFO 来缓解。

```text
[c205-013 cxx:30] for t in 2 3 4 5 6 ; do OMP_NUM_THREADS=$t ./mandeldeque -s .001 -l 10000 -b 10  ; done
================ #threads = 2 ================
Time: 62.9568
Number of points: 16000000
Interior: 1506920
Compute time: 60.288
================ #threads = 3 ================
Time: 33.2471
Compute time: 60.5359
================ #threads = 4 ================
Time: 23.6858
Compute time: 60.4749
================ #threads = 5 ================
Time: 19.2046
Compute time: 60.4396
================ #threads = 6 ================
Time: 16.7634
Compute time: 60.4717
```

注意总计算时间大致恒定，等于只有一个消费者线程时的情况。

更低下限会破坏可扩展性，总时间再次大致恒定，约等于外部时间。

```text
Frontera:

[c208-022 cxx:14] for t in 2 3 4 5 6 ; do OMP_NUM_THREADS=$t ./mandeldeque -t $t -s .001 -l 1000 -b 20 ; done
================ #threads = 2 ================
Time: 8.01974
Number of points: 16000000
Interior: 1510209
Compute time: 6.47284
================ #threads = 3 ================
Time: 4.85859
Number of points: 16000000
Interior: 1510209
Compute time: 6.37375
================ #threads = 4 ================
Time: 4.31056
Number of points: 16000000
Interior: 1510209
Compute time: 6.40085
================ #threads = 5 ================
Time: 4.26642
Number of points: 16000000
Interior: 1510209
Compute time: 6.37777
================ #threads = 6 ================
Time: 4.18028
Number of points: 16000000
Interior: 1510209
Compute time: 6.41134

Blocksize 200:
================ #threads = 2 ================
Time: 6.51065
Number of points: 16000000
Interior: 1510209
Compute time: 6.19076
================ #threads = 3 ================
Time: 3.44035
================ #threads = 4 ================
Time: 2.42226
================ #threads = 5 ================
Time: 1.90706
================ #threads = 6 ================
Time: 1.60447

Blocksize 2000:
================ #threads = 2 ================
Time: 6.50357
Number of points: 16000000
Interior: 1510209
Compute time: 6.43529
================ #threads = 3 ================
Time: 3.23416
================ #threads = 4 ================
Time: 2.21621
================ #threads = 5 ================
Time: 1.66643
================ #threads = 6 ================
Time: 1.36181
```

四个线程：

#figure(image("../figures/img/block200t4.png", width: 72%))

八个：

#figure(image("../figures/img/block200t8.png", width: 72%))

不清楚开头和结尾的空闲时间从哪来。
