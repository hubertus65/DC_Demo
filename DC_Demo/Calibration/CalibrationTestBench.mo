within DC_Demo.Calibration;

model CalibrationTestBench
  extends .Modelon.Icons.Experiment;
  /* Medium */
  replaceable package Medium_facility =
      .LiquidCooling.Media.AqueousSolutions.EthyleneGlycolWater20 constrainedby
    .Modelon.Media.Templates.CompressibleLiquid annotation (choicesAllMatching=true);
  replaceable package Medium_technical =
      .LiquidCooling.Media.AqueousSolutions.EthyleneGlycolWater20 constrainedby
    .Modelon.Media.Templates.CompressibleLiquid annotation (choicesAllMatching=true);
  /* CDU */
  .DataCenter.Facility.CDU.InRow.Generic.Nominal CDU(
    redeclare package MediumFacility = Medium_facility,
    redeclare package MediumTechnical = Medium_technical,
    redeclare replaceable .DataCenter.Facility.CDU.BaseClasses.Records.Vendors.GenericCDU performanceData(
      m_flow_TCS_nom = 20,
      m_flow_FWS_nom = 20,
      dp_FWS_nom = 84000,
      dp_TCS_nom = 240000,
      Q_nom = 1320000,
      T_TCS_return = 321.15,
      T_TCS_supply = 304.15,
      T_FWS_supply = 300.15,
      T_FWS_return = 317.15,
      CF_Friction_TCS(min = 0.1,max = 2),
      CF_Friction_FWS(min = 0.5,max = 2),
      UA_corr(min = 0.5,max = 1.5),
      r_TCS=1.0,
      n_mu_TCS(min = 0.1,max = 0.9,start =0.5),
      n_mu_FWS(min = 0.1,max = 0.9,start =0.5)))
    annotation (Placement(transformation(
        extent={{-18.63,-8.63},{10.63,20.63}},
        origin={0.0,0.0},
        rotation=0.0)));
  /* Source and sink component */
  .LiquidCooling.Sources.LiquidPressureSource FWS_return(
    redeclare  replaceable package Medium = Medium_facility,
    T = CDU.performanceData.T_FWS_return) annotation (Placement(
        transformation(
        extent={{-87.68,32.32},{-72.32,47.68}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sources.LiquidFlowSource FWS_supply(
    
    redeclare replaceable package Medium = Medium_facility,m_flow = 20,T = 300.15) annotation (
      Placement(transformation(
        extent={{89.74,31.71},{73.08,48.29}},
        origin={0.0,0.0},
        rotation=0.0)));
  .Modelica.Blocks.Sources.Constant m_flow_TCS_set(k=CDU.performanceData.m_flow_TCS_nom) annotation (
      Placement(transformation(
        extent={{-87.02,-1.02},{-72.98,13.02}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sources.LiquidPressureSource TCS_return(
    T = CDU.performanceData.T_TCS_return,
    p = 300000,
    redeclare replaceable package Medium = Medium_technical,
    use_T_in = true) annotation(Placement(transformation(extent = {{-87.55,-28.02},{-72.45,-11.98}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sources.LiquidPressureSource TCS_supply(redeclare replaceable package Medium = Medium_technical,T = 304.15,p = 450000) annotation(Placement(transformation(extent = {{88.55,-28.29},{72.21,-11.71}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sensors.LiquidTemperatureSensor TCS_supply_TempSensor(redeclare replaceable package Medium = Medium_technical) annotation(Placement(transformation(extent = {{-6.65,6.65},{6.65,-6.65}},origin = {38.0,-80.0},rotation = -90.0)));
    /* PID controller — regulates TCS supply temperature to the nominal setpoint */
  .Modelon.Blocks.Control.LimPID limPID(
    k = 0.05,
    Ti = 2,
    initType = .Modelica.Blocks.Types.Init.InitialOutput,
    y_start = 1,yMax = 1.5) annotation(Placement(transformation(extent = {{8.0,-70.0},{-12.0,-50.0}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Sources.Constant T_TCS_Supply_Set(k = TCS_supply.T) annotation(Placement(transformation(extent = {{28.8,-64.8},{19.2,-55.2}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelica.Blocks.Math.Gain gain(k = CDU.performanceData.T_TCS_return) annotation(Placement(transformation(extent = {{-36.91,-65.09},{-47.09,-54.91}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelon.Blocks.Sources.RealExpression valve_opening(x = 1) annotation(Placement(transformation(extent = {{-5.44,-5.44},{5.44,5.44}},origin = {-16.0,36.0},rotation = -90.0)));


equation
    connect(m_flow_TCS_set.y,CDU.m_flow_TCS_set) annotation(Line(points = {{-72.28,6},{-20.97,6}},color = {0,0,127}));
    connect(FWS_return.port,CDU.FWS_out) annotation(Line(points = {{-72.32,40},{-39.63,40},{-39.63,14.78},{-18.63,14.78}},color = {0,0,255}));
    connect(CDU.FWS_in,FWS_supply.port) annotation(Line(points = {{10.63,14.78},{35.15,14.78},{35.15,40},{73.08,40}},color = {0,0,255}));
    connect(TCS_return.port,CDU.TCS_in) annotation(Line(points = {{-72.45,-20},{-39.54,-20},{-39.54,-2.78},{-18.63,-2.78}},color = {0,0,255}));
    connect(CDU.TCS_out,TCS_supply.port) annotation(Line(points = {{10.63,-2.78},{38,-2.78},{38,-20},{72.21,-20}},color = {0,0,255}));
    connect(limPID.y,gain.u) annotation(Line(points = {{-13,-60},{-35.89,-60}},color = {0,0,127}));
    connect(gain.y,TCS_return.T_in) annotation(Line(points = {{-47.6,-60},{-90,-60},{-90,-5.98},{-80,-5.98},{-80,-11.98}},color = {0,0,127}));
    connect(valve_opening.y,CDU.valve_opening) annotation(Line(points = {{-16,30.02},{-16,20.63},{-15.12,20.63}},color = {0,0,127}));
    connect(CDU.TCS_out,TCS_supply_TempSensor.port) annotation(Line(points = {{10.63,-2.78},{38,-2.78},{38,-73.35}},color = {0,0,255}));
    connect(TCS_supply_TempSensor.y,limPID.u_m) annotation(Line(points = {{31.35,-80},{-2,-80},{-2,-72}},color = {0,0,127}));
    connect(T_TCS_Supply_Set.y,limPID.u_s) annotation(Line(points = {{18.72,-60},{10,-60}},color = {0,0,127}));

  annotation (experiment(StopTime=10, Tolerance=1e-6), Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>",
   info="<html>
<p>
Calibration experiment for the <b>Vertiv Liebert XDU1350-W2</b> CDU model.
Uses <a href=\"modelica://DataCenter.Facility.CDU.InRow.CDU_Nominal\">CDU_Nominal</a>
with all nominal performance data and calibration parameter bounds configured directly in
the <code>performanceData</code> record modifier on the CDU component instance.
</p>
<p>
Refer to the
<a href=\"modelica://DataCenter.UserWorkflows.Calibration.UsersGuide\">User&apos;s Guide</a>
for step-by-step calibration instructions.
</p>

<h4>Model setup</h4>
<p>
Pressure-source boundary conditions are connected to both the TCS and FWS sides.
The key boundary variables and their roles are:
</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Model variable</th><th>Role</th><th>Driven by</th></tr>
  <tr>
    <td><code>FWS_supply.m_flow</code></td>
    <td>FWS mass flow rate</td>
    <td>Excel column <code>FWS_supply.m_flow</code> &mdash; the primary swept variable</td>
  </tr>
  <tr>
    <td><code>FWS_supply.T</code></td>
    <td>FWS supply inlet temperature</td>
    <td>Excel column <code>FWS_supply.T</code> &mdash; overridden per row for
        multi-temperature datasets</td>
  </tr>
  <tr>
    <td><code>TCS_supply.T</code></td>
    <td>TCS supply outlet temperature (PID setpoint reference)</td>
    <td>Excel column <code>TCS_supply.T</code> &mdash; the Calibration Library drives this
        per row so the PID tracks the required TCS supply temperature at each condition</td>
  </tr>
  <tr>
    <td><code>TCS_return.T_in</code></td>
    <td>TCS return (inlet) temperature</td>
    <td>PID output &mdash; automatically adjusted to achieve the <code>TCS_supply.T</code>
        setpoint</td>
  </tr>
  <tr>
    <td><code>m_flow_TCS_set.k</code></td>
    <td>TCS mass flow rate</td>
    <td>Fixed at <code>performanceData.m_flow_TCS_nom</code></td>
  </tr>
</table>
<p>
All static boundary condition defaults (initial temperatures, nominal TCS flow rate) are
referenced from the <code>performanceData</code> record, so updating the record propagates
to every boundary automatically.
</p>

<h4>PID controller — role and tuning</h4>
<p>
The PID controller (<code>limPID</code>) regulates the TCS supply temperature to the
setpoint defined by <code>TCS_supply.T</code>. It achieves this by adjusting
<code>TCS_return.T_in</code> (the TCS inlet boundary temperature) through a gain block
scaled by <code>performanceData.T_TCS_return</code>.
</p>
<p>
During calibration the Calibration Library overrides <code>TCS_supply.T</code> per-row
from the Excel reference data. The user does not need to manage this manually, but two
settings require attention:
</p>
<ul>
  <li><b>TCS_supply.T (nominal value)</b> &mdash; must be set to the correct nominal TCS
      supply outlet temperature from the datasheet. This is the PID setpoint at the base
      operating point and determines the initial steady-state the model converges to before
      calibration begins.</li>
  <li><b>limPID.yMax</b> &mdash; the upper bound on the PID output, expressed as a
      multiplier on <code>performanceData.T_TCS_return</code>.
      At the default value of 1.5 the maximum reachable TCS return temperature is
      1.5&nbsp;&times;&nbsp;T_TCS_return_nom.
      When calibrating at higher temperature conditions (e.g. data at W3 class temperatures
      significantly above the model nominal), the PID may saturate and fail to reach the
      setpoint. If this occurs, increase <code>yMax</code> until the PID can track all
      temperature rows in the dataset.</li>
</ul>
<p>
<b>Rule of thumb:</b> set <code>yMax</code> &ge;
(T_TCS_return_max_in_dataset) / (T_TCS_return_nom), where both temperatures are in kelvin.
For the Vertiv W2 nominal (T_TCS_return = 321.15&nbsp;K), the default yMax = 1.5 gives a
maximum TCS return of ~482&nbsp;K, which is more than sufficient for this dataset.
</p>
<span><img src=\"modelica://DataCenter/Resources/Images/UserGuide/Calibration/CDU_HX_flowDirection.png\"/></span>

<h4>Nominal operating conditions (Vertiv XDU1350-W2, ASHRAE W2)</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"3\">
  <tr><th>Parameter</th><th>Value</th></tr>
  <tr><td>Cooling capacity Q_nom</td><td>1320 kW</td></tr>
  <tr><td>TCS return / supply temperature</td><td>48 &deg;C / 31 &deg;C</td></tr>
  <tr><td>FWS supply / return temperature</td><td>27 &deg;C / 44 &deg;C</td></tr>
  <tr><td>TCS mass flow rate</td><td>20 kg/s</td></tr>
  <tr><td>FWS mass flow rate (<code>FWS_supply.m_flow</code>)</td><td>20 kg/s</td></tr>
  <tr><td>TCS pressure drop</td><td>240 kPa</td></tr>
  <tr><td>FWS pressure drop</td><td>84 kPa</td></tr>
  <tr><td>Medium (both loops)</td><td>EthyleneGlycolWater20</td></tr>
</table>

<h4>Experiment configurations</h4>
<ul>
  <li>
    <b>Base</b> &mdash; single steady-state simulation at the default nominal operating point
    (W2 temperatures, m&#775;<sub>TCS</sub>&nbsp;=&nbsp;20&nbsp;kg/s,
    m&#775;<sub>FWS</sub>&nbsp;=&nbsp;20&nbsp;kg/s). Run before calibration to confirm that
    the model converges and that Q, TCS supply temperature, and FWS return temperature match
    the expected nominal values. No Calibration Library involvement.
  </li>
  <li>
    <b>Calibration_HT</b> &mdash; Calibration Library run using the Excel reference file.
    The library sweeps <code>FWS_supply.m_flow</code>, <code>FWS_supply.T</code>, and
    <code>TCS_supply.T</code> per row across the full multi-temperature dataset
    (W1&ndash;W4, 13&nbsp;flow points each) and fits the selected calibration parameters
    to minimise error in <code>CDU.summary.Q_flow_FWS</code>. Optionally also targets
    <code>CDU.summary.dp_FWS</code> and <code>CDU.summary.dp_TCS</code> when pressure-drop
    data is included in the Excel file.
  </li>
</ul>

<h4>How to use</h4>
<ol>
  <li>
    Open the <code>performanceData</code> inline record modifier on the <code>CDU</code>
    component. Enter the nominal operating point from the datasheet (temperatures, pressures,
    flow rates). In particular, ensure <code>TCS_supply.T</code> matches the nominal TCS
    supply outlet temperature &mdash; this is the PID setpoint for the base simulation.
    Set <code>min</code>/<code>max</code> bounds for the calibration parameters:
    <ul>
      <li>Always include: <b>UA_corr</b> [0.2,&nbsp;1.5], <b>r_TCS</b> [0.001,&nbsp;1.0]</li>
      <li>For multi-temperature datasets only: <b>n_mu_TCS</b> [0.1,&nbsp;0.9],
          <b>n_mu_FWS</b> [0.1,&nbsp;0.9]</li>
      <li>If pressure drop data is available: <b>CF_Friction_TCS</b>, <b>CF_Friction_FWS</b>
          [0.5,&nbsp;2.0]</li>
    </ul>
    Also set <code>FWS_supply.m_flow</code> to the nominal FWS mass flow rate.
    If your dataset covers temperatures significantly different from the nominal, check that
    <code>limPID.yMax</code> is large enough (see PID tuning note above).
  </li>
  <li>
    Prepare the Excel reference file with the following column headers matching exact model
    variable names:
    <ul>
      <li><code>FWS_supply.m_flow</code> &mdash; FWS mass flow rate [kg/s]</li>
      <li><code>FWS_supply.T</code> &mdash; FWS supply temperature [K]
          (required for multi-temperature datasets)</li>
      <li><code>TCS_supply.T</code> &mdash; TCS supply temperature [K]
          (required for multi-temperature datasets)</li>
      <li><code>CDU.summary.Q_flow_FWS</code> &mdash; reference cooling capacity [W]</li>
    </ul>
  </li>
  <li>Run the <b>Base</b> experiment and confirm the model reaches the expected nominal
      steady state. Rename the result file if needed (e.g. <code>Base_Result</code>).</li>
  <li>Follow the
      <a href=\"modelica://DataCenter.UserWorkflows.Calibration.UsersGuide.Calibration\">
      Calibration guide</a> to generate the reference file and run <b>Calibration_HT</b>.</li>
  <li>After calibration completes, enter the calibrated values for <b>UA_corr</b>, <b>r_TCS</b>,
      <b>n_mu_TCS</b>, <b>n_mu_FWS</b> (and <b>CF_Friction_TCS</b> / <b>CF_Friction_FWS</b>
      if pressure drop was included) into <b>each</b> W-class utility record in
      <a href=\"modelica://DataCenter.Utilities.Records.CDU\">DataCenter.Utilities.Records.CDU</a>
      (W1_ATD4, W2_ATD4, W3_ATD4, W4_ATD4 for the Vertiv XDU1350 example).
      All four records share the same calibration parameter values; they differ only in nominal
      temperatures. See Step 6 of the
      <a href=\"modelica://DataCenter.UserWorkflows.Calibration.UsersGuide.Calibration\">
      Calibration guide</a>. The <code>Vertiv_ASHRAE_Wx</code> verification models read
      their parameters directly from those records via <code>redeclare</code>.</li>
</ol>

<h4>Reference</h4>
<p>
<a href=\"https://www.vertiv.com/en-in/products-catalog/thermal-management/high-density-solutions/liebert-xdu-x-treme-density-coolant-distribution-unit/#/downloads\">
Vertiv Liebert XDU1350 product page</a>.
</p>
<p>
<b>Calibration data files</b> (stored in <code>DataCenter/Resources/Data/Calibration/</code>):
combined W1&ndash;W4 dataset for the multi-temperature run &mdash;
<a href=\"modelica://DataCenter/Resources/Data/Calibration/RefData_VertivXDU1350_All_Temp.xlsx\">RefData_VertivXDU1350_All_Temp.xlsx</a>;
individual W-class extracts &mdash;
<a href=\"modelica://DataCenter/Resources/Data/Calibration/RefData_VertivXDU1350_W1_ATD4_1218KW.xlsx\">W1</a>,
<a href=\"modelica://DataCenter/Resources/Data/Calibration/RefData_VertivXDU1350_W2_ATD4_1320KW.xlsx\">W2</a>,
<a href=\"modelica://DataCenter/Resources/Data/Calibration/RefData_VertivXDU1350_W3_ATD4_1362KW.xlsx\">W3</a>.
</p>
</html>"),
    Diagram(graphics={Rectangle(
          extent={{-58,-42},{54,-86}},
          lineColor={28,108,200},
          fillColor={170,214,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{-52,-76},{-26,-82}},
          textColor={28,108,200},
          textString="Control")}));
end CalibrationTestBench;
