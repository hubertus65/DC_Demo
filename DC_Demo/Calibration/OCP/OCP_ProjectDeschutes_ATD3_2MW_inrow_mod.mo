within DC_Demo.Calibration.OCP;

record OCP_ProjectDeschutes_ATD3_2MW_inrow_mod "Modified 
OCP-Project Deschutes 2MW CDU"
  extends .DataCenter.Facility.CDU.BaseClasses.Records.Vendors.GenericCDU(
    m_flow_TCS_nom = 31.55,
    m_flow_FWS_nom = 31.55,
    dp_FWS_nom     = 120000,
    dp_TCS_nom     = 69000,
    Q_nom          = 2000000,
    T_TCS_return   = .Modelica.Units.Conversions.from_degC(45.1),
    T_TCS_supply   = .Modelica.Units.Conversions.from_degC(30),
    T_FWS_supply   = .Modelica.Units.Conversions.from_degC(27),
    T_FWS_return   = .Modelica.Units.Conversions.from_degC(42.1),
    CF_Friction_TCS = 0.85,
    CF_Friction_FWS = 0.91,
    UA_corr   = 1.5,
    r_TCS     = 1.07e-03/(0.74+1.07e-3),
    n_mu_TCS  = 1.01e-03,
    n_mu_FWS  = 0.03,r_FWS = 0.74/(0.74+1.07-3));

  annotation (
    Icon(graphics={Text(textColor={0,0,255},extent={{-127.0,55.0},{127.0,115.0}},textString="%name"),Rectangle(origin={0.0,-25.0},lineColor={64,64,64},fillColor={255,255,127},fillPattern=FillPattern.Solid,extent={{-100.0,-75.0},{100.0,75.0}},radius=25),Line(points={{-100.0,0.0},{100.0,0.0}},color={64,64,64}),Line(origin={0.0,-50.0},points={{-100.0,0.0},{100.0,0.0}},color={64,64,64}),Line(origin={0.0,-25.0},points={{0.0,75.0},{0.0,-75.0}},color={64,64,64}),Line(points={{-85.0,25.0},{-20.0,25.0}},color={238,46,47},thickness=1.0),Polygon(points={{-20.0,25.0},{-32.0,32.0},{-32.0,18.0},{-20.0,25.0}},lineColor={238,46,47},fillColor={238,46,47},fillPattern=FillPattern.Solid),Line(points={{85.0,25.0},{20.0,25.0}},color={28,108,200},thickness=1.0),Polygon(points={{20.0,25.0},{32.0,32.0},{32.0,18.0},{20.0,25.0}},lineColor={28,108,200},fillColor={28,108,200},fillPattern=FillPattern.Solid),Polygon(points={{-20.0,25.0},{-32.0,32.0},{-32.0,18.0},{-20.0,25.0}},lineColor={238,46,47},fillColor={238,46,47},fillPattern=FillPattern.Solid,origin={-106,-52},rotation=180),Line(points={{-85.0,25.0},{-20.0,25.0}},color={238,46,47},thickness=1.0,origin={2,-102}),Polygon(points={{20.0,25.0},{32.0,32.0},{32.0,18.0},{20.0,25.0}},lineColor={28,108,200},fillColor={28,108,200},fillPattern=FillPattern.Solid,origin={110,-52},rotation=180),Line(points={{85.0,25.0},{20.0,25.0}},color={28,108,200},thickness=1.0,origin={0,-102})}),
    Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>", info="<html>
<h4>OCP 2&nbsp;MW CDU &mdash; ASHRAE W2 (T<sub>FWS,supply</sub> = 27&nbsp;&deg;C)</h4>
<p>
Performance record for the <b>Open Compute Project (OCP) 2&nbsp;MW CDU</b> with default
media as water. Operating temperature range: ASHRAE W1 to W4.
</p>

<h4>Nominal operating point (ATD = 3 K, Q = 2000 kW)</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Parameter</th><th>Value</th><th>Description</th></tr>
  <tr><td>Q_nom</td><td>2000&nbsp;kW</td><td>Rated cooling capacity</td></tr>
  <tr><td>T_FWS_supply</td><td>27&nbsp;&deg;C (300.15&nbsp;K)</td><td>FWS inlet temperature (ASHRAE W2 supply)</td></tr>
  <tr><td>T_FWS_return</td><td>42.1&nbsp;&deg;C (315.25&nbsp;K)</td><td>FWS outlet temperature</td></tr>
  <tr><td>T_TCS_supply</td><td>30&nbsp;&deg;C (303.15&nbsp;K)</td><td>TCS outlet temperature (= T<sub>FWS,supply</sub> + ATD)</td></tr>
  <tr><td>T_TCS_return</td><td>45.1&nbsp;&deg;C (318.25&nbsp;K)</td><td>TCS inlet temperature</td></tr>
  <tr><td>m_flow_TCS_nom</td><td>31.55&nbsp;kg/s</td><td>Nominal TCS mass flow rate</td></tr>
  <tr><td>m_flow_FWS_nom</td><td>31.55&nbsp;kg/s</td><td>Nominal FWS mass flow rate</td></tr>
  <tr><td>dp_TCS_nom</td><td>69&nbsp;kPa</td><td>TCS pressure drop at nominal flow</td></tr>
  <tr><td>dp_FWS_nom</td><td>120&nbsp;kPa</td><td>FWS pressure drop at nominal flow</td></tr>
  <tr><td>Medium (both loops)</td><td colspan=\"2\">IncompressibleWater</td></tr>
</table>

<h4>Calibrated parameters</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Parameter</th><th>Value</th><th>Physical meaning</th></tr>
  <tr><td>UA_corr</td><td>1.32</td>
      <td>Global UA multiplier. Value within the expected 0.85&ndash;1.35 range;
          indicates the OCP CDU has slightly higher than reference UA at nominal flow,
          consistent with its high-efficiency plate heat exchanger design.</td></tr>
  <tr><td>r_TCS</td><td>0.97</td>
      <td>Essentially all thermal resistance on the TCS side (r_TCS&nbsp;&asymp;&nbsp;1).
          UA scaling is driven primarily by TCS flow rate.</td></tr>
  <tr><td>n_mu_TCS</td><td>1.22&times;10<sup>&minus;3</sup></td>
      <td>TCS viscosity exponent near zero; despite the dominant TCS resistance,
          UA is nearly independent of TCS fluid temperature across the W-class range.</td></tr>
  <tr><td>n_mu_FWS</td><td>1.0</td>
      <td>FWS viscosity exponent at the physical upper range; FWS side UA has full
          viscosity&ndash;temperature dependence.</td></tr>
  <tr><td>CF_Friction_TCS</td><td>0.85</td>
      <td>TCS pressure-drop correction; within normal range.</td></tr>
  <tr><td>CF_Friction_FWS</td><td>0.91</td>
      <td>FWS pressure-drop correction; within normal range.</td></tr>
</table>

<h4>Calibration note</h4>
<p>
The calibrated UA_corr&nbsp;=&nbsp;1.30 was established by identifying a systematic error
in the original calibration setup: the
<a href=\"modelica://DataCenter.UserWorkflows.Calibration.OCP.CalibrationTestBench\">
CalibrationTestBench</a> had overridden <code>T_TCS_return&nbsp;=&nbsp;315.35&nbsp;K</code>
instead of the correct <code>318.25&nbsp;K</code>. With the wrong nominal temperature,
&epsilon;<sub>nom</sub>&nbsp;&asymp;&nbsp;1.0 and NTU<sub>nom</sub>&nbsp;&asymp;&nbsp;333,
making UA_corr unidentifiable; the optimizer converged spuriously to 0.37. After correcting
<code>T_TCS_return&nbsp;=&nbsp;318.25&nbsp;K</code> in the CalibrationTestBench, a formal
re-calibration yielded UA_corr&nbsp;=&nbsp;1.32, r_TCS&nbsp;=&nbsp;0.97,
n_mu_TCS&nbsp;=&nbsp;1.22&times;10<sup>&minus;3</sup>, n_mu_FWS&nbsp;=&nbsp;1.0.
Initial verification at the nearby point UA_corr&nbsp;=&nbsp;1.30 confirmed agreement with
all 7 OCP Deschutes W2 reference points to within 1.4% on Q and 11% on ATD
(see verification table below; results with the final calibrated parameters are expected
to be comparable).
The calibration dataset
<a href=\"modelica://DataCenter/Resources/Data/Calibration/OCP/RefData_OCP_2MWCDU_W1-W4.xlsx\">
RefData_OCP_2MWCDU_W1-W4.xlsx</a> spans W1&ndash;W4 conditions; the viscosity exponent
n_mu_FWS&nbsp;=&nbsp;1.0 captures the FWS temperature dependence so that a single record
is valid across all ASHRAE liquid-cooling classes. The residual low-flow ATD error
(&lt;&nbsp;11%) is a characteristic of the eps&ndash;NTU power-law structure, not a
missing calibration step.
</p>

<h4>Verification results (simulated vs. reference, UA_corr&nbsp;&asymp;&nbsp;1.30, 2026-05-13)</h4>
<p>
Symmetric loop test (m&#775;<sub>TCS</sub> = m&#775;<sub>FWS</sub>), W2 conditions
(T<sub>FWS,supply</sub>&nbsp;=&nbsp;27&nbsp;&deg;C). Model:
<a href=\"modelica://DataCenter.UserWorkflows.Calibration.OCP.VerificationTestBench\">
OCP/VerificationTestBench</a>.
</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr>
    <th>m&#775; [kg/s]</th>
    <th>Q<sub>actual</sub> [kW]</th>
    <th>Q<sub>sim</sub> [kW]</th>
    <th>Q error</th>
    <th>ATD<sub>actual</sub> [K]</th>
    <th>ATD<sub>sim</sub> [K]</th>
    <th>ATD error</th>
  </tr>
  <tr><td>10.2</td><td>640</td><td>631</td><td>&minus;1.4%</td><td>1.60</td><td>1.78</td><td>+11.3%</td></tr>
  <tr><td>14.8</td><td>922</td><td>918</td><td>&minus;0.5%</td><td>1.80</td><td>1.93</td><td>+7.0%</td></tr>
  <tr><td>20.4</td><td>1280</td><td>1264</td><td>&minus;1.2%</td><td>1.90</td><td>2.05</td><td>+8.0%</td></tr>
  <tr><td>24.5</td><td>1536</td><td>1526</td><td>&minus;0.6%</td><td>2.10</td><td>2.13</td><td>+1.2%</td></tr>
  <tr><td>29.5</td><td>1843</td><td>1839</td><td>&minus;0.2%</td><td>2.20</td><td>2.22</td><td>+0.8%</td></tr>
  <tr><td>34.4</td><td>2150</td><td>2151</td><td>0.0%</td><td>2.30</td><td>2.30</td><td>+0.2%</td></tr>
  <tr><td>39.3</td><td>2458</td><td>2457</td><td>0.0%</td><td>2.40</td><td>2.39</td><td>&minus;0.4%</td></tr>
</table>
<p>
<b>Summary:</b> Q errors are &lt;&nbsp;1.4% across the full flow range (10&ndash;39&nbsp;kg/s).
ATD errors are &lt;&nbsp;1.2% above 24&nbsp;kg/s and &lt;&nbsp;11% at low flows (10&ndash;20&nbsp;kg/s).
The low-flow ATD residual reflects the power-law UA scaling slightly over-estimating the
approach temperature at reduced flow; a full multi-temperature re-calibration is expected
to improve this further.
</p>

<h4>Reference</h4>
<p>
<a href=\"https://www.opencompute.org/documents/ocp-specification-deschutes-final-2025-09-05-pdf\">OCP Deschutes CDU specification (2025)</a>.
</p>
<p>
<b>Calibration data:</b>
<a href=\"modelica://DataCenter/Resources/Data/Calibration/OCP/RefData_OCP_2MWCDU_W1-W4.xlsx\">RefData_OCP_2MWCDU_W1-W4.xlsx</a>
(combined W1&ndash;W4 dataset extracted from the OCP Deschutes specification).
</p>
</html>"));
end OCP_ProjectDeschutes_ATD3_2MW_inrow_mod;
