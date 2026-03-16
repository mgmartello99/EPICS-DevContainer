# EPICS IOC Development DevContainer

This repository provides a **development environment for EPICS IOC projects** using a DevContainer.
It allows developers to easily create, test, and experiment with EPICS IOCs or individual components such as `.db` and `.substitutions` files.

The environment is designed to eliminate the classic *"it works on my machine"* issue by providing a **fully reproducible Docker-based setup**.

## Environment

The DevContainer is based on:

* **AlmaLinux 9.7**
* **EPICS Base 7.0.8**
* **epicsmng** for module management

The `epicsmng` tool is cloned from:

```
https://github.com/darcato/epicsmng.git
```

Some modifications have been applied since the most stable working version is currently hosted on **baltig.infn.it**.

## Repository Structure

The workspace includes the following configuration files:

```
.
├── myconf.conf
├── CreateIoc.sh
└── README.md
```

### `myconf.conf`

Configuration file used by **epicsmng** to install the modules required by the IOC.

Currently only a subset of modules is included, but additional ones can easily be added.

### `CreateIoc.sh`

A **Bash script** that automates the IOC creation process and installs the modules defined in `myconf.conf`.

This script performs the steps required to generate a ready-to-run IOC.

## Getting Started

### 1. Start the DevContainer

Open the repository in **VS Code** and run:

```
Ctrl + Shift + P
```

Then select:

```
Dev Containers: Reopen Workspace in Container
```

This will build and start the development container.

### 2. Check Available Modules

Open a new terminal and run:

```bash
epicsmng listmodules
```

This command shows all modules that can be installed using `epicsmng`.

### 3. Configure Modules

Edit the configuration file:

```
myconf.conf
```

Add the modules required for your IOC.

### 4. Create the IOC

Run the provided script:

```bash
sh CreateIoc.sh
```

This will create a new IOC and install the modules specified in the configuration file.

## Purpose

This repository is intended for:

* EPICS IOC development
* Testing `.db`, `.substitutions` or other "epics-based" files
* Experimenting with EPICS modules
* Providing a reproducible EPICS development environment

## License

# EPICS IOC Development DevContainer

This repository provides a **development environment for EPICS IOC projects** using a DevContainer.
It allows developers to easily create, test, and experiment with EPICS IOCs or individual components such as `.db` and `.substitutions` files.

The environment is designed to eliminate the classic *"it works on my machine"* issue by providing a **fully reproducible Docker-based setup**.

## Environment

The DevContainer is based on:

* **AlmaLinux 9.7**
* **EPICS Base 7.0.8**
* **epicsmng** for module management

The `epicsmng` tool is cloned from:

```
https://github.com/darcato/epicsmng.git
```

Some modifications have been applied since the most stable working version is currently hosted on **baltig.infn.it**.

## Repository Structure

The workspace includes the following configuration files:

```
.
├── myconf.conf
├── CreateIoc.sh
└── README.md
```

### `myconf.conf`

Configuration file used by **epicsmng** to install the modules required by the IOC.

Currently only a subset of modules is included, but additional ones can easily be added.

### `CreateIoc.sh`

A **Bash script** that automates the IOC creation process and installs the modules defined in `myconf.conf`.

This script performs the steps required to generate a ready-to-run IOC.

## Getting Started

### 1. Start the DevContainer

Open the repository in **VS Code** and run:

```
Ctrl + Shift + P
```

Then select:

```
Dev Containers: Reopen Workspace in Container
```

This will build and start the development container.

### 2. Check Available Modules

Open a new terminal and run:

```bash
epicsmng listmodules
```

This command shows all modules that can be installed using `epicsmng`.

### 3. Configure Modules

Edit the configuration file:

```
myconf.conf
```

Add the modules required for your IOC.

### 4. Create the IOC

Run the provided script:

```bash
sh CreateIoc.sh
```

This will create a new IOC and install the modules specified in the configuration file.

## Purpose

This repository is intended for:

* EPICS IOC development
* Testing `.db` and `.substitutions` files
* Experimenting with EPICS modules
* Providing a reproducible EPICS development environment

## License

This project is licensed under the MIT License

Copyright (c) 2026 Martello Massimo G.

Permission is hereby granted, free of charge, to any person obtaining a copy of this software...

