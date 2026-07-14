within DC_Demo;

model DataCenter7MW
  extends .Modelon.Icons.Experiment;
  extends .DataCenter.Examples.Template.VisualizationBase(visualization_option = .LiquidCooling.Utilities.Choices.VisualizationOption.TemperatureVisualization);

  /* Medium */
  replaceable package MediumTechnical =
      .LiquidCooling.Media.AqueousSolutions.EthyleneGlycolWater20 constrainedby
    .LiquidCooling.Media.Templates.Coolant annotation (choicesAllMatching=true);
  replaceable package MediumFacility =
      .LiquidCooling.Media.AqueousSolutions.EthyleneGlycolWater20 constrainedby
    .Modelon.Media.Templates.CompressibleLiquid annotation (choicesAllMatching=true);
  replaceable package MediumAir =
      .Modelon.Media.PreDefined.IdealGases.FastDryAir constrainedby
    .Modelon.Media.Templates.IdealGas annotation (choicesAllMatching=true);
  replaceable package MediumAirTower =
      .Modelon.Media.PreDefined.IdealGases.FastDryAir constrainedby
    .Modelon.Media.Templates.IdealGas annotation (choicesAllMatching=true);
  /* Split and  Joins */
  .LiquidCooling.SplitsAndJoins.Generic.JoinMultiple HT_FWS_returnJoin(
    N = 6,
    redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-10.0,-10.0},{10.0,10.0}},origin = {-228.0,66.0},rotation = 90.0)));
  .LiquidCooling.SplitsAndJoins.Generic.SplitByFractions HT_FWS_supplySplit(
    use_fractions_input = false,
    redeclare package Medium = MediumFacility,
    N = 6) annotation(Placement(transformation(extent = {{-9.7,-9.7},{9.7,9.7}},origin = {-104.19,66.28999999999999},rotation = -90.0)));
  .LiquidCooling.SplitsAndJoins.Generic.JoinMultiple LT_FWS_returnJoin(
    redeclare replaceable package Medium = MediumFacility,
    N = 3) annotation(Placement(transformation(extent = {{-10.0,-10.0},{10.0,10.0}},origin = {41.57,70.29},rotation = 90.0)));
  .LiquidCooling.SplitsAndJoins.Generic.SplitByFractions LT_FWS_supplySplit(
    N = 3,
    redeclare package Medium = MediumFacility,
    use_fractions_input = false) annotation(Placement(transformation(extent = {{-9.7,-9.7},{9.7,9.7}},origin = {161.57,70.28999999999999},rotation = -90.0)));

  /*Chillers */
  .DataCenter.Chillers.Subsystems.WithEconomizer HT_chillerWSE(
    fwsFcModeValve(Kv = 600),
    fwsMcModeValve(Kv = 600),
    fwsInletValve(Kv = 600),
    NegativeDelay_FMCtoPMC = 2,
    PostiveDelay_PMCtoFMC = 2,
    dwell = 10 * 60,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumCondenser = MediumFacility,
    fwsWseValve(Kv = 600),
    fwsChillerValve(Kv = 600),
    cwChillerValve(Kv = 600),chiller(redeclare replaceable .DataCenter.Utilities.Records.ElectricReformulatedEIR.ReformEIRChiller_Carrier_19FA_5651kW_5_50COP_Vanes per)) annotation(Placement(transformation(extent = {{-148.0,130.0},{-188.0,170.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Chillers.Subsystems.WithEconomizer LT_chillerWSE(
    cwChillerValve(Kv = 600),
    fwsChillerValve(Kv = 600),
    fwsWseValve(Kv = 600),
    redeclare replaceable package MediumCondenser = MediumFacility,redeclare replaceable package MediumFacility = MediumFacility,
    dwell = 10 * 60,
    PostiveDelay_PMCtoFMC = 2,
    NegativeDelay_FMCtoPMC = 2,
    fwsInletValve(Kv = 600),
    fwsMcModeValve(Kv = 600),
    fwsFcModeValve(Kv = 600),chiller(redeclare replaceable .DataCenter.Utilities.Records.ElectricReformulatedEIR.ReformEIRChiller_McQuay_PFH_2043kW_8_44COP_Vanes per)) annotation(Placement(transformation(extent = {{121.57,130.29},{81.57,170.29}},origin = {0.0,0.0},rotation = 0.0)));

  /* Cooling Tower */
  .DataCenter.CoolingTowers.DryCoolingTower HT_coolingTower(
    redeclare model Friction = .Modelon.ThermoFluid.FlowChannels.PipeResistances.SinglePhase.QuadraticOperatingPointLoss(
      dp0(displayUnit = "Pa") = 50000,
      m_flow0 = 165),
    redeclare model Friction_sec = .Modelon.ThermoFluid.FlowChannels.PipeResistances.SinglePhase.QuadraticOperatingPointLoss(
      d0(displayUnit = "kg/m3") = 1.2,
      dp0(displayUnit = "Pa") = 200,
      m_flow0 = 650),
    redeclare replaceable package MediumAirTower = MediumAirTower,
    redeclare replaceable package MediumCondenser = MediumFacility,
    startingPoint_prim(m_flow = 165),
    startingPoint_sec(m_flow = 650),
    redeclare replaceable function epsFun = .Modelon.ThermoFluid.HeatExchangers.Functions.counterFlowEps) annotation(Placement(transformation(extent = {{20.6,20.6},{-20.6,-20.6}},origin = {-168.43,214.29},rotation = 180.0)));
  .DataCenter.CoolingTowers.DryCoolingTower LT_coolingTower(
    
    redeclare replaceable function epsFun = .Modelon.ThermoFluid.HeatExchangers.Functions.counterFlowEps,
    startingPoint_sec(m_flow = 210),
    startingPoint_prim(m_flow = 54),
    redeclare replaceable package MediumCondenser = MediumFacility,
    redeclare replaceable package MediumAirTower = MediumAirTower,
    redeclare model Friction_sec = .Modelon.ThermoFluid.FlowChannels.PipeResistances.SinglePhase.QuadraticOperatingPointLoss(
      d0(displayUnit = "kg/m3") = 1.2,
      dp0(displayUnit = "Pa") = 200,
      m_flow0 = 210),
    redeclare model Friction = .Modelon.ThermoFluid.FlowChannels.PipeResistances.SinglePhase.QuadraticOperatingPointLoss(
      dp0(displayUnit = "Pa") = 50000,
      m_flow0 = 54)) annotation(Placement(transformation(extent = {{20.6,20.6},{-20.6,-20.6}},origin = {101.57,218.29},rotation = 180.0)));

  /* Input block*/  
  .Modelica.Blocks.Sources.Constant HT_CW_mFlowSetpoint(k = 165) annotation(Placement(transformation(extent = {{-59.15,175.32},{-79.27,195.44}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Sources.Constant HT_FWS_mFlowSetpoint(k = 145) annotation(Placement(transformation(extent = {{-59.4,109.94},{-79.52,130.06}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sources.GasFlowSource HT_atmAir_supply(
    m_flow = 650,
    redeclare replaceable package Medium = MediumAirTower,
    use_T_in = false,
    T = 301.15) annotation(Placement(transformation(extent = {{-106.43,216.29},{-126.43,236.29}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Sources.Constant LT_CW_mFlowSetpoint(k = 54) annotation(Placement(transformation(extent = {{220.3,179.21},{200.18,199.33}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Sources.Constant LT_FWS_mFlowSetpoint(k = 49) annotation(Placement(transformation(extent = {{220.74,109.94},{200.62,130.06}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelon.Blocks.Sources.RealExpression load_IT_hybrid(x = 132000) annotation(Placement(transformation(extent = {{-13.09,-13.09},{13.09,13.09}},origin = {-80.0,-368.0},rotation = 90.0)));
  .Modelon.Blocks.Sources.RealExpression Row_airSplitNetTop(x = 0.28) annotation(Placement(transformation(extent = {{-357.04,-293.04},{-330.96,-266.96}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelon.Blocks.Sources.RealExpression Row_airSplitAi(x = 0.44) annotation(Placement(transformation(extent = {{-357.04,-333.04},{-330.96,-306.96}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelon.Blocks.Sources.RealExpression load_IT_air_bot(x = 22000) annotation(Placement(transformation(extent = {{-13.09,-13.09},{13.09,13.09}},origin = {-40.0,-368.0},rotation = 90.0)));
  .Modelica.Blocks.Sources.Constant FanWall_mFlowAirSetpoint(k = 52) annotation(Placement(transformation(extent = {{-359.72,29.82},{-339.74,49.8}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Sources.Constant CDU_TCS_mFlowSetpoint(k = 24) annotation(Placement(transformation(extent = {{-357.99,-89.99},{-338.01,-70.01}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Sources.Constant CDU_valveOpeningSetpoint(k = 1) annotation(Placement(transformation(extent = {{343.99,-70.0},{324.01,-50.0}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelon.Blocks.Sources.RealExpression HT_FWS_T_setpoint(x = 310.15) annotation(Placement(transformation(extent = {{-60.17,140.09},{-79.99,159.91}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelon.Blocks.Sources.RealExpression LT_FWS_T_setpoint(x = 296.15) annotation(Placement(transformation(extent = {{219.91,140.09},{200.09,159.91}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelon.Blocks.Sources.RealExpression Row_mFlowAirTotal(x = 26) annotation(Placement(transformation(extent = {{-13.04,-13.04},{13.04,13.04}},origin = {12.0,-366.0},rotation = 90.0)));
  .Modelon.Blocks.Sources.RealExpression load_IT_air_top(x = 22000) annotation(Placement(transformation(extent = {{-13.09,-13.09},{13.09,13.09}},origin = {-120.0,-368.0},rotation = 90.0)));

  /* Source and sink */
  .LiquidCooling.Sources.GasPressureSource HT_atmAir_return(
    p = 100000,
    redeclare replaceable package Medium = MediumAirTower) annotation(Placement(transformation(extent = {{-230.43,216.61},{-210.43,236.61}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sources.GasFlowSource LT_atmAir_supply(
    T = 301.15,
    use_T_in = false,
    redeclare replaceable package Medium = MediumAirTower,
    m_flow = 210) annotation(Placement(transformation(extent = {{163.57,220.29},{143.57,240.29}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sources.GasPressureSource LT_atmAir_return(
    redeclare replaceable package Medium = MediumAirTower,
    p = 100000) annotation(Placement(transformation(extent = {{39.57,220.65},{59.57,240.65}},origin = {0.0,0.0},rotation = 0.0)));

  /* Pipes */

  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe HT_FWS_returnPipe(
    redeclare package Medium = MediumFacility,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 20) annotation(Placement(transformation(extent = {{-10.26,-9.71},{10.26,9.71}},origin = {-228.43,96.28999999999999},rotation = 90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe HT_FWS_supplyPipe(
    redeclare package Medium = MediumFacility,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.30,
    L = 15) annotation(Placement(transformation(extent = {{-10.53,-10.53},{10.53,10.53}},origin = {-104.19,96.09},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe LT_FWS_returnPipe(
    L = 20,
    D = 0.3,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-10.26,-9.71},{10.26,9.71}},origin = {41.57,100.28999999999999},rotation = 90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe LT_FWS_supplyPipe(
    L = 15,
    D = 0.30,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-10.53,-10.53},{10.53,10.53}},origin = {161.57,100.28999999999999},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_returnHeader1(
    L = 5,
    D = 0.3,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {-310.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_supplyHeader1(
    L = 10,
    D = 0.3,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{-9.82,-9.61},{9.82,9.61}},origin = {-234.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_returnHeader2(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 5) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {-202.07,-170.24},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_supplyHeader2(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 10) annotation(Placement(transformation(extent = {{-9.82,-9.61},{9.82,9.61}},origin = {-132.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_returnHeader3(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 5) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {-90.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_supplyHeader3(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 10) annotation(Placement(transformation(extent = {{-9.82,-9.61},{9.82,9.61}},origin = {-12.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_returnHeader4(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 5) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {32.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_supplyHeader4(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 10) annotation(Placement(transformation(extent = {{-9.82,-9.61},{9.82,9.61}},origin = {112.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_returnHeader5(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 5) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {146.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_supplyHeader5(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 10) annotation(Placement(transformation(extent = {{-9.82,-9.61},{9.82,9.61}},origin = {226.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_returnHeader6(
    redeclare replaceable package Medium = MediumTechnical,redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,L = 5) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {260.0,-170.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_supplyHeader6(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 10) annotation(Placement(transformation(extent = {{-9.82,-9.61},{9.82,9.61}},origin = {332.0,-170.0},rotation = -90.0)));

  /* Pumps */
  .DataCenter.Facility.Pumps.PumpSimplified LT_CW_pump(
    m_flow = 10,
    use_flow_in = true,
    redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {161.57,190.29},rotation = 90.0)));
  .LiquidCooling.Volumes.LiquidVolume LT_FWS_bufferTank(
    redeclare replaceable package Medium = MediumFacility,
    V = 10.8) annotation(Placement(transformation(extent = {{131.57,142.29},{151.57,122.29}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Pumps.PumpSimplified HT_CW_pump(
    redeclare replaceable package Medium = MediumFacility,
    use_flow_in = true,
    m_flow = 10) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {-108.43,186.29},rotation = 90.0)));
  .LiquidCooling.Volumes.LiquidVolume HT_FWS_bufferTank(
    V = 10.8,
    redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-138.31,141.41},{-118.31,121.41}},origin = {0.0,0.0},rotation = 0.0)));

  /* Expansion volume */
  .LiquidCooling.Volumes.ExpansionVolume TCS_expVol1(
    redeclare package Medium = MediumTechnical,
    N = 3,
    p_start = 100000,
    V = 0.1,
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues) annotation(Placement(transformation(extent = {{7.44,-7.44},{-7.44,7.44}},origin = {-223.0,-147.71},rotation = -90.0)));
  .LiquidCooling.Volumes.ExpansionVolume HT_CW_expVol(
    p_start = 100000,
    N = 2,
    redeclare replaceable package Medium = MediumFacility,
    redeclare replaceable package GasMedium = MediumAir) annotation(Placement(transformation(extent = {{6.75,-6.75},{-6.75,6.75}},origin = {-256.43,176.29},rotation = 90.0)));
  .LiquidCooling.Volumes.ExpansionVolume HT_FWS_expVol(
    redeclare package Medium = MediumFacility,
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    V = 0.1,
    p_start = 100000,
    N = 2) annotation(Placement(transformation(extent = {{-7.53,-7.53},{7.53,7.53}},origin = {-257.37,120.05},rotation = 90.0)));
  .LiquidCooling.Volumes.ExpansionVolume LT_CW_expVol(
    redeclare replaceable package GasMedium = MediumAir,
    redeclare replaceable package Medium = MediumFacility,
    N = 2,
    p_start = 100000) annotation(Placement(transformation(extent = {{6.75,-6.75},{-6.75,6.75}},origin = {13.57,180.29},rotation = 90.0)));
  .LiquidCooling.Volumes.ExpansionVolume LT_FWS_expVol(
    N = 2,
    p_start = 100000,
    V = 0.1,
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-7.53,-7.53},{7.53,7.53}},origin = {13.36,122.75999999999999},rotation = 90.0)));
  .LiquidCooling.Volumes.ExpansionVolume TCS_expVol2(
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    V = 0.1,
    p_start = 100000,
    N = 3,
    redeclare package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{7.44,-7.44},{-7.44,7.44}},origin = {-116.0,-140.0},rotation = -90.0)));
  .LiquidCooling.Volumes.ExpansionVolume TCS_expVol3(
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    V = 0.1,
    p_start = 100000,
    N = 3,
    redeclare package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{7.44,-7.44},{-7.44,7.44}},origin = {0.3999999999999999,-139.11},rotation = -90.0)));
  .LiquidCooling.Volumes.ExpansionVolume TCS_expVol4(
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    V = 0.1,
    p_start = 100000,
    N = 3,
    redeclare package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{7.44,-7.44},{-7.44,7.44}},origin = {122.4,-135.11},rotation = -90.0)));
  .LiquidCooling.Volumes.ExpansionVolume TCS_expVol5(
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    V = 0.1,
    p_start = 100000,
    N = 3,
    redeclare package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{7.44,-7.44},{-7.44,7.44}},origin = {236.0,-136.0},rotation = -90.0)));
  .LiquidCooling.Volumes.ExpansionVolume TCS_expVol6(
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    V = 0.1,
    p_start = 100000,
    N = 3,
    redeclare package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{7.44,-7.44},{-7.44,7.44}},origin = {348.4,-135.11},rotation = -90.0)));

  /* Racks */
  .DataCenter.Facility.Pods.NetAiNetRow Row1(
    redeclare replaceable package MediumTechnical = MediumTechnical,
    redeclare replaceable package MediumAir = MediumAir,
    liquid_fraction = 0.87,
    T_start_air = 313.15,use_air_split = true) annotation(Placement(transformation(extent = {{-260.0,-240.0},{-280.0,-200.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Pods.NetAiNetRow Row2(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumTechnical = MediumTechnical,
    liquid_fraction = 0.87,T_start_air = 313.15,use_air_split = true) annotation(Placement(transformation(extent = {{-180.0,-240.0},{-160.0,-200.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Pods.NetAiNetRow Row3(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumTechnical = MediumTechnical,
    liquid_fraction = 0.87,T_start_air = 313.15,use_air_split = true) annotation(Placement(transformation(extent = {{-40.0,-240.0},{-60.0,-200.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Pods.NetAiNetRow Row4(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumTechnical = MediumTechnical,
    liquid_fraction = 0.87,T_start_air = 313.15,use_air_split = true) annotation(Placement(transformation(extent = {{60.0,-240.0},{80.0,-200.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Pods.NetAiNetRow Row5(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumTechnical = MediumTechnical,
    liquid_fraction = 0.87,T_start_air = 313.15,use_air_split = true) annotation(Placement(transformation(extent = {{200.0,-240.0},{180.0,-200.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Pods.NetAiNetRow Row6(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumTechnical = MediumTechnical,
    liquid_fraction = 0.87,T_start_air = 313.15,use_air_split = true) annotation(Placement(transformation(extent = {{280.0,-240.0},{300.0,-200.0}},origin = {0.0,0.0},rotation = 0.0)));

  /* CDU */
  .DataCenter.Facility.CDU.InRow.Vendors.Vertiv_XDU1350 CDU1(
    redeclare replaceable package MediumTechnical = MediumTechnical,
    redeclare replaceable package MediumFacility = MediumFacility) annotation(Placement(transformation(extent = {{-285.89,-125.89},{-254.11,-94.11}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.CDU.InRow.Vendors.Vertiv_XDU1350 CDU2(
    redeclare replaceable package MediumTechnical = MediumTechnical,
    redeclare replaceable package MediumFacility = MediumFacility) annotation(Placement(transformation(extent = {{-185.89,-125.89},{-154.11,-94.11}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.CDU.InRow.Vendors.Vertiv_XDU1350 CDU3(
    redeclare replaceable package MediumTechnical = MediumTechnical,
    redeclare replaceable package MediumFacility = MediumFacility) annotation(Placement(transformation(extent = {{-67.89,-125.89},{-36.11,-94.11}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.CDU.InRow.Vendors.Vertiv_XDU1350 CDU4(
    redeclare replaceable package MediumTechnical = MediumTechnical,
    redeclare replaceable package MediumFacility = MediumFacility) annotation(Placement(transformation(extent = {{54.11,-125.89},{85.89,-94.11}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.CDU.InRow.Vendors.Vertiv_XDU1350 CDU5(
    redeclare replaceable package MediumTechnical = MediumTechnical,
    redeclare replaceable package MediumFacility = MediumFacility) annotation(Placement(transformation(extent = {{172.11,-125.89},{203.89,-94.11}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.CDU.InRow.Vendors.Vertiv_XDU1350 CDU6(
    redeclare replaceable package MediumTechnical = MediumTechnical,
    redeclare replaceable package MediumFacility = MediumFacility) annotation(Placement(transformation(extent = {{274.11,-125.89},{305.89,-94.11}},origin = {0.0,0.0},rotation = 0.0)));

  /* Sensors */
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_supply_CDU1(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{-254.0,-160.0},{-274.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_return_CDU1(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{-296.0,-160.0},{-276.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_supply_CDU2(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{-142.8,-160.31},{-162.8,-140.31}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_return_CDU2(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{-184.0,-160.0},{-164.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_supply_CDU3(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{-30.0,-160.0},{-50.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_return_CDU3(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{-70.0,-160.0},{-50.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_supply_CDU4(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{90.0,-160.0},{70.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_return_CDU4(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{50.0,-160.0},{70.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_supply_CDU5(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{210.0,-160.0},{190.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_return_CDU5(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{170.0,-160.0},{190.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_supply_CDU6(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{318.0,-160.0},{298.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_TCS_return_CDU6(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{276.0,-160.0},{296.0,-140.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_LT_FWS_FW1_supply(
    redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-259.0,17.5},{-279.0,37.5}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_LT_FWS_FW1_return(
    redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-301.19,17.88},{-281.19,37.88}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.GasTemperatureSensor T_air_coldAisle_A(
    redeclare replaceable package Medium = MediumAir) annotation(Placement(transformation(extent = {{-260.93,-52.9},{-280.93,-32.9}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.GasTemperatureSensor T_air_hotAisle_A(
    redeclare replaceable package Medium = MediumAir) annotation(Placement(transformation(extent = {{-304.9,-52.69},{-284.9,-32.69}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_HT_FWS_return(
    redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-204.0,70.0},{-184.0,90.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_HT_FWS_supply(
    redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-122.27,70.27},{-142.27,90.27}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_LT_FWS_return(
    redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{58.36,69.34},{78.36,89.34}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_LT_FWS_supply(
    redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{140.16,69.01},{120.16,89.01}},origin = {0.0,0.0},rotation = 0.0)));

  /*Aisle */
  .DataCenter.Facility.Zones.ColdAisle coldAisle_A(
    N = 3,
    redeclare replaceable package Medium = MediumAir,
    V = 30) annotation(Placement(transformation(extent = {{-342.0,-242.0},{-322.0,-222.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Zones.ColdAisle coldAisle_B(
    redeclare replaceable package Medium = MediumAir,
    N = 3,
    V = 30) annotation(Placement(transformation(extent = {{-120.0,-242.0},{-100.0,-222.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Zones.ColdAisle coldAisle_C(
    redeclare replaceable package Medium = MediumAir,
    N = 3,
    V = 30) annotation(Placement(transformation(extent = {{120.0,-242.0},{140.0,-222.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Zones.HotAisle hotAisle_C(
    redeclare replaceable package Medium = MediumAir,
    N = 3,
    V = 30) annotation(Placement(transformation(extent = {{230.6,-241.4},{249.4,-222.6}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Zones.HotAisle hotAisle_B(
    redeclare replaceable package Medium = MediumAir,
    N = 3,
    V = 30) annotation(Placement(transformation(extent = {{0.0,-242.0},{20.0,-222.0}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Zones.HotAisle hotAisle_A(
    N = 3,
    redeclare replaceable package Medium = MediumAir,
    V = 30) annotation(Placement(transformation(extent = {{-230.0,-242.0},{-210.0,-222.0}},origin = {0.0,0.0},rotation = 0.0)));
  
  /* Fan Wall */
  .DataCenter.Facility.CRAH.Generic.Nominal FanWall1_2(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility, 
    m_flow_air_nominal = 52,
    m_flow_FWS_nominal = 16.33) annotation(Placement(transformation(extent = {{-304.57,-32.57},{-263.43,8.57}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.CRAH.Generic.Nominal FanWall3_4(
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumAir = MediumAir, 
    m_flow_air_nominal = 52, 
    m_flow_FWS_nominal = 16.33) annotation(Placement(transformation(extent = {{-50.57,-32.57},{-9.43,8.57}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.CRAH.Generic.Nominal FanWall5_6(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility, 
    m_flow_air_nominal = 52, 
    m_flow_FWS_nominal = 16.33) annotation(Placement(transformation(extent = {{195.43,-32.57},{236.57,8.57}},origin = {0.0,0.0},rotation = 0.0)));

  inner .DataCenter.Utilities.AggregateProperties.Aggregates.AggregatePowerConsumptions aggregatePowerConsumptions annotation(Placement(transformation(extent = {{-360.0,278.0},{-340.0,298.0}},origin = {0.0,0.0},rotation = 0.0)));
  inner .LiquidCooling.Settings_LCL settings_LCL(temperatureFromUpstream = true,positiveFlow = true) annotation(Placement(transformation(extent = {{-360.0,242.0},{-340.0,262.0}},origin = {0.0,0.0},rotation = 0.0)));



equation
  connect(HT_FWS_returnPipe.portA,HT_FWS_returnJoin.portB) annotation(Line(points = {{-228.43,86.02},{-228.43,75},{-228,75}},color = {0,0,255}));
  connect(HT_FWS_supplyPipe.portB,HT_FWS_supplySplit.portA) annotation(Line(points = {{-104.19,85.56},{-104.19,75.02}},color = {0,0,255}));
  connect(HT_FWS_returnPipe.portB,HT_FWS_expVol.portA[1]) annotation(Line(points = {{-228.43,106.54},{-228.43,120.05},{-250.6,120.05}},color = {0,0,255}));
  connect(HT_CW_mFlowSetpoint.y,HT_CW_pump.m_flow_in) annotation(Line(points = {{-80.28,185.38},{-75.83,185.38},{-75.83,185.28},{-102.43,185.28}},color = {0,0,127}));
  connect(HT_FWS_supplyPipe.portA,HT_FWS_bufferTank.portB) annotation(Line(points = {{-104.19,106.62},{-104.19,131.41},{-119.31,131.41}},color = {0,0,255}));
  connect(HT_FWS_mFlowSetpoint.y,HT_chillerWSE.mFlowFws) annotation(Line(points = {{-80.53,120},{-168.4,120},{-168.4,128}},color = {0,0,127}));
  connect(HT_FWS_expVol.portA[2],HT_chillerWSE.FWS_in) annotation(Line(points = {{-250.6,120.05},{-228.46,120.05},{-228.46,132},{-188,132}},color = {0,0,255}));
  connect(HT_CW_pump.portB,HT_chillerWSE.CW_in) annotation(Line(points = {{-108.43,176.28},{-108.43,168},{-148,168}},color = {0,0,255}));
  connect(HT_chillerWSE.FWS_out,HT_FWS_bufferTank.portA) annotation(Line(points = {{-148,132},{-137.31,132},{-137.31,131.41}},color = {0,0,255}));
  connect(HT_chillerWSE.CW_out,HT_CW_expVol.portA[1]) annotation(Line(points = {{-188,168},{-228.43,168},{-228.43,176.28},{-250.35,176.28}},color = {0,0,255}));
  connect(LT_FWS_returnPipe.portA,LT_FWS_returnJoin.portB) annotation(Line(points = {{41.57,90.02},{41.57,79.28}},color = {0,0,255}));
  connect(LT_FWS_supplyPipe.portB,LT_FWS_supplySplit.portA) annotation(Line(points = {{161.57,89.75},{161.57,79.01}},color = {0,0,255}));
  connect(LT_FWS_returnPipe.portB,LT_FWS_expVol.portA[1]) annotation(Line(points = {{41.57,110.54},{41.57,122.76},{20.13,122.76}},color = {0,0,255}));
  connect(LT_CW_mFlowSetpoint.y,LT_CW_pump.m_flow_in) annotation(Line(points = {{199.17,189.27},{194.17,189.27},{194.17,189.28},{167.57,189.28}},color = {0,0,127}));
  connect(LT_FWS_supplyPipe.portA,LT_FWS_bufferTank.portB) annotation(Line(points = {{161.57,110.81},{161.57,132.28},{150.57,132.28}},color = {0,0,255}));
  connect(LT_FWS_mFlowSetpoint.y,LT_chillerWSE.mFlowFws) annotation(Line(points = {{199.62,120},{101.17,120},{101.17,128.28}},color = {0,0,127}));
  connect(LT_FWS_expVol.portA[2],LT_chillerWSE.FWS_in) annotation(Line(points = {{20.13,122.76},{41.6,122.76},{41.6,132.28},{81.57,132.28}},color = {0,0,255}));
  connect(LT_CW_pump.portB,LT_chillerWSE.CW_in) annotation(Line(points = {{161.57,180.28},{161.57,168.28},{121.57,168.28}},color = {0,0,255}));
  connect(LT_chillerWSE.FWS_out,LT_FWS_bufferTank.portA) annotation(Line(points = {{121.57,132.28},{132.57,132.28}},color = {0,0,255}));
  connect(LT_chillerWSE.CW_out,LT_CW_expVol.portA[1]) annotation(Line(points = {{81.57,168.28},{41.57,168.28},{41.57,180.28},{19.65,180.28}},color = {0,0,255}));
  connect(HT_CW_pump.portA,HT_coolingTower.portB_prim) annotation(Line(points = {{-108.43,196.28},{-108.43,201.92},{-147.83,201.92}},color = {0,0,255}));
  connect(HT_CW_expVol.portA[2],HT_coolingTower.portA_prim) annotation(Line(points = {{-250.35,176.28},{-228.43,176.28},{-228.43,201.92},{-189.03,201.92}},color = {0,0,255}));
  connect(HT_coolingTower.portA_sec,HT_atmAir_supply.port) annotation(Line(points = {{-147.83,226.64},{-116.4,226.64},{-116.4,226.28},{-126.43,226.28}},color = {85,170,255}));
  connect(HT_coolingTower.portB_sec,HT_atmAir_return.port) annotation(Line(points = {{-189.03,226.64},{-199.93,226.64},{-199.93,226.61},{-210.43,226.61}},color = {85,170,255}));
  connect(LT_CW_pump.portA,LT_coolingTower.portB_prim) annotation(Line(points = {{161.57,200.28},{161.57,205.92},{122.17,205.92}},color = {0,0,255}));
  connect(LT_coolingTower.portA_sec,LT_atmAir_supply.port) annotation(Line(points = {{122.17,230.64},{153.6,230.64},{153.6,230.28},{143.57,230.28}},color = {85,170,255}));
  connect(LT_coolingTower.portB_sec,LT_atmAir_return.port) annotation(Line(points = {{80.97,230.64},{70.07,230.64},{70.07,230.65},{59.57,230.65}},color = {85,170,255}));
  connect(T_TCS_supply_CDU1.port,TCS_expVol1.portA[1]) annotation(Line(points = {{-254,-150},{-234.2,-150},{-234.2,-147.71},{-229.7,-147.71}},color = {0,0,255}));
  connect(T_TCS_return_CDU1.port,TCS_returnHeader1.portB) annotation(Line(points = {{-296,-150},{-310,-150},{-310,-160}},color = {0,0,255}));
  connect(TCS_expVol1.portA[2],TCS_supplyHeader1.portA) annotation(Line(points = {{-229.7,-147.71},{-234,-147.71},{-234,-160.18}},color = {0,0,255}));
  connect(CDU1.TCS_out,TCS_expVol1.portA[3]) annotation(Line(points = {{-254.11,-119.53},{-234.47,-119.53},{-234.47,-147.71},{-229.7,-147.71}},color = {0,0,255}));
  connect(TCS_supplyHeader1.portB,Row1.TCS_in) annotation(Line(points = {{-234,-179.82},{-234,-189.78},{-280,-189.78},{-280,-208}},color = {0,0,255}));
  connect(Row1.TCS_out,TCS_returnHeader1.portA) annotation(Line(points = {{-260,-208},{-260,-193.92},{-310,-193.92},{-310,-180}},color = {0,0,255}));
  connect(TCS_returnHeader1.portB,CDU1.TCS_in) annotation(Line(points = {{-310,-160},{-310,-119.53},{-285.89,-119.53}},color = {0,0,255}));
  connect(T_TCS_supply_CDU2.port,TCS_expVol2.portA[1]) annotation(Line(points = {{-142.8,-150.31},{-132,-150.31},{-132,-140},{-122.7,-140}},color = {0,0,255}));
  connect(TCS_expVol2.portA[2],TCS_supplyHeader2.portA) annotation(Line(points = {{-122.7,-140},{-132,-140},{-132,-160.18}},color = {0,0,255}));
  connect(T_TCS_return_CDU2.port,TCS_returnHeader2.portB) annotation(Line(points = {{-184,-150},{-202.07,-150},{-202.07,-160.24}},color = {0,0,255}));
  connect(CDU2.TCS_out,TCS_expVol2.portA[3]) annotation(Line(points = {{-154.11,-119.53},{-132,-119.53},{-132,-140},{-122.7,-140}},color = {0,0,255}));
  connect(TCS_returnHeader2.portB,CDU2.TCS_in) annotation(Line(points = {{-202.07,-160.24},{-202.07,-119.53},{-185.89,-119.53}},color = {0,0,255}));
  connect(T_TCS_supply_CDU3.port,TCS_expVol3.portA[1]) annotation(Line(points = {{-30,-150},{-12,-150},{-12,-139.11},{-6.3,-139.11}},color = {0,0,255}));
  connect(TCS_expVol3.portA[2],TCS_supplyHeader3.portA) annotation(Line(points = {{-6.3,-139.11},{-12,-139.11},{-12,-160.18}},color = {0,0,255}));
  connect(T_TCS_return_CDU3.port,TCS_returnHeader3.portB) annotation(Line(points = {{-70,-150},{-90,-150},{-90,-160}},color = {0,0,255}));
  connect(T_TCS_supply_CDU4.port,TCS_expVol4.portA[1]) annotation(Line(points = {{90,-150},{112,-150},{112,-135.11},{115.7,-135.11}},color = {0,0,255}));
  connect(TCS_expVol4.portA[2],TCS_supplyHeader4.portA) annotation(Line(points = {{115.7,-135.11},{112,-135.11},{112,-160.18}},color = {0,0,255}));
  connect(T_TCS_return_CDU4.port,TCS_returnHeader4.portB) annotation(Line(points = {{50,-150},{32,-150},{32,-160}},color = {0,0,255}));
  connect(T_TCS_supply_CDU5.port,TCS_expVol5.portA[1]) annotation(Line(points = {{210,-150},{226,-150},{226,-136},{229.3,-136}},color = {0,0,255}));
  connect(TCS_expVol5.portA[2],TCS_supplyHeader5.portA) annotation(Line(points = {{229.3,-136},{226,-136},{226,-160.18}},color = {0,0,255}));
  connect(T_TCS_return_CDU5.port,TCS_returnHeader5.portB) annotation(Line(points = {{170,-150},{146,-150},{146,-160}},color = {0,0,255}));
  connect(T_TCS_supply_CDU6.port,TCS_expVol6.portA[1]) annotation(Line(points = {{318,-150},{332,-150},{332,-135.11},{341.7,-135.11}},color = {0,0,255}));
  connect(TCS_expVol6.portA[2],TCS_supplyHeader6.portA) annotation(Line(points = {{341.7,-135.11},{332,-135.11},{332,-160.18}},color = {0,0,255}));
  connect(T_TCS_return_CDU6.port,TCS_returnHeader6.portB) annotation(Line(points = {{276,-150},{260,-150},{260,-160}},color = {0,0,255}));
  connect(Row3.TCS_out,TCS_returnHeader3.portA) annotation(Line(points = {{-40,-208},{-40,-193.92},{-90,-193.92},{-90,-180}},color = {0,0,255}));
  connect(TCS_supplyHeader3.portB,Row3.TCS_in) annotation(Line(points = {{-12,-179.82},{-12,-189.15},{-60,-189.15},{-60,-208}},color = {0,0,255}));
  connect(CDU3.TCS_out,TCS_expVol3.portA[3]) annotation(Line(points = {{-36.11,-119.53},{-12,-119.53},{-12,-139.11},{-6.3,-139.11}},color = {0,0,255}));
  connect(TCS_returnHeader3.portB,CDU3.TCS_in) annotation(Line(points = {{-90,-160},{-90,-119.53},{-67.89,-119.53}},color = {0,0,255}));
  connect(TCS_returnHeader4.portB,CDU4.TCS_in) annotation(Line(points = {{32,-160},{32,-119.53},{54.11,-119.53}},color = {0,0,255}));
  connect(CDU4.TCS_out,TCS_expVol4.portA[3]) annotation(Line(points = {{85.89,-119.53},{112,-119.53},{112,-135.11},{115.7,-135.11}},color = {0,0,255}));
  connect(Row5.TCS_out,TCS_returnHeader5.portA) annotation(Line(points = {{200,-208},{200,-193.92},{146,-193.92},{146,-180}},color = {0,0,255}));
  connect(TCS_returnHeader5.portB,CDU5.TCS_in) annotation(Line(points = {{146,-160},{146,-119.53},{172.11,-119.53}},color = {0,0,255}));
  connect(CDU5.TCS_out,TCS_expVol5.portA[3]) annotation(Line(points = {{203.89,-119.53},{226,-119.53},{226,-136},{229.3,-136}},color = {0,0,255}));
  connect(TCS_supplyHeader5.portB,Row5.TCS_in) annotation(Line(points = {{226,-179.82},{226,-189.11},{180,-189.11},{180,-208}},color = {0,0,255}));
  connect(TCS_returnHeader6.portB,CDU6.TCS_in) annotation(Line(points = {{260,-160},{260,-119.53},{274.11,-119.53}},color = {0,0,255}));
  connect(CDU6.TCS_out,TCS_expVol6.portA[3]) annotation(Line(points = {{305.89,-119.53},{332,-119.53},{332,-135.11},{341.7,-135.11}},color = {0,0,255}));
  connect(hotAisle_A.port[1],Row1.air_out) annotation(Line(points = {{-220,-232},{-260,-232}},color = {85,170,255}));
  connect(hotAisle_A.port[2],Row2.air_out) annotation(Line(points = {{-220,-232},{-180,-232}},color = {85,170,255}));
  connect(Row2.air_in,coldAisle_B.port[1]) annotation(Line(points = {{-160,-232},{-110,-232}},color = {85,170,255}));
  connect(Row4.air_in,coldAisle_C.port[1]) annotation(Line(points = {{80,-232},{130,-232}},color = {85,170,255}));
  connect(HT_FWS_supplySplit.portB[1],CDU6.FWS_in) annotation(Line(points = {{-104.19,57.56},{-104.19,-65.17},{319.84,-65.17},{319.84,-100.47},{305.89,-100.47}},color = {0,0,255}));
  connect(HT_FWS_supplySplit.portB[2],CDU5.FWS_in) annotation(Line(points = {{-104.19,57.56},{-104.19,-64.9},{219.63,-64.9},{219.63,-100.47},{203.89,-100.47}},color = {0,0,255}));
  connect(HT_FWS_supplySplit.portB[3],CDU4.FWS_in) annotation(Line(points = {{-104.19,57.56},{-104.19,-65.17},{100.74,-65.17},{100.74,-100.47},{85.89,-100.47}},color = {0,0,255}));
  connect(HT_FWS_supplySplit.portB[4],CDU3.FWS_in) annotation(Line(points = {{-104.19,57.56},{-104.19,-64.96},{-19.67,-64.96},{-19.67,-100.47},{-36.11,-100.47}},color = {0,0,255}));
  connect(HT_FWS_supplySplit.portB[5],CDU2.FWS_in) annotation(Line(points = {{-104.19,57.56},{-104.19,-64.79},{-132.77,-64.79},{-132.77,-100.47},{-154.11,-100.47}},color = {0,0,255}));
  connect(HT_FWS_supplySplit.portB[6],CDU1.FWS_in) annotation(Line(points = {{-104.19,57.56},{-104.19,-64.85},{-254.11,-64.85},{-254.11,-100.47}},color = {0,0,255}));
  connect(HT_FWS_returnJoin.portA[1],CDU1.FWS_out) annotation(Line(points = {{-228,57},{-228,-70.95},{-313.59,-70.95},{-313.59,-100.47},{-285.89,-100.47}},color = {0,0,255}));
  connect(HT_FWS_returnJoin.portA[2],CDU2.FWS_out) annotation(Line(points = {{-228,57},{-228,-70.98},{-189.25,-70.98},{-189.25,-100.47},{-185.89,-100.47}},color = {0,0,255}));
  connect(HT_FWS_returnJoin.portA[3],CDU3.FWS_out) annotation(Line(points = {{-228,57},{-228,-71.12},{-85.74,-71.12},{-85.74,-100.47},{-67.89,-100.47}},color = {0,0,255}));
  connect(HT_FWS_returnJoin.portA[4],CDU4.FWS_out) annotation(Line(points = {{-228,57},{-228,-70.79},{46,-70.79},{46,-100.47},{54.11,-100.47}},color = {0,0,255}));
  connect(HT_FWS_returnJoin.portA[5],CDU5.FWS_out) annotation(Line(points = {{-228,57},{-228,-71.04},{160,-71.04},{160,-100.47},{172.11,-100.47}},color = {0,0,255}));
  connect(HT_FWS_returnJoin.portA[6],CDU6.FWS_out) annotation(Line(points = {{-228,57},{-228,-70.82},{265.06,-70.82},{265.06,-100.47},{274.11,-100.47}},color = {0,0,255}));
  connect(hotAisle_A.port[3],FanWall1_2.air_in) annotation(Line(points = {{-220,-232},{-220,-51.1},{-320,-51.1},{-320,-24.34},{-304.57,-24.34}},color = {85,170,255}));
  connect(LT_FWS_supplySplit.portB[3],FanWall1_2.FWS_in) annotation(Line(points = {{161.57,61.56},{161.57,54.98},{-246.36,54.98},{-246.36,0.34},{-263.43,0.34}},color = {0,0,255}));
  connect(FanWall1_2.FWS_out,LT_FWS_returnJoin.portA[3]) annotation(Line(points = {{-304.57,0.34},{-320,0.34},{-320,48.29},{41.57,48.29},{41.57,61.29}},color = {0,0,255}));
  connect(FanWall_mFlowAirSetpoint.y,FanWall1_2.m_flow_air) annotation(Line(points = {{-338.74,39.81},{-327.23,39.81},{-327.23,-12},{-307.86,-12}},color = {0,0,127}));
  connect(LT_FWS_supplySplit.portB[2],FanWall3_4.FWS_in) annotation(Line(points = {{161.57,61.56},{161.57,55.12},{0,55.12},{0,0.34},{-9.43,0.34}},color = {0,0,255}));
  connect(FanWall3_4.FWS_out,LT_FWS_returnJoin.portA[2]) annotation(Line(points = {{-50.57,0.34},{-60,0.34},{-60,48.35},{41.57,48.35},{41.57,61.29}},color = {0,0,255}));
  connect(FanWall_mFlowAirSetpoint.y,FanWall3_4.m_flow_air) annotation(Line(points = {{-338.74,39.81},{-75.18,39.81},{-75.18,-12},{-53.86,-12}},color = {0,0,127}));
  connect(LT_FWS_supplySplit.portB[1],FanWall5_6.FWS_in) annotation(Line(points = {{161.57,61.56},{161.57,55.22},{254.28,55.22},{254.28,0.34},{236.57,0.34}},color = {0,0,255}));
  connect(FanWall5_6.FWS_out,LT_FWS_returnJoin.portA[1]) annotation(Line(points = {{195.43,0.34},{180,0.34},{180,48.19},{41.57,48.19},{41.57,61.29}},color = {0,0,255}));
  connect(FanWall_mFlowAirSetpoint.y,FanWall5_6.m_flow_air) annotation(Line(points = {{-338.74,39.81},{167.98,39.81},{167.98,-12},{192.14,-12}},color = {0,0,127}));
  connect(FanWall1_2.FWS_in,T_LT_FWS_FW1_supply.port) annotation(Line(points = {{-263.43,0.34},{-253,0.34},{-253,27.5},{-259,27.5}},color = {0,0,255}));
  connect(FanWall1_2.FWS_out,T_LT_FWS_FW1_return.port) annotation(Line(points = {{-304.57,0.34},{-310.57,0.34},{-310.57,27.88},{-301.19,27.88}},color = {0,0,255}));
  connect(FanWall1_2.air_in,T_air_hotAisle_A.port) annotation(Line(points = {{-304.57,-24.34},{-314.73,-24.34},{-314.73,-42.69},{-304.9,-42.69}},color = {85,170,255}));
  connect(FanWall1_2.air_out,T_air_coldAisle_A.port) annotation(Line(points = {{-263.43,-24.34},{-253.44,-24.34},{-253.44,-42.9},{-260.93,-42.9}},color = {85,170,255}));
    connect(FanWall3_4.air_out,coldAisle_B.port[2]) annotation(Line(points = {{-9.43,-24.34},{0,-24.34},{0,-54.04},{-110,-54.04},{-110,-232}},color = {85,170,255}));
    connect(hotAisle_B.port[1],Row4.air_out) annotation(Line(points = {{10,-232},{60,-232}},color = {85,170,255}));
    connect(FanWall3_4.air_in,hotAisle_B.port[2]) annotation(Line(points = {{-50.57,-24.34},{-56.57,-24.34},{-56.57,-49.08},{10,-49.08},{10,-232}},color = {85,170,255}));
    connect(coldAisle_B.port[3],Row3.air_in) annotation(Line(points = {{-110,-232},{-60,-232}},color = {85,170,255}));
    connect(Row3.air_out,hotAisle_B.port[3]) annotation(Line(points = {{-40,-232},{10,-232}},color = {85,170,255}));
    connect(FanWall5_6.air_out,coldAisle_C.port[2]) annotation(Line(points = {{236.57,-24.34},{242.57,-24.34},{242.57,-54.16},{130,-54.16},{130,-232}},color = {85,170,255}));
    connect(hotAisle_C.port[1],Row6.air_out) annotation(Line(points = {{240,-232},{280,-232}},color = {85,170,255}));
    connect(FanWall5_6.air_in,hotAisle_C.port[2]) annotation(Line(points = {{195.43,-24.34},{189.43,-24.34},{189.43,-48.87},{240,-48.87},{240,-232}},color = {85,170,255}));
    connect(coldAisle_C.port[3],Row5.air_in) annotation(Line(points = {{130,-232},{180,-232}},color = {85,170,255}));
    connect(hotAisle_C.port[3],Row5.air_out) annotation(Line(points = {{240,-232},{200,-232}},color = {85,170,255}));
    connect(LT_FWS_T_setpoint.y,LT_chillerWSE.TSet_in) annotation(Line(points = {{199.1,150},{161.33,150},{161.33,150.29},{123.57,150.29}},color = {0,0,127}));
    connect(HT_FWS_T_setpoint.y,HT_chillerWSE.TSet_in) annotation(Line(points = {{-80.98,150},{-146,150}},color = {0,0,127}));
    connect(CDU_TCS_mFlowSetpoint.y,CDU1.m_flow_TCS_set) annotation(Line(points = {{-337.01,-80},{-326.56,-80},{-326.56,-110},{-288.43,-110}},color = {0,0,127}));
    connect(CDU_TCS_mFlowSetpoint.y,CDU2.m_flow_TCS_set) annotation(Line(points = {{-337.01,-80},{-199.76,-80},{-199.76,-110},{-188.43,-110}},color = {0,0,127}));
    connect(CDU_TCS_mFlowSetpoint.y,CDU3.m_flow_TCS_set) annotation(Line(points = {{-337.01,-80},{-92.48,-80},{-92.48,-110},{-70.43,-110}},color = {0,0,127}));
    connect(CDU_TCS_mFlowSetpoint.y,CDU4.m_flow_TCS_set) annotation(Line(points = {{-337.01,-80},{40,-80},{40,-110},{51.57,-110}},color = {0,0,127}));
    connect(CDU_TCS_mFlowSetpoint.y,CDU5.m_flow_TCS_set) annotation(Line(points = {{-337.01,-80},{152.95,-80},{152.95,-110},{169.57,-110}},color = {0,0,127}));
    connect(CDU_TCS_mFlowSetpoint.y,CDU6.m_flow_TCS_set) annotation(Line(points = {{-337.01,-80},{260,-80},{260,-110},{271.57,-110}},color = {0,0,127}));
    connect(coldAisle_A.port[1],Row1.air_in) annotation(Line(points = {{-332,-232},{-280,-232}},color = {85,170,255}));
    connect(coldAisle_A.port[2],Row6.air_in) annotation(Line(points = {{-332,-232},{-320,-232},{-320,-260},{340,-260},{340,-232},{300,-232}},color = {85,170,255}));
    connect(FanWall1_2.air_out,coldAisle_A.port[3]) annotation(Line(points = {{-263.43,-24.34},{-248,-24.34},{-248,-54.66},{-332,-54.66},{-332,-232}},color = {85,170,255}));
    connect(HT_FWS_supplySplit.portA,T_HT_FWS_supply.port) annotation(Line(points = {{-104.19,75.02},{-104.19,80.27},{-122.27,80.27}},color = {0,0,255}));
    connect(HT_FWS_returnJoin.portB,T_HT_FWS_return.port) annotation(Line(points = {{-228,75},{-228,80},{-204,80}},color = {0,0,255}));
    connect(LT_FWS_returnJoin.portB,T_LT_FWS_return.port) annotation(Line(points = {{41.57,79.29},{54,79.29},{54,79.34},{58.36,79.34}},color = {0,0,255}));
    connect(LT_FWS_supplySplit.portA,T_LT_FWS_supply.port) annotation(Line(points = {{161.57,79.02},{146,79.02},{146,79.01},{140.16,79.01}},color = {0,0,255}));
    connect(Row6.TCS_out,TCS_returnHeader6.portA) annotation(Line(points = {{280,-208},{280,-193.92},{260,-193.92},{260,-180}},color = {0,0,255}));
    connect(Row6.TCS_in,TCS_supplyHeader6.portB) annotation(Line(points = {{300,-208},{300,-193.82},{332,-193.82},{332,-179.82}},color = {0,0,255}));
    connect(Row4.TCS_in,TCS_supplyHeader4.portB) annotation(Line(points = {{80,-208},{80,-193.82},{112,-193.82},{112,-179.82}},color = {0,0,255}));
    connect(Row4.TCS_out,TCS_returnHeader4.portA) annotation(Line(points = {{60,-208},{60,-193.92},{32,-193.92},{32,-180}},color = {0,0,255}));
    connect(Row2.TCS_out,TCS_returnHeader2.portA) annotation(Line(points = {{-180,-208},{-180,-194.04},{-202.07,-194.04},{-202.07,-180.24}},color = {0,0,255}));
    connect(Row2.TCS_in,TCS_supplyHeader2.portB) annotation(Line(points = {{-160,-208},{-160,-193.82},{-132,-193.82},{-132,-179.82}},color = {0,0,255}));
    connect(CDU_valveOpeningSetpoint.y,CDU6.valve_opening) annotation(Line(points = {{323.01,-60},{277.29,-60},{277.29,-91.89}},color = {0,0,127}));
    connect(CDU_valveOpeningSetpoint.y,CDU5.valve_opening) annotation(Line(points = {{323.01,-60},{175.29,-60},{175.29,-91.89}},color = {0,0,127}));
    connect(CDU_valveOpeningSetpoint.y,CDU4.valve_opening) annotation(Line(points = {{323.01,-60},{57.29,-60},{57.29,-91.89}},color = {0,0,127}));
    connect(CDU_valveOpeningSetpoint.y,CDU3.valve_opening) annotation(Line(points = {{323.01,-60},{-64.71,-60},{-64.71,-91.89}},color = {0,0,127}));
    connect(CDU_valveOpeningSetpoint.y,CDU2.valve_opening) annotation(Line(points = {{323.01,-60},{-182.71,-60},{-182.71,-91.89}},color = {0,0,127}));
    connect(CDU_valveOpeningSetpoint.y,CDU1.valve_opening) annotation(Line(points = {{323.01,-60},{-282.71,-60},{-282.71,-91.89}},color = {0,0,127}));
    connect(LT_CW_expVol.portA[2],LT_coolingTower.portA_prim) annotation(Line(points = {{19.65,180.29},{41.72,180.29},{41.72,205.93},{80.97,205.93}},color = {0,0,255}));
    connect(Row_mFlowAirTotal.y,Row1.m_flow_air_total) annotation(Line(points = {{12,-351.66},{12,-345.66},{-308,-345.66},{-308,-237},{-281,-237}},color = {0,0,127}));
    connect(Row_mFlowAirTotal.y,Row2.m_flow_air_total) annotation(Line(points = {{12,-351.66},{12,-346},{-122,-346},{-122,-237},{-159,-237}},color = {0,0,127}));
    connect(Row_mFlowAirTotal.y,Row3.m_flow_air_total) annotation(Line(points = {{12,-351.66},{12,-345.66},{-88,-345.66},{-88,-237},{-61,-237}},color = {0,0,127}));
    connect(Row_mFlowAirTotal.y,Row4.m_flow_air_total) annotation(Line(points = {{12,-351.66},{12,-346},{112,-346},{112,-237},{81,-237}},color = {0,0,127}));
    connect(Row_mFlowAirTotal.y,Row5.m_flow_air_total) annotation(Line(points = {{12,-351.66},{12,-346},{148,-346},{148,-237},{179,-237}},color = {0,0,127}));
    connect(Row_mFlowAirTotal.y,Row6.m_flow_air_total) annotation(Line(points = {{12,-351.66},{12,-346},{336,-346},{336,-237},{301,-237}},color = {0,0,127}));
    connect(load_IT_air_top.y,Row1.load_IT_air_top) annotation(Line(points = {{-120,-353.6},{-120,-346},{-268,-346},{-268,-241}},color = {0,0,127}));
    connect(load_IT_air_top.y,Row2.load_IT_air_top) annotation(Line(points = {{-120,-353.6},{-120,-346},{-172,-346},{-172,-241}},color = {0,0,127}));
    connect(load_IT_air_top.y,Row3.load_IT_air_top) annotation(Line(points = {{-120,-353.6},{-120,-346},{-48,-346},{-48,-241}},color = {0,0,127}));
    connect(load_IT_air_top.y,Row4.load_IT_air_top) annotation(Line(points = {{-120,-353.6},{-120,-346},{68,-346},{68,-241}},color = {0,0,127}));
    connect(load_IT_air_top.y,Row5.load_IT_air_top) annotation(Line(points = {{-120,-353.6},{-120,-346},{192,-346},{192,-241}},color = {0,0,127}));
    connect(load_IT_air_top.y,Row6.load_IT_air_top) annotation(Line(points = {{-120,-353.6},{-120,-346},{288,-346},{288,-241}},color = {0,0,127}));
    connect(load_IT_hybrid.y,Row1.load_IT_hybrid) annotation(Line(points = {{-80,-353.6},{-80,-346},{-270,-346},{-270,-241}},color = {0,0,127}));
    connect(load_IT_hybrid.y,Row2.load_IT_hybrid) annotation(Line(points = {{-80,-353.6},{-80,-346},{-170,-346},{-170,-241}},color = {0,0,127}));
    connect(load_IT_hybrid.y,Row3.load_IT_hybrid) annotation(Line(points = {{-80,-353.6},{-80,-346},{-50,-346},{-50,-241}},color = {0,0,127}));
    connect(load_IT_hybrid.y,Row4.load_IT_hybrid) annotation(Line(points = {{-80,-353.6},{-80,-346},{70,-346},{70,-241}},color = {0,0,127}));
    connect(load_IT_hybrid.y,Row5.load_IT_hybrid) annotation(Line(points = {{-80,-353.6},{-80,-346},{190,-346},{190,-241}},color = {0,0,127}));
    connect(load_IT_hybrid.y,Row6.load_IT_hybrid) annotation(Line(points = {{-80,-353.6},{-80,-346},{290,-346},{290,-241}},color = {0,0,127}));
    connect(load_IT_air_bot.y,Row1.load_IT_air_bot) annotation(Line(points = {{-40,-353.6},{-40,-346},{-272,-346},{-272,-241}},color = {0,0,127}));
    connect(load_IT_air_bot.y,Row2.load_IT_air_bot) annotation(Line(points = {{-40,-353.6},{-40,-346},{-168,-346},{-168,-241}},color = {0,0,127}));
    connect(load_IT_air_bot.y,Row3.load_IT_air_bot) annotation(Line(points = {{-40,-353.6},{-40,-346},{-52,-346},{-52,-241}},color = {0,0,127}));
    connect(load_IT_air_bot.y,Row4.load_IT_air_bot) annotation(Line(points = {{-40,-353.6},{-40,-346},{72,-346},{72,-241}},color = {0,0,127}));
    connect(load_IT_air_bot.y,Row5.load_IT_air_bot) annotation(Line(points = {{-40,-353.6},{-40,-346},{188,-346},{188,-241}},color = {0,0,127}));
    connect(load_IT_air_bot.y,Row6.load_IT_air_bot) annotation(Line(points = {{-40,-353.6},{-40,-346},{292,-346},{292,-241}},color = {0,0,127}));
    connect(Row_airSplitNetTop.y,Row1.air_split[1]) annotation(Line(points = {{-329.66,-280},{-300,-280},{-300,-226},{-281,-226}},color = {0,0,127}));
    connect(Row_airSplitAi.y,Row1.air_split[2]) annotation(Line(points = {{-329.66,-320},{-304,-320},{-304,-226},{-281,-226}},color = {0,0,127}));
    connect(Row_airSplitNetTop.y,Row2.air_split[1]) annotation(Line(points = {{-329.66,-280},{-130,-280},{-130,-226},{-159,-226}},color = {0,0,127}));
    connect(Row_airSplitAi.y,Row2.air_split[2]) annotation(Line(points = {{-329.66,-320},{-126,-320},{-126,-226},{-159,-226}},color = {0,0,127}));
    connect(Row_airSplitNetTop.y,Row3.air_split[1]) annotation(Line(points = {{-329.66,-280},{-80,-280},{-80,-226},{-61,-226}},color = {0,0,127}));
    connect(Row_airSplitAi.y,Row3.air_split[2]) annotation(Line(points = {{-329.66,-320},{-84,-320},{-84,-226},{-61,-226}},color = {0,0,127}));
    connect(Row_airSplitNetTop.y,Row4.air_split[1]) annotation(Line(points = {{-329.66,-280},{104,-280},{104,-226},{81,-226}},color = {0,0,127}));
    connect(Row_airSplitAi.y,Row4.air_split[2]) annotation(Line(points = {{-329.66,-320},{108,-320},{108,-226},{81,-226}},color = {0,0,127}));
    connect(Row_airSplitNetTop.y,Row5.air_split[1]) annotation(Line(points = {{-329.66,-280},{156,-280},{156,-226},{179,-226}},color = {0,0,127}));
    connect(Row_airSplitAi.y,Row5.air_split[2]) annotation(Line(points = {{-329.66,-320},{152,-320},{152,-226},{179,-226}},color = {0,0,127}));
    connect(Row_airSplitNetTop.y,Row6.air_split[1]) annotation(Line(points = {{-329.66,-280},{328,-280},{328,-226},{301,-226}},color = {0,0,127}));
    connect(Row_airSplitAi.y,Row6.air_split[2]) annotation(Line(points = {{-329.66,-320},{332,-320},{332,-226},{301,-226}},color = {0,0,127}));

    annotation(Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-360,-380},{360,300}})),
      Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>", info="<html>
<h4>Overview</h4>
<p>
  System-level model of a ~7&nbsp;MW IT load data centre based on the
  <strong>Schneider Electric EcoStruxure Reference Design for GB200 NVL72-Based AI Data Centers</strong>
  (document ref.&nbsp;<a href=\"https://download.schneider-electric.com/files?p_enDocType=Other+technical+guide&amp;p_File_Name=RD108DSR7-GB200.pdf&amp;p_Doc_Ref=RD108DSR0\">RD108DSR0</a>).
  The model implements a dual-loop waterside cooling architecture: a High-Temperature (HT) loop
  serves six CDU-based liquid-cooled hybrid rack rows via Vertiv XDU1350 units, and a
  Low-Temperature (LT) loop drives three CRAH FanWall units for supplementary air-side cooling
  of air-cooled rack sections in the same rows. Both loops include a waterside economizer (WSE) for
  free-cooling operation.
</p>
<p>
  <b>Simulation note:</b> This model contains six
  <a href=\"modelica://DataCenter.Facility.Pods.NetAiNetRow\">NetAiNetRow</a>
  instances, each internally instantiating 8&nbsp;hybrid racks and 8&nbsp;air-cooled racks
  (4&nbsp;top + 4&nbsp;bottom) as discrete components. The large number of state variables may make simulations significantly slower than
  single-row examples. For fast parametric sweeps, consider replacing the individual rack counts
  (<code>n_hybrid_rack</code>, <code>n_air_rack_top</code>, <code>n_air_rack_bot</code>) and
  per-rack IT loads with a single lumped heat source representing the aggregate row IT load.
  This removes per-rack heat capacitance states from the system equations and substantially
  reduces stiffness and simulation time.
</p>

<h4>Reference Design Specifications</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Parameter</th><th>Value</th></tr>
  <tr><td>Total IT load</td><td>~7.4&nbsp;MW</td></tr>
  <tr><td>Server rows</td><td>6 (Row1&nbsp;&hellip;&nbsp;Row6)</td></tr>
  <tr><td>Hybrid racks per row</td><td>8 (liquid-cooled, GB200-based)</td></tr>
  <tr><td>Air-cooled racks per row</td><td>8 (4 top + 4 bottom)</td></tr>
  <tr><td>IT load per hybrid rack</td><td>132&nbsp;kW</td></tr>
  <tr><td>IT load per air-cooled rack</td><td>22&nbsp;kW</td></tr>
  <tr><td>Liquid fraction (hybrid racks)</td><td>0.87</td></tr>
  <tr><td>CDU</td><td>Vertiv XDU1350 (1350&nbsp;kW nominal)</td></tr>
  <tr><td>CRAH</td><td><a href=\"modelica://DataCenter.Facility.CRAH.Generic.Nominal\">Generic.Nominal</a> — 624&nbsp;kW per FanWall pair, eps-NTU parameterised</td></tr>
  <tr><td>Chiller — HT loop</td><td>Carrier 19FA, 5651&nbsp;kW, COP&nbsp;5.50</td></tr>
  <tr><td>Chiller — LT loop</td><td>McQuay PFH, 2043&nbsp;kW, COP&nbsp;8.44</td></tr>
  <tr><td>Ambient design temperature</td><td>28&nbsp;&deg;C (301.15&nbsp;K)</td></tr>
</table>

<h4>Fluid Loops</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Loop</th><th>Supply Temp.</th><th>Return Temp.</th><th>Flow</th><th>Fluid</th></tr>
  <tr><td>HT facility water (FWS)</td><td>37&nbsp;&deg;C (310.15&nbsp;K)</td><td>~47&nbsp;&deg;C</td><td>145&nbsp;kg/s</td><td>EthyleneGlycolWater20</td></tr>
  <tr><td>LT facility water (FWS)</td><td>23&nbsp;&deg;C (296.15&nbsp;K)</td><td>~33&nbsp;&deg;C</td><td>49&nbsp;kg/s</td><td>EthyleneGlycolWater20</td></tr>
  <tr><td>HT condenser water (CW)</td><td>28&nbsp;&deg;C (ambient)</td><td>~37&nbsp;&deg;C</td><td>165&nbsp;kg/s</td><td>EthyleneGlycolWater20</td></tr>
  <tr><td>LT condenser water (CW)</td><td>28&nbsp;&deg;C (ambient)</td><td>~33&nbsp;&deg;C</td><td>54&nbsp;kg/s</td><td>EthyleneGlycolWater20</td></tr>
  <tr><td>TCS (CDU &rarr; hybrid racks)</td><td>~40&nbsp;&deg;C</td><td>~50&nbsp;&deg;C</td><td>24&nbsp;kg/s per CDU</td><td>EthyleneGlycolWater20</td></tr>
</table>

<h4>Model Assumptions and Simplifications</h4>
<p>
  The following assumptions and limitations apply to this model:
</p>
<ol>
  <li>
    <strong>HT chiller performance record &mdash; known limitation</strong> &mdash;
    The Carrier 19FA record
    (<code>ReformEIRChiller_Carrier_19FA_5651kW_5_50COP_Vanes</code>) is calibrated for
    chilled-water leaving temperatures of 4.44&ndash;8.89&nbsp;&deg;C. At the HT loop design
    setpoint of 37&nbsp;&deg;C the capFunT polynomial evaluates to essentially zero, so the
    compressor contributes negligible mechanical cooling. This is by design: at a 28&nbsp;&deg;C
    ambient the waterside economizer provides the full HT load via free cooling without activating
    the compressor. If mechanical cooling is required at this setpoint, replace the Carrier 19FA
    record with one calibrated for high-temperature chilled water (&ge;&nbsp;30&nbsp;&deg;C
    TEvaLvg), or switch to the physics-based high-fidelity <code>LiquidToLiquid</code> chiller
    model, which has no polynomial extrapolation limitation.
  </li>
  <li>
    <strong>HT cooling tower sizing</strong> &mdash;
    Under full HT load (~5.5&nbsp;MW) the dry cooling tower with the current air-flow setting
    (650&nbsp;kg/s) returns condenser water at ~37&nbsp;&deg;C rather than the 28&nbsp;&deg;C
    ambient design point. This constrains WSE FWS supply to ~43&nbsp;&deg;C instead of the
    37&nbsp;&deg;C setpoint. Increasing the HT cooling tower air flow to ~1000&nbsp;kg/s (or
    increasing the tower UA) is required to close this gap.
  </li>
  <li>
    <strong>Closed-aisle fan power</strong> &mdash;
    Each FanWall is set to deliver 52&nbsp;kg/s to the cold aisles. Each row delivers
    26&nbsp;kg/s of exhaust to the hot aisles via a single row-level fan setpoint
    (<code>Row_mFlowAirTotal</code>&nbsp;=&nbsp;26&nbsp;kg/s, split 0.28&nbsp;/&nbsp;0.44&nbsp;/&nbsp;0.28
    across top&nbsp;/&nbsp;hybrid&nbsp;/&nbsp;bottom sections).
    Two rows share each FanWall pair, so supply (52&nbsp;kg/s) and total rack
    throughput (2&times;26&nbsp;kg/s) are balanced at the design operating point. Each
    <code>NetAiNetRow</code> includes a <code>byPassflow</code> gas resistance that models a
    leakage path from the cold aisle to the hot aisle; at the design point this bypass flow is
    negligible (&lt;&nbsp;1&nbsp;g/s) because the aisle differential pressure is near zero.
    Estimated fan power is approximately 170&nbsp;kW per FanWall unit at design IT load.
  </li>
  <li>
    <strong>Cooling medium</strong> &mdash;
    Both facility loops and all TCS loops use <code>EthyleneGlycolWater20</code>
    (cp&nbsp;&asymp;&nbsp;3.8&nbsp;kJ/kg&middot;K). The reference design may specify different
    concentrations for individual loops; update the medium declarations if precise PUE evaluation
    is required.
  </li>
  <li>
    <strong>WSE mode transition</strong> &mdash;
    Mode dwell time = 10&nbsp;min; positive/negative transition delays = 2&nbsp;s. These values
    are fixed parameters in the <code>WithEconomizer</code> subsystem and apply identically to
    both the HT and LT chiller plants.
  </li>
</ol>

<h4>Model Architecture</h4>
<p>The model contains three coupled fluid circuit groups:</p>
<ol>
  <li>
    <strong>Condenser water (CW) loops</strong> &mdash;
    <code>HT_CW_pump</code> (165&nbsp;kg/s) circulates cooling-tower water through
    <code>HT_coolingTower</code> to the HT chiller/WSE condenser side.
    <code>LT_CW_pump</code> (54&nbsp;kg/s) does the same for the LT subsystem.
  </li>
  <li>
    <strong>Facility water supply (FWS) loops</strong> &mdash;
    The HT FWS loop (37&nbsp;&deg;C, 145&nbsp;kg/s) distributes chilled water to six CDUs
    (<code>CDU1</code>&ndash;<code>CDU6</code>) via supply/return manifolds and temperature
    sensors. The LT FWS loop (23&nbsp;&deg;C, 49&nbsp;kg/s) feeds three CRAH FanWall units
    (<code>FanWall1_2</code>, <code>FanWall3_4</code>, <code>FanWall5_6</code>).
    Both loops include expansion volumes and are pressure-referenced at a single point.
  </li>
  <li>
    <strong>Technical cooling supply (TCS) loops</strong> &mdash;
    Six independent TCS loops, one per CDU, each delivering 24&nbsp;kg/s at ~40&nbsp;&deg;C to
    the hybrid racks within each NetAiNetRow instance. Each TCS loop has its own
    expansion volume, supply/return headers, and temperature sensors.
  </li>
</ol>

<h4>Rack Configuration</h4>
<p>
  Each of the six rows is an instance of
  <a href=\"modelica://DataCenter.Facility.Pods.NetAiNetRow\">NetAiNetRow</a>.
  Default row composition:
</p>
<ul>
  <li>8 hybrid racks (<code>hybridRack</code>, liquid-cooled): 132&nbsp;kW each, liquid fraction 0.87</li>
  <li>4 top air-cooled racks (<code>airRack_top</code>): 22&nbsp;kW each</li>
  <li>4 bottom air-cooled racks (<code>airRack_bot</code>): 22&nbsp;kW each</li>
  <li>Total row air flow: 26&nbsp;kg/s (split 0.28&nbsp;/&nbsp;0.44&nbsp;/&nbsp;0.28 top&nbsp;/&nbsp;hybrid&nbsp;/&nbsp;bottom)</li>
  <li>Total row IT load: 8 &times; 132 + 8 &times; 22 = 1232&nbsp;kW per row</li>
  <li>Total system IT load: 6 &times; 1232 = 7392&nbsp;kW &asymp; 7.4&nbsp;MW</li>
</ul>

<h4>Component Naming Convention</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Prefix / Pattern</th><th>Meaning</th><th>Examples</th></tr>
  <tr><td><code>HT_</code></td><td>High-Temperature facility water loop</td><td><code>HT_FWS_supplyPipe</code>, <code>HT_CW_pump</code>, <code>HT_FWS_T_setpoint</code></td></tr>
  <tr><td><code>LT_</code></td><td>Low-Temperature facility water loop</td><td><code>LT_FWS_supplyPipe</code>, <code>LT_CW_pump</code>, <code>LT_FWS_T_setpoint</code></td></tr>
  <tr><td><code>TCS_</code></td><td>Technical Cooling System (rack-side loop)</td><td><code>TCS_supplyHeader1</code>, <code>TCS_expVol1</code>, <code>CDU_TCS_mFlowSetpoint</code></td></tr>
  <tr><td><code>T_HT_FWS_*</code></td><td>HT facility water temperature sensor</td><td><code>T_HT_FWS_supply</code>, <code>T_HT_FWS_return</code></td></tr>
  <tr><td><code>T_LT_FWS_*</code></td><td>LT facility water temperature sensor</td><td><code>T_LT_FWS_supply</code>, <code>T_LT_FWS_return</code></td></tr>
  <tr><td><code>T_TCS_supply_CDUn</code></td><td>TCS supply temperature at CDU n</td><td><code>T_TCS_supply_CDU1</code>&nbsp;&hellip;&nbsp;<code>T_TCS_supply_CDU6</code></td></tr>
  <tr><td><code>T_TCS_return_CDUn</code></td><td>TCS return temperature at CDU n</td><td><code>T_TCS_return_CDU1</code>&nbsp;&hellip;&nbsp;<code>T_TCS_return_CDU6</code></td></tr>
  <tr><td><code>coldAisle_A/B/C</code></td><td>Cold aisle volumes (FanWall zones)</td><td>A: Row1+Row6; B: Row2+Row3; C: Row4+Row5</td></tr>
  <tr><td><code>hotAisle_A/B/C</code></td><td>Hot aisle volumes (FanWall return zones)</td><td>A: Row1+Row2; B: Row3+Row4; C: Row5+Row6</td></tr>
</table>
</html>"));
end DataCenter7MW;
