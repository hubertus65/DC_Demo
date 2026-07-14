within DC_Demo.SetPointOptimization;
class UsersGuide "UsersGuide"
extends Modelica.Icons.Information;
    annotation(Documentation(info = "<html>
<h3>Set-Point Optimization &mdash; User&rsquo;s Guide</h3>

<h4>About This Package</h4>
<p>
This package is a demonstration example for data center cooling applications.
</p>

<hr/>

<h4>1. What Is Set-Point Optimization?</h4>
<p>
A data center cooling plant can be operated at many different flow-rate and temperature set-point
combinations that all satisfy the thermal load &mdash; but with very different energy costs.
<em>Set-point optimization</em> is the process of finding the combination of:
</p>
<ul>
  <li>Coolant mass flow rates (cooling tower air, condenser water, facility water, rack supply)</li>
  <li>Temperature set points (chilled/facility-water supply temperature)</li>
</ul>
<p>
that minimizes total cooling plant power consumption while reliably meeting the IT heat load.
Because the operating modes of the waterside economizer (WSE) plant depend strongly on these
set points, small changes in a single parameter can shift the plant between Free Cooling,
Partial Mechanical Cooling, and Full Mechanical Cooling &mdash; with large effects on chiller power.
</p>

<hr/>

<h4>2. Models in This Package</h4>
<p>
Two example models are provided, representing different levels of fidelity:
</p>

<table border=\"1\" cellpadding=\"4\" cellspacing=\"0\">
  <tr>
    <th>Model</th>
    <th>Rack cooling type</th>
    <th>Optimization parameters</th>
    <th>Typical use</th>
  </tr>
  <tr>
    <td><strong>DataCenterOptimization</strong></td>
    <td>Air-cooled rack (single CRAH/AHU)</td>
    <td>5 (no TCS flow)</td>
    <td>Entry-level parametric study; understanding WSE mode transitions</td>
  </tr>
  <tr>
    <td><strong>HybridRackOptimization</strong></td>
    <td>12 hybrid rack manifold units (liquid rear-door + air-side)</td>
    <td>6 (adds TCS flow)</td>
    <td>Full-scale floor study; liquid vs. air cooling balance, CDU flow optimization</td>
  </tr>
</table>

<hr/>

<h4>3. System Architecture</h4>
<p>
Both models share the same central plant topology:
</p>

<ol>
  <li>
    <strong>Dry Cooling Tower</strong> &mdash; Rejects heat from the condenser-water (CW) loop to
    ambient air. The air-side flow rate (<code>m_flow_CT_air</code>) sets the tower&rsquo;s heat
    rejection capacity and directly determines the CW supply temperature entering the chiller/WSE.
  </li>
  <li>
    <strong>Chiller Plant with Waterside Economizer (chillerWSEplant)</strong> &mdash; A
    supervisory CWST-based controller selects one of three operating modes:
    <ul>
      <li><strong>FC &ndash; Free Cooling:</strong> WSE only; chiller is off. Used when CW is
        cold enough to meet the FWS set point without mechanical refrigeration.</li>
      <li><strong>PMC &ndash; Partial Mechanical Cooling:</strong> WSE and chiller operate in
        parallel. Used during transition conditions.</li>
      <li><strong>FMC &ndash; Full Mechanical Cooling:</strong> Chiller only; WSE is bypassed.
        Used when ambient conditions are too warm for free cooling.</li>
    </ul>
    Mode transitions are governed by three temperatures &mdash; CW entering the WSE
    (<em>T<sub>WSE,CW,in</sub></em>), FWS entering the WSE (<em>T<sub>WSE,FWS,in</sub></em>),
    and the FWS outlet set point (<em>T<sub>FWS,out,set</sub></em>) &mdash; together with
    dwell timers that prevent rapid oscillation between modes.
  </li>
  <li>
    <strong>Facility Water Supply (FWS) Loop</strong> &mdash; Chilled/facility water is
    distributed from the chiller/WSE plant to the room-level cooling equipment. Flow rate is
    set by <code>m_flow_FWS</code>.
  </li>
  <li>
    <strong>Room-Level Cooling</strong>
    <ul>
      <li>In <em>DataCenterOptimization</em>: a single CRAH/AHU unit feeds an air-cooled rack.
        The rack IT load is fixed at 100 kW.</li>
      <li>In <em>HybridRackOptimization</em>: a CDU supplies propylene-glycol/water technical
        cooling fluid (TCS) to 12 HybridRackManifoldUnit racks chained in series. Each rack
        combines rear-door liquid cooling with air-side cooling. A PID controller regulates
        CDU TCS flow to maintain the TCS supply temperature set point (default 297 K).</li>
    </ul>
  </li>
</ol>

<p>
Both models use real TMY weather data to drive ambient conditions: <em>DataCenterOptimization</em>
uses San Francisco weather; <em>HybridRackOptimization</em> uses New York weather. A step change
in ambient temperature at t = 2000 s is included to exercise mode transitions during the simulation.
</p>

<hr/>

<h4>4. Optimization Parameters</h4>
<p>
All parameters are grouped under <strong>&ldquo;Set-point parameters&rdquo;</strong> (DataCenterOptimization)
or <strong>&ldquo;Optimization parameters&rdquo;</strong> (HybridRackOptimization) in the parameter dialog.
</p>

<table border=\"1\" cellpadding=\"4\" cellspacing=\"0\">
  <tr>
    <th>Parameter</th>
    <th>Default value</th>
    <th>Unit</th>
    <th>Effect on system</th>
    <th>Available in</th>
  </tr>
  <tr>
    <td><code>m_flow_CT_air</code></td>
    <td>25</td>
    <td>kg/s</td>
    <td>Controls cooling tower heat rejection; higher values lower CW supply temperature,
        enabling more free-cooling hours but increasing tower fan power.</td>
    <td>Both models</td>
  </tr>
  <tr>
    <td><code>m_flow_CW</code></td>
    <td>25</td>
    <td>kg/s</td>
    <td>Condenser water flow from tower to chiller/WSE. Influences CW temperature rise,
        WSE capacity, and chiller compressor lift.</td>
    <td>Both models</td>
  </tr>
  <tr>
    <td><code>m_flow_FWS</code></td>
    <td>25</td>
    <td>kg/s</td>
    <td>Facility water flow from chiller/WSE to CDU/AHU. Affects coil heat-exchange
        effectiveness and chiller part-load ratio (PLR).</td>
    <td>Both models</td>
  </tr>
  <tr>
    <td><code>Tset_FWS_out</code></td>
    <td>288 K (DataCenterOpt.) / 280 K (HybridRack)</td>
    <td>K</td>
    <td>Target FWS/CHW supply temperature. Raising this set point reduces chiller work
        and can push operation into PMC or FC; lowering it forces FMC.</td>
    <td>Both models</td>
  </tr>
  <tr>
    <td><code>m_flow_Rack_Air</code></td>
    <td>30</td>
    <td>kg/s</td>
    <td>Air supply flow rate from AHU/CRAH to the rack. Affects sensible heat removal
        on the air side and rack inlet temperature.</td>
    <td>Both models</td>
  </tr>
  <tr>
    <td><code>m_flow_Rack_TCS</code></td>
    <td>40</td>
    <td>kg/s</td>
    <td>Baseline TCS loop flow rate from CDU to hybrid rack manifolds.
        Scaled by the PID controller to maintain TCS supply temperature set point.
        Higher values increase liquid cooling share per rack.</td>
    <td>HybridRackOptimization only</td>
  </tr>
</table>

<hr/>

<h4>5. How to Run a Set-Point Study</h4>
<ol>
  <li>Open either <strong>DataCenterOptimization</strong> or <strong>HybridRackOptimization</strong>
      in the Modelon Impact simulation environment.</li>
  <li>In the parameter dialog, locate the <em>Set-point parameters</em> /
      <em>Optimization parameters</em> group.</li>
  <li>Adjust one or more parameters to the desired value (or set up a parametric sweep /
      Design-of-Experiments study by varying them over a defined range).</li>
  <li>Simulate to StopTime = 1000 s (default) and observe:
    <ul>
      <li><strong>Chiller power</strong> via the <code>chillerWSEplant.summary.P_chiller</code>
          signal and the on-diagram <em>Chiller_Power</em> visualizer.</li>
      <li><strong>Operating mode</strong> transitions (FC / PMC / FMC) in the supervisory
          controller output.</li>
      <li><strong>Temperature levels</strong> via the <em>TempVisualizer</em> dashboard showing
          CW supply/return, FWS supply/return, and air supply/return temperatures.</li>
    </ul>
  </li>
  <li>Compare total chiller energy (integral of <code>P_chiller</code>) across parameter
      combinations to identify the optimal operating point.</li>
</ol>

<hr/>

<h4>6. Expected Outcomes</h4>
<ul>
  <li>Identification of parameter ranges that maximize free-cooling (FC) operation and
      reduce or eliminate chiller run-time.</li>
  <li>Mass-flow combinations that minimize chiller power at a given IT load and ambient
      temperature.</li>
  <li>Sensitivity of FWS outlet temperature to changes in <code>Tset_FWS_out</code> and
      flow rate &mdash; useful for understanding how tightly the set point can be relaxed.</li>
  <li>Interaction between CW flow rate and WSE mode-transition thresholds in the CWST
      supervisory controller.</li>
  <li><em>(HybridRackOptimization only)</em> Trade-off between liquid rear-door cooling
      and air-side cooling per rack as <code>m_flow_Rack_TCS</code> is varied, and its
      downstream effect on CDU and chiller loading.</li>
  <li><em>(HybridRackOptimization only)</em> Number of free-cooling hours achievable under
      New York TMY ambient conditions across different FWS set-point scenarios.</li>
</ul>

</html>"));
end UsersGuide;
