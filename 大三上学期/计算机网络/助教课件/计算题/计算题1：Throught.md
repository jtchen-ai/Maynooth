---
tags:
  - CS320
---
Problem: 
A network with bandwidth of 10 Mbps can pass only an average of 12000 frames per minute with each frame carrying of 10000 bits. What is the throughput of the network?

Answer:
Throughput of the network is the actual measurement of how fast we can send data.
Amount of data is transmitted during a specified time period (per second) via a network.
We can calculate the throughput as:
In 1 min 12000 frames are passing \[1 frame carries 10000 bits]
In 1 min (12000*10000) = 120,000,000 bits are passing
Throughput = 120,000,000/60 = 2,000,000 bits per second i.e. 2 MBPS
![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112163009.png)

--------
  
问题： 一个带宽为10 Mbps的网络，平均每分钟只能传输12000个帧，每个帧包含10000比特。这个网络的吞吐量是多少？

答案： 网络的吞吐量是实际测量我们可以多快传输数据的指标。吞吐量是在特定时间内（每秒）通过网络传输的数据量。我们可以这样计算吞吐量：

- 在1分钟内，有12000个帧通过网络 \[1个帧包含10000比特]
- 在1分钟内，总共有 (12000 * 10000) = 120,000,000比特通过
- 吞吐量 = 120,000,000 / 60 = 2,000,000比特每秒，即2 Mbps

解题过程说明：

1. **确定每个时间单位传输的数据总量**：首先计算出在给定的时间内（这里是一分钟），整个网络能传输多少比特。这是通过将每分钟传输的帧数乘以每个帧的比特数来计算的。
2. **转换时间单位**：由于吞吐量通常是以每秒传输的数据量来表示，因此需要将上一步计算出的每分钟传输的比特数转换为每秒传输的比特数。这是通过将每分钟的比特数除以60（因为一分钟有60秒）来实现的。
3. **得出结论**：最后得出的结果是每秒2,000,000比特，即2 Mbps，这就是网络的吞吐量。
---
这个问题中的网络吞吐量（2 Mbps）与其带宽（10 Mbps）是不同的概念，并且在这个特定情况下，网络的吞吐量显著低于其带宽。

1. **带宽**：通常指的是网络传输媒介的最大传输能力，是网络理论上可以达到的最高数据传输速率。在这个例子中，带宽是10 Mbps。
2. **吞吐量**：实际上通过网络传输的数据速率。这取决于多种因素，包括网络的拥塞程度、传输媒介的质量、数据包的大小等。在这个例子中，计算得出的吞吐量是2 Mbps。

这个差异说明，在实际情况中，由于各种限制因素，网络的实际数据传输速率（吞吐量）可能低于其最大传输能力（带宽）。