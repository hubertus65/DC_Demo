within DC_Demo.Demonstrators;
model DataCenter7MW
    extends .DataCenter.Examples.Systems.DataCenter7MW;
    annotation(Documentation(revisions="<html>Copyright &copy; 2004-2026, MODELON AB <br /> The use of this software component is regulated by the licensing conditions for Modelon Libraries. <br />This copyright notice must, unaltered, accompany all components that are derived from, copied from, <br />or by other means have their origin from any Modelon Library.</html>", info="<html>
<h4>Overview</h4>
<p>
  System-level model of a ~7&nbsp;MW IT load data centre based on the
  <strong>Schneider Electric EcoStruxure Reference Design for GB200 NVL72-Based AI Data Centers</strong>
  (document ref.&nbsp;<a href=\"https://download.schneider-electric.com/files?p_enDocType=Other+technical+guide&amp;p_File_Name=RD108DSR7-GB200.pdf&amp;p_Doc_Ref=RD108DSR0\">RD108DSR0</a>).
  The model implements a dual-loop waterside cooling architecture: a High-Temperature (HT) loop
  serves six CDU-based liquid-cooled AI rack rows via Vertiv XDU1350 units, and a
  Low-Temperature (LT) loop drives three CRAH FanWall units for supplementary air-side cooling
  of network racks in the same rows. Both loops include a waterside economizer (WSE) for
  free-cooling operation.
</p>
<p>
  <b>Simulation note:</b> This model contains six
  <a href=\"modelica://DataCenter.Facility.Racks.Applications.NetAiNetRow\">NetAiNetRow</a>
  instances, each internally instantiating 8&nbsp;AI racks and 4&nbsp;network racks as discrete
  components. The large number of state variables may make simulations significantly slower than
  single-row examples. For fast parametric sweeps, consider replacing the individual rack counts
  (<code>no_AIrack</code>, <code>no_NETrack_top</code>, <code>no_NETrack_bot</code>) and
  per-rack IT loads with a single lumped heat source representing the aggregate row IT load.
  This removes per-rack heat capacitance states from the system equations and substantially
  reduces stiffness and simulation time.
</p>

<h4>Reference Design Specifications</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Parameter</th><th>Value</th></tr>
  <tr><td>Total IT load</td><td>~7&nbsp;MW</td></tr>
  <tr><td>Server rows</td><td>6 (Row1&nbsp;&hellip;&nbsp;Row6)</td></tr>
  <tr><td>AI racks per row</td><td>8 (liquid-cooled, GB200-based)</td></tr>
  <tr><td>Network racks per row</td><td>4 (air-cooled: 2 top + 2 bottom)</td></tr>
  <tr><td>IT load per AI rack</td><td>132&nbsp;kW</td></tr>
  <tr><td>IT load per network rack</td><td>22&nbsp;kW</td></tr>
  <tr><td>Liquid fraction (AI racks)</td><td>0.87</td></tr>
  <tr><td>CDU</td><td>Vertiv XDU1350 (1350&nbsp;kW nominal)</td></tr>
  <tr><td>CRAH</td><td><a href=\"modelica://DataCenter.Facility.CRAH.CRAH_Nominal\">CRAH_Nominal</a> — 624&nbsp;kW per FanWall pair, eps-NTU parameterised</td></tr>
  <tr><td>Chiller — HT loop</td><td>Carrier 19FA, 5651&nbsp;kW, COP&nbsp;5.50</td></tr>
  <tr><td>Chiller — LT loop</td><td>McQuay PFH, 2043&nbsp;kW, COP&nbsp;8.44</td></tr>
  <tr><td>Ambient design temperature</td><td>28&nbsp;&deg;C (301.15&nbsp;K)</td></tr>
</table>

<h4>Fluid Loops</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Loop</th><th>Supply Temp.</th><th>Return Temp.</th><th>Flow</th><th>Fluid</th></tr>
  <tr><td>HT facility water (FWS)</td><td>37&nbsp;&deg;C (310.15&nbsp;K)</td><td>~47&nbsp;&deg;C</td><td>145&nbsp;kg/s</td><td>EthyleneGlycolWater20</td></tr>
  <tr><td>LT facility water (FWS)</td><td>23&nbsp;&deg;C (296.15&nbsp;K)</td><td>~33&nbsp;&deg;C</td><td>49&nbsp;kg/s</td><td>EthyleneGlycolWater20</td></tr>
  <tr><td>HT condenser water (CW)</td><td>28&nbsp;&deg;C (ambient)</td><td>~37&nbsp;&deg;C</td><td>165&nbsp;kg/s</td><td>EthyleneGlycolWater20</td></tr>
  <tr><td>LT condenser water (CW)</td><td>28&nbsp;&deg;C (ambient)</td><td>~33&nbsp;&deg;C</td><td>54&nbsp;kg/s</td><td>EthyleneGlycolWater20</td></tr>
  <tr><td>TCS (CDU &rarr; AI racks)</td><td>~40&nbsp;&deg;C</td><td>~50&nbsp;&deg;C</td><td>24&nbsp;kg/s per CDU</td><td>EthyleneGlycolWater20</td></tr>
</table>

<h4>Model Assumptions and Simplifications</h4>
<p>
  The following assumptions and limitations apply to this model:
</p>
<ol>
  <li>
    <strong>HT chiller performance record &mdash; known limitation</strong> &mdash;
    The Carrier 19FA record
    (<code>ReformEIRChiller_Carrier_19FA_5651kW_5_50COP_Vanes</code>) is calibrated for
    chilled-water leaving temperatures of 4.44&ndash;8.89&nbsp;&deg;C. At the HT loop design
    setpoint of 37&nbsp;&deg;C the capFunT polynomial evaluates to essentially zero, so the
    compressor contributes negligible mechanical cooling. This is by design: at a 28&nbsp;&deg;C
    ambient the waterside economizer provides the full HT load via free cooling without activating
    the compressor. If mechanical cooling is required at this setpoint, replace the Carrier 19FA
    record with one calibrated for high-temperature chilled water (&ge;&nbsp;30&nbsp;&deg;C
    TEvaLvg), or switch to the physics-based high-fidelity <code>LiquidToLiquid</code> chiller
    model, which has no polynomial extrapolation limitation.
  </li>
  <li>
    <strong>HT cooling tower sizing</strong> &mdash;
    Under full HT load (~5.5&nbsp;MW) the dry cooling tower with the current air-flow setting
    (650&nbsp;kg/s) returns condenser water at ~37&nbsp;&deg;C rather than the 28&nbsp;&deg;C
    ambient design point. This constrains WSE FWS supply to ~43&nbsp;&deg;C instead of the
    37&nbsp;&deg;C setpoint. Increasing the HT cooling tower air flow to ~1000&nbsp;kg/s (or
    increasing the tower UA) is required to close this gap.
  </li>
  <li>
    <strong>Closed-aisle fan power</strong> &mdash;
    Each FanWall is set to deliver 52&nbsp;kg/s to the cold aisles. Each row pair returns
    approximately 37.2&nbsp;kg/s of exhaust to the hot aisles (8 AI rack fans at 1.4&nbsp;kg/s
    + 4 network rack fans at 1.85&nbsp;kg/s). The ~15&nbsp;kg/s imbalance over-pressurises the
    cold aisle relative to the hot aisle, elevating the fan pressure rise above the design value
    and increasing estimated fan power (approximately 170&nbsp;kW per FanWall unit at design IT
    load). This is a structural limitation of the closed-aisle topology; no bypass path is
    modelled.
  </li>
  <li>
    <strong>Cooling medium</strong> &mdash;
    Both facility loops and all TCS loops use <code>EthyleneGlycolWater20</code>
    (cp&nbsp;&asymp;&nbsp;3.8&nbsp;kJ/kg&middot;K). The reference design may specify different
    concentrations for individual loops; update the medium declarations if precise PUE evaluation
    is required.
  </li>
  <li>
    <strong>WSE mode transition</strong> &mdash;
    Mode dwell time = 10&nbsp;min; positive/negative transition delays = 2&nbsp;s. These values
    are fixed parameters in the <code>WithEconomizer</code> subsystem and apply identically to
    both the HT and LT chiller plants.
  </li>
</ol>

<h4>Model Architecture</h4>
<p>The model contains three coupled fluid circuit groups:</p>
<ol>
  <li>
    <strong>Condenser water (CW) loops</strong> &mdash;
    <code>HT_CW_pump</code> (165&nbsp;kg/s) circulates cooling-tower water through
    <code>HT_coolingTower</code> to the HT chiller/WSE condenser side.
    <code>LT_CW_pump</code> (54&nbsp;kg/s) does the same for the LT subsystem.
  </li>
  <li>
    <strong>Facility water supply (FWS) loops</strong> &mdash;
    The HT FWS loop (37&nbsp;&deg;C, 145&nbsp;kg/s) distributes chilled water to six CDUs
    (<code>CDU1</code>&ndash;<code>CDU6</code>) via supply/return manifolds and temperature
    sensors. The LT FWS loop (23&nbsp;&deg;C, 49&nbsp;kg/s) feeds three CRAH FanWall units
    (<code>FanWall1_2</code>, <code>FanWall3_4</code>, <code>FanWall5_6</code>).
    Both loops include expansion volumes and are pressure-referenced at a single point.
  </li>
  <li>
    <strong>Technical cooling supply (TCS) loops</strong> &mdash;
    Six independent TCS loops, one per CDU, each delivering 24&nbsp;kg/s at ~40&nbsp;&deg;C to
    the liquid-cooled AI racks within each NetAiNetRow instance. Each TCS loop has its own
    expansion volume, supply/return headers, and temperature sensors.
  </li>
</ol>

<h4>Rack Configuration</h4>
<p>
  Each of the six rows is an instance of
  <a href=\"modelica://DataCenter.Facility.Racks.Applications.NetAiNetRow\">NetAiNetRow</a>.
  Default row composition:
</p>
<ul>
  <li>8 AI racks (<code>AIrack</code>, liquid-cooled): 132&nbsp;kW each, liquid fraction 0.87, air fan 1.4&nbsp;kg/s</li>
  <li>2 top network racks (<code>NETrack_top</code>, air-cooled): 22&nbsp;kW each, fan 1.85&nbsp;kg/s</li>
  <li>2 bottom network racks (<code>NETrack_bot</code>, air-cooled): 22&nbsp;kW each, fan 1.85&nbsp;kg/s</li>
  <li>Total row IT load: 8 &times; 132 + 4 &times; 22 = 1144&nbsp;kW per row</li>
  <li>Total system IT load: 6 &times; 1144 = 6864&nbsp;kW &asymp; 7&nbsp;MW</li>
</ul>

<h4>Component Naming Convention</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"4\">
  <tr><th>Prefix / Pattern</th><th>Meaning</th><th>Examples</th></tr>
  <tr><td><code>HT_</code></td><td>High-Temperature facility water loop</td><td><code>HT_FWS_supplyPipe</code>, <code>HT_CW_pump</code>, <code>HT_FWS_TSet</code></td></tr>
  <tr><td><code>LT_</code></td><td>Low-Temperature facility water loop</td><td><code>LT_FWS_supplyPipe</code>, <code>LT_CW_pump</code>, <code>LT_FWS_TSet</code></td></tr>
  <tr><td><code>TCS_</code></td><td>Technical Cooling System (rack-side loop)</td><td><code>TCS_supplyHeader1</code>, <code>TCS_expVol1</code>, <code>CDU_TCS_mFlowSet</code></td></tr>
  <tr><td><code>T_HT_FWS_*</code></td><td>HT facility water temperature sensor</td><td><code>T_HT_FWS_supply</code>, <code>T_HT_FWS_return</code></td></tr>
  <tr><td><code>T_LT_FWS_*</code></td><td>LT facility water temperature sensor</td><td><code>T_LT_FWS_supply</code>, <code>T_LT_FWS_return</code></td></tr>
  <tr><td><code>T_TCS_supply_CDUn</code></td><td>TCS supply temperature at CDU n</td><td><code>T_TCS_supply_CDU1</code>&nbsp;&hellip;&nbsp;<code>T_TCS_supply_CDU6</code></td></tr>
  <tr><td><code>T_TCS_return_CDUn</code></td><td>TCS return temperature at CDU n</td><td><code>T_TCS_return_CDU1</code>&nbsp;&hellip;&nbsp;<code>T_TCS_return_CDU6</code></td></tr>
  <tr><td><code>coldAisle_A/B/C</code></td><td>Cold aisle volumes (FanWall zones)</td><td>A: Row1+Row6; B: Row2+Row3; C: Row4+Row5</td></tr>
  <tr><td><code>hotAisle_A/B/C</code></td><td>Hot aisle volumes (FanWall return zones)</td><td>A: Row1+Row2; B: Row3+Row4; C: Row5+Row6</td></tr>
</table>
</html>"));
end DataCenter7MW;
