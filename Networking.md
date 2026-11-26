# Testing routing and access policies

**INF1097 · Cisco Packet Tracer · October 2026**

I configured four routers in a single OSPF area for a simulated organization with separate department and server networks. On the shared network, I set interface priorities and checked which routers became the designated router and backup. I used passive interfaces on end-user segments.

| Test | What the result established |
| --- | --- |
| Ping each workstation’s default gateway | Each workstation received four replies. Its local link and gateway were reachable. |
| Inspect OSPF neighbors and routes | The routers formed adjacencies and exchanged routes. I could check the elected roles separately from end-to-end access. |
| Compare permitted and restricted traffic | The access lists permitted the designated traffic and denied the restricted cases in the lab. |

A failed ping has several possible causes. Checking the gateway and route first helped me interpret a denied connection as evidence about policy. A successful test from one workstation alone would have missed a rule that allowed too many sources.

## Router and endpoint evidence

![Router CLI showing full OSPF neighbors, interface role and learned routes](evidence/ospf-neighbors.png)

The neighbor table records two full adjacencies. The OSPF route table below it lists remote networks and next hops.

![A restricted client receives no replies from the web host](evidence/restricted-ping.png)

![A permitted client receives four replies from the same web host](evidence/permitted-ping.png)

These two tests use the same destination. Comparing results across clients was more informative than repeating the successful ping from one machine.

[Rebuild a two-router OSPF lab in Packet Tracer](network-lab/README.md)
