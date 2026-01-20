# Skateboard Assembly Line Case Study

This project implements a simplified regulated Multi-Agent System (MAS) for managing a skateboard assembly line.

The MAS is implemented using the [JaCaMo](https://jacamo-lang.github.io/) framework, integrating the Situated Artificial 
Institutions ([SAI](https://github.com/artificial-institutions/sai)) and Normative Programming Language extended with 
Sanctions ([NPL(s)](https://github.com/moise-lang/npl)) normative engines for the regulation management.

Here, we propose a normative model that enables adapting the regulation management of MAS (i.e., regulation process and 
regulation architecture) at runtime in response to contextual, functional, or non-functional requirements.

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

In this project we aim to illustrate how to adapt at runtime the regulation process (i.e., order of execution of the 
regulation sub-capabilities of a regulation capability) and the regulation architecture (e.g., agent- and organization-centric, 
centralized and decentralized) of the regulation management. 
The adaptation of these aspects are illustrated in the following figure:

![Adaptation of the Skateboard Assembly Line](img/sk-adapt.png)

### Regulation Management System

The MAS entities `ENT={{customer, pca, apa, gov, ca}, {wsArt, regBoard}}` are initially structured in an organization, where
- `customer` is the customer agent plating the role of `customer` that requests the skateboard orders,
- `pca` is the product-centric agent playing the role of `skHandler` that handles the skateboards,
- `apa` is the process-centric agent playing the role of `wkHandler` using the artifact `wsArt` to operate in the different workstations,
- `gov` is the governor agent playing the role of `skGovernor` using the artifact `regBoard` to govern the `skHandler` agents, and
- `ca` is the controller agent playing the role of `rmController` to govern `skGovernor` and the other agents to deploy 
the regulation process or regulation architecture.

Entities `customer`, `pca`, `apa`, `wsArt` participate in the domain application process.

The regulation management system `RMS = {rm^d, rm^ap}` structured as:

- `gov` and `regBoard` participate in the domain regulation management `rm^d` to manage domain regulations,
- `ca` participates in the process and architecture regulation management `rm^ap` to manage the process and
  architecture of `rm^d`.


### Domain Regulation Management Element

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

### Process and Architecture Regulation Management Elements

The process and architecture regulation management elements use a set of regulations representation specified in the files 
`reg/rm-constitutive.sai` for constitutive norms and `reg/rm-regulative.npl` for the regulative norms. 
These regulations are managed by the controller agent `ca` that plays the role of `rmController`

The constitutive norms for representing a requirement to adapt the regulation process and regulation architecture are:

```
institution_id : inst_rma.

status_functions:

states: required(What).


constitutive_rules:

1: bottleneck count-as required(proc([execute], enforce)) while timeCritical & proc([evaluate, execute], enforce).

2: bottleneck count-as required(arc([ocr, acr], sdr)) while highLoad & arc([ocr], fcr).
```

The constitutive norm `1` specifies that if the system is in a `bottleneck` state, and the condition is `timeCritical`, 
and the current enforce process is `proc([evaluate, execute], enforce)`, then this counts as the institutional fact 
`required(proc([execute], enforce))`. 

The constitutive norm `2` specifies that if the system is in a `bottleneck` state, and the condition `highLoad`, and 
the current architecture is organization‑centric and fully centralized (`arc([ocr], fcr)`), then this counts as 
`required(arc([ocr, acr], sdr))`. 

The regulative norms for representing the realization to adapt the regulation process and regulation architecture are:

```
scope main {

norm n1: required(proc(Proc, enforce)) & play(Ag, skGovernor, skgroup)
    -> obligation(Ag, n1, managed(Proc, enforce)[source(Ag)], `1 minute`) .

norm n2: required(arc([ocr, acr], sdr)) & play(Ag, wkHandler, skgroup)
    -> obligation(Ag, n2, managed(enforce)[source(Ag)], `1 minute`) .

}
```
The regulative norm `n1` specifies that whenever a specific regulation process `Proc` for the `enforce` capability is 
required (`required(proc(Proc, enforce))`), an agent playing the role `skGovernor` (`play(Ag, skGovernor, skgroup)`) is 
obliged to realize and manage that process by achieving `managed(Proc, enforce)[source(Ag)]` within `1 minute`.

The regulative norm `n2` specifies that whenever a specific regulation architecture combining organization- and agent-centric 
regulation with a semi-decentralized regulation architecture is required (`required(arc([ocr, acr], sdr))`), an agent 
playing the role `wkHandler` (`play(Ag, wkHandler, skgroup)`) is obliged to manage the `enforce` capability by
achieving `managed(enforce)[source(Ag)]` within `1 minute`.

In the following we illustrate the facts that are created at runtime by the engines and entities reacting and acting in 
response on these facts.

**Deployment of the Regulation Process**

![The flow of adapting the regulation process](img/flow-proc.png)

For the regulation process, when the regulative norm `n1` is activated by the `required(proc([detect, execute], enforce))`
institutional fact, the agent `gov` is committed to achieve this obligation (`committed(obligation(gov, n1, managed([execute], enforce)[source(gov)])))`),
and when it fulfills, the fact `managed([executed], enforce)` is produced and communicated to `ra` agent. The obligation
is thus fulfilled (`fulfilled(obligation(gov, n1, managed([execute], enforce)[source(gov)])))`) and the deployment of the
new regulation process is done.

The agent `gov` is able to interpret and act in response to the obligation to achieve `managed([execute], enforce)[source(gov)]`.
The plan that enables the fulfillment of this state of affairs is simply to adapt its belief about the regulation process 
`proc(ProcNew, enforce)` and notify to `ca` agent its fulfillment.

```
// Plan to deploy the regulation process
+!managed(ProcNew, enforce) : proc(ProcOld, enforce)
    <-   .print("ADAPTING THE ENFORCE PROCESS FROM ", ProcOld, " TO ", ProcNew, "...");
         -+proc(ProcNew, enforce);
         ?play(Ag, rmController, skgroup);
         .send(Ag, tell, proc(ProcNew, enforce));
         .send(Ag, tell, managed(ProcNew, enforce));
         .print("PROCESS ADAPTATION DONE ");
         .
```

The belief `proc(ProcNew, enforce)` is then used in the plan of the enforce capability to activate and deactivate the 
the regulation subcapabilities:

```
+!enforce(Ag, fine(Id))
    <-    ?proc(EnfProc, enforce);
          if (.member(evaluate,EnfProc)) {
            .print("evaluate sanction for ", Ag);
            !evaluateSanction(Ag, fine(Id));
          }

          if (.member(execute,EnfProc)) {
            .print("execute sanction for ", Ag);
            !executeSanction(Ag, fine(Id));
          }
         .
```
(Note that for simplicity and illustration purpose, we assume that the subcapabilities assumes always the standard order: 
evaluate and execute).

**Deployment of the Regulation Architecture**

![The flow of adapting the regulation architecture](img/flow-arc.png)

For the regulation architecture, when the regulative norm `n2` is activated by the `required(arc([ocr, acr], sdr))`
institutional fact, the agent `apa` is committed to achieve this obligation (`committed(obligation(apa, n1, managed([execute], enforce)[source(apa)])))`),
and when it fulfills, the fact `managed(enforce)` is produced and communicated to `ra` agent. The obligation
is thus fulfilled (`fulfilled(obligation(apa, n2, managed(enforce)[source(apa)])))`) and the deployment of the
new regulation architecture is done.

The agent `apa` is able to interpret and act in response to the obligation to achieve `managed(enforce)`.
The plan that enables the fulfillment of this state of affairs is simply to add in its plan library, plans to manage the
enforce capability by the internal action `.add_plan` and notify to `ca` agent its fulfillment.

```
// Plan to deploy the regulation architecture
+!managed(enforce)
    <-  .print("I am holding the enforce capability...");
        .add_plan("+!enforce(Ag, fine(Id)) <- ?proc(EnfProc, enforce); if (.member(evaluate,EnfProc)) { .print(\"evaluate sanction for \", Ag); !evaluateSanction(Ag, fine(Id)); } if (.member(execute,EnfProc)) { .print(\"execute sanction for \", Ag); !executeSanction(Ag, fine(Id)); }.");
        .add_plan("+!evaluateSanction(Ag, S) <-   .print(\"start evaluating sanction: \", S); ?sanctionHistory(Ag, Count); .wait(2000); Amount = Count * 10;  -+evaluatedSanction(Ag, Amount); .print(\"sanction evaluated for Ag: \", Ag, \" fine amount: \", Amount);. ");
        .add_plan("+!executeSanction(Ag, Fine) : evaluatedSanction(Ag, Amount) <-   .print(\"start executing sanction: \", Fine); .wait(2000); ?sanctionHistory(Ag, Count); -+sanctionHistory(Ag, Count+1); ?toSanctionCount(C2); -+toSanctionCount(C2-1); .send(Ag, tell, fine(Amount)); .print(\"sanction executed: \", fine(Amount)); .");
        +toSanctionCount(0);
        for (play(Ag, skHandler, skgroup)) {
            +sanctionHistory(Ag, 0);
            +evaluatedSanction(Ag, 0);
        }
        +managed(enforce);
        +proc([evaluate, execute], enforce);
        .print("enforce plans added");
        .send(ca, tell, managed(enforce)).
         .
```

## Project Structure

- [`main.jcm`](main.jcm): JaCaMo configuration for agents, workspaces, and organization.
- [`src/agt/`](src/agt/): Agents source code.
- [`src/env/`](src/env/): Artifact source code.
- [`src/reg/`](src/reg/): Regulations representation source code.
- [`src/org/skorg.xml`](src/org/skorg.xml): Organization specification.

## Running the Project

To build and run the MAS, use Gradle:

```sh
./gradlew run
```

Note: Java version >= 21 is required.
