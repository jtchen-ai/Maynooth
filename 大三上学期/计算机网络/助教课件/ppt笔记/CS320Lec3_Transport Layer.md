---
tags:
  - CS320
url: https://www.taogenjia.com/2019/08/28/computer-network-3-transport-layer/
---
# transport-layer services
## transport-layer的功能

## Transport vs. network layer
- Network layer: logical communication between hosts
- Transport layer: logical communication between processes
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112213916.png)

# multiplexing and demultiplexing
## Multiplexing at sender:
1. **数据收集**：多路复用的第一步是在源主机上从不同的套接字（sockets）收集数据块。套接字是网络通信中用来表示发送端和接收端的端点。
2. **封装数据块**：收集到的每个数据块（一系列的比特）会被封装上头部信息。这些头部信息在之后的解复用过程中将被使用。数据块和其头部信息的结合被称为“段”。
3. **传递给网络层**：创建好的段随后被传递到网络层。在网络层，这些段会被进一步封装并发送到目的地。
简而言之，多路复用是指在发送端将来自不同源（如不同应用程序或不同进程）的多个数据流组合成一个单一的数据流，以便通过网络层进行传输。这个过程是网络通信中的一个关键步骤，它允许网络有效地处理来自多个源的数据。
## Demultiplexing at receiver
1. **套接字的作用**：在网络通信中，进程可能有一个或多个套接字，这些套接字相当于数据从网络传入进程和从进程传回网络的门户。在接收主机的传输层并不是直接将数据交付给进程，而是先交付给一个中间的套接字。
2. **检查字段以识别套接字**：在接收端，传输层会检查传输层段（segment）中的特定字段，以确定接收数据的目标套接字。
3. **将数据段导向正确的套接字**：传输层的这一工作，即将传输层段中的数据正确地交付给相应的套接字，被称为解复用。
简单来说，解复用是在接收端的网络通信过程中的一个关键步骤，它确保了从网络接收的数据能够被准确地传送到正确的接收进程或应用程序。这个过程依赖于传输层段头部的信息来正确识别和定向数据。

![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112214510.png)

## How demultiplexing works
1. **接收IP数据报**：主机接收到IP数据报。每个数据报都有源IP地址(source IP address)和目的IP地址(destination IP address)。
2. **数据报携带传输层段**：每个数据报都携带一个传输层的段(transport-layer segment)（即数据包）。
3. **传输层段包含端口号**：每个传输层段都有源端口号(source IP port)和目的端口号(destination IP port)。
4. **使用IP地址和端口号进行指引**：主机利用IP地址和端口号来将传输层段正确地引导到相应的套接字。
![image.png|222](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112215436.png)


# connectionless transport：UDP
UDP stands for User Datagram Protocol, it is a Transport Layer protocol
There is no need to establish a connection prior to data transfer
In UDP there may be:
- data lost
- Unreliable
connectionless:
- no handshaking between UDP sender, receiver
- each UDP segment handled independently of others
![image.png|214](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112215756.png)
## UDP checksum
有空再看
![image.png|200](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112220146.png)
# connection-oriented transport: TCP
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112220348.png)
![image.png|375](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112221316.png)
[[TCP三次握手与四次挥手]]

## TCP round trip time, timeout
$EstimatedRTT = (1- α)*EstimatedRTT + α*SampleRTT$
typical value: α = 0.125
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112222042.png)

## TCP: retransmission scenarios
![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112222254.png)

![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112222259.png)

![image.png|425](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112222336.png)

[详解 TCP 超时与重传机制 - 知乎 (zhihu.com)](https://zhuanlan.zhihu.com/p/101702312)



![image.png](https://typora-picture-myself.oss-cn-hangzhou.aliyuncs.com/img/20240112223332.png)

## TCP closing a connection
有时间回头看


# Congestion control
 Congestion is a situation in communication network in which<mark style="background: #FFB8EBA6;"> too many packets from too many sources </mark>are present and it is too fast for network to handle. 
 A state occurring in network layer when th<mark style="background: #FFB8EBA6;">e message traffic is so heavy</mark> that it slows down network response Principles of congestion control traffic is so heavy that it slows down network response time.
 
manifestations:
- lost packets (buffer overflow at routers)
- long delays (queueing in router buffers)
## 三种情况
看不懂，有空去翻书