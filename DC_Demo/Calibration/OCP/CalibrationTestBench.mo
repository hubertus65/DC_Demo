within DC_Demo.Calibration.OCP;

model CalibrationTestBench "OCP 2 MW CDU — calibration test bench"
    extends .DataCenter.UserWorkflows.Calibration.nVent.CalibrationTestBench(CDU(
        performanceData(
            m_flow_TCS_nom = 31.55,
            m_flow_FWS_nom = 31.55,
            dp_FWS_nom = 120000,
            dp_TCS_nom = 69000,
            Q_nom = 2000000,
            T_TCS_return = 318.25,
            T_TCS_supply = 303.15,
            T_FWS_return = 315.25,
            r_FWS(min = 0.5,max = 1) = 0.5,r_TCS(max = 0.5))),
            m_flow_TCS = 31.55,
            FWS_supply(m_flow = 31.55),redeclare replaceable package MediumTechnical = .DataCenter.Utilities.Media.PropyleneGlycolWater25);

  annotation (experiment(StopTime=10, Tolerance=1e-6), Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>",
   info="<html>
<p>
Calibration test bench for the <b>Open Compute Project (OCP) Deschutes 2&nbsp;MW CDU</b>.
Extends
<a href=\"modelica://DataCenter.UserWorkflows.Calibration.nVent.CalibrationTestBench\">
nVent.CalibrationTestBench</a>, inheriting its PID-controlled boundary structure, and
overrides the CDU parameters for the OCP 2&nbsp;MW symmetric loop (equal TCS and FWS
flow rates, water on both sides, ATD&nbsp;=&nbsp;3&nbsp;K at nominal).
</p>
<p>
For the general calibration workflow, see the
<a href=\"modelica://DataCenter.UserWorkflows.Calibration.UsersGuide.Calibration\">Calibration guide</a>.
</p>

<h4>Nominal operating conditions (OCP 2&nbsp;MW CDU, ASHRAE W2)</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Parameter</th><th>Value</th></tr>
  <tr><td>Cooling capacity Q_nom</td><td>2000&nbsp;kW</td></tr>
  <tr><td>TCS return / supply temperature</td><td>45.1&nbsp;&deg;C (318.25&nbsp;K) / 30&nbsp;&deg;C (303.15&nbsp;K)</td></tr>
  <tr><td>FWS supply / return temperature</td><td>27&nbsp;&deg;C (300.15&nbsp;K) / 42.1&nbsp;&deg;C (315.25&nbsp;K)</td></tr>
  <tr><td>TCS mass flow rate (<code>m_flow_TCS</code>)</td><td>31.55&nbsp;kg/s</td></tr>
  <tr><td>FWS mass flow rate (<code>FWS_supply.m_flow</code>)</td><td>31.55&nbsp;kg/s</td></tr>
  <tr><td>TCS pressure drop (<code>dp_TCS_nom</code>)</td><td>69&nbsp;kPa</td></tr>
  <tr><td>FWS pressure drop (<code>dp_FWS_nom</code>)</td><td>120&nbsp;kPa</td></tr>
  <tr><td>Medium (both loops)</td><td>IncompressibleWater</td></tr>
</table>

<h4>Key differences from the nVent CalibrationTestBench</h4>
<ul>
  <li><b>Symmetric loop:</b> m&#775;<sub>TCS</sub>&nbsp;=&nbsp;m&#775;<sub>FWS</sub>&nbsp;=&nbsp;31.55&nbsp;kg/s.
      The OCP CDU operates with equal TCS and FWS flow rates at the nominal point.</li>
  <li><b>Passive HX on both sides:</b> The OCP CDU has no internal TCS pump (unlike the nVent
      CDU800). TCS pressure drop follows the passive quadratic model, so
      <code>dp_TCS_nom</code> is a valid calibration target alongside <code>dp_FWS_nom</code>.</li>
  <li><b>Combined W1&ndash;W4 calibration:</b> A single Excel dataset spanning all four ASHRAE
      temperature classes is used. This identifies the viscosity exponents
      (<code>n_mu_TCS</code>, <code>n_mu_FWS</code>) alongside UA_corr in one run,
      producing a single record valid across the full W1&ndash;W4 range &mdash; no
      per-class records needed.</li>
</ul>

<h4>Critical setup note &mdash; T_TCS_return</h4>
<p>
<code>T_TCS_return&nbsp;=&nbsp;318.25&nbsp;K</code> (45.1&nbsp;&deg;C) is the correct OCP
nominal TCS inlet temperature and must not be overridden. An earlier version of this model
incorrectly used 315.35&nbsp;K (42.2&nbsp;&deg;C), which caused
&epsilon;<sub>nom</sub>&nbsp;&asymp;&nbsp;1.0 and NTU<sub>nom</sub>&nbsp;&rarr;&nbsp;&infin;,
making UA_corr unidentifiable (optimizer converged spuriously to 0.37). With the corrected
value &epsilon;<sub>nom</sub>&nbsp;&asymp;&nbsp;0.89, and the calibration is well-posed.
</p>

<h4>Model setup &mdash; boundary conditions</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Model variable</th><th>Role</th><th>Driven by</th></tr>
  <tr>
    <td><code>FWS_supply.m_flow</code></td>
    <td>FWS mass flow rate</td>
    <td>Excel column <code>FWS_supply.m_flow</code> &mdash; varies across W-class rows</td>
  </tr>
  <tr>
    <td><code>FWS_supply.T</code></td>
    <td>FWS supply inlet temperature</td>
    <td>Excel column <code>FWS_supply.T</code> &mdash; overridden per row for
        W1&thinsp;/&thinsp;W2&thinsp;/&thinsp;W3&thinsp;/&thinsp;W4 runs</td>
  </tr>
  <tr>
    <td><code>TCS_supply.T</code></td>
    <td>TCS supply outlet temperature (PID setpoint)</td>
    <td>Excel column <code>TCS_supply.T</code> &mdash; Calibration Library sets this per row</td>
  </tr>
  <tr>
    <td><code>TCS_return.T_in</code></td>
    <td>TCS return (inlet) temperature</td>
    <td>PID output (inherited from nVent.CalibrationTestBench) &mdash; automatically adjusted
        to achieve the <code>TCS_supply.T</code> setpoint at each row</td>
  </tr>
  <tr>
    <td><code>m_flow_TCS</code></td>
    <td>TCS mass flow rate</td>
    <td>Fixed at 31.55&nbsp;kg/s (equal to FWS flow at nominal)</td>
  </tr>
</table>

<h4>Calibration parameters and bounds</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Parameter</th><th>Bounds</th><th>Target signal</th></tr>
  <tr><td>UA_corr</td><td>[0.001,&nbsp;1.5]</td><td><code>CDU.summary.Q_flow_FWS</code></td></tr>
  <tr><td>r_FWS</td><td>[0.5,&nbsp;1.0]</td><td><code>CDU.summary.Q_flow_FWS</code></td></tr>
  <tr><td>n_mu_TCS</td><td>[0.001,&nbsp;1.0]</td><td><code>CDU.summary.Q_flow_FWS</code></td></tr>
  <tr><td>n_mu_FWS</td><td>[0.001,&nbsp;1.0]</td><td><code>CDU.summary.Q_flow_FWS</code></td></tr>
  <tr><td>CF_Friction_TCS</td><td>[0.2,&nbsp;1.5]</td><td><code>CDU.summary.dp_TCS</code></td></tr>
  <tr><td>CF_Friction_FWS</td><td>[0.5,&nbsp;2.0]</td><td><code>CDU.summary.dp_FWS</code></td></tr>
</table>

<h4>Experiment configurations</h4>
<ul>
  <li>
    <b>Base</b> &mdash; single steady-state simulation at the W2 nominal conditions
    (m&#775;<sub>TCS</sub>&nbsp;=&nbsp;m&#775;<sub>FWS</sub>&nbsp;=&nbsp;31.55&nbsp;kg/s,
    T<sub>FWS,supply</sub>&nbsp;=&nbsp;27&nbsp;&deg;C, ATD&nbsp;=&nbsp;3&nbsp;K,
    Q&nbsp;&asymp;&nbsp;2000&nbsp;kW). Run first to confirm convergence before calibration.
  </li>
  <li>
    <b>Calibration_HT</b> &mdash; Calibration Library run against the combined W1&ndash;W4
    Excel reference file. Sweeps <code>FWS_supply.m_flow</code>, <code>FWS_supply.T</code>,
    and <code>TCS_supply.T</code> per row across all operating points; fits UA_corr, r_FWS,
    n_mu_TCS, n_mu_FWS, CF_Friction_TCS, and CF_Friction_FWS. The combined dataset
    identifies the temperature-dependent viscosity exponents in a single run.
  </li>
</ul>

<h4>How to use</h4>
<ol>
  <li>Run the <b>Base</b> experiment and verify Q&nbsp;&asymp;&nbsp;2000&nbsp;kW,
      T<sub>TCS,supply</sub>&nbsp;=&nbsp;30&nbsp;&deg;C at the nominal steady state.</li>
  <li>Prepare the Excel reference file with columns:
    <ul>
      <li><code>FWS_supply.m_flow</code> &mdash; FWS (= TCS) mass flow rate [kg/s]</li>
      <li><code>FWS_supply.T</code> &mdash; FWS supply temperature [K]</li>
      <li><code>TCS_supply.T</code> &mdash; TCS supply temperature [K]</li>
      <li><code>CDU.summary.Q_flow_FWS</code> &mdash; reference cooling capacity [W]</li>
      <li><code>CDU.summary.dp_TCS</code> and <code>CDU.summary.dp_FWS</code> &mdash; pressure drops [Pa]</li>
    </ul>
  </li>
  <li>Follow the
      <a href=\"modelica://DataCenter.UserWorkflows.Calibration.UsersGuide.Calibration\">
      Calibration guide</a> to run <b>Calibration_HT</b>.</li>
  <li>After calibration, enter the calibrated UA_corr, r_FWS, n_mu_TCS, n_mu_FWS,
      CF_Friction_TCS, CF_Friction_FWS into the
      <a href=\"modelica://DataCenter.Utilities.Records.CDU.OCP_ProjectDeschutes_ATD3_2MW_inrow\">
      OCP_ProjectDeschutes_ATD3_2MW_inrow</a> record.
      A single record is sufficient &mdash; the viscosity exponents handle all W-classes.</li>
</ol>

<h4>Calibrated results (2026-05-13)</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Parameter</th><th>Value</th></tr>
  <tr><td>UA_corr</td><td>1.32</td></tr>
  <tr><td>r_TCS</td><td>0.97</td></tr>
  <tr><td>n_mu_TCS</td><td>1.22&times;10<sup>&minus;3</sup></td></tr>
  <tr><td>n_mu_FWS</td><td>1.0</td></tr>
  <tr><td>CF_Friction_TCS</td><td>0.85</td></tr>
  <tr><td>CF_Friction_FWS</td><td>0.91</td></tr>
</table>
<p>
Verification: Q&nbsp;&lt;&nbsp;1.4% error across 10&ndash;39&nbsp;kg/s (W2); ATD&nbsp;&lt;&nbsp;1.2% above 24&nbsp;kg/s.
See <a href=\"modelica://DataCenter.UserWorkflows.Calibration.OCP.VerificationTestBench\">OCP/VerificationTestBench</a>.
</p>

<h4>Reference data file</h4>
<p>
<a href=\"modelica://DataCenter/Resources/Data/Calibration/OCP/RefData_OCP_2MWCDU_W1-W4.xlsx\">
RefData_OCP_2MWCDU_W1-W4.xlsx</a> &mdash; combined W1&ndash;W4 dataset extracted from the
OCP Deschutes specification. Stored in <code>DataCenter/Resources/Data/Calibration/OCP/</code>.
</p>

<h4>Reference</h4>
<p>
<a href=\"https://www.opencompute.org/documents/ocp-specification-deschutes-final-2025-09-05-pdf\">
OCP Deschutes CDU specification (2025)</a>.
</p>
</html>"));
end CalibrationTestBench;
