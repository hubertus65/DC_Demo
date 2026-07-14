within DC_Demo;

model DataCenter1MW
  "1 MW data centre reference model based on Schneider Electric AI Reference Design (RD48DSR0_EN)"
  extends .Modelon.Icons.Experiment;
  extends .DataCenter.Examples.Template.VisualizationBase(visualization_option = .LiquidCooling.Utilities.Choices.VisualizationOption.TemperatureVisualization);
  /* Medium */
  replaceable package MediumTechnical =
      .LiquidCooling.Media.AqueousSolutions.EthyleneGlycolWater20 constrainedby
    .LiquidCooling.Media.Templates.Coolant annotation (choicesAllMatching=true);
  replaceable package MediumFacility =
      .DataCenter.Utilities.Media.PropyleneGlycolWater30 constrainedby
    .Modelon.Media.Templates.CompressibleLiquid annotation (choicesAllMatching=true);
  replaceable package MediumAir =
      .Modelon.Media.PreDefined.IdealGases.FastDryAir constrainedby
    .Modelon.Media.Templates.IdealGas annotation (choicesAllMatching=true);
  replaceable package MediumAirTower =
      .Modelon.Media.PreDefined.IdealGases.FastDryAir constrainedby
    .Modelon.Media.Templates.IdealGas annotation (choicesAllMatching=true);

   /* Parameters */ 
  parameter .Modelica.Units.SI.MassFlowRate m_flow_CW = 25 "mass flow rate of condensor water to chillerIntegratedWSE" ;
  parameter .Modelica.Units.SI.MassFlowRate Total_m_flow_FWS = 36.1 "Total mass flow rate of facility water (FWS) from chillerIntegratedWSE to CDU/CRAH/RDHx" ;
  parameter .Modelica.Units.SI.Temperature Tset_FWS_supply = 295.15 "chillerIntegratedWSE outlet SET temperature of water (FWS)" ;
  parameter .Modelica.Units.SI.MassFlowRate m_flow_FWS = 26.3 "mass flow rate of facility water (FWS) from chillerIntegratedWSE to CDU" ;
  parameter .Modelica.Units.SI.MassFlowRate m_flow_RDHx_FWS = 6.5 "mass flow rate of facility water (FWS) from chillerIntegratedWSE to RDHx";
  parameter .Modelica.Units.SI.MassFlowRate m_flow_CRAH = (Total_m_flow_FWS-m_flow_FWS-m_flow_RDHx_FWS) "mass flow rate of facility water from chillerIntegratedWSE to CRAH" ;
  parameter .Modelica.Units.SI.MassFlowRate m_flow_TCS = 21 "mass flow rate of technical water (TCS) from CDU to hybrid rack" ;
  parameter .Modelica.Units.SI.MassFlowRate m_flow_RDHx_air = 1.8 "mass flow rate of air from RDHx fan" ;

  /* Chiller */
  .DataCenter.Chillers.Subsystems.WithEconomizer chillerWSEplant(
    cwChillerValve(Kv=35),
    fwsChillerValve(Kv=600),
    fwsWseValve(Kv=600),
    redeclare replaceable package MediumCondenser = MediumFacility,
    redeclare replaceable package MediumFacility = MediumFacility,dwell = 10 * 60,
    PostiveDelay_PMCtoFMC = 2,
    NegativeDelay_FMCtoPMC = 2,fwsInletValve(Kv = 600),fwsMcModeValve(Kv = 600),fwsFcModeValve(Kv = 600),chiller(redeclare replaceable .DataCenter.Utilities.Records.ElectricReformulatedEIR.ReformEIRChiller_York_YT_1125kW_7_92COP_VSD per)) annotation (
      Placement(transformation(
        extent={{-2.0,160.0},{-42.0,200.0}},
        origin={0.0,0.0},
        rotation=0.0)));

  /* CRAH */
  .DataCenter.Facility.CRAH.Geometric.SetFlow CRAH(
    redeclare replaceable model Friction_FWS = .Modelon.ThermoFluid.FlowChannels.PipeResistances.SinglePhase.QuadraticOperatingPointLoss(dp0(displayUnit="Pa") = 50,
      m_flow0=5,
      useFixedDensity = true,
      reference_d = 1000),
    from_dp_FWS = false,
    from_dp_air = false,
    CF_Friction_air = 0.0001,
    redeclare package MediumAir = MediumAir,
    redeclare package MediumFacility = MediumFacility) annotation(Placement(transformation(extent = {{-19.92,-19.92},{19.92,19.92}},origin = {-263.38,89.71000000000001},rotation = -90.0)));
  .LiquidCooling.Sources.GasMultiPressureSource Room_air(
    T = 296.35,
    p = 101325,
    redeclare replaceable package Medium = MediumAir,
    N = 12) annotation(Placement(transformation(extent = {{376.0,-104.0},{356.0,-84.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sources.GasPressureSource Room_returnAir(
    T = 296.35,
    redeclare replaceable package Medium = MediumAir) annotation(Placement(transformation(extent = {{-374.0,-106.0},{-354.0,-86.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Volumes.GasMultiPort Room(
    redeclare replaceable package Medium = MediumAir,
    N = 2,
    V = 10) annotation(Placement(transformation(extent = {{-347.86,78.47},{-327.86,98.47}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Sources.Constant m_flow_CW_set(
    k = m_flow_CW) annotation(Placement(transformation(extent = {{100.06,215.94},{79.94,236.06}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelon.Blocks.Sources.RealExpression RDHx_fan_flowrate(
    x = m_flow_RDHx_air) annotation(Placement(transformation(extent = {{-13.04,-13.04},{13.04,13.04}},origin = {-60.0,-224.0},rotation = 90.0)));
  .Modelon.Blocks.Sources.RealExpression IT_load_perRack(
    x = 83000) annotation(Placement(transformation(extent = {{-13.09,-13.09},{13.09,13.09}},origin = {-6.0,-224.0},rotation = 90.0)));
  .LiquidCooling.SplitsAndJoins.Generic.JoinMultiple FWS_join(redeclare replaceable package Medium = MediumFacility,N = 3) annotation(Placement(transformation(extent = {{-10.0,-10.0},{10.0,10.0}},origin = {-80.0,100.0},rotation = 90.0)));

  /* Power module room load */
  .Modelon.ThermoFluid.Sources.Environment_Q powerModuleLoad(Qflow0 = 27000,N = 1) annotation(Placement(transformation(extent = {{-373.86,76.47},{-353.86,96.47}},origin = {0.0,0.0},rotation = 0.0)));

  .Modelica.Blocks.Sources.Constant m_flow_airRack_set(k = 2.5) annotation(Placement(transformation(extent = {{-9.56,-9.56},{9.56,9.56}},origin = {-263.86,142.47},rotation = -90.0)));
  .Modelica.Blocks.Sources.Constant m_flow_TCS_set(k = m_flow_TCS) annotation(Placement(transformation(extent = {{-101.99,10.01},{-82.01,29.99}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Sources.Constant m_flow_FWS_set(k = Total_m_flow_FWS) annotation(Placement(transformation(extent = {{100.06,153.94},{79.94,174.06}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Sources.RealExpression ValveOpe(y = 1) "CDU facility water valve opening (1-fully open)" annotation(Placement(transformation(extent = {{-6.92,-6.92},{6.92,6.92}},rotation = -90.0,origin = {-36.0,58.0})));
  /* Cooling tower air inlet — T_in driven by weather; fallback T = 293.15 K (20 °C, RD48 design-point ambient) */
  .LiquidCooling.Sources.GasFlowSource atmAir_supply(
    T = 290.15,use_T_in = false,
    redeclare replaceable package Medium = MediumAirTower,
    m_flow = 40) annotation(Placement(transformation(extent = {{42.0,250.0},{22.0,270.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sources.GasPressureSource atmAir_return(
    redeclare replaceable package Medium = MediumAirTower,
    p = 100000) annotation(Placement(transformation(extent = {{-82.0,250.0},{-62.0,270.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Volumes.ExpansionVolume expansionVolume_CW(
    redeclare replaceable package GasMedium = MediumAir,
    redeclare replaceable package Medium = MediumFacility,
    N = 2,
    p_start = 100000) annotation(Placement(transformation(extent = {{6.75,-6.75},{-6.75,6.75}},origin = {-108.0,210.0},rotation = 90.0)));

  /* Pipes */
  .LiquidCooling.Volumes.ExpansionVolume expansionVolumeTCS(
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    V = 0.1,
    p_start = 100000,
    N = 3,
    redeclare package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{7.44,-7.44},{-7.44,7.44}},origin = {66.0,0.0},rotation = -90.0)));
  .LiquidCooling.Volumes.ExpansionVolume expansionVolume_FWS(
    N = 2,
    p_start = 100000,
    V = 0.1,
    initOpt = .Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-7.53,-7.53},{7.53,7.53}},origin = {-108.0,158.0},rotation = 90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe Chiller_inletPipe_FWS(
    L = 20,D = 0.3,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-10.26,-9.71},{10.26,9.71}},origin = {-80.0,130.0},rotation = 90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe Chiller_outletPipe_FWS(
    L = 15,
    D = 0.30,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-10.53,-10.53},{10.53,10.53}},origin = {40.0,130.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe CRAH_splitPipe(
    L = 10,D = 0.3,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-9.99,-9.72},{9.99,9.72}},origin = {-221.38,73.71000000000001},rotation = -180.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe FWS_SupplyPipe(
    L = 10,
    D = 0.3,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-9.82,-9.61},{9.82,9.61}},origin = {40.0,50.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe FWS_ReturnPipe(
    L = 5,
    D = 0.3,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {-80.0,50.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe CRAH_joinPipe(
    L = 5,
    D = 0.3,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    redeclare package Medium = MediumFacility) annotation(Placement(transformation(extent = {{-231.79,100.94},{-211.93,120.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe RDHx_splitPipe(
    redeclare package Medium = MediumFacility,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 10) annotation(Placement(transformation(extent = {{-9.82,-9.61},{9.82,9.61}},origin = {168.14,32.47},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe RDHx_FWSpipe(
    redeclare package Medium = MediumFacility,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 5) annotation(Placement(transformation(extent = {{-9.93,-9.53},{9.93,9.53}},origin = {-191.86,30.47},rotation = 90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_SupplyHeader(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 10) annotation(Placement(transformation(extent = {{-9.82,-9.61},{9.82,9.61}},origin = {40.0,-30.0},rotation = -90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe TCS_ReturnHeader(
    redeclare replaceable package Medium = MediumTechnical,
    redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach,
    D = 0.3,
    L = 5) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {-80.0,-30.0},rotation = -90.0)));

  /* Split and join componet */
  .LiquidCooling.SplitsAndJoins.Generic.SplitByFractions FWS_split(
    N = 3,
    redeclare package Medium = MediumFacility,use_fractions_input = false,
    flowFractions = {(m_flow_FWS / Total_m_flow_FWS),(m_flow_RDHx_FWS / Total_m_flow_FWS),(m_flow_CRAH / Total_m_flow_FWS)}) annotation(Placement(transformation(extent = {{-9.7,-9.7},{9.7,9.7}},origin = {40.0,100.0},rotation = -90.0)));
  .LiquidCooling.SplitsAndJoins.Generic.SplitMultiple RDHx_FWS_split(
    redeclare replaceable package Medium = MediumFacility,
    N = 12) annotation(Placement(transformation(extent = {{374.0,-190.0},{354.0,-170.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.SplitsAndJoins.Generic.JoinMultiple RDHx_FWS_join(
    redeclare replaceable package Medium = MediumFacility,
    N = 12) annotation(Placement(transformation(extent = {{-352.0,-190.0},{-372.0,-170.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.SplitsAndJoins.Generic.SplitMultiple TCS_split(
    redeclare replaceable package Medium = MediumTechnical,
    N = 12) annotation(Placement(transformation(extent = {{-10.0,-10.0},{10.0,10.0}},origin = {40.0,-58.0},rotation = -90.0)));
  .LiquidCooling.SplitsAndJoins.Generic.JoinMultiple TCS_join(
    redeclare replaceable package Medium = MediumTechnical,
    N = 12) annotation(Placement(transformation(extent = {{-10.0,-10.0},{10.0,10.0}},origin = {-80.0,-58.0},rotation = 90.0)));

  /* Weather — Berlin TMY (Central European climate, consistent with RD48 design location) */
  .Modelon.Environment.Weather weather(fileName = .Modelica.Utilities.Files.loadResource("modelica://Modelon/Resources/WeatherData/Berlin_TMY_Weather.xlsx")) annotation(Placement(transformation(extent = {{-159.73,240.57},{-139.73,260.57}},origin = {0.0,0.0},rotation = 0.0)));


  /* Sensors */
  .LiquidCooling.Sensors.GasTemperatureSensor AHU_air_return(
    redeclare replaceable package Medium = MediumAir) annotation(Placement(transformation(extent = {{-291.86,68.47},{-311.86,88.47}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.GasTemperatureSensor AHU_air_supply(
    redeclare replaceable package Medium = MediumAir) annotation(Placement(transformation(extent = {{-291.86,94.47},{-311.86,114.47}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor CDU_TCS_supply(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{20.0,-22.0},{0.0,-2.0}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor CDU_TCS_return(
    redeclare replaceable package Medium = MediumTechnical) annotation(Placement(transformation(extent = {{-60.0,-22.0},{-40.0,-2.0}},origin = {0.0,0.0},rotation = 0.0)));


  /* Hybrid racks */
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack1(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{307.04,-146.96},{336.96,-117.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack2(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{255.04,-146.96},{284.96,-117.04}},origin = {0.0,0.0},rotation = 0.0)));

  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack3(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{197.04,-146.96},{226.96,-117.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack4(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{137.04,-148.96},{166.96,-119.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack5(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{77.04,-146.96},{106.96,-117.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack6(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{17.04,-146.96},{46.96,-117.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack7(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{-42.96,-146.96},{-13.04,-117.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack8(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{-106.96,-144.96},{-77.04,-115.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack9(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{-162.96,-144.96},{-133.04,-115.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack10(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{-222.96,-146.96},{-193.04,-117.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack11(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{-282.96,-144.96},{-253.04,-115.04}},origin = {0.0,0.0},rotation = 0.0)));
  .DataCenter.Facility.Racks.Integrated.HybridWithRDHx Rack12(
    redeclare replaceable package MediumAir = MediumAir,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical) annotation(Placement(transformation(extent = {{-336.96,-142.96},{-307.04,-113.04}},origin = {0.0,0.0},rotation = 0.0)));

  /* CDU */ 
  .DataCenter.Facility.CDU.InRow.Generic.Nominal CDU(
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumTechnical = MediumTechnical,
    redeclare replaceable .DataCenter.Facility.CDU.BaseClasses.Records.Vendors.Motivair_MCDU50_ATD4_806KW_inrow performanceData) annotation(Placement(transformation(extent = {{-40.15,-0.15},{0.15,40.15}},origin = {0.0,0.0},rotation = 0.0)));

    .DataCenter.Facility.Pumps.PumpSimplified CW_pump(
      m_flow = 10,
      use_flow_in = true,
      redeclare replaceable package Medium = MediumFacility) annotation(Placement(transformation(extent = {{10.0,10.0},{-10.0,-10.0}},origin = {40.0,220.0},rotation = 90.0)));

  inner .DataCenter.Utilities.AggregateProperties.Aggregates.AggregatePowerConsumptions aggregatePowerConsumptions annotation(Placement(transformation(extent = {{-380.0,248.0},{-360.0,268.0}},origin = {0.0,0.0},rotation = 0.0)));

  /* summary */
  .DataCenter.Utilities.Records.Summary.DataCenterSummary summary(  
    P_Cooling = aggregatePowerConsumptions.P_Cooling,
    P_Total = aggregatePowerConsumptions.P_IT + aggregatePowerConsumptions.P_Cooling,
    PUE = aggregatePowerConsumptions.PUE_average,
    Q_Chiller_Evaporator = chillerWSEplant.chiller.summary.Q_Evaporator,
    Q_WSE_Evaporator = chillerWSEplant.WSE.summary.Q_flow,
    Q_Total_cooling = abs(chillerWSEplant.chiller.summary.Q_Evaporator) + abs(chillerWSEplant.WSE.summary.Q_flow),
    P_Chiller = chillerWSEplant.chiller.summary.P_chiller,
    COP_Chiller = chillerWSEplant.chiller.summary.COP,
    coolingMode = chillerWSEplant.coolingMode,
    T_CW_supply = chillerWSEplant.chiller.summary.T_CW_in,
    T_CW_return = chillerWSEplant.chiller.summary.T_CW_out,
    m_flow_CW = chillerWSEplant.chiller.summary.m_flow_CW,
    T_FWS_supply = chillerWSEplant.chwOutMix.portC.T_outflow,
    T_FWS_return = chillerWSEplant.chwInSplit.summary.T_in,
    m_flow_FWS = chillerWSEplant.chiller.summary.m_flow_FWS,
    Q_CDU = CDU.summary.Q_flow_FWS,
    T_TCS_supply = CDU.summary.T_TCS_out,
    T_TCS_return = CDU.summary.T_TCS_in,
    m_flow_TCS = CDU.summary.m_flow_TCS,
    m_flow_air_CRAH = CRAH.summary.m_flow_air,
    Q_CRAH_air = CRAH.summary.Q_flow_FWS,
    Q_Rack_liq = Rack1.summary.Q_flow_TCS,
    Q_Rack_air = Rack1.summary.Q_flow_air,
    Total_load_IT = (Rack1.summary.Q_flow_TCS+Rack2.summary.Q_flow_TCS+Rack3.summary.Q_flow_TCS+Rack4.summary.Q_flow_TCS+Rack5.summary.Q_flow_TCS+Rack6.summary.Q_flow_TCS+Rack7.summary.Q_flow_TCS+Rack8.summary.Q_flow_TCS+Rack9.summary.Q_flow_TCS+Rack10.summary.Q_flow_TCS+Rack11.summary.Q_flow_TCS+Rack12.summary.Q_flow_TCS+
              Rack1.summary.Q_flow_air+Rack2.summary.Q_flow_air+Rack3.summary.Q_flow_air+Rack4.summary.Q_flow_air+Rack5.summary.Q_flow_air+Rack6.summary.Q_flow_air+Rack7.summary.Q_flow_air+Rack8.summary.Q_flow_air+Rack9.summary.Q_flow_air+Rack10.summary.Q_flow_air+Rack11.summary.Q_flow_air+Rack12.summary.Q_flow_air)) annotation(Placement(transformation(extent = {{-319.16,246.84},{-284.84,281.16}},origin = {0.0,0.0},rotation = 0.0)));
  /* Buffer tank */
  .LiquidCooling.Volumes.LiquidVolume BufferTank(
    redeclare replaceable package Medium = MediumFacility,
    V = 10.8) annotation(Placement(transformation(extent = {{10.0,172.0},{30.0,152.0}},origin = {0.0,0.0},rotation = 0.0)));
  /* Cooling tower */
  .DataCenter.CoolingTowers.DryCoolingTower coolingTower(
    CF_Friction_sec = 0.0001,
    redeclare replaceable function epsFun = .Modelon.ThermoFluid.HeatExchangers.Functions.counterFlowEps,
    startingPoint_sec(m_flow = 8),
    startingPoint_prim(m_flow = 10),
    redeclare replaceable package MediumCondenser = MediumFacility,
    redeclare replaceable package MediumAirTower = MediumAirTower,
    redeclare model Friction_sec = .Modelon.ThermoFluid.FlowChannels.PipeResistances.SinglePhase.QuadraticOperatingPointLoss(d0(displayUnit = "kg/m3") = 1000,
    dp0(displayUnit = "Pa") = 500,m_flow0 = 10),
    redeclare model Friction = .Modelon.ThermoFluid.FlowChannels.PipeResistances.SinglePhase.QuadraticOperatingPointLoss(dp0(displayUnit = "Pa") = 10,m_flow0 = 10)) annotation(Placement(transformation(extent = {{20.6,20.6},{-20.6,-20.6}},origin = {-20.0,248.0},rotation = 180.0)));
  .DataCenter.Utilities.Visualizers.TempVisualizer temperatureVisualization(
    T_return_3 = chillerWSEplant.chwInSplit.summary.T_in,
    precision = 3,
    T_return_5 = Rack1.summary.T_air_return,
    T_supply_5 = Rack1.summary.T_air_supply,
    comp5 = "Rack_air",
    T_supply_1 = coolingTower.summary.T_sec_in,
    T_return_1 = coolingTower.summary.T_sec_out,
    comp4 = "CDU_TCS",
    T_return_2 = chillerWSEplant.cwOutMix.portC.T_outflow,
    T_supply_3 = chillerWSEplant.chwOutMix.portC.T_outflow,
    T_supply_2 = chillerWSEplant.cwInletValve.portB.T_outflow,
    comp3 = "Chiller_FWS",
    comp2 = "Chiller_CW",
    T_supply_4 = CDU.summary.T_TCS_out,
    T_return_4 = CDU.summary.T_TCS_in,
    comp1 = "Tower_air") annotation(Placement(transformation(extent = {{159.29,113.41},{363.37,224.95}},origin = {0.0,0.0},rotation = 0.0)));
    .Modelon.Blocks.Sources.RealExpression Tset(x = Tset_FWS_supply) annotation(Placement(transformation(extent = {{99.91,182.09},{80.09,201.91}},origin = {0.0,0.0},rotation = 0.0)));
    inner .LiquidCooling.Settings_LCL settings_LCL(positiveFlow = true,temperatureFromUpstream = true) annotation(Placement(transformation(extent = {{-378.0,220.0},{-358.0,240.0}},origin = {0.0,0.0},rotation = 0.0)));
equation
    connect(m_flow_FWS_set.y,chillerWSEplant.mFlowFws) annotation(Line(points = {{78.93,164},{72,164},{72,150},{-22,150},{-22,158}},color = {0,0,127}));
    connect(expansionVolume_FWS.portA[2],chillerWSEplant.FWS_in) annotation(Line(points = {{-101.23,158},{-42,158},{-42,164}},color = {0,0,255}));
    connect(Chiller_inletPipe_FWS.portB,expansionVolume_FWS.portA[1]) annotation(Line(points = {{-80,140.26},{-80,158},{-101.23,158}},color = {0,0,255}));
    connect(m_flow_airRack_set.y,CRAH.m_flow_air) annotation(Line(points = {{-263.86,131.95},{-263.38,131.95},{-263.38,112.82}},color = {0,0,127}));
    connect(CRAH.air_out,AHU_air_supply.port) annotation(Line(points = {{-275.33,69.79},{-275.33,104.47},{-291.86,104.47}},color = {85,170,255}));
    connect(CRAH.air_in,AHU_air_return.port) annotation(Line(points = {{-275.33,109.63},{-275.33,78.47},{-291.86,78.47}},color = {85,170,255}));
    connect(CRAH_splitPipe.portB,CRAH.FWS_in) annotation(Line(points = {{-231.37,73.71},{-251.43,73.71},{-251.43,69.79}},color = {0,0,255}));
    connect(CRAH.FWS_out,CRAH_joinPipe.portA) annotation(Line(points = {{-251.43,109.63},{-251.43,110.47},{-231.79,110.47}},color = {0,0,255}));
    connect(RDHx_splitPipe.portB,RDHx_FWS_split.portA) annotation(Line(points = {{168.14,22.65},{168.14,4.69},{380,4.69},{380,-180},{374,-180}},color = {0,0,255}));
    connect(RDHx_FWS_join.portB,RDHx_FWSpipe.portA) annotation(Line(points = {{-371,-180},{-380,-180},{-380,0},{-191.86,0},{-191.86,20.54}},color = {0,0,255}));
    connect(CDU_TCS_return.port,TCS_ReturnHeader.portB) annotation(Line(points = {{-60,-12},{-80,-12},{-80,-20}},color = {0,0,255}));
    connect(TCS_SupplyHeader.portB,TCS_split.portA) annotation(Line(points = {{40,-39.82},{40,-48}},color = {0,0,255}));
    connect(TCS_ReturnHeader.portA,TCS_join.portB) annotation(Line(points = {{-80,-40},{-80,-49}},color = {0,0,255}));
    connect(FWS_split.portB[1],FWS_SupplyPipe.portA) annotation(Line(points = {{40,91.27},{40,59.82}},color = {0,0,255}));
    connect(FWS_split.portB[2],RDHx_splitPipe.portA) annotation(Line(points = {{40,91.27},{40,74},{168.14,74},{168.14,42.29}},color = {0,0,255}));
    connect(FWS_split.portB[3],CRAH_splitPipe.portA) annotation(Line(points = {{40,91.27},{40,73.71},{-211.39,73.71}},color = {0,0,255}));
    connect(FWS_ReturnPipe.portB,FWS_join.portA[1]) annotation(Line(points = {{-80,60},{-80,91}},color = {0,0,255}));
    connect(RDHx_FWSpipe.portB,FWS_join.portA[2]) annotation(Line(points = {{-191.86,40.4},{-191.86,84},{-80,84},{-80,91}},color = {0,0,255}));
    connect(CRAH_joinPipe.portB,FWS_join.portA[3]) annotation(Line(points = {{-211.93,110.47},{-191.86,110.47},{-191.86,84},{-80,84},{-80,91}},color = {0,0,255}));
    connect(Chiller_inletPipe_FWS.portA,FWS_join.portB) annotation(Line(points = {{-80,119.74},{-80,109}},color = {0,0,255}));
    connect(Chiller_outletPipe_FWS.portB,FWS_split.portA) annotation(Line(points = {{40,119.47},{40,108.73}},color = {0,0,255}));
    connect(RDHx_FWS_split.portB[1],Rack1.FWS_in) annotation(Line(points = {{354,-180},{327.98,-180},{327.98,-146.96}},color = {0,0,255}));
    connect(Room_air.port[1],Rack1.air_in) annotation(Line(points = {{356,-94},{336.96,-94},{336.96,-123.02}},color = {85,170,255}));
    connect(Room_returnAir.port,Rack1.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{307.04,-100},{307.04,-123.02}},color = {85,170,255}));
    connect(Rack1.FWS_out,RDHx_FWS_join.portA[12]) annotation(Line(points = {{316.02,-146.96},{316.02,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[1],Rack1.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{327.98,-80},{327.98,-117.34}},color = {0,0,255}));
    connect(Rack1.TCS_out,TCS_join.portA[1]) annotation(Line(points = {{316.02,-117.34},{316.02,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack1.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{350,-200},{350,-129.01},{338.76,-129.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[2],Rack2.air_in) annotation(Line(points = {{356,-94},{284.96,-94},{284.96,-123.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[2],Rack2.FWS_in) annotation(Line(points = {{354,-180},{275.98,-180},{275.98,-146.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack2.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{255.04,-100},{255.04,-123.02}},color = {85,170,255}));
    connect(Rack2.FWS_out,RDHx_FWS_join.portA[11]) annotation(Line(points = {{264.02,-146.96},{264.02,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[2],Rack2.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{275.98,-80},{275.98,-117.34}},color = {0,0,255}));
    connect(Rack2.TCS_out,TCS_join.portA[2]) annotation(Line(points = {{264.02,-117.34},{264.02,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack2.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{298,-200},{298,-129.01},{286.76,-129.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[3],Rack3.air_in) annotation(Line(points = {{356,-94},{226.96,-94},{226.96,-123.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[3],Rack3.FWS_in) annotation(Line(points = {{354,-180},{217.98,-180},{217.98,-146.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack3.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{197.04,-100},{197.04,-123.02}},color = {85,170,255}));
    connect(Rack3.FWS_out,RDHx_FWS_join.portA[10]) annotation(Line(points = {{206.02,-146.96},{206.02,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[3],Rack3.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{217.98,-80},{217.98,-117.34}},color = {0,0,255}));
    connect(Rack3.TCS_out,TCS_join.portA[3]) annotation(Line(points = {{206.02,-117.34},{206.02,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack3.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{240,-200},{240,-129.01},{228.76,-129.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[4],Rack4.air_in) annotation(Line(points = {{356,-94},{166.96,-94},{166.96,-125.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[4],Rack4.FWS_in) annotation(Line(points = {{354,-180},{157.98,-180},{157.98,-148.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack4.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{137.04,-100},{137.04,-125.02}},color = {85,170,255}));
    connect(Rack4.FWS_out,RDHx_FWS_join.portA[9]) annotation(Line(points = {{146.02,-148.96},{146.02,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[4],Rack4.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{157.98,-80},{157.98,-119.34}},color = {0,0,255}));
    connect(Rack4.TCS_out,TCS_join.portA[4]) annotation(Line(points = {{146.02,-119.34},{146.02,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack4.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{180,-200},{180,-131.01},{168.76,-131.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[5],Rack5.air_in) annotation(Line(points = {{356,-94},{106.96,-94},{106.96,-123.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[5],Rack5.FWS_in) annotation(Line(points = {{354,-180},{97.98,-180},{97.98,-146.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack5.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{77.04,-100},{77.04,-123.02}},color = {85,170,255}));
    connect(Rack5.FWS_out,RDHx_FWS_join.portA[8]) annotation(Line(points = {{86.02,-146.96},{86.02,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[5],Rack5.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{97.98,-80},{97.98,-117.34}},color = {0,0,255}));
    connect(Rack5.TCS_out,TCS_join.portA[5]) annotation(Line(points = {{86.02,-117.34},{86.02,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack5.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{120,-200},{120,-129.01},{108.76,-129.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[6],Rack6.air_in) annotation(Line(points = {{356,-94},{46.96,-94},{46.96,-123.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[6],Rack6.FWS_in) annotation(Line(points = {{354,-180},{37.98,-180},{37.98,-146.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack6.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{17.04,-100},{17.04,-123.02}},color = {85,170,255}));
    connect(Rack6.FWS_out,RDHx_FWS_join.portA[7]) annotation(Line(points = {{26.02,-146.96},{26.02,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[6],Rack6.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{37.98,-80},{37.98,-117.34}},color = {0,0,255}));
    connect(Rack6.TCS_out,TCS_join.portA[6]) annotation(Line(points = {{26.02,-117.34},{26.02,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack6.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{60,-200},{60,-129.01},{48.76,-129.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[7],Rack7.air_in) annotation(Line(points = {{356,-94},{-13.04,-94},{-13.04,-123.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[7],Rack7.FWS_in) annotation(Line(points = {{354,-180},{-22.02,-180},{-22.02,-146.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack7.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{-42.96,-100},{-42.96,-123.02}},color = {85,170,255}));
    connect(Rack7.FWS_out,RDHx_FWS_join.portA[6]) annotation(Line(points = {{-33.98,-146.96},{-33.98,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[7],Rack7.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{-22.02,-80},{-22.02,-117.34}},color = {0,0,255}));
    connect(Rack7.TCS_out,TCS_join.portA[7]) annotation(Line(points = {{-33.98,-117.34},{-33.98,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack7.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{0,-200},{0,-129.01},{-11.24,-129.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[8],Rack8.air_in) annotation(Line(points = {{356,-94},{-77.04,-94},{-77.04,-121.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[8],Rack8.FWS_in) annotation(Line(points = {{354,-180},{-86.02,-180},{-86.02,-144.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack8.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{-106.96,-100},{-106.96,-121.02}},color = {85,170,255}));
    connect(Rack8.FWS_out,RDHx_FWS_join.portA[5]) annotation(Line(points = {{-97.98,-144.96},{-97.98,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[8],Rack8.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{-86.02,-80},{-86.02,-115.34}},color = {0,0,255}));
    connect(Rack8.TCS_out,TCS_join.portA[8]) annotation(Line(points = {{-97.98,-115.34},{-97.98,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack8.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-127.01},{-75.24,-127.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[9],Rack9.air_in) annotation(Line(points = {{356,-94},{-133.04,-94},{-133.04,-121.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[9],Rack9.FWS_in) annotation(Line(points = {{354,-180},{-142.02,-180},{-142.02,-144.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack9.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{-162.96,-100},{-162.96,-121.02}},color = {85,170,255}));
    connect(Rack9.FWS_out,RDHx_FWS_join.portA[4]) annotation(Line(points = {{-153.98,-144.96},{-153.98,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[9],Rack9.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{-142.02,-80},{-142.02,-115.34}},color = {0,0,255}));
    connect(Rack9.TCS_out,TCS_join.portA[9]) annotation(Line(points = {{-153.98,-115.34},{-153.98,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack9.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{-122,-200},{-122,-127.01},{-131.24,-127.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[10],Rack10.air_in) annotation(Line(points = {{356,-94},{-193.04,-94},{-193.04,-123.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[10],Rack10.FWS_in) annotation(Line(points = {{354,-180},{-202.02,-180},{-202.02,-146.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack10.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{-222.96,-100},{-222.96,-123.02}},color = {85,170,255}));
    connect(Rack10.FWS_out,RDHx_FWS_join.portA[3]) annotation(Line(points = {{-213.98,-146.96},{-213.98,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[10],Rack10.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{-202.02,-80},{-202.02,-117.34}},color = {0,0,255}));
    connect(Rack10.TCS_out,TCS_join.portA[10]) annotation(Line(points = {{-213.98,-117.34},{-213.98,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack10.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{-182,-200},{-182,-129.01},{-191.24,-129.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[11],Rack11.air_in) annotation(Line(points = {{356,-94},{-253.04,-94},{-253.04,-121.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[11],Rack11.FWS_in) annotation(Line(points = {{354,-180},{-262.02,-180},{-262.02,-144.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack11.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{-282.96,-100},{-282.96,-121.02}},color = {85,170,255}));
    connect(Rack11.FWS_out,RDHx_FWS_join.portA[2]) annotation(Line(points = {{-273.98,-144.96},{-273.98,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[11],Rack11.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{-262.02,-80},{-262.02,-115.34}},color = {0,0,255}));
    connect(Rack11.TCS_out,TCS_join.portA[11]) annotation(Line(points = {{-273.98,-115.34},{-273.98,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack11.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{-242,-200},{-242,-127.01},{-251.24,-127.01}},color = {0,150,0},thickness = 0.5));
    connect(Room_air.port[12],Rack12.air_in) annotation(Line(points = {{356,-94},{-307.04,-94},{-307.04,-119.02}},color = {85,170,255}));
    connect(RDHx_FWS_split.portB[12],Rack12.FWS_in) annotation(Line(points = {{354,-180},{-316.02,-180},{-316.02,-142.96}},color = {0,0,255}));
    connect(Room_returnAir.port,Rack12.air_out) annotation(Line(points = {{-354,-96},{-354,-100},{-336.96,-100},{-336.96,-119.02}},color = {85,170,255}));
    connect(Rack12.FWS_out,RDHx_FWS_join.portA[1]) annotation(Line(points = {{-327.98,-142.96},{-327.98,-174},{-353,-174},{-353,-180}},color = {0,0,255}));
    connect(TCS_split.portB[12],Rack12.TCS_in) annotation(Line(points = {{40,-68},{40,-80},{-316.02,-80},{-316.02,-113.34}},color = {0,0,255}));
    connect(Rack12.TCS_out,TCS_join.portA[12]) annotation(Line(points = {{-327.98,-113.34},{-327.98,-88},{-80,-88},{-80,-67}},color = {0,0,255}));
    connect(RDHx_fan_flowrate.y,Rack12.m_flow_fan) annotation(Line(points = {{-60,-209.66},{-60,-200},{-296,-200},{-296,-125.01},{-305.24,-125.01}},color = {0,150,0},thickness = 0.5));
    connect(CW_pump.portB,chillerWSEplant.CW_in) annotation(Line(points = {{40,210},{40,196},{-2,196}},color = {0,0,255}));
    connect(m_flow_CW_set.y,CW_pump.m_flow_in) annotation(Line(points = {{78.93,226},{72.6,226},{72.6,219},{46,219}},color = {0,0,127}));
    connect(CDU_TCS_supply.port,expansionVolumeTCS.portA[1]) annotation(Line(points = {{20,-12},{40,-12},{40,0},{59.3,0}},color = {0,0,255}));
    connect(expansionVolumeTCS.portA[2],TCS_SupplyHeader.portA) annotation(Line(points = {{59.3,0},{40,0},{40,-20.18}},color = {0,0,255}));
    connect(FWS_SupplyPipe.portB,CDU.FWS_in) annotation(Line(points = {{40,40.18},{40,32.09},{0.15,32.09}},color = {0,0,255}));
    connect(expansionVolumeTCS.portA[3],CDU.TCS_out) annotation(Line(points = {{59.3,0},{40,0},{40,7.91},{0.15,7.91}},color = {0,0,255}));
    connect(TCS_ReturnHeader.portB,CDU.TCS_in) annotation(Line(points = {{-80,-20},{-80,7.91},{-40.15,7.91}},color = {0,0,255}));
    connect(FWS_ReturnPipe.portA,CDU.FWS_out) annotation(Line(points = {{-80,40},{-80,32.09},{-40.15,32.09}},color = {0,0,255}));
    connect(m_flow_TCS_set.y,CDU.m_flow_TCS_set)annotation(Line(points = {{-81.01,20},{-43.37,20}},color = {0,0,127}));
    connect(chillerWSEplant.FWS_out,BufferTank.portA) annotation(Line(points = {{-2,164},{-2,162},{11,162}},color = {0,0,255}));
    connect(Chiller_outletPipe_FWS.portA,BufferTank.portB) annotation(Line(points = {{40,140.53},{40,162},{29,162}},color = {0,0,255}));
    connect(chillerWSEplant.CW_out,expansionVolume_CW.portA[1]) annotation(Line(points = {{-42,196},{-80,196},{-80,210},{-101.92,210}},color = {0,0,255}));
    connect(CW_pump.portA,coolingTower.portB_prim) annotation(Line(points = {{40,230},{40,235.64},{0.6,235.64}},color = {0,0,255}));
    connect(expansionVolume_CW.portA[2],coolingTower.portA_prim) annotation(Line(points = {{-101.92,210},{-80,210},{-80,235.64},{-40.6,235.64}},color = {0,0,255}));
    connect(coolingTower.portA_sec,atmAir_supply.port) annotation(Line(points = {{0.6,260.36},{32.03,260.36},{32.03,260},{22,260}},color = {85,170,255}));
    connect(coolingTower.portB_sec,atmAir_return.port) annotation(Line(points = {{-40.6,260.36},{-51.5,260.36},{-51.5,260},{-62,260}},color = {85,170,255}));
    connect(CRAH.air_out,Room.port[1]) annotation(Line(points = {{-275.33,69.79},{-275.33,58.47},{-337.86,58.47},{-337.86,88.47}},color = {85,170,255}));
    connect(CRAH.air_in,Room.port[2]) annotation(Line(points = {{-275.33,109.63},{-275.33,118.47},{-337.86,118.47},{-337.86,88.47}},color = {85,170,255}));
    connect(powerModuleLoad.port[1],Room.q) annotation(Line(points = {{-363.86,96.47},{-363.86,102.47},{-337.86,102.47},{-337.86,96.47}},color = {191,0,0}));
    connect(ValveOpe.y,CDU.valve_opening) annotation(Line(points = {{-36,50.39},{-36,42.97},{-36.12,42.97}},color = {0,0,127}));
    connect(weather.T_amb,atmAir_supply.T_in) annotation(Line(points = {{-138.73,248.57},{-113.3,248.57},{-113.3,277.34},{32,277.34},{32,270}},color = {0,0,127}));
    connect(IT_load_perRack.y,Rack1.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{344.24,-188},{344.24,-137.98},{338.76,-137.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack2.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{292.24,-188},{292.24,-137.98},{286.76,-137.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack3.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{234,-188},{234,-137.98},{228.76,-137.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack4.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{174.24,-188},{174.24,-139.98},{168.76,-139.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack5.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{114.24,-188},{114.24,-137.98},{108.76,-137.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack6.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{54.14,-188},{54.14,-137.98},{48.76,-137.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack7.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-137.98},{-11.24,-137.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack8.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{-65.86,-188},{-65.86,-135.98},{-75.24,-135.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack9.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{-127.86,-188},{-127.86,-135.98},{-131.24,-135.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack10.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{-187.86,-188},{-187.86,-137.98},{-191.24,-137.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack11.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{-247.86,-188},{-247.86,-135.98},{-251.24,-135.98}},color = {255,127,0},thickness = 0.5));
    connect(IT_load_perRack.y,Rack12.load_IT) annotation(Line(points = {{-6,-209.6},{-6,-188},{-301.86,-188},{-301.86,-133.98},{-305.24,-133.98}},color = {255,127,0},thickness = 0.5));
    connect(Tset.y,chillerWSEplant.TSet_in) annotation(Line(points = {{79.1,192},{40.95,192},{40.95,180},{0,180}},color = {0,0,127}));
  annotation (
    Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>", info="<html>
<h4>Overview</h4>
<p>
  System-level model of a 1&nbsp;MW IT load data centre based on the
  <strong>Schneider Electric EcoStruxure Modular Data Centre AI Reference Design</strong>
  (document ref. RD48DSR0_EN).
  The model implements a hybrid cooling architecture: 80&nbsp;% of the IT heat per rack is
  rejected through the liquid TCS loop via the CDU, and the remaining 20&nbsp;% is carried
  by rack exhaust air to each rack&apos;s own rear-door heat exchanger (RDHx). A separate
  CRAH unit handles supplementary room-level cooling. The figure below shows the system
  layout configuration.
</p>
    </span></p><p><span><img src=\"modelica://DataCenter/Resources/Images/UserGuide/1MWDC_Schinder_Ref48.png\"</span>&nbsp;</p>

<h4>Reference Design Specifications</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"3\">
  <tr><th>Parameter</th><th>Value</th></tr>
  <tr><td>Total IT load</td><td>1000 kW</td></tr>
  <tr><td>Number of racks</td><td>12</td></tr>
  <tr><td>IT load per rack</td><td>83 kW</td></tr>
  <tr><td>Cooling split</td><td>80 % CDU (TCS loop) + 20 % CRAH / RdHX</td></tr>
  <tr><td>Rack type</td><td>Door-to-Coolant (D-to-C) liquid-cooled with rear-door HX</td></tr>
  <tr><td>Air-cooled IT load &Delta;T</td><td>12 &deg;C</td></tr>
  <tr><td>Buffer tank backup time</td><td>5 min (tank size: 10.8 m3)</td></tr>
  <tr><td>Annualized PUE target (RD48)</td><td>1.12 (Vienna/France, 100% load, 20&deg;C nominal ambient)</td></tr>
  <tr><td>Chiller (RD48 spec)</td><td>Uniflair XCAF1212A free-cooling chiller, 1200&nbsp;kW integrated WSE</td></tr>
  <tr><td>Chiller (model &mdash; limitation)</td><td>York YT, nominal capacity 1125&nbsp;kW, COP 7.92 (VSD) &mdash; substitute record; calibrated for 6&ndash;13&nbsp;&deg;C evaporator leaving temperature (see Limitations section)</td></tr>
  <tr><td>CDU</td><td>Nominal cooling capacity = 806 KW</td></tr>
  <tr><td>RDHx</td><td>Single cooler nom. design airflow 5530 me/h (1.8 kg/s)</td></tr>
</table>


<h4>Fluid Loops</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"3\">
  <tr><th>Loop</th><th>Supply Temp.</th><th>Return Temp.</th><th>Fluid</th></tr>
  <tr><td>TCS secondary loop (CDU &rarr; racks)</td><td>26 &deg;C</td><td>36 &deg;C</td><td>Ethylene glycol/water 20 %</td></tr>
  <tr><td>FWS primary loop (chiller &rarr; CDU / CRAH / RdHX)</td><td>22 &deg;C</td><td>30 &deg;C</td><td>Propylene glycol 30 %</td></tr>
</table>

<h4>Model Assumptions and Simplifications</h4>
<p>
  The following simplifications were made due to limited data available in the Schneider Electric
  reference design report (RD48DSR0_EN):
</p>
<ol>
  <li>
    <strong>Room air boundary conditions</strong> &mdash;
    Supply and return air for all 12 racks are represented by fixed-temperature pressure sources
    (<code>Room_air</code> at 296.35&nbsp;K, <code>Room_returnAir</code> at 296.35&nbsp;K).
    The reference design report does not provide sufficient thermal boundary data for the power
    module or IT module room to justify a detailed room model. The power module room is modelled
    as a separate air volume (<code>Room</code>) with a 27&nbsp;kW sensible heat gain
    (<code>powerModuleLoad</code>) representing residual UPS/BMS/switchgear losses not captured
    by any other modelled component. The RD48 specifies 125&nbsp;kW total power module mechanical
    load; component-level pump and fan models account for approximately 98&nbsp;kW of this,
    leaving 27&nbsp;kW as an explicit heat source to the CRAH room. The corresponding
    <code>powerModuleLoadPower</code> instance registers this 27&nbsp;kW in the PUE aggregate.
  </li>
  <li>
    <strong>Cooling tower</strong> &mdash;
    The reference design specifies a wet evaporative cooling tower integrated with the Uniflair
    free-cooling chiller. Due to missing approach-temperature and fan performance data, a
    <code>DryCoolingTower</code> model is used; evaporative heat rejection is not modelled, so
    condenser water temperatures will be higher than a real wet tower under the same ambient
    conditions. Cooling tower fan electrical power is represented by the parameter
    <code>P_CT_fan = 15 000&nbsp;W</code>, which is registered in the PUE aggregate via
    <code>coolingTowerFanPower</code>. Replace <code>P_CT_fan</code> with a measured value
    when fan curve data is available. Ambient temperature from the weather file drives the
    cooling tower air inlet via <code>weather.T_amb &rarr; atmAir_supply.T_in</code>; the
    fallback design-point ambient is 20&nbsp;&deg;C (293.15&nbsp;K) per the RD48 specification.
    The model uses Berlin TMY weather data as the closest available European dataset to the
    RD48 design location (Vienna/France climate).
  </li>
  <li>
    <strong>Chiller performance record &mdash; known limitation</strong> &mdash;
    The RD48 specifies a Uniflair XCAF1212A free-cooling chiller (1200&nbsp;kW, integrated WSE).
    No calibrated EIR record is available for this unit; the York YT 1125&nbsp;kW VSD record
    (<code>ReformEIRChiller_York_YT_1125kW_7_92COP_VSD</code>) is retained as a substitute.
    The York record is calibrated for evaporator leaving temperatures of 6&ndash;13&nbsp;&deg;C;
    the model operates at a FWS supply setpoint of 22&nbsp;&deg;C (295.15&nbsp;K), which is
    approximately 10&nbsp;&deg;C above the calibrated maximum. COP and compressor power in
    mechanical cooling mode are extrapolations and should be treated as indicative until a
    correctly calibrated record for the Uniflair unit is substituted.
  </li>
</ol>

<h4>Model Architecture</h4>
<p>
  The model contains three nested fluid loops:
</p>
<ol>
  <li>
    <strong>Condenser water (CW) loop</strong> &mdash; facility-water medium from a fixed
    pressure source through <code>CW_pump</code> to the chiller/WSE plant condenser side
    (<code>chillerWSEplant</code>).
  </li>
  <li>
    <strong>Facility water supply (FWS) loop</strong> &mdash; propylene-glycol 30&nbsp;% medium
    produced by <code>chillerWSEplant</code> at a target supply temperature of 22&nbsp;&deg;C
    (295.15&nbsp;K).  The flow is split three ways:
    <ul>
      <li>26.3&nbsp;kg/s to the CDU (<code>FWS_SupplyPipe</code> &rarr; <code>CDU</code>)</li>
      <li>6.5&nbsp;kg/s to the 12 RdHX units (<code>RDHx_splitPipe</code> &rarr; <code>RDHx_FWS_split</code>)</li>
      <li>3.3&nbsp;kg/s to the CRAH unit (<code>CRAH_splitPipe</code> &rarr; <code>CRAH</code>)</li>
    </ul>
    All three return streams recombine at <code>FWS_join</code> before re-entering the chiller.
  </li>
  <li>
    <strong>Technical cooling supply (TCS) loop</strong> &mdash; ethylene-glycol 20&nbsp;% medium
    produced by the CDU at 26&nbsp;&deg;C, distributed via <code>TCS_split</code> to all
    12 rack manifold inlets and collected at <code>TCS_join</code>.
  </li>
</ol>

<h4>Cooling Modes (Chiller/WSE Plant)</h4>
<p>
  The <code>chillerWSEplant</code> (<code>DataCenter.Chillers.Subsystems.WithEconomizer</code>)
  implements a supervisory mode controller with configurable dwell times and hysteresis delays:
</p>
<ul>
  <li><strong>FC (Free Cooling):</strong> water-side economiser only; compressor off.</li>
  <li><strong>PMC (Partial Mechanical Cooling):</strong> economiser + chiller in parallel.</li>
  <li><strong>FMC (Full Mechanical Cooling):</strong> chiller only; economiser bypassed.</li>
</ul>
<p>Each mode enforces a minimum dwell time of 10&nbsp;minutes before a transition can be
evaluated. An additional 2-second positive/negative delay is applied to the
PMC&nbsp;&harr;&nbsp;FMC transitions to suppress rapid mode hunting.</p>

<h4>Rack Configuration</h4>
<p>
  All 12 racks are identical instances of
  <code>DataCenter.Facility.Racks.Integrated.HybridWithRDHx</code>.
  Each rack receives:
</p>
<ul>
  <li>TCS supply at 21&nbsp;kg/s total (split equally across 12 racks)</li>
  <li>FWS supply for the rear-door HX at 6.5&nbsp;kg/s total (split equally across 12 racks)</li>
  <li>Supply air from a shared <code>Room_air</code> boundary at 296.35&nbsp;K</li>
  <li>IT load signal of 83&nbsp;kW per rack</li>
  <li>RdHX fan flow rate of 1.8&nbsp;kg/s</li>
</ul>

<h4>Key Model Parameters</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"3\">
  <tr><th>Parameter</th><th>Value</th><th>Description</th></tr>
  <tr><td><code>m_flow_CW</code></td><td>25 kg/s</td><td>Condenser water flow rate to chiller/WSE</td></tr>
  <tr><td><code>Total_m_flow_FWS</code></td><td>36.1 kg/s</td><td>Total FWS flow rate from chiller</td></tr>
  <tr><td><code>Tset_FWS_supply</code></td><td>295.15 K (22 &deg;C)</td><td>FWS supply temperature set point</td></tr>
  <tr><td><code>m_flow_FWS</code></td><td>26.3 kg/s</td><td>FWS flow to CDU</td></tr>
  <tr><td><code>m_flow_RDHx_FWS</code></td><td>6.5 kg/s</td><td>FWS flow to RdHX units</td></tr>
  <tr><td><code>m_flow_CRAH</code></td><td>3.3 kg/s</td><td>FWS flow to CRAH</td></tr>
  <tr><td><code>m_flow_TCS</code></td><td>21 kg/s</td><td>TCS flow from CDU to racks</td></tr>
  <tr><td><code>m_flow_RDHx_air</code></td><td>1.8 kg/s</td><td>RdHX fan air flow rate per rack</td></tr>
  <tr><td><code>P_CT_fan</code></td><td>15 000 W</td><td>Estimated cooling tower fan electrical power; replace with measured value when fan curve data is available</td></tr>
</table>

<h4>Summary Outputs</h4>
<p>
  The <code>summary</code> record exposes key system-level KPIs for post-processing:
  PUE, total cooling power, chiller COP, chiller/WSE heat rejection, CW and FWS
  supply/return temperatures, CDU TCS temperatures and flow, CRAH air flow and heat
  rejection, per-rack liquid and air heat rejection, and total IT load.
</p>

<h4>Weather Data</h4>
<p>
  The model is driven by Berlin TMY (Typical Meteorological Year) weather data via
  <code>Modelon.Environment.Weather</code>. Berlin was selected as the closest available
  European dataset to the RD48 design location (Vienna/France climate); both cities share
  a continental climate with milder summers than New York, yielding a representative
  free-cooling fraction for the RD48 annualised PUE target. The ambient temperature drives
  the cooling tower air inlet via <code>weather.T_amb &rarr; atmAir_supply.T_in</code>.
  Hamburg TMY (<code>Hamburg_TMY_Weather.xlsx</code>) is available as an alternative.
</p>

<h4>Simulation Experiments</h4>
<p>
  Two experiment definitions are provided:
</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"3\">
  <tr><th>Experiment</th><th>Stop time</th><th>Intervals</th><th>Tolerance</th><th>Purpose</th></tr>
  <tr>
    <td><strong>Base</strong></td>
    <td>10&nbsp;000&nbsp;s</td>
    <td>500</td>
    <td>1&times;10<sup>&minus;7</sup></td>
    <td>Default run for initial exploration and steady-state checks. All variables are stored; no parameter overrides.</td>
  </tr>
  <tr>
    <td><strong>Day_simulationWith_Weather</strong></td>
    <td>86&nbsp;400&nbsp;s (24&nbsp;h)</td>
    <td>1 (event-driven)</td>
    <td>1&times;10<sup>&minus;7</sup></td>
    <td>Full-day simulation driven by Berlin TMY ambient temperature. Results are filtered to summary signals only to keep output size manageable. Shows chiller operating mode (FC/PMC/FMC) as a function of weather conditions.</td>
  </tr>
</table>


<h4>Reference</h4>
<p>
<a href='https://download.schneider-electric.com/files?p_enDocType=Other+technical+guide&p_File_Name=Modular+Data+Center+AI+Reference+Design+EU+FINAL.pdf&p_Doc_Ref=RD48DSR0_EN'> Schneider Electric, <em>Modular Data Center AI Reference Design &ndash; EU</em>,document ref. RD48DSR0_EN.</a>
</p>
</html>"),
    Icon(coordinateSystem(extent={{-100,-100},{100,100}})),
    experiment(StopTime=1000, Tolerance=1e-07),
    Diagram(coordinateSystem(extent={{-380,-280},{380,280}}),graphics={
        Rectangle(
          extent={{-380,-76},{380,-244}},
          lineColor={28,108,200},
          fillColor={225,236,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-370,-228},{-304,-242}},
          textColor={28,108,200},
          textString="HybridRack (IT module)"),
        Rectangle(
          extent={{-380,160},{-206,40}},
          lineColor={28,108,200},
          fillColor={225,236,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-378,50},{-296,40}},
          textColor={28,108,200},
          textString="CRAH (Power module)"),
        Rectangle(
          extent={{-108,72},{80,-46}},
          lineColor={28,108,200},
          fillColor={225,236,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-112,-34},{-80,-42}},
          textColor={28,108,200},
          textString="CDU"),
        Rectangle(
          extent={{-96,280},{120,146}},
          lineColor={28,108,200},
          fillColor={225,236,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{88,280},{118,272}},
          textColor={28,108,200},
          textString="Chiller")}));
end DataCenter1MW;
