# Skateboard Case Study

This project implements a simplified regulated Multi-Agent System (MAS) for managing a skateboard assembly line, moving toward the regulation adaptation for the process and architecture.

## Overview

The system consists of:
- **Domain Process:** Managed by `skHandler` agents, responsible for handling customer orders and interacting with the `WkArtifact` for workstation operations.
- **Domain Regulation Management (`RMd`):** Centralized via the `orgAgent`, enforcing domain regulations represented in a NormBoard organizational artifact. The state of `RMd`, including entities and architecture, is stored in the observable `ArcArtifact`.
- **Process and Architecture Regulation Management (`RMp`, `RMa`):** Handled by the `rmHandler` agent, which manages regulations internally.

Regulation adaptation of the regulation architecture is hardcoded through constitutive norms. After adaptation, domain agents (`skHandler`) hold the enforce capability to manage regulations.


## Regulation Representation

### SAI and NPL(s) informal syntax
A constitutive norm in SAI is expressed as:
```
cid : brute count-as institutional [when activation] [while maintenance] .
```
containing the constitutive norm identifier `cid`,
the `brute` fact,
the `institutional` fact,
with `activation` and `maintenance` conditions.
 
 
A regulative norm and sanction rule in NPL(s) are expressed as:

```
norm nid : activation
    ->  modality(subject, maintenance, object, deadline)
        [if status: sid(args))] .

sanction-rule sid(args) : activation
    -> sanction(subject, content) .
```

A regulative norm has: identifier `nid`, `activation` condition, `modality`, `subject`, `maintenance` condition, `object`, and `deadline` condition.

Sanction(s) can be associated in the final `status` linked with the sanction identifier `sid` and arguments `args`.

A sanction rule has: sanction identifier `sid`, arguments `args`, `activation` condition, sanctioned `subject` agent, and the sanction `content`

### Process and Architecture Regulation Representation


## Deployment of the Regulation Process and Architecture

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
