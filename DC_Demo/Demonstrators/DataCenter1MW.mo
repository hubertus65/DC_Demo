within DC_Demo.Demonstrators;
model DataCenter1MW
    extends .DataCenter.Examples.Systems.DataCenter1MW;
    annotation(Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>", info="<html>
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
  <code>DataCenter.Facility.Racks.Manifold.HybridRackwithRDHx</code>.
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
</html>"));
end DataCenter1MW;
