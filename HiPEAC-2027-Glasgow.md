<p align="center">
  <a href="https://www.hipeac.net/2027/glasgow/"><img src="images/hipeac.svg" alt="HiPEAC" height="70"></a>
  &nbsp;&nbsp;&nbsp;&nbsp;
  <a href="https://myrtus-project.eu/"><img src="images/myrtus.png" alt="MYRTUS" height="70"></a>
  &nbsp;&nbsp;&nbsp;&nbsp;
  <a href="https://www.docaposte.com/"><img src="images/docaposte.png" alt="Docaposte" height="70"></a>
</p>

# HiPEAC 2027, Glasgow: TOSCA Designer hands-on

**20 January 2027** · Time and room: to be announced · Design part: 30 minutes, led by Alessandra Bagnato (Docaposte)

Welcome! In this part of the MYRTUS session you model an application for the cloud-fog-edge continuum with **TOSCA Designer**, an
open-source modelling tool developed in the [MYRTUS](https://myrtus-project.eu/) Horizon Europe project. You watch a
short video, build the same small topology yourself from an empty project, and export it as a standard
[OASIS TOSCA](https://www.oasis-open.org/committees/tosca/) package (CSAR). The next part of the MYRTUS session
shows how such a package is deployed.

**Printable version:** the installation, the hands-on steps and the expected result on one page, to keep next to
Modelio ([one-page PDF](https://raw.githubusercontent.com/wiki/Modelio-R-D/ToscaDesigner/files/HiPEAC-2027-Glasgow-TOSCA-Designer-one-page.pdf)).
Printed copies will be available in the room. A detailed version, with every click and the exercises, is also
available ([PDF, 9 pages](https://raw.githubusercontent.com/wiki/Modelio-R-D/ToscaDesigner/files/HiPEAC-2027-Glasgow-TOSCA-Designer-handout.pdf)).

## Before you come

Please install everything **before the session**. The design part lasts 30 minutes: there is no time to install
during it, and the conference Wi-Fi will not cope with everyone downloading at once. Installing takes about
15 minutes.

| | What | Download |
| --- | --- | --- |
| 1 | Modelio Open Source 5.4.1 | Windows: [Modelio-Open-Source-5.4.1_64.exe](https://github.com/ModelioOpenSource/Modelio/releases/download/v5.4.1/Modelio-Open-Source-5.4.1_64.exe)<br>Ubuntu 22.04, Debian 11 or 12: [modelio-open-source-5.4.1_amd64.deb](https://github.com/ModelioOpenSource/Modelio/releases/download/v5.4.1/modelio-open-source-5.4.1_amd64.deb)<br>Red Hat 8: [modelio-open-source-5.4.1.el8.x86_64.rpm](https://github.com/ModelioOpenSource/Modelio/releases/download/v5.4.1/modelio-open-source-5.4.1.el8.x86_64.rpm) |
| 2 | TOSCA Designer module | [ToscaDesigner_0.6.02.jmdac](https://github.com/Modelio-R-D/ToscaDesigner/releases/download/v0.6.2/ToscaDesigner_0.6.02.jmdac) |

Then follow the [installation guide](Installation), steps 1 to 3: install Modelio, add TOSCA Designer to the
modules catalog, and install it in a project. To check your setup, right-click a package in a project: the menu
must show **TOSCA Designer**.

> **macOS users:** there is no macOS version of Modelio 5.4.1. Come anyway: we will lend you one of our laptops,
> ready to use. You can also use a Windows or Linux virtual machine.

> **Linux users:** the Modelio 5.4.1 `.deb` package needs `libwebkit2gtk-4.0-37`, which only **Ubuntu 22.04 LTS**
> and **Debian 11 and 12** provide. It does not install on Ubuntu 24.04 or later, or on Debian 13. On those, use
> an Ubuntu 22.04 virtual machine, or come anyway: we will lend you a laptop.

USB sticks with all the files will be available in the room.

## Session outline

30 minutes:

| Time | What |
| --- | --- |
| 3 min | TOSCA and MYRTUS in a few words: describing the topology of an application across cloud, fog and edge |
| 6 min | Video: a first topology in TOSCA Designer, from an empty project to a CSAR |
| 14 min | Hands-on: build the same topology yourself (below) |
| 4 min | Wrap-up: a real MYRTUS use case, Safe Traffic Management |
| 3 min | Questions |

## Hands-on: your first topology

> **Follow the written tutorial: [Your first topology](Usage#your-first-topology).** It gives every click, with
> pictures of what you should see along the way. Keep it open next to Modelio.

The video shows the same steps in 6 minutes: watch it first for an overview, then follow the tutorial.

https://github.com/user-attachments/assets/bb260c90-b201-4e4d-88f7-3a51afc81071

*A first topology in TOSCA Designer, from an empty project to a CSAR (6 min).*

The topology: an edge device (`edge_node`) connected to a server (`web_server`), which hosts a containerized
application (`app`). In short:

1. Create a project, and install TOSCA Designer in it (**Configuration > Modules...**).
2. Right-click the root package: **TOSCA Designer > TOSCA Model**.
3. Right-click the new package: **TOSCA Designer > Topology Template > Topology Template Diagram**.
4. From the palette, add three **Node Templates**: `edge_node`, `web_server` and `app`.
5. In the **TOSCA Properties** tab, give each one its **Node Type** (press Ctrl+Space to choose):
   `MyrtusEdgeDevice`, `Compute` and `MyrtusSWComponent`.
6. Draw two **Relationship Templates**: `app` → `web_server` (type `hostedOn`, name `app_host`), and
   `edge_node` → `web_server` (type `connectsTo`).
7. Add a **Property (Node Template)** to `app`: `docker_image`, value `myrtus/app:1.0`; and to `edge_node`:
   `protocol`, value `MQTT`.
8. Add a **Requirements** box in `app`, with a **Requirement** named `host`: node `web_server`, relationship
   `app_host`.
9. Export: right-click the TOSCA model package, then **TOSCA Designer > Export**, and save the `.csar` file.
10. Look inside: the CSAR is a zip file. On Windows, copy it, rename the copy from `.csar` to `.zip`, right-click
    it and choose **Extract All**. Open `_definitions/Topology_Template.tosca` in a text editor: it is your
    topology, in TOSCA YAML. The other files in `_definitions` are the node types it uses.

You will not finish in 14 minutes? No problem: the tutorial and the video stay online, finish at your own pace.

**Expected result:** in `Topology_Template.tosca`, your three node templates with their types, the values `MQTT`
and `myrtus/app:1.0`, and the two relationships written as requirements (`app` hosted on `web_server`). The
tutorial shows the whole expected file and what each file of the CSAR holds:
[Look inside the CSAR](Usage#look-inside-the-csar).

## Wrap-up: the Safe Traffic Management use case

To close, we show the topology of a MYRTUS use case, Safe Traffic Management, modelled with the same tool. Its
README walks you through the model step by step, from the node types to the CSAR:
[SafeTraffic model on GitHub](https://github.com/Modelio-R-D/SafeTraffic_TNO_02052025).

**Going further (after the session, or if time allows):** download the model (**Code > Download ZIP**: no Git
needed), and do the exercises of its
[Try it yourself](https://github.com/Modelio-R-D/SafeTraffic_TNO_02052025#try-it-yourself) section: add a policy,
move a service to another node, change a value, close a gap between the attack tree and the topology, audit the
topology. Each exercise gives every step and the expected result.

## Troubleshooting

- **No TOSCA Designer entry in the context menu:** in **Configuration > Modules...**, check that TOSCA Designer is
  installed in the project and started.
- **No Topology Template or Export entry:** these entries only appear on a TOSCA model package, not on an ordinary
  package.
- **Wrong Modelio version:** TOSCA Designer needs Modelio **5.4.1**. Other versions do not load the module.

## Learn more

- [TOSCA Designer on GitHub](https://github.com/Modelio-R-D/ToscaDesigner): source code, issues and releases
- [Documentation](Home): [installation](Installation), [usage and tutorial](Usage),
  [MYRTUS TOSCA node types](TOSCA-Node-Types)
- [MYRTUS project](https://myrtus-project.eu/)

**Questions after the session?** Open an issue on [GitHub](https://github.com/Modelio-R-D/ToscaDesigner/issues).

---

<sub>TOSCA Designer is developed by the Softeam R&D department (Docaposte) in the MYRTUS project. MYRTUS has received
funding from the European Union's Horizon Europe research and innovation programme under grant agreement
No 101135183.</sub>
