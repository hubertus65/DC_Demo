within DC_Demo.Demonstrators;
model DetailedChillerSystem
    extends .DataCenter.Examples.Systems.DetailedChillerSystem;
  annotation(Documentation(revisions="<html><!--COPYRIGHT--></html>", info="

  <html>
  <h4>Data Center Cooling System with Detailed High-Fidelity Chiller</h4>
  <p>
    This example is derived from the
    <a href=\"modelica://DataCenter.Examples.Template.DataCenterChiller_Base\">DataCenterChiller_Base</a>
    template, which includes both AHU and CDU units to represent a typical data-center cooling configuration.
  </p>
  <p>
    The chiller is constructed using a detailed, geometry-based approach.
    The refrigeration cycle is modeled using high-fidelity components from the Vapor Cycle Library (VCL),
    enabling accurate representation of compressor, condenser, expansion device, and evaporator behavior.
    Heat transfer processes are captured using plate heat exchanger models
    from the Heat Exchanger Library (HXL), providing realistic thermal and hydraulic characteristics.
  </p>
  </html> "));
end DetailedChillerSystem;
