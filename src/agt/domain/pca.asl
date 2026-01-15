// Agent sample_agent in project main

/* Initial beliefs and rules */

/* Initial goals */


/* Plans */

+!assembledSk(Id)
    <-  .print("assemblySk id: ", Id);
        ?play(Ag, wkHandler, skgroup);
        .send(Ag, achieve, assemblySk(Id));
        .

+assembledSk(Id)
    <-  .print("assembledSk id: ", Id);
        ?play(Ag, skGovernor, skgroup);
        .send(Ag, tell, assembledSk(Id));
        .


{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }