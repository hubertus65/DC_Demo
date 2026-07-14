within DC_Demo.Calibration;

model Vertiv_ASHRAE_W3
    extends .DataCenter.UserWorkflows.Calibration.VertivXDU1350.VerificationTestBench(CDU(redeclare replaceable .DataCenter.Facility.CDU.BaseClasses.Records.Vendors.Vertiv_LiebertXDU1350_W3_ATD4_1362KW_inrow performanceData(r_TCS = 0.8,n_mu_TCS = 0.5)));
  Real errorPercent =abs((ActualData_W2_ATD4.y[3] - CDU.summary.Q_flow_FWS))/ActualData_W2_ATD4.y[3]*100.0;
  annotation (Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>", info="<html>
<p>
Verification model for the <b>Vertiv Liebert XDU1350</b> at <b>ASHRAE W3</b> conditions
(T<sub>FWS,supply</sub>&nbsp;=&nbsp;32&nbsp;&deg;C).
Extends
<a href=\"modelica://DataCenter.UserWorkflows.Calibration.VertivXDU1350.VerificationTestBench\">
VerificationTestBench</a> and substitutes the W3 performance record as the CDU data source.
All boundary temperatures are read from the record and adjust automatically.
</p>

<h4>Nominal operating conditions</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Parameter</th><th>Value</th></tr>
  <tr><td>ASHRAE class</td><td>W3</td></tr>
  <tr><td>Q<sub>nom</sub></td><td>1362&nbsp;kW</td></tr>
  <tr><td>T<sub>FWS,supply</sub> / T<sub>FWS,return</sub></td><td>32&nbsp;&deg;C / 50&nbsp;&deg;C</td></tr>
  <tr><td>T<sub>TCS,return</sub> / T<sub>TCS,supply</sub></td><td>54&nbsp;&deg;C / 36&nbsp;&deg;C</td></tr>
  <tr><td>m&#775;<sub>FWS,nom</sub></td><td>19.9&nbsp;kg/s</td></tr>
  <tr><td>m&#775;<sub>TCS,nom</sub></td><td>20&nbsp;kg/s</td></tr>
</table>

<h4>How to compare</h4>
<p>
After running the simulation, plot <code>CDU.summary.Q_flow_FWS</code> against
<code>M_flow_FWS.y</code> and overlay <code>ActualData_W2_ATD4.y[3]</code> (the W3
vendor reference column). Good agreement here validates that the viscosity exponents
(<code>n_mu_TCS</code>, <code>n_mu_FWS</code>) correctly capture the thermal behaviour
above the W2 calibration temperature.
</p>
</html>"));
end Vertiv_ASHRAE_W3;
