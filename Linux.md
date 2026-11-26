# Verifying an Ubuntu web service

**INF1085 · Ubuntu, systemd, Nginx and Snap · November 2026**

I checked Nginx at three levels: its startup setting, its running process and its HTTP response. Enabling the service answered whether it should start at boot. Stopping and starting it let me observe the current state change between inactive and active.

![Terminal excerpt identifying the Nginx main process](nginx-process.png)

The service report gave me the main process ID. After stopping the process, I checked the service state and restarted it. This connected the process I saw in the terminal to the service managed by systemd.

![HTTP response from the local Nginx server](nginx-response.png)

The local request returned HTTP 200 and identified Nginx. I then sent a request from my Mac to the lab server and received HTTP 200 again. That second check covered the network path from another machine.

![Snap package list showing Docker](docker-package.png)

I also used Snap to inspect the installed Docker package and its services. The package list establishes which version was installed. The service listing answers the separate question of whether the daemon is running.
