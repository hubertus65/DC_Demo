within DC_Demo.Demonstrators;

model ROW_CDU_3 "Example of coolant distribution units (CDUs)"
  extends .Modelon.Icons.Experiment;
  replaceable package Medium_technical =
      .DataCenter.Utilities.Media.PropyleneGlycolWater25 constrainedby
    .LiquidCooling.Media.Templates.Coolant annotation (choicesAllMatching=true);
  replaceable package Medium_facility =
      .LiquidCooling.Media.Water.IncompressibleWater constrainedby
    .Modelon.Media.Templates.CompressibleLiquid annotation (choicesAllMatching=true);
  parameter Real k_gain=-0.01;
  parameter .Modelica.Units.SI.Time PI_time=5;

  .DataCenter.Facility.Racks.LowFidelity.Liquid rack1(
    
    redeclare package MediumTechnical = Medium_technical,V = 0.01) annotation (Placement(
        transformation(
        extent={{-76.76,-117.48},{-105.66,-88.58}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelon.ThermoFluid.Sensors.TemperatureSensor T_supply_TW3(redeclare package
      Medium = Medium_technical) annotation (Placement(transformation(
        extent={{117.27,-67.17},{102.73,-52.83}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Sources.Constant const2(k=305.15) annotation (Placement(
        transformation(
        extent={{198.05,79.95},{181.95,96.05}},
        origin={0.0,0.0},
        rotation=0.0)));
  .DataCenter.Facility.CDU.InRow.Geometric.Pump CDU(
    redeclare package MediumFacility = Medium_facility, 
    redeclare package MediumTechnical = Medium_technical) annotation (Placement(transformation(
        extent={{60.0,40.0},{100.0,80.0}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Volumes.ExpansionVolume expansionVolume(
    initOpt=.Modelon.ThermoFluid.Choices.InitOptions.initialValues,
    V=0.001,
    p_start=100000,
    N=2,
    redeclare package Medium = Medium_technical,
    T_start=303.15) annotation (Placement(transformation(
        extent={{-29.61,47.02},{-10.39,64.98}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_return_water_CDU(redeclare
      package Medium = Medium_facility) annotation (Placement(transformation(
        extent={{19.01,81.21},{0.99,98.79}},
        origin={0.0,0.0},
        rotation=0.0)));

  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe(
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    L=0.5,
    D=0.03,
    redeclare package Medium = Medium_technical,
    enable_transport_delay=false,
    useLumpedFriction=true,
    includeStaticHead=false) annotation (Placement(transformation(
        extent={{147.54,38.04},{168.47,57.96}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe10(
    D=0.03,
    L=0.5,
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    redeclare package Medium = Medium_technical,
    enable_transport_delay=false,
    useLumpedFriction=true) annotation (Placement(transformation(
        extent={{-10.36,-10.15},{10.36,10.15}},
        origin={-180.0,-31.994999999999997},
        rotation=90.0)));
  .DataCenter.Facility.Racks.LowFidelity.Liquid rack2(
    
    redeclare package MediumTechnical = Medium_technical,V = 0.01) annotation (Placement(
        transformation(
        extent={{19.07,-117.15},{-9.77,-88.27}},
        origin={0.0,0.0},
        rotation=0.0)));
  .DataCenter.Facility.Racks.LowFidelity.Liquid rack3(
    
    redeclare package MediumTechnical = Medium_technical,V = 0.01) annotation (Placement(
        transformation(
        extent={{115.17,-117.37},{86.27,-88.47}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe1(
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    L=0.5,
    D=0.02,
    redeclare package Medium = Medium_technical,
    useLumpedFriction=true,
    enable_transport_delay=false) annotation (Placement(transformation(
        extent={{-10.0,-10.0},{10.0,10.0}},
        origin={-55.56999999999999,-70.11},
        rotation=-90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe3(
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    L=0.5,
    D=0.02,
    redeclare package Medium = Medium_technical,
    useLumpedFriction=true,
    enable_transport_delay=false) annotation (Placement(transformation(
        extent={{-9.94,-10.14},{9.94,10.14}},
        origin={140.0,-70.0},
        rotation=-90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe2(
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    L=0.5,
    D=0.02,
    redeclare package Medium = Medium_technical,
    enable_transport_delay=false,
    useLumpedFriction=true) annotation (Placement(transformation(
        extent={{-9.4,-9.4},{9.4,9.4}},
        origin={40.004999999999995,-70.0},
        rotation=-90.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe9(
    redeclare package Medium = Medium_technical,
    D=0.03,
    L=0.5,
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    useLumpedFriction=true,
    enable_transport_delay=false) annotation (Placement(transformation(
        extent={{-10.01,-9.95},{10.01,9.95}},
        origin={190.0,0.0},
        rotation=-180.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe8(
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    L=0.5,
    D=0.03,
    redeclare package Medium = Medium_technical,
    useLumpedFriction=true,
    enable_transport_delay=false) annotation (Placement(transformation(
        extent={{-10.05,-9.85},{10.06,9.85}},
        origin={110.005,0.0},
        rotation=-180.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe7(
    redeclare package Medium = Medium_technical,
    D=0.03,
    L=0.5,
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    enable_transport_delay=false,
    useLumpedFriction=true) annotation (Placement(transformation(
        extent={{-10.48,-9.91},{10.48,9.91}},
        origin={10.0,0.0},
        rotation=-180.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe6(
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    L=0.5,
    D=0.03,
    redeclare package Medium = Medium_technical,
    useLumpedFriction=true,
    enable_transport_delay=false) annotation (Placement(transformation(
        extent={{-10.0,-10.0},{10.0,10.0}},
        origin={34.0,-160.0},
        rotation=-180.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe5(
    redeclare package Medium = Medium_technical,
    D=0.03,
    L=0.5,
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    useLumpedFriction=true,
    enable_transport_delay=false) annotation (Placement(transformation(
        extent={{-10.55,-10.79},{10.55,10.79}},
        origin={-77.995,-160.0},
        rotation=-180.0)));
  .LiquidCooling.Pipes.Generic.SegmentedLiquidDelayPipe pipe4(
    redeclare package Medium = Medium_technical,
    D=0.03,
    L=0.5,
    redeclare replaceable model Friction =
        .LiquidCooling.Pipes.SubComponents.PipeResistances.SinglePhase.DarcyWeisbachVarExp,
    useLumpedFriction=true,
    enable_transport_delay=false) annotation (Placement(transformation(
        extent={{-10.51,-10.11},{10.52,10.11}},
        origin={-160.16500000000002,-159.99},
        rotation=-180.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_supply_water(redeclare
      package Medium = Medium_technical) annotation (Placement(transformation(
        extent={{131.29,51.29},{148.71,68.71}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sources.LiquidFlowSource flowSource(
    redeclare package Medium = Medium_facility,
    m_flow=1.89,
    T=285.15) annotation (Placement(transformation(
        extent={{200.0,110.0},{180.0,130.0}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sources.LiquidPressureSource pressureSource(redeclare package
      Medium = Medium_facility) annotation (Placement(transformation(
        extent={{0.33,110.0},{20.33,130.0}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.SplitsAndJoins.Generic.SplitMultiple split(N=2, redeclare
      package Medium = Medium_technical) annotation (Placement(transformation(
        extent={{-7.36,-7.36},{7.36,7.36}},
        origin={160.0,0.0},
        rotation=-180.0)));
  .LiquidCooling.SplitsAndJoins.Generic.JoinMultiple join(N=2, redeclare
      package Medium = Medium_technical) annotation (Placement(transformation(
        extent={{-10.0,-10.0},{10.0,10.0}},
        origin={-128.0,-160.0},
        rotation=-180.0)));
  .LiquidCooling.SplitsAndJoins.Generic.SplitMultiple split2(N=2, redeclare
      package Medium = Medium_technical) annotation (Placement(transformation(
        extent={{-6.95,-6.95},{6.95,6.95}},
        origin={62.0,0.0},
        rotation=-180.0)));
  .LiquidCooling.SplitsAndJoins.Generic.JoinMultiple join3(N=2, redeclare
      package Medium = Medium_technical) annotation (Placement(transformation(
        extent={{-10.0,-10.0},{10.0,10.0}},
        origin={-38.0,-160.0},
        rotation=-180.0)));
  .LiquidCooling.Valves.Generic.ValveIncompressible valveLoad1(redeclare
      package Medium = Medium_technical, Kv=140) annotation (Placement(
        transformation(
        extent={{10.0,-10.0},{-10.0,10.0}},
        origin={-55.209999999999994,-30.11},
        rotation=90.0)));
  .LiquidCooling.Valves.Generic.ValveIncompressible valveLoad2(redeclare
      package Medium = Medium_technical, Kv=140) annotation (Placement(
        transformation(
        extent={{10.0,-10.0},{-10.0,10.0}},
        origin={40.0,-30.0},
        rotation=90.0)));
  .LiquidCooling.Valves.Generic.ValveIncompressible valveLoad3(redeclare
      package Medium = Medium_technical, Kv=140) annotation (Placement(
        transformation(
        extent={{10.0,-10.0},{-10.0,10.0}},
        origin={140.0,-30.0},
        rotation=90.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_return_TW1(redeclare package
      Medium = Medium_technical) annotation (Placement(transformation(
        extent={{-120.18,-98.01},{-134.24,-84.05}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Sources.CombiTimeTable LoadSchedule(timeEvents=.Modelica.Blocks.Types.TimeEvents.NoTimeEvents,
      table={{0,13000},{1800,13000},{1830,8670},{3600,8670},{3630,4330},{5400,4330},
        {5430,2170},{7200,2170},{7230,1070},{9000,1070}}) annotation (Placement(
        transformation(
        extent={{175.79,-136.07},{160.21,-119.93}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Continuous.LimPID PID1(
    Ti=PI_time,
    k=k_gain,
    yMin=0,
    yMax=1,
    initType=.Modelica.Blocks.Types.Init.InitialOutput,
    y_start=1) annotation (Placement(transformation(
        extent={{-91.26,-38.16},{-75.16,-22.06}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_supply_TW1(redeclare package
      Medium = Medium_technical) annotation (Placement(transformation(
        extent={{-75.77,-66.47},{-90.65,-51.59}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_supply_TW2(redeclare package
      Medium = Medium_technical) annotation (Placement(transformation(
        extent={{16.9,-66.9},{3.1,-53.1}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_return_TW2(redeclare package
      Medium = Medium_technical) annotation (Placement(transformation(
        extent={{-20.03,-99.21},{-34.03,-84.79}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor T_return_TW3(redeclare package
      Medium = Medium_technical) annotation (Placement(transformation(
        extent={{77.46,-99.46},{62.54,-84.54}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Continuous.LimPID PID2(
    Ti=PI_time,
    controllerType=.Modelica.Blocks.Types.SimpleController.PI,
    yMin=0,
    yMax=1,
    k=k_gain,
    initType=.Modelica.Blocks.Types.Init.InitialOutput,
    y_start=1) annotation (Placement(transformation(
        extent={{1.95,-38.05},{18.05,-21.95}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Continuous.LimPID PID3(
    initType=.Modelica.Blocks.Types.Init.InitialOutput,
    y_start=1,
    yMin=0,
    yMax=1,
    k=k_gain,
    Ti=PI_time) annotation (Placement(transformation(
        extent={{102.07,-37.99},{117.93,-22.01}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Sources.RealExpression T_setpoint1(y=305) annotation (
      Placement(transformation(
        extent={{-125.7,-40.37},{-105.7,-20.37}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Sources.RealExpression T_setpoint2(y=305) annotation (
      Placement(transformation(
        extent={{-30.0,-40.0},{-10.0,-20.0}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Sources.RealExpression T_setpoint3(y=305) annotation (
      Placement(transformation(
        extent={{70.0,-40.0},{90.0,-20.0}},
        origin={0.0,0.0},
        rotation=0.0)));

  .Modelica.Blocks.Sources.Constant pump_Hz(k=60) annotation (Placement(
        transformation(
        extent={{3.67,51.9},{20.33,68.1}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelon.Blocks.Control.LimPID PID4(
    yMin=0.001,
    k=-0.2,
    Ti=15,
    initType=.Modelica.Blocks.Types.Init.InitialOutput,
    y_start=1) annotation (Placement(transformation(
        extent={{148.05,79.95},{131.95,96.05}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Valves.Generic.ValveIncompressible valve(Kv=500, redeclare
      package Medium = Medium_facility) annotation (Placement(transformation(
        extent={{150.4,130.99},{170.26,149.01}},
        rotation=0.0,
        origin={0.0,0.0})));
  .LiquidCooling.Sources.LiquidPressureSource pressureSource2(redeclare package
      Medium = Medium_facility) annotation (Placement(transformation(
        extent={{200.0,130.0},{180.0,150.0}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Sources.RealExpression valveOpening(y=1 - CDU.valve_opening)
    annotation (Placement(transformation(
        extent={{199.37,154.0},{180.63,174.0}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.SplitsAndJoins.Generic.Split split3(redeclare package Medium
      = Medium_facility) annotation (Placement(transformation(
        extent={{150.33,130.0},{130.33,110.0}},
        origin={0.0,0.0},
        rotation=0.0)));

  .DataCenter.Utilities.Visualizers.TempVisualizer temperatureVisualization(
    T_min=273.15,
    T_max=373.15,
    comp1="CDU",
    comp2="Rack1",
    comp3="Rack2",
    comp4="Rack3",
    comp5="-",
    T_return_1=T_return_water_CDU.y,
    T_supply_1=flowSource.T,
    T_return_2=T_return_TW1.y,
    T_supply_2=T_supply_TW1.y,
    T_return_3=T_return_TW2.y,
    T_supply_3=T_supply_TW2.y,
    T_return_4=T_return_TW3.y,
    T_supply_4=T_supply_TW3.y) annotation (Placement(transformation(
        extent={{-180.0,80.0},{-20.0,160.0}},
        rotation=0.0,
        origin={0.0,0.0})));
equation
  connect(valve.portB, pressureSource2.port)
    annotation (Line(points={{170.26,140},{180,140}}, color={0,0,255}));
  connect(split3.portA, flowSource.port)
    annotation (Line(points={{150.33,120},{180,120}}, color={0,0,255}));
  connect(split3.portC, valve.portA) annotation (Line(points={{140.33,130},{140.33,
          140},{150.4,140}}, color={0,0,255}));
  connect(T_supply_TW2.y, PID2.u_m)
    annotation (Line(points={{10,-53.1},{10,-39.66}}, color={0,0,127}));
  connect(T_supply_TW3.y, PID3.u_m)
    annotation (Line(points={{110,-54.84},{110,-39.59}}, color={0,0,127}));
  connect(PID4.y, CDU.valve_opening) annotation (Line(points={{131.14,88},{64.8,
          88},{64.8,80}}, color={0,0,127}));
  connect(const2.y, PID4.u_s)
    annotation (Line(points={{181.15,88},{149.66,88}}, color={0,0,127}));
  connect(split2.portB[1], valveLoad2.portA)
    annotation (Line(points={{55.05,0},{40,0},{40,-20}}, color={0,0,255}));
  connect(PID2.y, valveLoad2.opening)
    annotation (Line(points={{18.86,-30},{30,-30}}, color={0,0,127}));
  connect(split.portB[2], valveLoad3.portA)
    annotation (Line(points={{152.64,0},{140,0},{140,-20}}, color={0,0,255}));
  connect(PID3.y, valveLoad3.opening)
    annotation (Line(points={{118.72,-30},{130,-30}}, color={0,0,127}));
  connect(T_supply_TW1.y, PID1.u_m) annotation (Line(points={{-83.21,-51.59},{-83.21,
          -39.77}}, color={0,0,127}));
  connect(PID1.y, valveLoad1.opening) annotation (Line(points={{-74.35,-30.11},{
          -65.21,-30.11}}, color={0,0,127}));
  connect(join.portB, pipe4.portA) annotation (Line(points={{-137,-160},{-144.68,
          -160},{-144.68,-159.99},{-149.65,-159.99}}, color={0,0,255}));
  connect(rack1.TCS_in,T_supply_TW1.port) annotation (Line(points={{-75.6,-100.14},
          {-75.6,-59.03},{-75.77,-59.03}}, color={0,0,255}));
  connect(T_return_TW1.port, rack1.TCS_out) annotation (Line(points={{-120.18,-91.03},
          {-120.18,-100.14},{-106.82,-100.14}}, color={0,0,255}));
  connect(rack2.TCS_out, join3.portA[2]) annotation (Line(points={{-10.93,-99.82},
          {-20,-99.82},{-20,-160},{-29,-160}}, color={0,0,255}));
  connect(T_return_TW2.port, rack2.TCS_out) annotation (Line(points={{-20.03,-92},
          {-20.03,-99.82},{-10.93,-99.82}}, color={0,0,255}));
  connect(rack2.TCS_in,T_supply_TW2.port) annotation (Line(points={{20.22,-99.82},
          {20.22,-60},{16.9,-60}}, color={0,0,255}));
  connect(rack3.TCS_in,T_supply_TW3.port) annotation (Line(points={{116.32,-100.03},
          {121.21,-100.03},{121.21,-60},{117.27,-60}}, color={0,0,255}));
  connect(T_return_TW3.port, rack3.TCS_out) annotation (Line(points={{77.46,-92},{
          77.46,-100.03},{85.11,-100.03}}, color={0,0,255}));
  connect(rack1.TCS_out, join.portA[2]) annotation (Line(points={{-106.81,-100.14},
          {-106.81,-160},{-119,-160}}, color={0,0,255}));
  connect(valveLoad1.portB, pipe1.portA) annotation (Line(points={{-55.21,-40.11},
          {-55.21,-60.11},{-55.57,-60.11}}, color={0,0,255}));
  connect(rack1.TCS_in,pipe1.portB) annotation (Line(points={{-75.6,-100.14},{-55.57,
          -100.14},{-55.57,-80.11}}, color={0,0,255}));
  connect(pipe2.portA, valveLoad2.portB)
    annotation (Line(points={{40,-60.59},{40,-40}}, color={0,0,255}));
  connect(rack2.TCS_in,pipe2.portB) annotation (Line(points={{20.22,-99.82},{40,
          -99.82},{40,-79.4}}, color={0,0,255}));
  connect(pipe3.portA, valveLoad3.portB)
    annotation (Line(points={{140,-60.06},{140,-40}}, color={0,0,255}));
  connect(rack3.TCS_in,pipe3.portB) annotation (Line(points={{116.32,-100.03},{140,
          -100.03},{140,-79.94}}, color={0,0,255}));
  connect(join3.portB, pipe5.portA)
    annotation (Line(points={{-47,-160},{-67.45,-160}}, color={0,0,255}));
  connect(pipe5.portB, join.portA[1])
    annotation (Line(points={{-88.54,-160},{-119,-160}}, color={0,0,255}));
  connect(pipe6.portB, join3.portA[1])
    annotation (Line(points={{24,-160},{-29,-160}}, color={0,0,255}));
  connect(pipe6.portA, rack3.TCS_out) annotation (Line(points={{44,-160},{80,-160},
          {80,-100.03},{85.11,-100.03}}, color={0,0,255}));
  connect(pipe4.portB, pipe10.portA) annotation (Line(points={{-170.68,-159.99},
          {-180,-159.99},{-180,-42.36}}, color={0,0,255}));
  connect(pipe10.portB, expansionVolume.portA[1]) annotation (Line(points={{-180,
          -21.64},{-180,47.92},{-20,47.92}}, color={0,0,255}));
  connect(split.portB[1], pipe8.portA)
    annotation (Line(points={{152.64,0},{120.06,0}}, color={0,0,255}));
  connect(split2.portA, pipe8.portB)
    annotation (Line(points={{68.95,0},{99.95,0}}, color={0,0,255}));
  connect(split2.portB[2], pipe7.portA)
    annotation (Line(points={{55.05,0},{20.48,0}}, color={0,0,255}));
  connect(pipe7.portB, valveLoad1.portA) annotation (Line(points={{-0.48,0},{-55.21,
          0},{-55.21,-20.11}}, color={0,0,255}));
  connect(pipe9.portB, split.portA)
    annotation (Line(points={{179.99,0},{167.36,0}}, color={0,0,255}));
  connect(pipe.portB, pipe9.portA) annotation (Line(points={{168.47,48},{212,48},
          {212,0},{200.01,0}}, color={0,0,255}));
  connect(T_supply_water.y, PID4.u_m)
    annotation (Line(points={{140,68.71},{140,78.34}}, color={0,0,127}));
  connect(T_setpoint2.y, PID2.u_s)
    annotation (Line(points={{-9,-30},{0.34,-30}}, color={0,0,127}));
  connect(T_setpoint1.y, PID1.u_s) annotation (Line(points={{-104.7,-30.37},{-104.7,
          -30.11},{-92.87,-30.11}}, color={0,0,127}));
  connect(T_setpoint3.y, PID3.u_s)
    annotation (Line(points={{91,-30},{100.48,-30}}, color={0,0,127}));
  connect(pump_Hz.y, CDU.N_pump_Hz)
    annotation (Line(points={{21.16,60},{56.8,60}}, color={0,0,127}));
    connect(valveOpening.y,valve.opening) annotation(Line(points = {{179.69,164},{160.33,164},{160.33,149.01}},color = {0,0,127}));
    connect(LoadSchedule.y[1],rack3.load_IT) annotation(Line(points = {{159.43,-128},{128,-128},{128,-115.93},{116.62,-115.93}},color = {0,0,127}));
    connect(LoadSchedule.y[1],rack2.load_IT) annotation(Line(points = {{159.43,-128},{52,-128},{52,-115.71},{20.51,-115.71}},color = {0,0,127}));
    connect(LoadSchedule.y[1],rack1.load_IT) annotation(Line(points = {{159.43,-128},{-66,-128},{-66,-116.03},{-75.31,-116.03}},color = {0,0,127}));
    connect(pipe.portA,CDU.TCS_out) annotation(Line(points = {{147.54,48},{100,48}},color = {0,0,255}));
    connect(expansionVolume.portA[2],CDU.TCS_in) annotation(Line(points = {{-20,47.92},{-20,41.92},{54,41.92},{54,48},{60,48}},color = {0,0,255}));
    connect(pressureSource.port,CDU.FWS_out) annotation(Line(points = {{20.33,120},{40.165,120},{40.165,72},{60,72}},color = {0,0,255}));
    connect(T_return_water_CDU.port,CDU.FWS_out) annotation(Line(points = {{19.01,90},{39.505,90},{39.505,72},{60,72}},color = {0,0,255}));
    connect(split3.portB,CDU.FWS_in) annotation(Line(points = {{130.33,120},{115.165,120},{115.165,72},{100,72}},color = {0,0,255}));
    connect(T_supply_water.port,CDU.TCS_out) annotation(Line(points = {{131.29,60},{115.645,60},{115.645,48},{100,48}},color = {0,0,255}));
  annotation (
    experiment(StopTime=9000, Tolerance=1e-6),
    Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>", info="<html><p>Example based on the paper \"<em>A control strategy for minimizing temperature fluctuations in high power liquid to liquid CDU's operated at very low heat loads.</em>\"&nbsp;</p><ul><li>Each rack is given the same heat load schedule.</li><li>PID controllers are utilized to maintain the stable operation at given load schedules.<ul><li>The PID for the rack valves are controlled based on the temperature setpoint.</li><li>The PID fo the CDU is controlled based on the supplied coolant temperature.</li></ul></li></ul><p><strong>References</strong></p><p><span>Heydari, A,
Shahi, P, Radmard, V, Eslami, B, Chowdhury, U, Hinge, C, Reddy Cinthaparthy,
LS, Miyamura, H, Modi, H, Agonafer, D, &amp; Rodriguez, J. \"&nbsp;Proceedings of the ASME 2022
International Technical Conference and Exhibition on Packaging and Integration
of Electronic and Photonic Microsystems.&nbsp;ASME 2022</span>&nbsp;&nbsp;</p></html>"),
    Diagram(coordinateSystem(extent={{-200,-160},{220,160}})),
    Icon(coordinateSystem(extent={{-100,-100},{100,100}})));

end ROW_CDU_3;
