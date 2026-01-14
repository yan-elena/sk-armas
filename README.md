# Skateboard Case Study

This project implements a simplified regulated Multi-Agent System (MAS) for managing a skateboard assembly line, showing how agents can adapt the regulation process and architecture.

The MAS is implemented using the [JaCaMo](https://jacamo-lang.github.io/) framework, integrating the Situated Artificial Institutions ([SAI](https://github.com/artificial-institutions/sai)) and Normative Programming Language extended with Sanctions ([NPL(s)](https://github.com/moise-lang/npl)) normative engines for the regulation management.

## Overview

The MAS entities $ENT=\{\{pca,paa,gov,con\}, \{wsArt, regBoard\}\}$ are initially structured in an organization, where 
- $pca$ is the product-centric agent playing the role of $skHandler$, 
- $paa$ is the process-centric agent playing the role of $wkHandler$ using the artifact $wsArt$, 
- $gov$ is the governor agent playing the role of $skGovernor$ using the artifact $regBoard$, and 
- $con$ is the controller agent playing the role of $rmController$.

Entities $pca$, $paa$, $wsArt$ participate in the domain application process.

The regulation management system $RMS = \{rm_d, rm_ap\}$ structured as:

- $skGovernor$ and $regBoard$ participate in the domain regulation management $rm_d$ to manage domain regulations, 
- $rmController$ participates in the process and architecture regulation management $rm_ap$ to manage the process and architecture of $rm_d.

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
