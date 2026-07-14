within DC_Demo.Demonstrators;
model StandardChillerSystem
    extends .DataCenter.Examples.Systems.StandardChillerSystem;
  annotation(Documentation(revisions="<html><!--COPYRIGHT--></html>", info="
<html>
<h4>Standard Chiller System with Cooling Tower, CRAH, and CDU</h4>
<p>
This example represents a complete data center cooling plant based on the
<a href=\"modelica://DataCenter.Examples.Template.DataCenterChiller_Base\">DataCenterChiller_Base</a>
template. It combines a liquid-cooled chiller subsystem with a cooling tower, a CRAH unit,
and a CDU serving two racks with different cooling technologies.
</p>

<h4>System Configuration</h4>
<ul>
  <li>Cooling tower rejects heat from the condenser-water (CW) loop to ambient air</li>
  <li>Standard liquid-cooled chiller (<code>DataCenter.Chillers.Subsystems.Standard</code>)
    conditions facility water for the CRAH and CDU</li>
  <li>CRAH unit provides air-side cooling to an air rack</li>
  <li>CDU provides liquid cooling to a rear-door liquid-cooled rack</li>
  <li>Four media: facility water, technical coolant (propylene-glycol/water), room air, and condenser air</li>
</ul>

<h4>Control Strategy</h4>
<ul>
  <li>Two thermostatic valves modulate flow to the CRAH and CDU based on rack return temperature</li>
  <li>Excess facility water is bypassed back to the header</li>
  <li>CDU pump speed is adjusted to maintain the rack supply temperature setpoint</li>
</ul>

<h4>Load Profile</h4>
<p>
IT heat loads use staggered profiles: a trapezoid signal for the liquid-cooled rack and
a ramp signal for the air-cooled rack, representing realistic varying loads over a
30-day simulation period.
</p>
</html>"));
end StandardChillerSystem;
