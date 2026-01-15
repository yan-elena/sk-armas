// Agent sample_agent in project main

/* Initial beliefs and rules */

/* Initial goals */


/* Plans */

+!assemblySk(Id)
    <-  .print("assemblySk id: ", Id);
        ?play(Ag, wkHandler, skgroup);
        .send(Ag, achieve, assemblySk);
        .


{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }