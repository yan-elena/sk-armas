# Skateboard Case Study

This project implements a simplified regulated Multi-Agent System (MAS) for managing a skateboard assembly line, showing 
how agents can adapt the regulation process and architecture.

The MAS is implemented using the [JaCaMo](https://jacamo-lang.github.io/) framework, integrating the Situated Artificial 
Institutions ([SAI](https://github.com/artificial-institutions/sai)) and Normative Programming Language extended with 
Sanctions ([NPL(s)](https://github.com/moise-lang/npl)) normative engines for the regulation management.

**SAI and NPL(s) informal syntax**

Here we give a brief overview of the SAI and NPL(s) informal syntax for specifying regulations representation.

A constitutive norm in SAI is expressed as:
```
cid : source count-as ifact [when activation] [while maintenance] .
```
where:
- `cid` is the constitutive norm identifier,
- `souce` can be a _brute_ fact from the environment or an _institutional_ fact,
- `ifact` is the institutional fact,
- `activation` is the activation condition, and 
- `maintenance` is the maintenance conditions.

A regulative norm in NPL(s) is expressed as:

```
norm nid : activation
    ->  modality(subject, maintenance, object, deadline)
        [if status: sid(args))] .
```
where:
- `nid` is the regulative norm identifier,
- `activation` is the activation condition, 
- `modality` is the deontic modality, which can be `obligation`, `permission`, and `prohibition`,
- `subject` is the subject agent, 
- `maintenance` is the maintenance condition, 
- `object` is the state of affairs to bring about, and
- `deadline` is the deadline condition.

Sanction(s) can be associated with the final `status` of a regulative norm (`fulfilled`, `unfulfilled`, or `inactive`) 
that is linked with the sanction rule identifier `sid` and some arguments `args`.

A sanction rule has in NPL(s) is expressed as:
```
sanction-rule sid(args) : activation
    -> sanction(subject, content) .
```
where:
- `sid` is the sanction rule identifier, 
- `args` are arguments of the sanctioin rule, 
- `activation` is the activation condition, 
- `subject` is the sanctioned agent, and
- `content` is the sanction content to be applied.

## Regulated Multi-Agent System

### SkateBoard Assembly Line

The Skateboard Assembly Line MAS is composed of _product-centric agents_ that handle customized skateboard orders SID and 
_assembly-process_ agents that operate on three workstations WID = {TrunkWS, WheelWS, TorqueWS} responsible for 
installing trunks, assembling wheels, and torquing trunks, respectively.

![The SkateBoard Assembly Line](img/sk-line.png)

### Regulation Management System

The MAS entities `ENT={{customer, pca, paa, gov, ca}, {wsArt, regBoard}}` are initially structured in an organization, where
- `customer` is the customer agent plating the role of `customer` that requests the skateboard orders,
- `pca` is the product-centric agent playing the role of `skHandler` that handles the skateboards,
- `paa` is the process-centric agent playing the role of `wkHandler` using the artifact `wsArt` to operate in the different workstations,
- `gov` is the governor agent playing the role of `skGovernor` using the artifact `regBoard` to govern the `skHandler` agents, and
- `ca` is the controller agent playing the role of `rmController` to govern `skGovernor` and the other agents to deploy 
the regulation process or regulation architecture.

Entities `customer`, ```pca`, `paa`, `wsArt` participate in the domain application process.

The regulation management system `RMS = {rm^d, rm^ap}` structured as:

- `gov` and `regBoard` participate in the domain regulation management `rm^d` to manage domain regulations,
- `ca` participates in the process and architecture regulation management `rm^ap` to manage the process and
  architecture of `rm^d`.


### Domain Regulation Management

Domain regulations governing the Skateboard Assembly Line are specified in the file `reg/sk-regulative.npl`. 

```
scope main {

    norm n1: order(Id, D) & play(Ag, skHandler, skgroup)
        -> obligation(Ag, n1, assembledSk(Id), D)
           if unfulfilled: s1(Ag, Id)
        .

    sanction-rule s1(Ag, Id) -> sanction(Ag, fine(Id)).
}
```

The regulative norm `n1` states that if there is an skateboard order `order(Id, D)` and agent `Ag` plays role `skHandler` 
in group `skgroup`, then `Ag` has the obligation to bring about `assembledSk(Id)` before deadline `D`;
if this obligation is `unfulfilled`, the sanction rule `s1` is triggered for agent `Ag` and order `Id`.

The sanction rule `s1` specifies that the agent `Ag` may receive the sanction content `fine(Id)`.

These regulations are managed by the agent `gov` playing the role of `skGovernor`, which when it receives the sanction 
fact `sanction(Ag, fine(Id)`, it evaluates whether to sanction the agent `Ag` or not, and if so, **evaluates** the amount 
of fine to be sanctioned and then **executes** the sanction by sending to the `skHandler` agent violating the norm.

Thus, the `gov` agent holds the capability **enforce** that is composed by the sub-capabilities: **evaluate** and **execute**.

### Process and Architecture Regulation Management

The process and architecture regulation managements use a set of regulations representation specified in the files 
`reg/rm-constitutive.sai` for constitutive norms and `reg/rm-regulative.npl` for the regulative norms. 
These regulations are managed by the controller agent `ca` that plays the role of `rmController`

The constitutive norms for representing a requirement to adapt the regulation process and regulation architecture are:

```
institution_id : inst_rma.

status_functions:

states: required(What).


constitutive_rules:

1: bottleneck count-as required(proc([execute], enforce)) while time_critical & proc([evaluate, execute], enforce).

2: bottleneck count-as required(arc([ocr, acr], sdr)) while high_load & arc([ocr], fcr).
```

says that if the system is in a bottleneck state, and the situation is time_critical, and the current enforce process is proc([evaluate, execute], enforce), then this counts as the institutional fact required(proc([execute], enforce)). In other words, under time‑critical bottlenecks, the system should require adapting the enforce capability to a simplified process that only executes.

The second rule says that if there is a bottleneck under high_load and the current architecture is organization‑centric and fully centralized (arc([ocr], fcr)), then this counts as required(arc([ocr, acr], sdr)). That is, in high‑load bottlenecks, the system should require adapting the regulation architecture to a hybrid organization‑ and agent‑centric, semi‑decentralized architecture (arc([ocr, acr], sdr)).


## Project Structure

- [`main.jcm`](main.jcm): JaCaMo configuration for agents, workspaces, and organization.
- [`src/agt/`](src/agt/): Agent source files.
- [`src/env/`](src/env/): Artifact implementations, e.g., [`ArcArtifact`](src/env/ArcArtifact.java), [`WkArtifact`](src/env/WkArtifact.java).
- [`src/reg/`](src/reg/): Regulation files (regulative norm in NPL and constitutive norm in SAI).
- [`src/org/skorg.xml`](src/org/skorg.xml): Domain organizational specification.

## Running the Project

To build and run the MAS, use Gradle:

```sh
./gradlew run
```

Note: Java version >= 21 is required.
