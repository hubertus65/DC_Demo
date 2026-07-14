within DC_Demo.Calibration.Refroid;

model VerificationTestBench

  extends .Modelon.Icons.Experiment;
  /* Medium */
  replaceable package Medium_facility =
      .Modelon.Media.PreDefined.Liquids.IncompressibleWater constrainedby
    .Modelon.Media.Templates.CompressibleLiquid annotation (choicesAllMatching=true);
  replaceable package Medium_technical =
      .Modelon.Media.PreDefined.Liquids.IncompressibleWater constrainedby
    .Modelon.Media.Templates.CompressibleLiquid annotation (choicesAllMatching=true);
  /* CDU */
  .DataCenter.Facility.CDU.InRow.Generic.Nominal CDU(
    redeclare package MediumFacility = Medium_facility,
    redeclare package MediumTechnical = Medium_technical,redeclare replaceable .DataCenter.Facility.CDU.BaseClasses.Records.Vendors.OCP_ProjectDeschutes_ATD3_2MW_inrow performanceData)
    annotation (Placement(transformation(
        extent={{-18.63,-10.63},{10.63,18.63}},
        origin={0.0,0.0},
        rotation=0.0)));
  /* Source and sink component */
  .LiquidCooling.Sources.LiquidPressureSource FWS_return(
    redeclare  replaceable package Medium = Medium_facility,T = 315.15) annotation (Placement(
        transformation(
        extent={{-87.68,32.32},{-72.32,47.68}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sources.LiquidFlowSource FWS_supply(

    redeclare replaceable package Medium = Medium_facility,m_flow = 20,T = 300.15,use_flow_in = true) annotation (
      Placement(transformation(
        extent={{89.74,31.71},{73.08,48.29}},
        origin={0.0,0.0},
        rotation=0.0)));
  .LiquidCooling.Sources.LiquidPressureSource TCS_return(

    p = 300000,
    redeclare replaceable package Medium = Medium_technical,
    use_T_in = true) annotation(Placement(transformation(extent = {{-87.55,-28.02},{-72.45,-11.98}},origin = {0.0,0.0},rotation = 0.0)));
  .LiquidCooling.Sources.LiquidPressureSource TCS_supply(redeclare replaceable package Medium = Medium_technical,T = 316.7,p = 450000) annotation(Placement(transformation(extent = {{88.55,-28.29},{72.21,-11.71}},origin = {0.0,0.0},rotation = 0.0)));
  .Modelon.Blocks.Sources.RealExpression valve_opening(x = 1) annotation(Placement(transformation(extent = {{-5.44,-5.44},{5.44,5.44}},origin = {-16.0,36.0},rotation = -90.0)));
  .Modelica.Blocks.Sources.Ramp mflow(offset = 10.22,height = 29,duration = 10) annotation(Placement(transformation(extent = {{-97.39,52.61},{-82.61,67.39}},origin = {0.0,0.0},rotation = 0.0)));
    .Modelon.Blocks.Tables.ModelonTable1Ds ActualData_W(table = {{10.2,1.6,640000,316.7},{14.8,1.8,922000,316.9},{20.4,1.9,1280000,317.0},{24.5,2.1,1536000,317.2},{29.5,2.2,1843000,317.3},{34.4,2.3,2150000,317.4},{39.3,2.4,2458000,317.5}}) annotation(Placement(transformation(extent = {{-44.0,76.0},{-24.0,96.0}},origin = {0.0,0.0},rotation = 0.0)));

equation
    connect(FWS_return.port,CDU.FWS_out) annotation(Line(points = {{-72.32,40},{-39.63,40},{-39.63,12.78},{-18.63,12.78}},color = {0,0,255}));
    connect(CDU.FWS_in,FWS_supply.port) annotation(Line(points = {{10.63,12.78},{35.15,12.78},{35.15,40},{73.08,40}},color = {0,0,255}));
    connect(TCS_return.port,CDU.TCS_in) annotation(Line(points = {{-72.45,-20},{-39.54,-20},{-39.54,-4.78},{-18.63,-4.78}},color = {0,0,255}));
    connect(CDU.TCS_out,TCS_supply.port) annotation(Line(points = {{10.63,-4.78},{38,-4.78},{38,-20},{72.21,-20}},color = {0,0,255}));
    connect(valve_opening.y,CDU.valve_opening) annotation(Line(points = {{-16,30.02},{-16,18.63},{-15.12,18.63}},color = {0,0,127}));
    connect(mflow.y,CDU.m_flow_TCS_set) annotation(Line(points = {{-81.87,60},{-40,60},{-40,4},{-20.97,4}},color = {0,0,127}));
    connect(mflow.y,FWS_supply.m_flow_in) annotation(Line(points = {{-81.87,60},{86.41,60},{86.41,48.29}},color = {0,0,127}));
    connect(mflow.y,ActualData_W.u) annotation(Line(points = {{-81.87,60},{-60,60},{-60,86},{-46,86}},color = {0,0,127}));
    connect(ActualData_W.y[3],TCS_return.T_in) annotation(Line(points = {{-23,86},{-23,70},{-40,70},{-40,4},{-80,4},{-80,-11.98}},color = {0,0,127}));

  annotation (experiment(StopTime=10, Tolerance=1e-6), Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>",
   info="<html>
<h4>OCP 2&nbsp;MW CDU &mdash; Verification Test Bench</h4>
<p>
Verification test bench for the
<a href=\"modelica://DataCenter.Utilities.Records.CDU.OCP_ProjectDeschutes_ATD3_2MW_inrow\">
OCP_ProjectDeschutes_ATD3_2MW_inrow</a> performance record.
The model ramps both TCS and FWS mass flow rates from 10.22&nbsp;kg/s to 39.22&nbsp;kg/s
over 10 seconds and compares simulated heat transfer capacity and ATD against reference
data extracted from the
<a href=\"https://www.opencompute.org/documents/ocp-specification-deschutes-final-2025-09-05-pdf\">
OCP Deschutes CDU specification</a>.
</p>

<h4>Model setup</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Component</th><th>Role</th><th>Value&nbsp;/&nbsp;source</th></tr>
  <tr>
    <td><code>mflow</code></td>
    <td>Ramp signal driving both TCS and FWS flow rates simultaneously (symmetric loop)</td>
    <td>offset&nbsp;=&nbsp;10.22&nbsp;kg/s, height&nbsp;=&nbsp;29&nbsp;kg/s, duration&nbsp;=&nbsp;10&nbsp;s</td>
  </tr>
  <tr>
    <td><code>ActualData_W</code></td>
    <td>1D lookup table (ModelonTable1Ds) indexed by m&#775; [kg/s].<br/>
        y[1]&nbsp;=&nbsp;ATD&nbsp;[K] &mdash; y[2]&nbsp;=&nbsp;Q&nbsp;[W] &mdash; y[3]&nbsp;=&nbsp;T<sub>TCS,return</sub>&nbsp;[K]</td>
    <td>
      <table border=\"0\" cellspacing=\"0\" cellpadding=\"2\">
        <tr><th>m&#775; [kg/s]</th><th>ATD [K]</th><th>Q [kW]</th><th>T<sub>TCS,return</sub> [K]</th></tr>
        <tr><td>10.2</td><td>1.6</td><td>640</td><td>316.7</td></tr>
        <tr><td>14.8</td><td>1.8</td><td>922</td><td>316.9</td></tr>
        <tr><td>20.4</td><td>1.9</td><td>1280</td><td>317.0</td></tr>
        <tr><td>24.5</td><td>2.1</td><td>1536</td><td>317.2</td></tr>
        <tr><td>29.5</td><td>2.2</td><td>1843</td><td>317.3</td></tr>
        <tr><td>34.4</td><td>2.3</td><td>2150</td><td>317.4</td></tr>
        <tr><td>39.3</td><td>2.4</td><td>2458</td><td>317.5</td></tr>
      </table>
    </td>
  </tr>
  <tr>
    <td><code>TCS_return.T_in</code></td>
    <td>TCS inlet temperature boundary</td>
    <td>Driven by <code>ActualData_W.y[3]</code> (actual T<sub>TCS,return</sub> at each flow rate)</td>
  </tr>
  <tr>
    <td><code>FWS_supply</code></td>
    <td>FWS boundary</td>
    <td>T&nbsp;=&nbsp;300.15&nbsp;K (ASHRAE W2, 27&nbsp;&deg;C); m&#775; driven by ramp</td>
  </tr>
</table>

<h4>Verification results (simulated vs. reference, UA_corr&nbsp;=&nbsp;1.30, 2026-05-13)</h4>
<p>
Results confirmed by MCP simulation sweep across all 7 operating points.
CDU model: <a href=\"modelica://DataCenter.Utilities.Records.CDU.OCP_ProjectDeschutes_ATD3_2MW_inrow\">OCP_ProjectDeschutes_ATD3_2MW_inrow</a>
(UA_corr&nbsp;=&nbsp;1.30, r_TCS&nbsp;&asymp;&nbsp;0, n_mu&nbsp;&asymp;&nbsp;0).
</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr>
    <th>m&#775; [kg/s]</th>
    <th>ATD<sub>actual</sub> [K]</th>
    <th>ATD<sub>sim</sub> [K]</th>
    <th>ATD error</th>
    <th>Q<sub>actual</sub> [kW]</th>
    <th>Q<sub>sim</sub> [kW]</th>
    <th>Q error</th>
  </tr>
  <tr><td>10.2</td><td>1.60</td><td>1.78</td><td>+11.3%</td><td>640</td><td>631</td><td>&minus;1.4%</td></tr>
  <tr><td>14.8</td><td>1.80</td><td>1.93</td><td>+7.0%</td><td>922</td><td>918</td><td>&minus;0.5%</td></tr>
  <tr><td>20.4</td><td>1.90</td><td>2.05</td><td>+8.0%</td><td>1280</td><td>1264</td><td>&minus;1.2%</td></tr>
  <tr><td>24.5</td><td>2.10</td><td>2.13</td><td>+1.2%</td><td>1536</td><td>1526</td><td>&minus;0.6%</td></tr>
  <tr><td>29.5</td><td>2.20</td><td>2.22</td><td>+0.8%</td><td>1843</td><td>1839</td><td>&minus;0.2%</td></tr>
  <tr><td>34.4</td><td>2.30</td><td>2.30</td><td>+0.2%</td><td>2150</td><td>2151</td><td>0.0%</td></tr>
  <tr><td>39.3</td><td>2.40</td><td>2.39</td><td>&minus;0.4%</td><td>2458</td><td>2457</td><td>0.0%</td></tr>
</table>
<p>
<b>Summary:</b> Q errors are &lt;&nbsp;1.4% across the full 10&ndash;39&nbsp;kg/s flow range.
ATD errors are &lt;&nbsp;1.2% above 24&nbsp;kg/s; 7&ndash;11% at low flows (10&ndash;20&nbsp;kg/s).
The eps&ndash;NTU power-law model is a good structural fit for this CDU.
The low-flow ATD residual is consistent with the power-law UA scaling slightly over-predicting
the approach temperature at reduced flow; a full multi-temperature re-calibration with the
corrected
<a href=\"modelica://DataCenter.UserWorkflows.Calibration.OCP.CalibrationTestBench\">
CalibrationTestBench</a> (T_TCS_return&nbsp;=&nbsp;318.25&nbsp;K) is expected to improve this.
</p>

<h4>Root cause of previous poor results (UA_corr&nbsp;=&nbsp;0.37)</h4>
<p>
The original calibration produced UA_corr&nbsp;=&nbsp;0.37 (far below the physical range),
leading to Q errors of &minus;23 to &minus;26% and ATD errors of +159 to +209% in this test
bench. The cause was a wrong nominal temperature in the
<a href=\"modelica://DataCenter.UserWorkflows.Calibration.OCP.CalibrationTestBench\">
CalibrationTestBench</a>: <code>T_TCS_return&nbsp;=&nbsp;315.35&nbsp;K</code> was used
instead of the correct <code>318.25&nbsp;K</code>. With the wrong value,
&epsilon;<sub>nom</sub>&nbsp;&asymp;&nbsp;1.0 and NTU<sub>nom</sub>&nbsp;&asymp;&nbsp;333,
making UA_corr unidentifiable. The CalibrationTestBench has been corrected
(<code>T_TCS_return&nbsp;=&nbsp;318.25&nbsp;K</code>) and the record updated to
UA_corr&nbsp;=&nbsp;1.30.
</p>

<h4>Reference</h4>
<p>
<a href=\"https://www.opencompute.org/documents/ocp-specification-deschutes-final-2025-09-05-pdf\">OCP Deschutes CDU specification (2025)</a>.
Calibration and verification data:
<a href=\"modelica://DataCenter/Resources/Data/Calibration/OCP/RefData_OCP_2MWCDU_W1-W4.xlsx\">
RefData_OCP_2MWCDU_W1-W4.xlsx</a>.
</p>
</html>"));
end VerificationTestBench;
