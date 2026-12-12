# Factory Sim MTConnect CNCs

CNC machines served as MTConnect agents. Machine monitoring on MTConnect, which Fuuz reads with flows.

This is the Fuuz package for the **CNC machines (MTConnect)** simulator (`mtconnect-cnc`) of the [Factory Simulation Suite](https://github.com/Fuuz-Deployment/factory-simulation-suite):
realistic plant machines and business systems that run in Docker on your own computer. It adds to your Fuuz tenant
6 devices, 4 device subscriptions, 9 data flows and 4 screens, bound to the device gateway the suite installs and pairs as `sims-gateway`.

## Install

1. Install the simulator with the Factory Simulation Suite installer: on Windows download
   [Install-MTConnectCNC.cmd](https://github.com/Fuuz-Deployment/factory-simulation-suite/releases/latest/download/Install-MTConnectCNC.cmd) and double-click it, or in PowerShell
   `& ([scriptblock]::Create((irm https://github.com/Fuuz-Deployment/factory-simulation-suite/releases/latest/download/install.ps1))) -Sim mtconnect-cnc`. On macOS or Linux:
   `curl -fsSL https://github.com/Fuuz-Deployment/factory-simulation-suite/releases/latest/download/install.sh | bash -s -- mtconnect-cnc`.
2. Pair the gateway once: open http://localhost:5990, sign in with your Fuuz email, password and domain, pick your
   tenant, keep the suggested gateway user email and click **Create/Log in user**. It pairs as `sims-gateway`.
3. Install this package into the same tenant from the Fuuz Marketplace, or import
   [Plant Sim MTConnect CNCs@1.2.3.fuuz](Plant%20Sim%20MTConnect%20CNCs@1.2.3.fuuz) from this repo.
4. Give yourself the **Plant Simulators** role, then open **FANUC Lathe Dashboard**. The simulator's own page (from the launch panel at
   http://localhost:7990) walks through the same steps under **Connect to Fuuz**.

## What's inside

- Devices: sims: MTConnect FANUC 0i-TF lathe, sims: MTConnect Haas VF-2 (NGC), sims: MTConnect Haas ST-20 (NGC), sims: MTConnect Mori NHX 5000, sims: MTConnect ingest (HTTP Server on the gateway), sims: MTConnect ingest client (posts into the HTTP Server)
- Screens: Plant Sim FANUC Lathe Dashboard, Plant Sim Haas VF-2 Dashboard, Plant Sim Haas ST-20 Dashboard, Plant Sim Mori NHX 5000 Dashboard
- Routes: FANUC Lathe Dashboard, Haas VF-2 Dashboard, Haas ST-20 Dashboard, Mori NHX 5000 Dashboard
- Data flows: simsMtconnectPoll, simsMtconnectListener, simsIngestHealth, simsDeviceDashboard, simsNativeSeed, simsMtcFanucLatheLive, simsMtcHaasVf2Live, simsMtcHaasSt20Live, simsMtcMoriNhx5000Live
- Roles: Plant Simulators
- Device subscriptions: 4

Version 1.2.3. Built from [fuuz-plant-sim](https://github.com/Fuuz-Deployment/fuuz-plant-sim) and released with
Factory Simulation Suite 0.3.8. For development, demos and training, not for production use.

## The simulator's source

This repo is also the simulator itself: the source, tests and image build. See [SIMULATOR.md](SIMULATOR.md) for the
device, its protocol and how to run it. A `vX.Y.Z` tag (matching `package.json`) runs the tests, pushes
`ghcr.io/fuuz-deployment/plant-sim-mtconnect-cnc:X.Y.Z` and publishes the release that the Factory Simulation
Suite installs once Fuuz approves the version on the marketplace. It is built on the
[Factory Simulation Suite SDK](https://github.com/Fuuz-Deployment/factory-sim-sdk).
