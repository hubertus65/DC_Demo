within DC_Demo.SetPointOptimization;
model SetPointOptimization
    extends .DataCenter.Examples.Systems.SetPointOptimization;
  annotation(Documentation(revisions="<html><!--COPYRIGHT--></html>", info="

<html>
<h4>Set-Point Optimization Study for a Data Center Cooling System</h4>

<p>
This document describes a simplified set-point optimization study for a data center
cooling plant that integrates a <strong>waterside economizer (WSE)</strong>, a
empirical chiller, cooling tower, and CRAH units. The model aims to find the optimum flow rate and set temperature value.
</p>

<h4>1. System Overview</h4>
<p>
The system represents a typical data center cooling loop with constant IT heat load.
The cooling plant consists of:
</p>
<ul>
  <li>Cooling tower providing condenser water (CW)</li>
  <li>Waterside economizer </li>
  <li>Electric chiller based on the ElectricReformulatedEIR model</li>
  <li>Facility water supply (FWS) loop feeding AHU units</li>
</ul>

<p>
chillerWSEplant component has chiller with WSE and which are controlled by the supervisory controller to selects between <em>Free Cooling (FC)</em>,
<em>Partial Mechanical Cooling (PMC)</em>, and <em>Full Mechanical Cooling (FMC)</em>.
</p>

<h4>2. Supervisory CWST-Based Control Mechanism</h4>

<p>
The supervisory control evaluates three primary temperatures:
</p>
<ul>
  <li><strong>T<sub>WSE,CW,in</sub></strong>: Condenser-water temperature entering Chiller/WSE</li>
  <li><strong>T<sub>WSE,FWS,in</sub></strong>: FWS supply temperature entering WSE</li>
  <li><strong>T<sub>FWS,out,set</sub></strong>: Desired CHW/FWS supply temperature</li>
</ul>
<p>
Based on temperature comparisons and dwell timers, the controller transitions between:
</p>
<ul>
  <li><strong>FC:</strong> WSE only, chiller disabled</li>
  <li><strong>PMC:</strong> WSE + chiller in hybrid mode</li>
  <li><strong>FMC:</strong> Chiller only</li>
</ul>

<p>
This strategy maximizes use of free cooling while ensuring stable FWS outlet
temperature for the data center loads.
</p>
<h4>4. Optimization Parameters</h4>

<p>
The following parameters are exposed for sweeping or DoE:
</p>

<ul>
  <li>
    <code>m_flow_air</code>
    Mass flow rate of air through the cooling tower
    <br><em>(affects tower heat rejection effectiveness)</em>
  </li>

  <li>
    <code>m_flow_CW</code>
    Mass flow rate of condenser water from tower to chiller/WSE
    <br><em>( influences CW temperature, WSE capacity, and chiller lift)</em>
  </li>

  <li>
    <code>Tset_FWS_out</code>
    Setpoint for chilled/facility-water outlet temperature
    <br><em>( defines targeted CHW supply temperature to CDUs/CRAHs)</em>
  </li>

  <li>
    <code>m_flow_FWS</code>
    Mass flow rate of FWS liquid from chiller/WSE to CDU/AHU units
    <br><em>( affects coil effectiveness and chiller PLR)</em>
  </li>
</ul>

<h4>6. Expected Outcomes</h4>

<p>
The model helps to perform optimization study will reveal:
</p>

<ul>
  <li>Parameter ranges that maximize free-cooling operation</li>
  <li>Mass-flow combinations that minimize P<sub>chiller</sub></li>
  <li>Sensitivity of CHW outlet temperature to Tset and flow variations</li>
  <li>Interaction between CW flow rate and mode transitions in the CWST controller</li>
</ul>
</html> "));
end SetPointOptimization;
