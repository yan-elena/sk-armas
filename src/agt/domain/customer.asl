// Agent sample_agent in project main

/* Initial beliefs and rules */

/* Initial goals */

!start.
!sim_tme_critical.
!sim_high_load.

/* Plans */
+!start : formationStatus(ok)
    <-  .wait(2000);
        .print("started producing orders.");
        !init_clock;
        !new_order(1);
        .

+!start
   <-   .wait(1000);
        !start.

//start the clock artifact
+!init_clock <-
    setFrequency(1);
    start; //start the clock
.

+!sim_tme_critical : timeCritical
   <-   -timeCritical;
        .broadcast(untell, timeCritical);
        .print("stop time critical!");
        !!sim_tme_critical.

+!sim_tme_critical
   <-   .print("time critical!");
        +timeCritical;
        .broadcast(tell, timeCritical);
        .random(R);
        .wait(R * 20000);
        !!sim_tme_critical.

+!sim_high_load : highLoad
   <-   -highLoad;
        .broadcast(untell, highLoad);
        .print("stop high load!");
        !!sim_high_load.

+!sim_high_load
   <-   .print("high load!");
        +highLoad;
        .broadcast(tell, highLoad);
        .random(R);
        .wait(R * 20000);
        !!sim_high_load.

+!new_order(ID)
    <-  .print("new order: n. ", ID);

        ?play(Gov, skGovernor, skgroup);
        ?nticks(Time);
        if (timeCritical) {
            Deadline = Time + 2000;
            .send(Gov, tell, order(ID, nticks(Deadline)));
        } else {
            Deadline = Time + 5000;
            .send(Gov, tell, order(ID, nticks(Deadline)));
        }

        if (highLoad) {
            .wait(1000);
        } else {
            .wait(3000);
        }
        !new_order(ID+1);
        .

+!new_order(ID)
    <-  .print("stop").

{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }
