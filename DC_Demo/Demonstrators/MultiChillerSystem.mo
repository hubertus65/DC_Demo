within DC_Demo.Demonstrators;
model MultiChillerSystem
    extends .DataCenter.Examples.Systems.MultiChillerSystem;
  annotation(Documentation(revisions="<html><!--COPYRIGHT--></html>", info="
<html>
<h4>Data Center Cooling System with N Parallel Chiller Plants</h4>
<p>
This example demonstrates a scalable multi-chiller data center cooling plant with
<code>N_Chill</code> parallel chiller units (default: 4) sharing a common facility-water
header, a CRAH unit, and a CDU.
</p>

<h4>System Configuration</h4>
<ul>
  <li><code>N_Chill</code> parallel chiller plants — each encapsulating a cooling tower
    and a liquid-cooled chiller; individual chillers can be bypassed via the plant's
    bypass input</li>
  <li>Common supply/return header connecting all chiller plants to the facility loop</li>
  <li>CRAH unit serving an air-cooled rack</li>
  <li>CDU serving a rear-door liquid-cooled rack with propylene-glycol/water coolant</li>
  <li>Three media: facility water, technical coolant, and room air</li>
</ul>

<h4>Control Strategy</h4>
<ul>
  <li>Two thermostatic valves modulate flow to the CRAH and CDU based on rack return
    temperature; excess flow is bypassed to the header</li>
  <li>CDU pump speed is adjusted to maintain the rack supply temperature setpoint</li>
</ul>

<h4>Load Profile</h4>
<p>
Both racks are driven by the same load profile (trapezoid + ramp combination)
over a 30-day simulation period, representing a representative duty cycle.
</p>
</html>"));
end MultiChillerSystem;
