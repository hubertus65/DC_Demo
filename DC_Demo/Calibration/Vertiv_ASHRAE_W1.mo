within DC_Demo.Calibration;

model Vertiv_ASHRAE_W1
    extends .DataCenter.UserWorkflows.Calibration.VertivXDU1350.VerificationTestBench(CDU(redeclare replaceable .DataCenter.Facility.CDU.BaseClasses.Records.Vendors.Vertiv_LiebertXDU1350_W1_ATD4_1218KW_inrow performanceData(UA_corr(min = 0.2,max = 1.5),r_TCS(min = 0.01,max = 1.0) = 0.5,r_FWS(min = 0.01,max = 1.0),n_mu_TCS(min = 0.1,max = 0.9),n_mu_FWS(min = 0.01,max = 1.0))));
 Real errorPercent =abs((ActualData_W2_ATD4.y[1] - CDU.summary.Q_flow_FWS))/ActualData_W2_ATD4.y[1]*100.0;
  annotation (Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>", info="<html>
<p>
Verification model for the <b>Vertiv Liebert XDU1350</b> at <b>ASHRAE W1</b> conditions
(T<sub>FWS,supply</sub>&nbsp;=&nbsp;17&nbsp;&deg;C).
Extends
<a href=\"modelica://DataCenter.UserWorkflows.Calibration.VertivXDU1350.VerificationTestBench\">
VerificationTestBench</a> and substitutes the W1 performance record as the CDU data source.
All boundary temperatures are read from the record and adjust automatically.
</p>

<h4>Nominal operating conditions</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Parameter</th><th>Value</th></tr>
  <tr><td>ASHRAE class</td><td>W1</td></tr>
  <tr><td>Q<sub>nom</sub></td><td>1218&nbsp;kW</td></tr>
  <tr><td>T<sub>FWS,supply</sub> / T<sub>FWS,return</sub></td><td>17&nbsp;&deg;C / 33.16&nbsp;&deg;C</td></tr>
  <tr><td>T<sub>TCS,return</sub> / T<sub>TCS,supply</sub></td><td>37.1&nbsp;&deg;C / 21&nbsp;&deg;C</td></tr>
  <tr><td>m&#775;<sub>FWS,nom</sub></td><td>19.93&nbsp;kg/s</td></tr>
  <tr><td>m&#775;<sub>TCS,nom</sub></td><td>20&nbsp;kg/s</td></tr>
</table>

<h4>How to compare</h4>
<p>
After running the simulation, plot <code>CDU.summary.Q_flow_FWS</code> against
<code>M_flow_FWS.y</code> and overlay <code>ActualData_W2_ATD4.y[1]</code> (the W1
vendor reference column). Close agreement across the 10&ndash;20&nbsp;kg/s flow range
confirms the calibrated parameters are valid at W1 conditions.
</p>
</html>"));
end Vertiv_ASHRAE_W1;
