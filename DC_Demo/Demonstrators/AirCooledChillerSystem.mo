within DC_Demo.Demonstrators;
model AirCooledChillerSystem
  "Air-cooled chiller plant with CRAH units and three IT racks, additional Experiments"
  extends .Modelon.Icons.Experiment;
  extends DataCenter.Examples.Template.VisualizationBase(visualization_option = LiquidCooling.Utilities.Choices.VisualizationOption.TemperatureVisualization);
  replaceable package MediumFacility =
      .LiquidCooling.Media.Water.IncompressibleWater constrainedby
    .Modelon.Media.Templates.CompressibleLiquid annotation (choicesAllMatching=true);
  replaceable package MediumAir =
      .Modelon.Media.PreDefined.IdealGases.FastDryAir constrainedby
    .Modelon.Media.Templates.IdealGas annotation (choicesAllMatching=true);
  replaceable package MediumAirTower =
      .Modelon.Media.PreDefined.CondensingGases.MoistAirIce constrainedby
    .Modelon.Media.Templates.IdealGasCondensingPhase annotation (
      choicesAllMatching=true);

  parameter .DataCenter.Utilities.Records.ReformEIRChiller_Trane performance(
      mEva_flow_nominal=1000 * 0.00898, mCon_flow_nominal=1500 * 0.01122)
    annotation (Placement(transformation(
        extent={{-18.1,173.9},{6.1,198.1}},
        origin={-4,4},
        rotation=0.0)));
  parameter .Modelica.Units.SI.HeatFlowRate Q_nominal=65000;
  .Modelica.Units.SI.HeatFlowRate Q_heat_gain=ramp.y + ramp2.y + ramp3.y;
  Real Q_chiller_abs=-chiller.QEva_flow;

  .DataCenter.Chillers.LowFidelity.AirCooled chiller(
    per=performance,
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumAir = MediumAirTower,
    dp1_nominal=100000,
    dp2_nominal=100000,
    TSet=280,
    initOpt=.Modelon.ThermoFluid.Choices.InitOptions.steadyState) annotation (
      Placement(transformation(
        extent={{-50.71,78.71},{-93.29,121.29}},
        origin={2,0},
        rotation=0.0)));
  .LiquidCooling.Pipes.Generic.LiquidPipe pipe(
    L=1,
    D=0.30,
    mflow_start=performance.mEva_flow_nominal,
    redeclare replaceable package Medium = MediumFacility,redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp) annotation (
      Placement(transformation(
        extent={{23.68,42.59},{44.92,63.83}},
        origin={-4.3,-3.21},
        rotation=0.0)));
  .DataCenter.Facility.Pumps.PumpSimplified pump_FWS(m_flow=performance.mEva_flow_nominal,
      redeclare replaceable package Medium = MediumFacility) annotation (
      Placement(transformation(
        extent={{-154.62,41.38},{-133.38,62.62}},
        origin={4,-2},
        rotation=0.0)));
  .LiquidCooling.Volumes.ExpansionVolume expansionVolume(
    N=2,
    p_start=300000,
    V=0.1,
    redeclare replaceable package Medium = MediumFacility) annotation (
      Placement(transformation(
        extent={{-17.7,48.21},{1.36,29.15}},
        origin={-1.83,1.32},
        rotation=0.0)));
  .LiquidCooling.Volumes.LiquidVolume volume(
    V=10,
    initOpt=.Modelon.ThermoFluid.Choices.InitOptions.steadyState,
    T_start=280,
    redeclare replaceable package Medium = MediumFacility) annotation (
      Placement(transformation(
        extent={{76.46,42.28},{97.76,63.58}},
        origin={2.89,-2.93},
        rotation=0.0)));
  .LiquidCooling.SplitsAndJoins.Generic.SplitByFractions split(N=3, redeclare replaceable
                  package Medium = MediumFacility) annotation (Placement(
        transformation(
        extent={{-7.06,-7.06},{7.06,7.06}},
        origin={120,20},
        rotation=-90.0)));
  .LiquidCooling.Pipes.Generic.LiquidPipe pipe1(
    L=1,
    D=0.30,
    redeclare replaceable package Medium = MediumFacility,redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach) annotation (
      Placement(transformation(
        extent={{-10.62,-10.62},{10.62,10.62}},
        origin={-100,-160},
        rotation=-180.0)));
  .LiquidCooling.Pipes.Generic.LiquidPipe pipe2(
    L=1,
    D=0.3,
    redeclare replaceable package Medium = MediumFacility,redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach) annotation (
      Placement(transformation(
        extent={{-10.62,-10.62},{10.62,10.62}},
        origin={-20,-170},
        rotation=-180.0)));
  .LiquidCooling.Pipes.Generic.LiquidPipe pipe3(
    L=1,
    D=0.3,
    redeclare replaceable package Medium = MediumFacility,redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach) annotation (
      Placement(transformation(
        extent={{-10.62,-10.62},{10.62,10.62}},
        origin={70,-190},
        rotation=-180.0)));
  .LiquidCooling.SplitsAndJoins.Generic.JoinMultiple join(N=4, redeclare replaceable
                  package Medium = MediumFacility) annotation (Placement(
        transformation(
        extent={{-8.19,-8.19},{8.19,8.19}},
        origin={-180,-70},
        rotation=90.0)));
  .LiquidCooling.Pipes.Generic.LiquidPipe pipe5(
    L=1,
    D=0.3,
    redeclare replaceable package Medium = MediumFacility,redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach) annotation (
      Placement(transformation(
        extent={{-10.62,-10.62},{10.62,10.62}},
        origin={-180,-30},
        rotation=90.0)));
  .LiquidCooling.Pipes.Generic.LiquidPipe pipe7(
    L=1,
    D=0.3,
    redeclare replaceable package Medium = MediumFacility,redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach) annotation (
      Placement(transformation(
        extent={{-10.82,-10.48},{10.82,10.48}},
        origin={-50,-30},
        rotation=-90.0)));
  .LiquidCooling.Pipes.Generic.LiquidPipe pipe6(
    L=1,
    D=0.3,
    redeclare replaceable package Medium = MediumFacility,redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach) annotation (
      Placement(transformation(
        extent={{-10.46,-10.43},{10.46,10.43}},
        origin={-140,-30},
        rotation=-90.0)));
  .LiquidCooling.Pipes.Generic.LiquidPipe pipe8(
    L=1,
    D=0.3,
    redeclare replaceable package Medium = MediumFacility,redeclare replaceable model Friction = .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbach) annotation (
      Placement(transformation(
        extent={{-10.62,-10.62},{10.62,10.62}},
        origin={30,-30},
        rotation=-90.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_return1(redeclare replaceable
                  package Medium = MediumFacility) annotation (Placement(
        transformation(
        extent={{-180.18,-141.28},{-191.84,-129.62}},
        origin={-3.99,-24.55},
        rotation=0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_return2(redeclare replaceable
                  package Medium = MediumFacility) annotation (Placement(
        transformation(
        extent={{-180.18,-160.39},{-191.84,-148.73}},
        origin={-3.99,-15.44},
        rotation=0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_return3(redeclare replaceable
                  package Medium = MediumFacility) annotation (Placement(
        transformation(
        extent={{-180.18,-179.5},{-191.84,-167.84}},
        origin={-3.99,-16.33},
        rotation=0.0)));

  .DataCenter.Facility.CRAH.Geometric.SetFlow AHU1(
    redeclare replaceable package MediumFacility = MediumFacility,
    redeclare replaceable package MediumAir = MediumAir,
    R_nominal_air=1e-6,
    R_nominal_FWS=1e-6) annotation (Placement(transformation(
        extent={{-79.76,-82.44},{-122.38,-39.82}},
        origin={1.07,1.13},
        rotation=0.0)));
  .DataCenter.Facility.CRAH.Geometric.SetFlow AHU2(redeclare replaceable package
      MediumFacility = MediumFacility, redeclare replaceable package
      MediumAir = MediumAir,
      R_nominal_air=1e-6,
      R_nominal_FWS=1e-6) annotation (Placement(transformation(
        extent={{0.07,-80.07},{-40.07,-39.93}},
        rotation=0.0)));
  .DataCenter.Facility.CRAH.Geometric.SetFlow AHU3(redeclare replaceable package
      MediumFacility = MediumFacility, redeclare replaceable package
      MediumAir = MediumAir,
      R_nominal_air=1e-6,
      R_nominal_FWS=1e-6) annotation (Placement(transformation(
        extent={{92.07,-80.07},{51.93,-39.93}},
        origin={-2,0},
        rotation=0.0)));
  .DataCenter.Facility.Racks.LowFidelity.Air rack(redeclare replaceable package
      MediumAir = MediumAir) annotation (Placement(transformation(extent={{-110,-130},{-90,-90}})));
  .DataCenter.Facility.Racks.LowFidelity.Air rack2(redeclare replaceable package
      MediumAir = MediumAir) annotation (Placement(transformation(extent={{-30,-130},{-10,-90}})));
  .DataCenter.Facility.Racks.LowFidelity.Air rack3(redeclare replaceable package
      MediumAir = MediumAir) annotation (Placement(transformation(extent={{60,-130},{80,-90}})));
  .Modelica.Blocks.Sources.Ramp ramp(
    offset=Q_nominal,
    duration=300,
    height=Q_nominal,
    startTime=1200) annotation (Placement(transformation(
        extent={{-141.21,-130.99},{-128.89,-118.67}},
        origin={5.05,4.83},
        rotation=0.0)));
  .Modelica.Blocks.Sources.Ramp ramp2(
    startTime=2200,
    height=Q_nominal,
    duration=300,
    offset=Q_nominal) annotation (Placement(transformation(
        extent={{-56.27,-130.99},{-43.95,-118.67}},
        origin={0.11,4.83},
        rotation=0.0)));
  .Modelica.Blocks.Sources.Ramp ramp3(
    startTime=3200,
    height=Q_nominal,
    duration=300,
    offset=Q_nominal) annotation (Placement(transformation(
        extent={{28.67,-130.99},{40.99,-118.67}},
        origin={5.17,4.83},
        rotation=0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_return_liquid(redeclare replaceable
                  package Medium = MediumFacility) annotation (Placement(
        transformation(
        extent={{-5.83,5.83},{5.83,-5.83}},
        origin={-190,8.88178e-16},
        rotation=-180.0)));
  .DataCenter.Utilities.Visualizers.TempVisualizer temperatureVisualization(
    T_supply_3=pipe8.summary.T_out,
    T_return_3=T_return3.y,
    T_supply_2=pipe7.summary.T_out,
    T_return_2=T_return2.y,
    T_supply_1=pipe6.summary.T_out,
    T_return_1=T_return1.y,
    comp1="AHU1",
    T_max=373.15,
    T_min=273.15,
    comp2="AHU2",
    comp3="AHU3",
    comp4="-",
    comp5="-") annotation (Placement(transformation(
        extent={{62.71,127.35},{193.29,192.65}},
        rotation=0.0,
        origin={-2.55917,4.66429})));
    .LiquidCooling.FlowResistances.Generic.GasResistance flowResistance(redeclare replaceable package Medium = MediumAirTower) annotation(Placement(transformation(extent = {{-144.62,109.38},{-123.38,130.62}},origin={4,0},      rotation = 0.0)));
    .LiquidCooling.Sources.AirPressureSource airPressureSource(redeclare replaceable package Medium = MediumAirTower,N = 1,p = 1e5,T = 298.15) annotation(Placement(transformation(extent = {{-180.62,121.38},{-159.38,142.62}},origin={0,-2},     rotation = 0.0)));
    .LiquidCooling.Sources.AirFlowSource airFlowSource(redeclare replaceable package Medium = MediumAirTower,T = 290,m_flow = 33.66) annotation(Placement(transformation(extent = {{10.62,119.38},{-10.62,140.62}},                   rotation = 0.0)));
    .Modelica.Blocks.Sources.Constant m_flow_air_set(k = 30) annotation(Placement(transformation(extent = {{-106.46,-18.46},{-93.54,-5.54}},origin={0,2},      rotation = 0.0)));
    .Modelica.Blocks.Sources.Constant m_flow_air_set2(k = 30) annotation(Placement(transformation(extent = {{-24.46,-16.46},{-11.54,-3.54}},origin={-2,0},     rotation = 0.0)));
    .Modelica.Blocks.Sources.Constant m_flow_air_set3(k = 30) annotation(Placement(transformation(extent = {{65.54,-16.46},{78.46,-3.54}},origin={-2,0},     rotation = 0.0)));
    inner .DataCenter.Utilities.AggregateProperties.Aggregates.AggregatePowerConsumptions aggregatePowerConsumptions annotation(Placement(transformation(extent = {{20.0,180.0},{40.0,200.0}},                   rotation = 0.0)));
    .Modelica.Blocks.Sources.BooleanExpression ChillerON_OFF(y = true) annotation(Placement(transformation(extent = {{-1.41,97.41},{-18.59,114.59}},origin={0.0,0.0},      rotation = 0.0)));
  inner LiquidCooling.Settings_LCL settings_LCL
    annotation (Placement(transformation(extent={{-60,180},{-40,200}})));
equation
  connect(join.portB, pipe5.portA)
    annotation (Line(points={{-180,-62.629},{-180,-40.62}},     color={0,0,255}));
  connect(split.portB[3], pipe8.portA) annotation (Line(points={{120.235,13.646},{120.235,6.36},{30,
          6.36},{30,-19.38}},                                                                                              color={0,0,255}));
  connect(T_return_liquid.port, pipe5.portB) annotation (Line(points={{-184.17,0},{-180,0},{-180,
          -19.38}},                                                                                                    color={0,0,255}));
  connect(volume.portB, split.portA) annotation (Line(points={{99.585,50},{120,50},{120,26.354}},           color={0,0,255}));
  connect(pipe.portB, volume.portA)
    annotation (Line(points={{40.62,50},{80.415,50}},                    color={0,0,255}));
  connect(split.portB[2], pipe7.portA) annotation (Line(points={{120,13.646},{120,6.26},{-50,6.26},
          {-50,-19.18}},                                                                                                     color={0,0,255}));
  connect(split.portB[1], pipe6.portA) annotation (Line(points={{119.765,13.646},{119.765,6.44},{
          -140,6.44},{-140,-19.54}},                                                                                           color={0,0,255}));
  connect(pipe1.portB, join.portA[1]) annotation (Line(points={{-110.62,-160},{-179.693,-160},{
          -179.693,-77.371}},                                                                                         color={0,0,255}));
  connect(T_return1.port, pipe1.portB)
    annotation (Line(points={{-184.17,-160},{-110.62,-160}},       color={0,0,255}));
  connect(pipe2.portB, join.portA[2]) annotation (Line(points={{-30.62,-170},{-179.898,-170},{
          -179.898,-77.371}},                                                                                        color={0,0,255}));
  connect(T_return2.port, pipe2.portB)
    annotation (Line(points={{-184.17,-170},{-30.62,-170}},       color={0,0,255}));
  connect(pipe3.portB, join.portA[3]) annotation (Line(points={{59.38,-190},{-180.102,-190},{
          -180.102,-77.371}},                                                                                       color={0,0,255}));
  connect(T_return3.port, pipe3.portB)
    annotation (Line(points={{-184.17,-190},{59.38,-190}},       color={0,0,255}));
    connect(airPressureSource.port[1],flowResistance.portA) annotation(Line(points={{-161.504,130},
          {-138.496,130},{-138.496,120}},                                                                                     color = {85,170,255}));
    connect(flowResistance.portB,chiller.portB_air) annotation(Line(points={{-121.504,120},{
          -106.497,120},{-106.497,121.29}},                                                                              color = {85,170,255}));
    connect(rack2.air_in,AHU2.air_out) annotation(Line(points={{-30,-110},{-48.035,-110},{-48.035,
          -72.042},{-40.07,-72.042}},                                                                                               color = {85,170,255}));
    connect(rack2.air_out,AHU2.air_in) annotation(Line(points={{-10,-110},{8.035,-110},{8.035,
          -72.042},{0.07,-72.042}},                                                                                          color = {85,170,255}));
    connect(pipe2.portA,AHU2.FWS_out) annotation(Line(points={{-9.38,-170},{26.1,-170},{26.1,
          -47.958},{0.07,-47.958}},                                                                                     color = {0,0,255}));
    connect(pipe1.portA,AHU1.FWS_out) annotation(Line(points={{-89.38,-160},{-68.965,-160},{-68.965,
          -47.214},{-78.69,-47.214}},                                                                                        color = {0,0,255}));
    connect(rack.air_out,AHU1.air_in) annotation(Line(points={{-90,-110},{-71.88,-110},{-71.88,
          -72.786},{-78.69,-72.786}},                                                                                              color = {85,170,255}));
    connect(pipe6.portB,AHU1.FWS_in) annotation(Line(points={{-140,-40.46},{-140,-47.214},{-121.31,
          -47.214}},                                                                                               color = {0,0,255}));
    connect(rack.air_in,AHU1.air_out) annotation(Line(points={{-110,-110},{-129.19,-110},{-129.19,
          -72.786},{-121.31,-72.786}},                                                                                                 color = {85,170,255}));
    connect(pipe7.portB,AHU2.FWS_in) annotation(Line(points={{-50,-40.82},{-50,-47.958},{-40.07,
          -47.958}},                                                                                            color = {0,0,255}));
    connect(rack3.air_in,AHU3.air_out) annotation(Line(points={{60,-110},{42.965,-110},{42.965,
          -72.042},{49.93,-72.042}},                                                                                            color = {85,170,255}));
    connect(rack3.air_out,AHU3.air_in) annotation(Line(points={{80,-110},{99.035,-110},{99.035,
          -72.042},{90.07,-72.042}},                                                                                            color = {85,170,255}));
    connect(pipe3.portA,AHU3.FWS_out) annotation(Line(points={{80.62,-190},{118.332,-190},{118.332,
          -47.958},{90.07,-47.958}},                                                                                       color = {0,0,255}));
    connect(pipe8.portB,AHU3.FWS_in) annotation(Line(points={{30,-40.62},{30,-47.958},{49.93,
          -47.958}},                                                                                         color = {0,0,255}));
    connect(m_flow_air_set.y,AHU1.m_flow_air) annotation(Line(points={{-92.894,-10},{-68.728,-10},{
          -68.728,-60},{-75.2804,-60}},                                                                                            color = {0,0,127}));
    connect(m_flow_air_set2.y,AHU2.m_flow_air) annotation(Line(points={{-12.894,-10},{10.087,-10},{
          10.087,-60},{3.2812,-60}},                                                                                    color = {0,0,127}));
    connect(m_flow_air_set3.y,AHU3.m_flow_air) annotation(Line(points={{77.106,-10},{101.085,-10},{
          101.085,-60},{93.2812,-60}},                                                                                      color = {0,0,127}));
    connect(ramp.y,rack.load_IT) annotation(Line(points={{-123.224,-120},{-112,-120}},                                            color = {0,0,127}));
    connect(ramp2.y,rack2.load_IT) annotation(Line(points={{-43.224,-120},{-32,-120}},                                    color = {0,0,127}));
    connect(ramp3.y,rack3.load_IT) annotation(Line(points={{46.776,-120},{58,-120}},                                  color = {0,0,127}));
    connect(pipe5.portB,pump_FWS.portA) annotation(Line(points={{-180,-19.38},{-180,50},{-150.62,50}},        color = {0,0,255}));
    connect(chiller.portA_air,airFlowSource.port) annotation(Line(points={{-33.5029,121.29},{
          -33.5029,130},{-8.496,130}},                                                                             color = {85,170,255}));
    connect(pump_FWS.portB,chiller.portA_liq) annotation(Line(points={{-129.38,50},{-106.497,50},{
          -106.497,78.71}},                                                                                      color = {0,0,255}));
    connect(chiller.portB_liq,expansionVolume.portA[1]) annotation(Line(points={{-33.5029,78.71},{
          -33.5029,50.385},{-10,50.385},{-10,48.8152}},                                                                                    color = {0,0,255}));
    connect(expansionVolume.portA[2],pipe.portA) annotation(Line(points={{-10,48.3387},{-10,50},{
          19.38,50}},                                                                                                 color = {0,0,255}));
    connect(ChillerON_OFF.y,chiller.on) annotation(Line(points={{-19.45,106},{-30.46,106},{-30.46,106.08}},                                                                                color = {255,0,255}));
  annotation (
    experiment(StopTime=9000, Tolerance=1e-007),
    Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>", info="
<html>
<h4>Air-Cooled Chiller System with CRAH Units</h4>
<p>
This example demonstrates a data center cooling plant using an air-cooled chiller
(<code>DataCenter.Chillers.LowFidelity.AirCooled</code>) with three independent
CRAH units serving three air racks. Chiller performance is characterized by a
ReformEIR record (<code>ReformEIRChiller_Trane</code>).
</p>

<h4>System Configuration</h4>
<ul>
  <li>Air-cooled chiller with ambient air inlet/outlet — no cooling tower required</li>
  <li>Three CRAH units (AHU1, AHU2, AHU3) each connected to one air rack</li>
  <li>Facility water loop distributes chilled water from chiller to all three CRAHs in parallel</li>
  <li>Three separate media: facility liquid (water), room air, and condenser air (moist air)</li>
</ul>

<h4>Load Profile</h4>
<p>
IT heat loads are applied to the racks using staggered ramp signals, each stepping up
by <code>Q_nominal</code> (65 kW) at different start times (1200 s, 2200 s, 3200 s),
simulating sequential rack commissioning or gradual load growth.
</p>

<h4>Monitoring</h4>
<p>
The temperature visualizer displays supply and return temperatures for each CRAH unit.
Chiller performance metrics (power, COP) can be derived from
<code>chiller.QEva_flow</code> and the chiller performance record.
</p>
</html>"),
    Diagram(coordinateSystem(extent={{-200,-200},{200,200}})),
    Icon(coordinateSystem(extent={{-100,-100},{100,100}})));
end AirCooledChillerSystem;
