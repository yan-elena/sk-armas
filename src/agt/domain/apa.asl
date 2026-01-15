

+!assemblySk
    <-
        installTrunk;
        .print("trunk installed");
        assemblyWheel;
        .print("wheel assembled");
        torqueTrunk;
        .print("trunk torqued");
        .


+!managed(REG,enforce)
    <-  .print("I hold the enforce capability");
        .add_plan({ +!execute(sanction(gov, report(Ag)))  <- ?play(Ag, skHandler, skgroup); .send(Ag) });
        .send(arcHandler, tell, managed(REG,enforce)).