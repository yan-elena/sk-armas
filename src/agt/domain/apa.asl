

+!assemblySk(Id)
    <-
        installTrunk;
        .print("trunk installed on ", Id);
        assemblyWheel;
        .print("wheel assembled on ", Id);
        torqueTrunk;
        .print("trunk torqued on ", Id);
        ?play(Ag, skHandler, skgroup);
        .send(Ag, tell, assembledSk(Id));
        .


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
        .broadcast(tell, managed(enforce)).




{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }