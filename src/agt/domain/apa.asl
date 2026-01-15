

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


+!managed(REG,enforce)
    <-  .print("I hold the enforce capability");
        .add_plan({ +!execute(sanction(gov, report(Ag)))  <- ?play(Ag, skHandler, skgroup); .send(Ag) });
        .send(arcHandler, tell, managed(REG,enforce)).




{ include("$jacamo/templates/common-cartago.asl") }
{ include("$jacamo/templates/common-moise.asl") }

// uncomment the include below to have an agent compliant with its organisation
//{ include("$moise/asl/org-obedient.asl") }