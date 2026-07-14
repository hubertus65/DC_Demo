within DC_Demo.Demonstrators;
model ChillerWithEconomizerSystem
    extends .DataCenter.Examples.Systems.ChillerWithEconomizerSystem;
  annotation(Documentation(revisions="<html><!--COPYRIGHT--></html>", info="
<html>
<h4>Chiller System with Water-Side Economizer</h4>
<p>
This example extends
<a href=\"modelica://DataCenter.Examples.Systems.StandardChillerSystem\">StandardChillerSystem</a>
by replacing the basic chiller subsystem with a water-side economizer (WSE) integrated plant
(<code>DataCenter.Chillers.Subsystems.WithEconomizer</code>). The WSE enables free or
partial mechanical cooling when condenser-water temperature is sufficiently low.
</p>

<h4>Cooling Modes</h4>
<p>
The supervisory controller in <code>chillerWSEplant</code> selects among three operating modes
based on condenser-water and facility-water supply temperatures:
</p>
<ul>
  <li><strong>FC (Free Cooling):</strong> WSE only; chiller is off. Used when CW is cold enough
    to provide all required cooling through the heat exchanger.</li>
  <li><strong>PMC (Partial Mechanical Cooling):</strong> WSE and chiller operate in parallel.
    Used during transition conditions.</li>
  <li><strong>FMC (Full Mechanical Cooling):</strong> Chiller only; WSE is bypassed. Used when
    CW is too warm for economizer operation.</li>
</ul>

<h4>System Configuration</h4>
<ul>
  <li>Cooling tower with condenser-water (CW) loop</li>
  <li>WSE integrated chiller plant with mode-switching supervisory control</li>
  <li>CRAH unit serving an air-cooled rack</li>
  <li>CDU serving a rear-door liquid-cooled rack</li>
  <li>Facility water (FWS) and technical coolant loops with thermostatic bypass valves</li>
</ul>
</html>"));
end ChillerWithEconomizerSystem;
