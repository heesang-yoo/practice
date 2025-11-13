within ;
package PIDcontroller_example
  model example1
    Modelica.Blocks.Continuous.TransferFunction transferFunction(b={1,6,10}, a=
          {1,0,7,1})
      annotation (Placement(transformation(extent={{-30,74},{-10,94}})));
    Modelica.Blocks.Sources.Step step
      annotation (Placement(transformation(extent={{-84,74},{-64,94}})));
    Modelica.Blocks.Interfaces.RealOutput y
      annotation (Placement(transformation(extent={{18,74},{38,94}})));
    Modelica.Blocks.Sources.Step step1
      annotation (Placement(transformation(extent={{-54,118},{-34,138}})));
    Modelica.Blocks.Interfaces.RealOutput y1
      annotation (Placement(transformation(extent={{-8,118},{12,138}})));
    Modelica.Blocks.Continuous.TransferFunction transferFunction1(b={1,6,10}, a
        ={1,0,7,1})
      annotation (Placement(transformation(extent={{-6,26},{14,46}})));
    Modelica.Blocks.Sources.Step step2
      annotation (Placement(transformation(extent={{-94,26},{-74,46}})));
    Modelica.Blocks.Interfaces.RealOutput y2
      annotation (Placement(transformation(extent={{38,26},{58,46}})));
    Modelica.Blocks.Math.Add add(k1=+1, k2=-1)
      annotation (Placement(transformation(extent={{-46,20},{-26,40}})));
    Modelica.Blocks.Continuous.TransferFunction transferFunction2(b={1,6,10}, a
        ={1,0,7,1})
      annotation (Placement(transformation(extent={{14,-32},{34,-12}})));
    Modelica.Blocks.Sources.Step step3
      annotation (Placement(transformation(extent={{-94,-32},{-74,-12}})));
    Modelica.Blocks.Math.Add add1(k1=+1, k2=-1)
      annotation (Placement(transformation(extent={{-56,-38},{-36,-18}})));
    Modelica.Blocks.Interfaces.RealOutput y3
      annotation (Placement(transformation(extent={{58,-32},{78,-12}})));
    Modelica.Blocks.Math.Gain gain(k=5)
      annotation (Placement(transformation(extent={{-22,-38},{-2,-18}})));
    Modelica.Blocks.Continuous.TransferFunction transferFunction3(b={1,6,10}, a
        ={1,0,7,1})
      annotation (Placement(transformation(extent={{74,-136},{94,-116}})));
    Modelica.Blocks.Sources.Step step4
      annotation (Placement(transformation(extent={{-100,-130},{-80,-110}})));
    Modelica.Blocks.Math.Add add2(k1=+1, k2=-1)
      annotation (Placement(transformation(extent={{-62,-136},{-42,-116}})));
    Modelica.Blocks.Math.Gain gain1(k=5)
      annotation (Placement(transformation(extent={{-28,-136},{-8,-116}})));
    Modelica.Blocks.Interfaces.RealOutput y4
      annotation (Placement(transformation(extent={{118,-136},{138,-116}})));
    Modelica.Blocks.Continuous.Integrator integrator(k=5)
      annotation (Placement(transformation(extent={{-32,-94},{-12,-74}})));
    Modelica.Blocks.Math.Add add3(k1=+1, k2=+1)
      annotation (Placement(transformation(extent={{20,-130},{40,-110}})));
    Modelica.Blocks.Continuous.TransferFunction transferFunction4(b={1,6,10}, a
        ={1,0,7,1})
      annotation (Placement(transformation(extent={{70,-224},{90,-204}})));
    Modelica.Blocks.Sources.Step step5
      annotation (Placement(transformation(extent={{-104,-218},{-84,-198}})));
    Modelica.Blocks.Math.Add add4(k1=+1, k2=-1)
      annotation (Placement(transformation(extent={{-66,-224},{-46,-204}})));
    Modelica.Blocks.Math.Gain gain2(k=5)
      annotation (Placement(transformation(extent={{-32,-224},{-12,-204}})));
    Modelica.Blocks.Continuous.Integrator integrator1(k=5)
      annotation (Placement(transformation(extent={{-36,-182},{-16,-162}})));
    Modelica.Blocks.Math.Add add5(k1=+1, k2=+1)
      annotation (Placement(transformation(extent={{2,-188},{22,-168}})));
    Modelica.Blocks.Interfaces.RealOutput y5
      annotation (Placement(transformation(extent={{114,-224},{134,-204}})));
    Modelica.Blocks.Continuous.Derivative derivative
      annotation (Placement(transformation(extent={{-32,-264},{-12,-244}})));
    Modelica.Blocks.Math.Add add6(k1=+1, k2=+1)
      annotation (Placement(transformation(extent={{36,-224},{56,-204}})));
  equation
    connect(step.y, transferFunction.u)
      annotation (Line(points={{-63,84},{-32,84}}, color={0,0,127}));
    connect(transferFunction.y, y)
      annotation (Line(points={{-9,84},{28,84}}, color={0,0,127}));
    connect(step1.y, y1)
      annotation (Line(points={{-33,128},{2,128}}, color={0,0,127}));
    connect(transferFunction1.y, y2)
      annotation (Line(points={{15,36},{48,36}}, color={0,0,127}));
    connect(y2, y2)
      annotation (Line(points={{48,36},{48,36}}, color={0,0,127}));
    connect(step2.y, add.u1)
      annotation (Line(points={{-73,36},{-48,36}}, color={0,0,127}));
    connect(add.y, transferFunction1.u) annotation (Line(points={{-25,30},{-18,
            30},{-18,36},{-8,36}}, color={0,0,127}));
    connect(transferFunction1.y, add.u2) annotation (Line(points={{15,36},{26,
            36},{26,6},{-48,6},{-48,24}}, color={0,0,127}));
    connect(transferFunction2.y, y3)
      annotation (Line(points={{35,-22},{68,-22}}, color={0,0,127}));
    connect(y3, y3)
      annotation (Line(points={{68,-22},{68,-22}}, color={0,0,127}));
    connect(step3.y, add1.u1)
      annotation (Line(points={{-73,-22},{-58,-22}}, color={0,0,127}));
    connect(transferFunction2.y, add1.u2) annotation (Line(points={{35,-22},{40,
            -22},{40,-42},{-66,-42},{-66,-34},{-58,-34}}, color={0,0,127}));
    connect(add1.y, gain.u)
      annotation (Line(points={{-35,-28},{-24,-28}}, color={0,0,127}));
    connect(gain.y, transferFunction2.u) annotation (Line(points={{-1,-28},{4,
            -28},{4,-22},{12,-22}}, color={0,0,127}));
    connect(transferFunction3.y, y4)
      annotation (Line(points={{95,-126},{128,-126}}, color={0,0,127}));
    connect(y4, y4)
      annotation (Line(points={{128,-126},{128,-126}}, color={0,0,127}));
    connect(step4.y, add2.u1)
      annotation (Line(points={{-79,-120},{-64,-120}}, color={0,0,127}));
    connect(transferFunction3.y, add2.u2) annotation (Line(points={{95,-126},{
            100,-126},{100,-142},{-72,-142},{-72,-132},{-64,-132}}, color={0,0,
            127}));
    connect(add2.y, gain1.u)
      annotation (Line(points={{-41,-126},{-30,-126}}, color={0,0,127}));
    connect(add2.y, integrator.u) annotation (Line(points={{-41,-126},{-38,-126},
            {-38,-84},{-34,-84}}, color={0,0,127}));
    connect(gain1.y, add3.u2)
      annotation (Line(points={{-7,-126},{18,-126}}, color={0,0,127}));
    connect(add3.y, transferFunction3.u) annotation (Line(points={{41,-120},{62,
            -120},{62,-126},{72,-126}}, color={0,0,127}));
    connect(integrator.y, add3.u1) annotation (Line(points={{-11,-84},{18,-84},
            {18,-114}}, color={0,0,127}));
    connect(transferFunction4.y, y5)
      annotation (Line(points={{91,-214},{124,-214}}, color={0,0,127}));
    connect(y5, y5)
      annotation (Line(points={{124,-214},{124,-214}}, color={0,0,127}));
    connect(step5.y, add4.u1)
      annotation (Line(points={{-83,-208},{-68,-208}}, color={0,0,127}));
    connect(transferFunction4.y, add4.u2) annotation (Line(points={{91,-214},{
            100,-214},{100,-284},{-72,-284},{-72,-220},{-68,-220}}, color={0,0,
            127}));
    connect(add4.y, gain2.u)
      annotation (Line(points={{-45,-214},{-34,-214}}, color={0,0,127}));
    connect(add4.y, integrator1.u) annotation (Line(points={{-45,-214},{-42,
            -214},{-42,-172},{-38,-172}}, color={0,0,127}));
    connect(gain2.y, add5.u2) annotation (Line(points={{-11,-214},{-6,-214},{-6,
            -184},{0,-184}}, color={0,0,127}));
    connect(integrator1.y, add5.u1)
      annotation (Line(points={{-15,-172},{0,-172}}, color={0,0,127}));
    connect(add4.y, derivative.u) annotation (Line(points={{-45,-214},{-42,-214},
            {-42,-254},{-34,-254}}, color={0,0,127}));
    connect(add5.y, add6.u1) annotation (Line(points={{23,-178},{28,-178},{28,
            -208},{34,-208}}, color={0,0,127}));
    connect(derivative.y, add6.u2) annotation (Line(points={{-11,-254},{24,-254},
            {24,-220},{34,-220}}, color={0,0,127}));
    connect(add6.y, transferFunction4.u)
      annotation (Line(points={{57,-214},{68,-214}}, color={0,0,127}));
    annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-120,
              -320},{140,160}})), Diagram(coordinateSystem(preserveAspectRatio=
              false, extent={{-120,-320},{140,160}})));
  end example1;
  annotation (uses(Modelica(version="4.0.0")));
end PIDcontroller_example;
