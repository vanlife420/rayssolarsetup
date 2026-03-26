# Van Solar System - AI Context File

Load this file into any AI assistant to give it full context about Ray's van solar setup.

## Owner
- Name: Ray
- Computer: AceMagic Mini PC Model S1 (this machine)
- Project: Van solar power system

---

## System Components

### Battery Bank
- **Main Bank (DIY):** 8x EVE 3.2v LiFePO4 cells — 4S2P = 12v nominal
- **BMS:** JK-B2A8S30P (8S, 30A, communicates via USB to UART adapter)
- **Backup Bank:** 2x Renogy 100Ah LiFePO4 (each with 2x RJ45 ports for BMS comms)
- **Goal:** Keep backup Renogy bank charged from main DIY bank
- **Master Battery Disconnect:** Inline switch — manually operated (currently easy to forget to turn on/off)

### Charging Sources
- **DC-DC Charger:** Renogy 50A DC-DC charger (charges from alternator while driving)
- **Battery Charger:** 100A LiFePO4 battery charger (shore power / generator)
- **Generator:** Harbor Freight 3500W generator (backup/shore power source)

### Inverters
- **Y&H Hybrid Inverter:** 2200W — handles PV solar input and battery charging
- **Renogy Inverter:** 2000W pure sine wave — handles all AC loads

### Monitoring & Control
- **Victron Cerbo GX** [BPP900451100] — central monitoring hub, connects all Victron devices
- **Victron Smart Shunt** — 500A, IP65, monitors battery state of charge
- **Raspberry Pi 4** — running Venus OS (VenusOS), acts as GX device / data logger
- **Raspberry Pi 7" Touchscreen** — display for Venus OS / dashboard
- **USB to UART adapter** — connects to JK BMS for monitoring/configuration

### Climate
- **Diesel Heater:** Vevor 8kW diesel heater
- **Roof Fan:** 12V, 10-speed, bidirectional

### Connectivity
- **Internet:** T-Mobile

---

## Network / Communications Notes
- Cerbo GX connects Victron ecosystem (Smart Shunt, etc.) via VE.Direct / VE.Can / Bluetooth
- JK BMS communicates via UART over USB to the AceMagic Mini PC or Raspberry Pi
- Renogy batteries use RJ45 ports for inter-battery BMS communication
- Raspberry Pi 4 running Venus OS can serve as a Victron-compatible GX device
- T-Mobile provides internet for remote monitoring (VRM portal, etc.)

---

## Known Issues / TODO
- [ ] Master battery disconnect is manual — easy to forget to turn on/off. Consider automating or adding alert.
- [ ] Need reliable charging path from DIY main bank to Renogy backup bank.

---

## File Index
| File/Folder | Contents |
|-------------|----------|
| `docs/` | Manuals, guides |
| `specs/` | Datasheets for components |
| `diagrams/` | Wiring diagrams |
| `invoices/` | Purchase receipts |
| `notes/` | Personal notes |
| `configs/` | Device config files (BMS settings, Venus OS, etc.) |
