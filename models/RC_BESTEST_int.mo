within ;
package RC_BESTEST "RC Model based on BESTEST Cases"

  package BaseClass
    model ThermalResistor
      "Lumped thermal element transporting heat without storing it"
      extends Modelica.Thermal.HeatTransfer.Interfaces.Element1D;
      parameter Modelica.SIunits.ThermalResistance R
        "Constant thermal resistance of material";
      parameter Modelica.SIunits.ThermalResistance R1
        "Constant thermal resistance of material when u = 1";

      Modelica.Blocks.Interfaces.RealInput u
        annotation (Placement(transformation(extent={{-126,34},{-86,74}})));
    equation
      dT = (R-(R-R1)*u)*Q_flow;
      annotation (
        Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{
                100,100}}), graphics={
            Rectangle(
              extent={{-90,70},{90,-70}},
              pattern=LinePattern.None,
              fillColor={192,192,192},
              fillPattern=FillPattern.Forward),
            Line(
              points={{-90,70},{-90,-70}},
              thickness=0.5),
            Line(
              points={{90,70},{90,-70}},
              thickness=0.5),
            Text(
              extent={{-150,115},{150,75}},
              textString="%name",
              lineColor={0,0,255}),
            Text(
              extent={{-150,-75},{150,-105}},
              textString="R=%R")}),
        Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},
                {100,100}}), graphics={
            Line(
              points={{-80,0},{80,0}},
              color={255,0,0},
              thickness=0.5,
              arrow={Arrow.None,Arrow.Filled}),
            Text(
              extent={{-100,-20},{100,-40}},
              lineColor={255,0,0},
              textString="Q_flow"),
            Text(
              extent={{-100,40},{100,20}},
              textString="dT = port_a.T - port_b.T")}),
        Documentation(info="<html>
<p>
This is a model for transport of heat without storing it, same as the
<a href=\"modelica://Modelica.Thermal.HeatTransfer.Components.ThermalConductor\">ThermalConductor</a>
but using the thermal resistance instead of the thermal conductance as a parameter.
This is advantageous for series connections of ThermalResistors,
especially if it shall be allowed that a ThermalResistance is defined to be zero (i.e. no temperature difference).
</p>
</html>"));
    end ThermalResistor;

    model ExtWal
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=A_w*c_w1,
          T(fixed=true, start=Tw))
        annotation (Placement(transformation(extent={{-144,42},{-124,22}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
        annotation (Placement(transformation(extent={{-156,54},{-136,74}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=r_w3/A_w)
        annotation (Placement(transformation(extent={{-102,54},{-82,74}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor hWalExt(R=1/(A_w
            *hoW_ext))
        annotation (Placement(transformation(extent={{-186,54},{-166,74}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=A_w*c_w2,
                     T(fixed=true, start=Tw))
        annotation (Placement(transformation(extent={{-118,42},{-98,22}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw3(C=A_w*c_w3,
                   T(fixed=true, start=Tw))
        annotation (Placement(transformation(extent={{-90,44},{-70,24}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
        annotation (Placement(transformation(extent={{-130,54},{-110,74}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor hWalInt(R=1/(A_w
            *hoW_int))
        annotation (Placement(transformation(extent={{-14,54},{6,74}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw4(R=r_w4/A_w)
        annotation (Placement(transformation(extent={{-76,54},{-56,74}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw5(R=r_w5/A_w)
        annotation (Placement(transformation(extent={{-50,54},{-30,74}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw5(C=A_w*c_w5,
                      T(fixed=true, start=Tw))
        annotation (Placement(transformation(extent={{-34,38},{-14,18}})));
      parameter Modelica.SIunits.Area A_w = 168 "Area of external wall";
      parameter Modelica.SIunits.Temperature Tw = 290.87 "Starting temperature";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_ext=25 "External convection heating transfer coefficient";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_int=7.7 "External convection heating transfer coefficient";
      parameter Modelica.SIunits.Angle lat = 51.5*Modelica.Constants.pi/180;
      parameter Units.HeatCapacityCoefficient c_w1 "Capacity of external wall layer 1";
      parameter Units.HeatCapacityCoefficient c_w2 "Capacity of external wall layer 2";
      parameter Units.HeatCapacityCoefficient c_w3 "Capacity of external wall layer 2";
      parameter Units.HeatCapacityCoefficient c_w4 "Capacity of external wall layer 2";
      parameter Units.HeatCapacityCoefficient c_w5 "Capacity of external wall layer 2";
      parameter Units.HeatResistanceCoefficient r_w1 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_w2 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_w3 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_w4 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_w5 "Resistence of external wall";
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
          Placement(transformation(rotation=0, extent={{-212,80},{-192,100}})));
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
          Placement(transformation(rotation=0, extent={{0,80},{20,100}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw4(C=A_w*c_w4,
                 T(fixed=true, start=Tw))
        annotation (Placement(transformation(extent={{-62,38},{-42,18}})));

      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_Int
        annotation (Placement(transformation(extent={{-212,122},{-192,142}})));
    equation
      connect(hWalExt.port_b, Rw1.port_a)
        annotation (Line(points={{-166,64},{-156,64}}, color={191,0,0}));
      connect(Rw1.port_b, Rw2.port_a)
        annotation (Line(points={{-136,64},{-130,64}}, color={191,0,0}));
      connect(Rw2.port_b,Rw3. port_a)
        annotation (Line(points={{-110,64},{-102,64}},
                                                     color={191,0,0}));
      connect(Rw3.port_b,Rw4. port_a)
        annotation (Line(points={{-82,64},{-76,64}},
                                                   color={191,0,0}));
      connect(Rw4.port_b,Rw5. port_a)
        annotation (Line(points={{-56,64},{-50,64}},
                                                   color={191,0,0}));
      connect(Rw5.port_b,hWalInt. port_a)
        annotation (Line(points={{-30,64},{-14,64}},
                                                   color={191,0,0}));
      connect(Rw1.port_b, Cw1.port)
        annotation (Line(points={{-136,64},{-134,64},{-134,42}}, color={191,0,0}));
      connect(Rw2.port_b,Cw2. port)
        annotation (Line(points={{-110,64},{-108,64},{-108,42}},color={191,0,0}));
      connect(Rw3.port_b,Cw3. port)
        annotation (Line(points={{-82,64},{-82,44},{-80,44}},  color={191,0,0}));
      connect(port_a, hWalExt.port_a) annotation (Line(points={{-202,90},{-194,
              90},{-194,64},{-186,64}}, color={191,0,0}));
      connect(port_b, hWalInt.port_b)
        annotation (Line(points={{10,90},{10,64},{6,64}}, color={191,0,0}));
      connect(Rw5.port_b,Cw5. port) annotation (Line(points={{-30,64},{-24,64},
              {-24,38}}, color={191,0,0}));
      connect(Cw4.port,Rw4. port_b) annotation (Line(points={{-52,38},{-52,64},
              {-56,64}}, color={191,0,0}));
      connect(Cw1.port, port_Int) annotation (Line(points={{-134,42},{-134,132},
              {-202,132}}, color={191,0,0}));
      annotation (Diagram(coordinateSystem(extent={{-200,-50},{10,150}})), Icon(
            coordinateSystem(extent={{-200,-50},{10,150}})));
    end ExtWal;

    model Flo
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf2(R=r_f2/A_z)
        annotation (Placement(transformation(extent={{124,40},{144,60}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor hWalInt3(R=1/(
            A_z*hoW_int))
        annotation (Placement(transformation(extent={{44,40},{64,60}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor hWalInt4(R=1/(
            A_z*hoW_int))
        annotation (Placement(transformation(extent={{160,40},{180,60}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cf1(C=A_z*c_f1, T(
            fixed=true, start=Ti))
        annotation (Placement(transformation(extent={{100,32},{120,12}})));
      parameter Modelica.SIunits.Area A_z = 512 "Area of zone";
      parameter Modelica.SIunits.Temperature Ti = 290.87 "Starting temperature";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_int=7.7 "External convection heating transfer coefficient";
      parameter Units.HeatCapacityCoefficient c_f1=45000 "Capacity of floor layer 1";
      parameter Units.HeatResistanceCoefficient r_f1 "Resistence of floor layer 1";
      parameter Units.HeatResistanceCoefficient r_f2 "Resistence of floor layer 2";
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
          Placement(transformation(rotation=0, extent={{10,90},{30,110}})));
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a portInt
        annotation (Placement(transformation(extent={{10,26},{30,46}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf1(R=r_f1/A_z)
        annotation (Placement(transformation(extent={{80,40},{100,60}})));
    equation
      connect(Rf2.port_b, hWalInt4.port_a)
        annotation (Line(points={{144,50},{160,50}}, color={191,0,0}));
      connect(port_a, hWalInt3.port_a) annotation (Line(points={{20,100},{32,
              100},{32,50},{44,50}}, color={191,0,0}));
      connect(hWalInt4.port_b, port_a) annotation (Line(points={{180,50},{200,
              50},{200,100},{20,100}}, color={191,0,0}));
      connect(Cf1.port, portInt)
        annotation (Line(points={{110,32},{110,36},{20,36}}, color={191,0,0}));
      connect(hWalInt3.port_b, Rf1.port_a)
        annotation (Line(points={{64,50},{80,50}}, color={191,0,0}));
      connect(Rf1.port_b, Rf2.port_a)
        annotation (Line(points={{100,50},{124,50}}, color={191,0,0}));
      connect(Cf1.port, Rf1.port_b)
        annotation (Line(points={{110,32},{110,50},{100,50}}, color={191,0,0}));
      annotation (Diagram(coordinateSystem(extent={{20,-20},{220,180}})), Icon(
            coordinateSystem(extent={{20,-20},{220,180}})));
    end Flo;

    model IntPar
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
                 annotation (Placement(transformation(extent={{60,-10},{80,10}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw2(R=r_iw2/A_i)
        annotation (Placement(transformation(extent={{92,-10},{112,10}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw3(R=r_iw3/A_i)
        annotation (Placement(transformation(extent={{128,-10},{148,10}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor hWalInt1(R=1/(
            A_i*hoW_int))
        annotation (Placement(transformation(extent={{30,-10},{50,10}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor hWalInt2(R=1/(
            A_i*hoW_int))
        annotation (Placement(transformation(extent={{160,-10},{180,10}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw3(C=A_i*c_iw3,
                      T(fixed=true, start=Ti))
        annotation (Placement(transformation(extent={{142,-20},{162,-40}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=A_i*c_iw1,
                       T(fixed=true, start=Ti))
        annotation (Placement(transformation(extent={{112,-20},{132,-40}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw2(C=A_i*c_iw2,
          T(fixed=true, start=Ti))
        annotation (Placement(transformation(extent={{76,-20},{96,-40}})));
      parameter Modelica.SIunits.Area A_i = (32*3.5 + 7*3.5 +25*3.5) "Area of internal surface";
      parameter Modelica.SIunits.Temperature Ti = 290.87 "Starting temperature";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_int=7.7 "External convection heating transfer coefficient";
      parameter Units.HeatCapacityCoefficient c_iw1=45000 "Capacity of internal wall layer 1";
      parameter Units.HeatCapacityCoefficient c_iw2=12 "Capacity of internal wall layer 2";
      parameter Units.HeatCapacityCoefficient c_iw3=45000 "Capacity of internal wall layer 1";
      parameter Units.HeatResistanceCoefficient r_iw1 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_iw2 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_iw3 "Resistence of external wall";
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
          Placement(transformation(rotation=0, extent={{10,80},{30,100}})));
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a portInt
        annotation (Placement(transformation(extent={{10,110},{30,130}})));
    equation
      connect(Riw1.port_b,Ciw2. port)
        annotation (Line(points={{80,0},{86,0},{86,-20}}, color={191,0,0}));
      connect(Riw2.port_b,Ciw1. port)
        annotation (Line(points={{112,0},{122,0},{122,-20}}, color={191,0,0}));
      connect(Riw3.port_b,Ciw3. port)
        annotation (Line(points={{148,0},{152,0},{152,-20}}, color={191,0,0}));
      connect(Riw1.port_b, Riw2.port_a)
        annotation (Line(points={{80,0},{92,0}}, color={191,0,0}));
      connect(Riw2.port_b,Riw3. port_a)
        annotation (Line(points={{112,0},{128,0}}, color={191,0,0}));
      connect(hWalInt1.port_b, Riw1.port_a)
        annotation (Line(points={{50,0},{60,0}}, color={191,0,0}));
      connect(Riw3.port_b,hWalInt2. port_a)
        annotation (Line(points={{148,0},{160,0}}, color={191,0,0}));
      connect(port_a, hWalInt1.port_a) annotation (Line(points={{20,90},{26,90},
              {26,0},{30,0}}, color={191,0,0}));
      connect(hWalInt2.port_b, port_a) annotation (Line(points={{180,0},{196,0},
              {196,90},{20,90}}, color={191,0,0}));
      connect(portInt,Ciw1. port) annotation (Line(points={{20,120},{122,120},{
              122,-20}}, color={191,0,0}));
      annotation (Diagram(coordinateSystem(extent={{20,-50},{220,150}})), Icon(
            coordinateSystem(extent={{20,-50},{220,150}})));
    end IntPar;

    model radCal "calculation of radiation for exteriors and interiors"
      parameter Modelica.SIunits.Angle til = Modelica.Constants.pi/2;
      parameter Modelica.SIunits.Angle azi = 0;
      parameter Modelica.SIunits.Angle lat = 51.5*Modelica.Constants.pi/180;
      Buildings.BoundaryConditions.WeatherData.Bus weaBus annotation (Placement(
            transformation(extent={{-120,-20},{-80,20}}), iconTransformation(
              extent={{-120,-10},{-100,10}})));
      Buildings.BoundaryConditions.SolarIrradiation.DiffuseIsotropic HDifTilIso(til=til)
        annotation (Placement(transformation(extent={{-28,4},{-8,24}})));
      Buildings.BoundaryConditions.SolarIrradiation.DirectTiltedSurface HDirTil(
        til=til,
        lat=lat,
        azi=azi)
        annotation (Placement(transformation(extent={{-28,-28},{-8,-8}})));
      Modelica.Blocks.Math.Add add
        annotation (Placement(transformation(extent={{8,-8},{24,8}})));
      Modelica.Blocks.Interfaces.RealOutput y1
                   "Connector of Real output signal"
        annotation (Placement(transformation(extent={{100,-10},{120,10}})));
      Modelica.Blocks.Interfaces.RealOutput H1
                            "Radiation per unit area"
        annotation (Placement(transformation(extent={{100,36},{120,56}})));
    equation
      connect(weaBus, HDifTilIso.weaBus) annotation (Line(
          points={{-100,0},{-82,0},{-82,14},{-28,14}},
          color={255,204,51},
          thickness=0.5), Text(
          string="%first",
          index=-1,
          extent={{-6,3},{-6,3}},
          horizontalAlignment=TextAlignment.Right));
      connect(weaBus, HDirTil.weaBus) annotation (Line(
          points={{-100,0},{-82,0},{-82,-18},{-28,-18}},
          color={255,204,51},
          thickness=0.5), Text(
          string="%first",
          index=-1,
          extent={{-6,3},{-6,3}},
          horizontalAlignment=TextAlignment.Right));
      connect(HDifTilIso.H, add.u1) annotation (Line(points={{-7,14},{0,14},{0,4.8},
              {6.4,4.8}}, color={0,0,127}));
      connect(HDirTil.H, add.u2) annotation (Line(points={{-7,-18},{2,-18},{2,
              -4.8},{6.4,-4.8}},
                           color={0,0,127}));
      connect(add.y, y1)
        annotation (Line(points={{24.8,0},{110,0}}, color={0,0,127}));
      connect(HDirTil.H, H1) annotation (Line(points={{-7,-18},{40,-18},{40,46},
              {110,46}}, color={0,0,127}));
      annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
            coordinateSystem(preserveAspectRatio=false)));
    end radCal;

    model SolSpi
      radCal eas(til=1.5707963267949, azi=-1.5707963267949)
        annotation (Placement(transformation(extent={{-71,66},{-35,100}})));
      radCal wes(til=1.5707963267949, azi=1.5707963267949)
        annotation (Placement(transformation(extent={{-71,24},{-35,58}})));
      radCal sou(til=1.5707963267949, azi=0)
        annotation (Placement(transformation(extent={{-71,-22},{-35,12}})));
      radCal nor(til=1.5707963267949, azi=3.1415926535898)
        annotation (Placement(transformation(extent={{-73,-62},{-37,-28}})));
      Modelica.Blocks.Math.MultiSum multiSum(nu=4)
        annotation (Placement(transformation(extent={{43,66},{61,84}})));
      Modelica.Blocks.Math.Gain gain(k=A_wes)
        annotation (Placement(transformation(extent={{-7,98},{13,118}})));
      Modelica.Blocks.Math.Gain gain1(k=A_wes)
        annotation (Placement(transformation(extent={{-7,66},{13,86}})));
      Modelica.Blocks.Math.Gain gain2(k=A_sou)
        annotation (Placement(transformation(extent={{-7,34},{13,54}})));
      Modelica.Blocks.Math.Gain gain3(k=A_nor)
        annotation (Placement(transformation(extent={{-11,4},{9,24}})));
      Modelica.Blocks.Math.Gain gain4(k=A_wes_win)
        annotation (Placement(transformation(extent={{-7,-28},{13,-8}})));
      Modelica.Blocks.Math.Gain gain5(k=A_wes_win)
        annotation (Placement(transformation(extent={{-7,-58},{13,-38}})));
      Modelica.Blocks.Math.Gain gain6(k=A_sou_win)
        annotation (Placement(transformation(extent={{-7,-88},{13,-68}})));
      Modelica.Blocks.Math.Gain gain7(k=A_nor_win)
        annotation (Placement(transformation(extent={{-7,-118},{13,-98}})));
      Modelica.Blocks.Math.MultiSum multiSum1(nu=4)
        annotation (Placement(transformation(extent={{47,0},{65,18}})));

      parameter Real A_wes "west surface area";

      parameter Real A_sou "South surface area";
      parameter Real A_nor "North surface area";
      parameter Real A_wes_win "west window surface area";

      parameter Real A_sou_win "South window surface area";
      parameter Real A_nor_win "North window surface area";

      Buildings.BoundaryConditions.WeatherData.Bus weaBus annotation (Placement(
            transformation(rotation=0, extent={{-82.5,96},{-67.5,120}})));
      Modelica.Blocks.Interfaces.RealOutput y annotation (Placement(transformation(
              rotation=0, extent={{67.5,36},{82.5,60}})));
      Modelica.Blocks.Interfaces.RealOutput y1 annotation (Placement(transformation(
              rotation=0, extent={{67.5,-12},{82.5,12}})));
    equation
      connect(eas.y1, gain4.u) annotation (Line(points={{-33.2,83},{-33.2,32.5},{-9,
              32.5},{-9,-18}}, color={0,0,127}));
      connect(wes.y1, gain5.u) annotation (Line(points={{-33.2,41},{-33.2,-4.5},{-9,
              -4.5},{-9,-48}}, color={0,0,127}));
      connect(sou.y1, gain6.u) annotation (Line(points={{-33.2,-5},{-33.2,-41.5},{-9,
              -41.5},{-9,-78}}, color={0,0,127}));
      connect(nor.y1, gain7.u) annotation (Line(points={{-35.2,-45},{-35.2,-76.5},{-9,
              -76.5},{-9,-108}}, color={0,0,127}));
      connect(gain.y, multiSum.u[1]) annotation (Line(points={{14,108},{14,91},
              {43,91},{43,72.6375}},
                            color={0,0,127}));
      connect(gain1.y, multiSum.u[2]) annotation (Line(points={{14,76},{29,76},
              {29,74.2125},{43,74.2125}},
                            color={0,0,127}));
      connect(gain2.y, multiSum.u[3]) annotation (Line(points={{14,44},{27,44},
              {27,75.7875},{43,75.7875}},
                            color={0,0,127}));
      connect(gain3.y, multiSum.u[4]) annotation (Line(points={{10,14},{29,14},
              {29,77.3625},{43,77.3625}},
                            color={0,0,127}));
      connect(gain4.y, multiSum1.u[1]) annotation (Line(points={{14,-18},{31,
              -18},{31,6.6375},{47,6.6375}},
                                    color={0,0,127}));
      connect(gain5.y, multiSum1.u[2]) annotation (Line(points={{14,-48},{31,
              -48},{31,8.2125},{47,8.2125}},
                                    color={0,0,127}));
      connect(gain6.y, multiSum1.u[3]) annotation (Line(points={{14,-78},{31,
              -78},{31,9.7875},{47,9.7875}},
                                  color={0,0,127}));
      connect(gain7.y, multiSum1.u[4]) annotation (Line(points={{14,-108},{14,
              -50},{47,-50},{47,11.3625}},
                                   color={0,0,127}));
      connect(weaBus, eas.weaBus) annotation (Line(points={{-75,108},{-74,108},{-74,
              83},{-72.8,83}}, color={255,204,51}));
      connect(y, multiSum.y) annotation (Line(points={{75,48},{75,75},{68,75},{62.53,
              75}}, color={0,0,127}));
      connect(y1, multiSum1.y) annotation (Line(points={{75,0},{75,9},{70,9},{66.53,
              9}}, color={0,0,127}));
      connect(weaBus, nor.weaBus) annotation (Line(points={{-75,108},{-75,-45},{-74.8,
              -45}}, color={255,204,51}));
      connect(weaBus, sou.weaBus) annotation (Line(points={{-75,108},{-75,-5},{-72.8,
              -5}}, color={255,204,51}));
      connect(weaBus, wes.weaBus) annotation (Line(points={{-75,108},{-76,108},{-76,
              41},{-72.8,41}}, color={255,204,51}));
      connect(gain3.u, nor.H1) annotation (Line(points={{-13,14},{-24,14},{-24,
              -37.18},{-35.2,-37.18}}, color={0,0,127}));
      connect(sou.H1, gain2.u) annotation (Line(points={{-33.2,2.82},{-33.2,
              23.41},{-9,23.41},{-9,44}}, color={0,0,127}));
      connect(wes.H1, gain1.u) annotation (Line(points={{-33.2,48.82},{-33.2,
              62.41},{-9,62.41},{-9,76}}, color={0,0,127}));
      connect(eas.H1, gain.u) annotation (Line(points={{-33.2,90.82},{-21.6,
              90.82},{-21.6,108},{-9,108}}, color={0,0,127}));
      annotation (Diagram(coordinateSystem(extent={{-75,-120},{75,120}})), Icon(
            coordinateSystem(extent={{-75,-120},{75,120}})));
    end SolSpi;

    model ExtWal_2C
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(
            fixed=true, start=Tw))
        annotation (Placement(transformation(extent={{-144,42},{-124,22}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
        annotation (Placement(transformation(extent={{-172,54},{-152,74}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=r_w3/A_w)
        annotation (Placement(transformation(extent={{-58,54},{-38,74}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w,
                     T(fixed=true, start=Tw))
        annotation (Placement(transformation(extent={{-86,42},{-66,22}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
        annotation (Placement(transformation(extent={{-118,54},{-98,74}})));
      parameter Modelica.SIunits.Area A_w = 168 "Area of external wall";
      parameter Modelica.SIunits.Temperature Tw = 290.87 "Starting temperature";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_ext=25 "External convection heating transfer coefficient";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_int=7.7 "External convection heating transfer coefficient";
      parameter Modelica.SIunits.Angle lat = 51.5*Modelica.Constants.pi/180;
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
          Placement(transformation(rotation=0, extent={{-212,80},{-192,100}})));
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
          Placement(transformation(rotation=0, extent={{0,80},{20,100}})));
      parameter Units.HeatCapacityCoefficient c_w1 "Capacity of internal wall layer 1";
      parameter Units.HeatCapacityCoefficient c_w2 "Capacity of internal wall layer 2";
      parameter Units.HeatResistanceCoefficient r_w1 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_w2 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_w3 "Resistence of external wall";

      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_Int
        annotation (Placement(transformation(extent={{-212,126},{-192,146}})));
    equation
      connect(Rw1.port_b, Rw2.port_a)
        annotation (Line(points={{-152,64},{-118,64}}, color={191,0,0}));
      connect(Rw2.port_b,Rw3. port_a)
        annotation (Line(points={{-98,64},{-58,64}}, color={191,0,0}));
      connect(Rw1.port_b, Cw1.port) annotation (Line(points={{-152,64},{-134,64},
              {-134,42}},
                    color={191,0,0}));
      connect(Rw2.port_b,Cw2. port)
        annotation (Line(points={{-98,64},{-76,64},{-76,42}},   color={191,0,0}));
      connect(Rw3.port_b, port_b) annotation (Line(points={{-38,64},{-12,64},{-12,90},
              {10,90}}, color={191,0,0}));
      connect(port_a, Rw1.port_a) annotation (Line(points={{-202,90},{-190,90},{-190,
              64},{-172,64}}, color={191,0,0}));
      connect(Cw1.port, port_Int) annotation (Line(points={{-134,42},{-134,136},
              {-202,136}}, color={191,0,0}));
      annotation (Diagram(coordinateSystem(extent={{-200,-50},{10,150}})), Icon(
            coordinateSystem(extent={{-200,-50},{10,150}})));
    end ExtWal_2C;

    model ExtWal_1C
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(
            fixed=true, start=Tw))
        annotation (Placement(transformation(extent={{-120,40},{-100,20}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
        annotation (Placement(transformation(extent={{-162,54},{-142,74}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
        annotation (Placement(transformation(extent={{-66,54},{-46,74}})));
      parameter Modelica.SIunits.Area A_w = 168 "Area of external wall";
      parameter Modelica.SIunits.Temperature Tw = 290.87 "Starting temperature";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_ext=25 "External convection heating transfer coefficient";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_int=7.7 "External convection heating transfer coefficient";
      parameter Modelica.SIunits.Angle lat = 51.5*Modelica.Constants.pi/180;
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
          Placement(transformation(rotation=0, extent={{-212,80},{-192,100}})));
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b port_b annotation (
          Placement(transformation(rotation=0, extent={{0,80},{20,100}})));
      parameter Units.HeatCapacityCoefficient c_w1 "Capacity of internal wall layer 1";
      parameter Units.HeatResistanceCoefficient r_w1 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_w2 "Resistence of external wall";

      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_Int
        annotation (Placement(transformation(extent={{-212,126},{-192,146}})));
    equation
      connect(Rw1.port_b, Rw2.port_a)
        annotation (Line(points={{-142,64},{-66,64}}, color={191,0,0}));
      connect(Rw1.port_b, Cw1.port) annotation (Line(points={{-142,64},{-110,64},{-110,
              40}}, color={191,0,0}));
      connect(port_a, Rw1.port_a) annotation (Line(points={{-202,90},{-190,90},{-190,
              64},{-162,64}}, color={191,0,0}));
      connect(Rw2.port_b, port_b) annotation (Line(points={{-46,64},{-10,64},{-10,90},
              {10,90}}, color={191,0,0}));
      connect(Cw1.port, port_Int) annotation (Line(points={{-110,40},{-110,136},
              {-202,136}}, color={191,0,0}));
      annotation (Diagram(coordinateSystem(extent={{-200,-50},{10,150}})), Icon(
            coordinateSystem(extent={{-200,-50},{10,150}})));
    end ExtWal_1C;

    model IntPar_2C
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
        annotation (Placement(transformation(extent={{60,-10},{80,10}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw2(R=r_iw2/A_i)
        annotation (Placement(transformation(extent={{94,-10},{114,10}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw3(R=r_iw3/A_i)
        annotation (Placement(transformation(extent={{128,-10},{148,10}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=A_i*c_iw1,
                       T(fixed=true, start=Ti))
        annotation (Placement(transformation(extent={{112,-20},{132,-40}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw2(C=A_i*c_iw2,
          T(fixed=true, start=Ti))
        annotation (Placement(transformation(extent={{76,-20},{96,-40}})));
      parameter Modelica.SIunits.Area A_i = (32*3.5 + 7*3.5 +25*3.5) "Area of internal surface";
      parameter Modelica.SIunits.Temperature Ti = 290.87 "Starting temperature";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_int=7.7 "External convection heating transfer coefficient";
      parameter Units.HeatCapacityCoefficient c_iw1=45000 "Capacity of internal wall layer 1";
      parameter Units.HeatCapacityCoefficient c_iw2=12 "Capacity of internal wall layer 2";
      parameter Units.HeatResistanceCoefficient r_iw1 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_iw2 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_iw3 "Resistence of external wall";
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
          Placement(transformation(rotation=0, extent={{10,80},{30,100}})));
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a portInt
        annotation (Placement(transformation(extent={{10,110},{30,130}})));
    equation
      connect(Riw1.port_b,Ciw2. port)
        annotation (Line(points={{80,0},{86,0},{86,-20}}, color={191,0,0}));
      connect(Riw2.port_b,Ciw1. port)
        annotation (Line(points={{114,0},{122,0},{122,-20}}, color={191,0,0}));
      connect(Riw1.port_b, Riw2.port_a)
        annotation (Line(points={{80,0},{94,0}}, color={191,0,0}));
      connect(Riw2.port_b,Riw3. port_a)
        annotation (Line(points={{114,0},{128,0}}, color={191,0,0}));
      connect(portInt,Ciw1. port) annotation (Line(points={{20,120},{122,120},{
              122,-20}}, color={191,0,0}));
      connect(Riw1.port_a, port_a) annotation (Line(points={{60,0},{36,0},{36,
              90},{20,90}}, color={191,0,0}));
      connect(Riw3.port_b, port_a) annotation (Line(points={{148,0},{164,0},{164,90},
              {20,90}}, color={191,0,0}));
      annotation (Diagram(coordinateSystem(extent={{20,-50},{220,150}})), Icon(
            coordinateSystem(extent={{20,-50},{220,150}})));
    end IntPar_2C;

    model IntPar_1C
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
        annotation (Placement(transformation(extent={{60,-10},{80,10}})));
      Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw2(R=r_iw2/A_i)
        annotation (Placement(transformation(extent={{94,-10},{114,10}})));
      Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=A_i*c_iw1,
          T(fixed=true, start=Ti))
        annotation (Placement(transformation(extent={{76,-20},{96,-40}})));
      parameter Modelica.SIunits.Area A_i = (32*3.5 + 7*3.5 +25*3.5) "Area of internal surface";
      parameter Modelica.SIunits.Temperature Ti = 290.87 "Starting temperature";
      parameter Modelica.SIunits.CoefficientOfHeatTransfer hoW_int=7.7 "External convection heating transfer coefficient";
      parameter Units.HeatCapacityCoefficient c_iw1=45000 "Capacity of internal wall layer 1";
      parameter Units.HeatResistanceCoefficient r_iw1 "Resistence of external wall";
      parameter Units.HeatResistanceCoefficient r_iw2 "Resistence of external wall";
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_a annotation (
          Placement(transformation(rotation=0, extent={{10,80},{30,100}})));
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a portInt
        annotation (Placement(transformation(extent={{10,110},{30,130}})));
    equation
      connect(Riw1.port_b,Ciw1. port)
        annotation (Line(points={{80,0},{86,0},{86,-20}}, color={191,0,0}));
      connect(Riw1.port_b, Riw2.port_a)
        annotation (Line(points={{80,0},{94,0}}, color={191,0,0}));
      connect(Riw1.port_a, port_a) annotation (Line(points={{60,0},{36,0},{36,
              90},{20,90}}, color={191,0,0}));
      connect(Riw2.port_b, port_a) annotation (Line(points={{114,0},{134,0},{134,90},
              {20,90},{20,90}}, color={191,0,0}));
      connect(Ciw1.port, portInt) annotation (Line(points={{86,-20},{86,120},{
              20,120}}, color={191,0,0}));
      annotation (Diagram(coordinateSystem(extent={{20,-50},{220,150}})), Icon(
            coordinateSystem(extent={{20,-50},{220,150}})));
    end IntPar_1C;

    model RadCoeff
      "Reduced radiative heat exchange with the sky and the ambient"

      parameter Modelica.SIunits.Area A "Area of exterior constructions";
      parameter Real vieFacSky "View factor to sky (=1 for roofs)";
      parameter Modelica.SIunits.Emissivity absIR
        "Infrared absorptivity of building surface";
      Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port "Heat port"
        annotation (Placement(transformation(extent={{90,-10},{110,10}})));
      Modelica.Blocks.Interfaces.RealInput TOut(final quantity="ThermodynamicTemperature",
                                                final unit = "K", min=0)
        "Outside air temperature"
        annotation (Placement(transformation(extent={{-140,-60},{-100,-20}}),
            iconTransformation(extent={{-140,-60},{-100,-20}})));
      Modelica.Blocks.Interfaces.RealInput TBlaSky(
        final quantity="ThermodynamicTemperature",
        final unit="K",
        min=0) "Black body sky temperature"
        annotation (Placement(transformation(extent={{-140,20},{-100,60}}),
            iconTransformation(extent={{-140,20},{-100,60}})));
    protected
      parameter Real k(unit="W/K4") = 4*A*Modelica.Constants.sigma*absIR
        "Constant for radiative heat exchange";
      Modelica.SIunits.Temperature TEnv "Environment temperature";
      Real TBlaSky4(unit="K4") "Auxiliary variable for radiative heat exchange";
      Real TOut4(unit="K4") "Auxiliary variable for radiative heat exchange";
      Modelica.SIunits.CoefficientOfHeatTransfer h
        "Radiative heat transfer coefficient";

    equation
      TBlaSky4 = TBlaSky^4;
      TOut4 = TOut^4;
      TEnv = (vieFacSky * TBlaSky4 + (1-vieFacSky) * TOut4)^(0.25);
        // h uses TEnv instead of (port.T+TEnv)/2 to avoid
        // a nonlinear equation system
        h  = k * TEnv^3;
      port.Q_flow = h*(port.T - TEnv);
      annotation ( Icon(graphics={
            Rectangle(
              extent={{-100,100},{100,-100}},
              lineColor={0,0,0},
              fillColor={255,255,255},
              fillPattern=FillPattern.Solid),
            Rectangle(
              extent={{-60,80},{-40,-60}},
              fillColor={135,135,135},
              fillPattern=FillPattern.Solid,
              pattern=LinePattern.None),
            Rectangle(
              extent={{88,-60},{-74,-74}},
              fillColor={5,135,13},
              fillPattern=FillPattern.Solid,
              pattern=LinePattern.None,
              lineColor={0,0,0}),
            Ellipse(
              extent={{2,82},{86,36}},
              pattern=LinePattern.None,
              fillColor={170,213,255},
              fillPattern=FillPattern.Solid,
              lineColor={0,0,0}),
            Line(
              points={{-40,16},{-30,28},{-14,28},{-6,44},{10,42},{12,46}},
              smooth=Smooth.None,
              color={255,0,0},
              thickness=0.5),
            Line(
              points={{-40,16},{-22,-4},{2,-6},{12,-30},{42,-40},{48,-58}},
              smooth=Smooth.None,
              color={255,0,0},
              thickness=0.5),
            Text(
              extent={{-128,12},{-78,-34}},
              textColor={0,0,127},
              textString="TOut"),
            Text(
              extent={{-130,96},{-80,50}},
              textColor={0,0,127},
              textString="TSky"),
            Text(
              extent={{86,52},{136,6}},
              textColor={0,0,127},
              textString="QIR_flow")}),
            Documentation(info = "<html>
This model computes the infrared radiative heat flow
between exterior building surfaces and the ambient. The ambient consists
of the sky black-body radiation and the outdoor temperature
(which is used as an approximation to the surface temperature of
the ground and neighboring buildings).
</html>",   revisions="<html>
<ul>
<li>
March 13, 2015, by Michael Wetter:<br/>
Added missing <code>each</code> keywords.
</li>
<li>
June 4 2010, by Michael Wetter:<br/>
First implementation.
</li>
</ul>
</html>"));
    end RadCoeff;
  end BaseClass;

  package Units
    type HeatCapacityCoefficient = Real (final quantity="HeatCapacityCoefficient", final unit="J/(m2.K)");
    type HeatResistanceCoefficient = Real (final quantity="HeatResistanceCoefficient", final unit="(m2.K)/W");
  end Units;

  model C1_E
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,78},{4,98}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-46,78},{-26,98}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-222,-10},{-202,10}})));
    parameter Integer n_ext = 0 "the number of capacity of external wall";
    parameter Integer n_int = 0 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-46,106},{-26,126}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,106},{4,126}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_w,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-6,-36},{14,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-110,-18},{-90,2}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-270,-172},{-230,-132}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-25,88},{-16,88}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-224,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-25,116},{-16,116}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{4,88},{4,-36}},          color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,-162},
            {42,-36},{4,-36}},       color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{
            42,-36},{4,-36}},          color={191,0,0}));
    connect(Ta.port, Rw1.port_a) annotation (Line(points={{-202,0},{-148,0},{-148,
            -8},{-110,-8}}, color={191,0,0}));
    connect(Rw1.port_b, Cz.port)
      annotation (Line(points={{-90,-8},{4,-8},{4,-36}}, color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-148,
            118},{-148,116},{-48,116}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,88},{-48,88}}, color={0,0,127}));
    connect(preRad.port, Cz.port) annotation (Line(points={{4,116},{10,116},{10,72},
            {4,72},{4,-36}}, color={191,0,0}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-250,-152},{-108,
            -152},{-108,-178},{-98,-178}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C1_E;

  model C2_E
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,80},{4,100}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-46,80},{-26,100}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-222,-10},{-202,10}})));
    parameter Integer n_ext = 1 "the number of capacity of external wall";
    parameter Integer n_int = 0 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-46,108},{-26,128}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,108},{4,128}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-6,-36},{14,-56}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(fixed=
            true, start=Tw1))
      annotation (Placement(transformation(extent={{-68,-36},{-48,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-88,-10},{-68,10}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-52,-10},{-32,10}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-270,-168},{-230,-128}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-25,90},{-16,90}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-224,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-25,118},{-16,118}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{4,90},{4,-36}},          color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,-162},{42,
            -36},{4,-36}},           color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {4,-36}},                  color={191,0,0}));
    connect(intRad_zone, areRad.u)
      annotation (Line(points={{-244,118},{-48,118}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-144,82},
            {-144,90},{-48,90}}, color={0,0,127}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-68,0},{-58,0},{-58,-36}},   color={191,0,0}));
    connect(Ta.port,Rw2. port_a) annotation (Line(points={{-202,0},{-88,0}},
                           color={191,0,0}));
    connect(Rw1.port_a, Cw1.port)
      annotation (Line(points={{-52,0},{-58,0},{-58,-36}},   color={191,0,0}));
    connect(Rw1.port_b, Cz.port)
      annotation (Line(points={{-32,0},{4,0},{4,-36}},   color={191,0,0}));
    connect(preRad.port, Cw1.port) annotation (Line(points={{4,118},{22,118},{
            22,66},{-58,66},{-58,-36}}, color={191,0,0}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-250,-148},{-108,
            -148},{-108,-178},{-98,-178}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C2_E;

  model C3_E
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,74},{0,94}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-50,74},{-30,94}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-208,-10},{-188,10}})));
    parameter Integer n_ext = 2 "the number of capacity of external wall";
    parameter Integer n_int = 0 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w3=1 "Resistence of external wall";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w2=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-50,102},{-30,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,102},{0,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-4,-36},{16,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-76,-10},{-56,10}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(
          fixed=true, start=Tw2))
      annotation (Placement(transformation(extent={{-128,-26},{-108,-46}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-104,-10},{-84,10}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=r_w3/A_w)
      annotation (Placement(transformation(extent={{-142,-10},{-122,10}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(
          fixed=true, start=Tw1))
      annotation (Placement(transformation(extent={{-92,-28},{-72,-48}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-170},{-228,-130}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-29,84},{-20,84}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-210,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-29,112},{-20,112}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{0,84},{6,84},{6,-36}},   color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,
            -162},{42,-36},{6,-36}}, color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {6,-36}},                  color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-150,
            118},{-150,112},{-52,112}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,84},{-52,84}}, color={0,0,127}));
    connect(Rw2.port_b, Rw1.port_a)
      annotation (Line(points={{-84,0},{-76,0}}, color={191,0,0}));
    connect(Ta.port,Rw3. port_a) annotation (Line(points={{-188,0},{-142,0}},
                            color={191,0,0}));
    connect(Rw3.port_b,Rw2. port_a)
      annotation (Line(points={{-122,0},{-104,0}},   color={191,0,0}));
    connect(Cw2.port,Rw3. port_b) annotation (Line(points={{-118,-26},{-118,0},
            {-122,0}},           color={191,0,0}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-84,0},{-82,0},{-82,-28}}, color={191,0,0}));
    connect(Cz.port, Rw1.port_b)
      annotation (Line(points={{6,-36},{6,0},{-56,0}}, color={191,0,0}));
    connect(preRad.port, Cw1.port) annotation (Line(points={{0,112},{28,112},{
            28,58},{-82,58},{-82,-28}}, color={191,0,0}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-150},{-108,
            -150},{-108,-178},{-98,-178}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C3_E;

  model C4_E
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,74},{0,94}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-50,74},{-30,94}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-208,-10},{-188,10}})));
    parameter Integer n_ext = 3 "the number of capacity of external wall";
    parameter Integer n_int = 0 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw3 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w3=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w4=1 "Resistence of external wall";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w2=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w3=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-50,102},{-30,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,102},{0,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-98,-194},{-78,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-4,-36},{16,-56}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(
          fixed=true, start=Tw1))
      annotation (Placement(transformation(extent={{-58,-28},{-38,-48}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-76,-10},{-56,10}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-40,-10},{-20,10}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw3(C=c_w3*A_w, T(
          fixed=true, start=Tw3))
      annotation (Placement(transformation(extent={{-128,-26},{-108,-46}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=r_w3/A_w)
      annotation (Placement(transformation(extent={{-104,-10},{-84,10}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw4(R=r_w4/A_w)
      annotation (Placement(transformation(extent={{-142,-10},{-122,10}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(
          fixed=true, start=Tw2))
      annotation (Placement(transformation(extent={{-92,-28},{-72,-48}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-172},{-228,-132}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-29,84},{-20,84}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-210,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-29,112},{-20,112}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-77,-184}}, color={0,0,127}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{0,84},{6,84},{6,-36}},   color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,
            -162},{42,-36},{6,-36}}, color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {6,-36}},                  color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-150,
            118},{-150,112},{-52,112}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,84},{-52,84}}, color={0,0,127}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-56,0},{-48,0},{-48,-28}}, color={191,0,0}));
    connect(Rw1.port_a, Cw1.port)
      annotation (Line(points={{-40,0},{-48,0},{-48,-28}}, color={191,0,0}));
    connect(Rw1.port_b, Cz.port)
      annotation (Line(points={{-20,0},{6,0},{6,-36}}, color={191,0,0}));
    connect(Rw3.port_b, Rw2.port_a)
      annotation (Line(points={{-84,0},{-76,0}}, color={191,0,0}));
    connect(Ta.port,Rw4. port_a) annotation (Line(points={{-188,0},{-142,0}},
                            color={191,0,0}));
    connect(Rw4.port_b,Rw3. port_a)
      annotation (Line(points={{-122,0},{-104,0}},   color={191,0,0}));
    connect(Cw3.port,Rw4. port_b) annotation (Line(points={{-118,-26},{-118,0},
            {-122,0}},           color={191,0,0}));
    connect(Rw3.port_b,Cw2. port) annotation (Line(points={{-84,0},{-82,0},{-82,
            -28}},           color={191,0,0}));
    connect(preRad.port, Cw1.port) annotation (Line(points={{0,112},{32,112},{
            32,32},{-48,32},{-48,-28}}, color={191,0,0}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-152},{-108,
            -152},{-108,-178},{-100,-178}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-100,-190}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C4_E;

  model C8_D
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,256},{-10,276}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-60,256},{-40,276}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-230,-22},{-210,-2}})));
    parameter Integer n_ext = 3 "the number of capacity of external wall";
    parameter Integer n_roo = 3 "the number of capacity of roof";
    parameter Integer n_flo = 1 "the number of capacity of floor";
    parameter Modelica.SIunits.Area A_w = 6*2.7+6*2.7+8*2.7+8*2.7 - 12 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone or roof or floor";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tf2 = 293.15 "Temperature Tf2";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw3 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr2 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr3 = 293.15 "Starting temperature";

    parameter Units.HeatResistanceCoefficient h_ow=0.046 "Resistence of outdoor convective coefficient";
    parameter Units.HeatResistanceCoefficient h_iw=0.556 "Resistence of interior convective coefficient";
    parameter Units.HeatResistanceCoefficient h_of=0.192 "Resistence of outdoor convective coefficient";
    parameter Units.HeatResistanceCoefficient h_if=0.270 "Resistence of interior convective coefficient";
    parameter Units.HeatResistanceCoefficient h_or=0.046 "Resistence of outdoor convective coefficient";
    parameter Units.HeatResistanceCoefficient h_ir=0.588 "Resistence of interior convective coefficient";

    parameter Units.HeatResistanceCoefficient r_w1=0.064 "Resistence of external wall 1";
    parameter Units.HeatResistanceCoefficient r_w2=1.537 "Resistence of external wall 2";
    parameter Units.HeatResistanceCoefficient r_w3=0.196 "Resistence of external wall 3";
    parameter Units.HeatCapacityCoefficient c_w1=4293 "Capacity of external wall 1";
    parameter Units.HeatCapacityCoefficient c_w2=861 "Capacity of external wall 2";
    parameter Units.HeatCapacityCoefficient c_w3=140000 "Capacity of external wall 3";

    parameter Units.HeatResistanceCoefficient r_r1=0.136 "Resistence of roof 1";
    parameter Units.HeatResistanceCoefficient r_r2=2.794 "Resistence of roof 2";
    parameter Units.HeatResistanceCoefficient r_r3=0.063 "Resistence of roof 3";
    parameter Units.HeatCapacityCoefficient c_r1=9063 "Capacity of roof 1";
    parameter Units.HeatCapacityCoefficient c_r2=1126.9 "Capacity of roof 2";
    parameter Units.HeatCapacityCoefficient c_r3=7980 "Capacity of roof 3";

    parameter Units.HeatResistanceCoefficient r_f1=25.175 "Resistence of floor";
    parameter Units.HeatResistanceCoefficient r_f2=0.071 "Resistence of floor layer 2";
    parameter Units.HeatCapacityCoefficient c_f2=112000 "Capacity of floor layer 2";

    parameter Units.HeatCapacityCoefficient c_z=2.7*1.0156*1015 "Capacity of zone air (3030)";

    parameter Units.HeatResistanceCoefficient r_inf=1/2.7/0.5*3600/1.0156/1015 "Resistence of infiltration (2.16)";
    parameter Units.HeatResistanceCoefficient r_win=1/25.184*12 "Resistence of window (0.476)";

    parameter Real g=0.670 "Window g value: get from the database";
    parameter Real abs_roo = 0.6 "solar absorption for the roof";
    parameter Real abs_wal = 0.6 "solar absorption for the wall";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-276,-30},{-240,5}}),
          iconTransformation(extent={{-256,-29},{-240,5}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,251},{-240,277}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,287},{-240,313}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,317},{-240,343}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-60,284},{-40,304}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,284},{-10,304}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-198},{-14,-178}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-10,-46},{10,-66}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw3(C=c_w3*A_w, T(fixed=
            true, start=Tw3))
      annotation (Placement(transformation(extent={{-76,-40},{-56,-60}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=(r_w2 + r_w3)/
          A_w/2)
      annotation (Placement(transformation(extent={{-94,-22},{-74,-2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(fixed=
            true, start=Tw1))
      annotation (Placement(transformation(extent={{-146,-38},{-126,-58}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=(r_w1 + r_w2)/
          A_w/2)
      annotation (Placement(transformation(extent={{-126,-22},{-106,-2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w/2)
      annotation (Placement(transformation(extent={{-168,-22},{-148,-2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(fixed=
            true, start=Tw2))
      annotation (Placement(transformation(extent={{-108,-40},{-88,-60}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho1(R=h_ow/A_w)
      annotation (Placement(transformation(extent={{-200,-22},{-180,-2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi1(R=h_iw/A_w)
      annotation (Placement(transformation(extent={{-34,-22},{-14,-2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw4(R=r_w3/A_w/2)
      annotation (Placement(transformation(extent={{-60,-22},{-40,-2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr3(C=c_r3*A_z,
                  T(fixed=true, start=Tr3))
      annotation (Placement(transformation(extent={{-76,34},{-56,14}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr3(R=(r_r2 + r_r3)/
          A_z/2)
      annotation (Placement(transformation(extent={{-94,52},{-74,72}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr1(C=c_r1*A_z,
                  T(fixed=true, start=Tr1))
      annotation (Placement(transformation(extent={{-146,36},{-126,16}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr2(R=(r_r1 + r_r2)/
          A_z/2)
      annotation (Placement(transformation(extent={{-126,52},{-106,72}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr1(R=r_r1/A_z/2)
      annotation (Placement(transformation(extent={{-168,52},{-148,72}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr2(C=c_r2*A_z,
                  T(fixed=true, start=Tr2))
      annotation (Placement(transformation(extent={{-108,34},{-88,14}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho2(R=h_or/A_z)
      annotation (Placement(transformation(extent={{-200,52},{-180,72}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi2(R=h_ir/A_z)
      annotation (Placement(transformation(extent={{-34,52},{-14,72}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr4(R=r_r3/A_z/2)
      annotation (Placement(transformation(extent={{-60,52},{-40,72}})));
    Modelica.Blocks.Interfaces.RealInput Tflo_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-268,121},{-240,147}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi3(R=h_if/A_z)
      annotation (Placement(transformation(extent={{-56,124},{-36,144}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf1(R=r_f1/A_z/2)
      annotation (Placement(transformation(extent={{-174,124},{-154,144}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf2(R=(r_f1 + r_f2)/
          A_z/2)
      annotation (Placement(transformation(extent={{-132,124},{-112,144}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf3(R=r_f2/A_z/2)
      annotation (Placement(transformation(extent={{-94,124},{-74,144}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cf2(C=c_f2*A_z, T(
          fixed=true, start=Tf2))
      annotation (Placement(transformation(extent={{-116,108},{-96,88}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta1
      annotation (Placement(transformation(extent={{-230,124},{-210,144}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-132,178},{-112,198}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rwin(R=r_win/A_win)
      annotation (Placement(transformation(extent={{-132,206},{-112,226}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-194,190},{-174,210}})));
    Modelica.Blocks.Math.Gain solWin(k=g*A_win) "diret solar gain"
      annotation (Placement(transformation(extent={{-228,190},{-208,210}})));
    Modelica.Blocks.Interfaces.RealInput radwin_zone "Input signal connector"
      annotation (Placement(transformation(extent={{-282,180},{-242,220}})));
    Modelica.Blocks.Math.Add add_con(k1=-1)
      annotation (Placement(transformation(extent={{-84,-198},{-64,-178}})));
    Modelica.Blocks.Math.Add add_p
      annotation (Placement(transformation(extent={{-84,-170},{-64,-150}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-280,-208},{-240,-168}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-280,-180},{-240,-140}})));
    Modelica.Blocks.Interfaces.RealOutput P_zone
      "Connector of Real output signal"
      annotation (Placement(transformation(extent={{220,-106},{240,-86}})));
    Modelica.Blocks.Interfaces.RealOutput conCool_zone
      "Output signal connector"
      annotation (Placement(transformation(extent={{220,-142},{240,-122}})));
    Modelica.Blocks.Interfaces.RealOutput conHeat_zone
      "Output signal connector"
      annotation (Placement(transformation(extent={{220,-126},{240,-106}})));
    Modelica.Blocks.Math.Gain copcoo(k=1/3) "cooling cop"
      annotation (Placement(transformation(extent={{-122,-154},{-106,-138}})));
    Modelica.Blocks.Math.Gain heaeff(k=1/0.9) "heaeff"
      annotation (Placement(transformation(extent={{-122,-178},{-106,-162}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-274,80},{-242,112}}),
          iconTransformation(extent={{-274,80},{-242,112}})));
    Modelica.Blocks.Math.Gain solRoo(k=abs_roo*A_z)
                                                "diret solar gain"
      annotation (Placement(transformation(extent={{-230,86},{-210,106}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol1(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-186,86},{-166,106}})));
    Modelica.Blocks.Interfaces.RealInput radwal_zone "Input wall radiation"
    annotation (Placement(transformation(extent={{-272,-80},{-240,-48}}),
          iconTransformation(extent={{-274,80},{-242,112}})));
    Modelica.Blocks.Math.Gain solWal(k=abs_wal*A_w)
                                                "direct solar gain"
      annotation (Placement(transformation(extent={{-228,-74},{-208,-54}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol2(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-184,-74},{-164,-54}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho3(R=h_of/A_z)
      annotation (Placement(transformation(extent={{-202,124},{-182,144}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-39,266},{-30,266}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-258,-12.5},{-258,-12},{-232,-12}},
                                                   color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-39,294},{-30,294}}, color={0,0,127}));
    connect(Rw3.port_b, Cw3.port)
      annotation (Line(points={{-74,-12},{-66,-12},{-66,-40}},
                                                             color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{-10,266},{0,266},{0,-46}},
                                                         color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{78,-162},{78,
            -12},{0,-12},{0,-46}},   color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-188},{36,-188},{36,-12},
            {0,-12},{0,-46}},          color={191,0,0}));
    connect(Rw2.port_b, Rw3.port_a)
      annotation (Line(points={{-106,-12},{-94,-12}},
                                                   color={191,0,0}));
    connect(Rw1.port_b, Rw2.port_a)
      annotation (Line(points={{-148,-12},{-126,-12}},
                                                     color={191,0,0}));
    connect(Cw1.port, Rw1.port_b) annotation (Line(points={{-136,-38},{-136,-12},{
            -148,-12}},          color={191,0,0}));
    connect(Rw2.port_b, Cw2.port) annotation (Line(points={{-106,-12},{-100,-12},{
            -100,-40},{-98,-40}},
                             color={191,0,0}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-254,264},{-158,264},
            {-158,266},{-62,266}},
                                 color={0,0,127}));
    connect(Ta.port, Rho1.port_a)
      annotation (Line(points={{-210,-12},{-200,-12}},
                                                     color={191,0,0}));
    connect(Rho1.port_b, Rw1.port_a)
      annotation (Line(points={{-180,-12},{-168,-12}},
                                                     color={191,0,0}));
    connect(Rhi1.port_b, Cz.port)
      annotation (Line(points={{-14,-12},{0,-12},{0,-46}},
                                                        color={191,0,0}));
    connect(Rw3.port_b, Rw4.port_a)
      annotation (Line(points={{-74,-12},{-60,-12}},
                                                   color={191,0,0}));
    connect(Rw4.port_b, Rhi1.port_a)
      annotation (Line(points={{-40,-12},{-34,-12}},
                                                   color={191,0,0}));
    connect(Rr3.port_b,Cr3. port)
      annotation (Line(points={{-74,62},{-66,62},{-66,34}},  color={191,0,0}));
    connect(Rr2.port_b,Rr3. port_a)
      annotation (Line(points={{-106,62},{-94,62}},color={191,0,0}));
    connect(Rr1.port_b,Rr2. port_a)
      annotation (Line(points={{-148,62},{-126,62}}, color={191,0,0}));
    connect(Cr1.port,Rr1. port_b) annotation (Line(points={{-136,36},{-136,62},{-148,
            62}},                color={191,0,0}));
    connect(Rr2.port_b,Cr2. port) annotation (Line(points={{-106,62},{-100,62},{-100,
            34},{-98,34}},   color={191,0,0}));
    connect(Rho2.port_b,Rr1. port_a)
      annotation (Line(points={{-180,62},{-168,62}}, color={191,0,0}));
    connect(Rr3.port_b,Rr4. port_a)
      annotation (Line(points={{-74,62},{-60,62}}, color={191,0,0}));
    connect(Rr4.port_b,Rhi2. port_a)
      annotation (Line(points={{-40,62},{-34,62}}, color={191,0,0}));
    connect(Ta.port, Rho2.port_a) annotation (Line(points={{-210,-12},{-210,62},{-200,
            62}}, color={191,0,0}));
    connect(Rhi2.port_b, Cz.port)
      annotation (Line(points={{-14,62},{0,62},{0,-46}}, color={191,0,0}));
    connect(Tflo_zone, Ta1.T)
      annotation (Line(points={{-254,134},{-232,134}}, color={0,0,127}));
    connect(Rf1.port_b, Rf2.port_a)
      annotation (Line(points={{-154,134},{-132,134}}, color={191,0,0}));
    connect(Rf2.port_b, Rf3.port_a)
      annotation (Line(points={{-112,134},{-94,134}}, color={191,0,0}));
    connect(Rf2.port_b, Cf2.port) annotation (Line(points={{-112,134},{-106,134},{
            -106,108}}, color={191,0,0}));
    connect(Rf3.port_b, Rhi3.port_a)
      annotation (Line(points={{-74,134},{-56,134}}, color={191,0,0}));
    connect(Rhi3.port_b, Cz.port)
      annotation (Line(points={{-36,134},{0,134},{0,-46}}, color={191,0,0}));
    connect(preRad.port, Cf2.port) annotation (Line(points={{-10,294},{28,294},{28,
            172},{-106,172},{-106,108}}, color={191,0,0}));
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-132,188},{-142,188},{
            -142,78},{-210,78},{-210,-12}},
                         color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-112,188},{0,188},{0,-46}},color={191,0,0}));
    connect(Rwin.port_a, Ta.port) annotation (Line(points={{-132,216},{-142,216},{
            -142,78},{-210,78},{-210,-12}}, color={191,0,0}));
    connect(Rwin.port_b, Cz.port)
      annotation (Line(points={{-112,216},{0,216},{0,-46}}, color={191,0,0}));
    connect(preSol.port, Cf2.port) annotation (Line(points={{-174,200},{-160,
            200},{-160,240},{-106,240},{-106,108}}, color={191,0,0}));
    connect(radwin_zone, solWin.u)
      annotation (Line(points={{-262,200},{-230,200}}, color={0,0,127}));
    connect(solWin.y, preSol.Q_flow)
      annotation (Line(points={{-207,200},{-194,200}}, color={0,0,127}));
    connect(add_con.y, Hea.Q_flow) annotation (Line(points={{-63,-188},{-34,-188}},
                         color={0,0,127}));
    connect(conCoo_zone,add_con. u1) annotation (Line(points={{-260,-160},{-152,-160},
            {-152,-182},{-86,-182}},      color={0,0,127}));
    connect(conHea_zone,add_con. u2)
      annotation (Line(points={{-260,-188},{-174,-188},{-174,-194},{-86,-194}},
                                                        color={0,0,127}));
    connect(conHeat_zone,conHea_zone)  annotation (Line(points={{230,-116},{-182,-116},
            {-182,-188},{-260,-188}},            color={0,0,127}));
    connect(conCool_zone,conCoo_zone)  annotation (Line(points={{230,-132},{-206,-132},
            {-206,-160},{-260,-160}},            color={0,0,127}));
    connect(add_p.y,P_zone)  annotation (Line(points={{-63,-160},{148,-160},{148,-96},
            {230,-96}},            color={0,0,127}));
    connect(conCoo_zone, copcoo.u) annotation (Line(points={{-260,-160},{-152,-160},
            {-152,-146},{-123.6,-146}}, color={0,0,127}));
    connect(copcoo.y, add_p.u1) annotation (Line(points={{-105.2,-146},{-94,-146},
            {-94,-154},{-86,-154}}, color={0,0,127}));
    connect(conHea_zone,heaeff. u) annotation (Line(points={{-260,-188},{-130,-188},
            {-130,-170},{-123.6,-170}}, color={0,0,127}));
    connect(heaeff.y, add_p.u2) annotation (Line(points={{-105.2,-170},{-96,-170},
            {-96,-166},{-86,-166}}, color={0,0,127}));
    connect(solRoo.u, weaHGloHor)
      annotation (Line(points={{-232,96},{-258,96}}, color={0,0,127}));
    connect(solRoo.y, preSol1.Q_flow)
      annotation (Line(points={{-209,96},{-186,96}}, color={0,0,127}));
    connect(preSol1.port, Cr1.port)
      annotation (Line(points={{-166,96},{-136,96},{-136,36}}, color={191,0,0}));
    connect(Cf2.port, Cr3.port)
      annotation (Line(points={{-106,108},{-66,108},{-66,34}}, color={191,0,0}));
    connect(solWal.u, radwal_zone)
      annotation (Line(points={{-230,-64},{-256,-64}}, color={0,0,127}));
    connect(solWal.y, preSol2.Q_flow)
      annotation (Line(points={{-207,-64},{-184,-64}}, color={0,0,127}));
    connect(preSol2.port, Cw1.port) annotation (Line(points={{-164,-64},{-162,
            -64},{-162,-38},{-136,-38}}, color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-254,300},{-72,300},{
            -72,294},{-62,294}}, color={0,0,127}));
    connect(Ta1.port, Rho3.port_a)
      annotation (Line(points={{-210,134},{-202,134}}, color={191,0,0}));
    connect(Rho3.port_b, Rf1.port_a)
      annotation (Line(points={{-182,134},{-174,134}}, color={191,0,0}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,340}})),
                                        Icon(coordinateSystem(extent={{-240,-200},
              {220,340}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C8_D;

  model C6_G
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,74},{0,94}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-50,74},{-30,94}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-208,-10},{-188,10}})));
    parameter Integer n_ext = 3 "the number of capacity of external wall";
    parameter Integer n_int = 2 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti1 = 293.15 "Temperature Ti1";
    parameter Modelica.SIunits.Temperature Ti2 = 293.15 "Temperature Ti2";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw3 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w3=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w4=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_iw1=1 "Resistence of internal wall";
    parameter Units.HeatResistanceCoefficient r_iw2=1 "Resistence of internal wall layer 2";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w2=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w3=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_iw1=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_iw2=112000 "Capacity of internal wall layer 2";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-50,102},{-30,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,102},{0,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=c_iw1*A_i, T(fixed=
            true, start=Ti1))
      annotation (Placement(transformation(extent={{114,-40},{134,-60}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-4,-36},{16,-56}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(
          fixed=true, start=Tw1))
      annotation (Placement(transformation(extent={{-68,-36},{-48,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-86,-18},{-66,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-50,-18},{-30,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw2(R=r_iw2/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{40,-18},{60,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw3(C=c_w3*A_w, T(
          fixed=true, start=Tw3))
      annotation (Placement(transformation(extent={{-138,-34},{-118,-54}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=r_w3/A_w)
      annotation (Placement(transformation(extent={{-114,-18},{-94,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw4(R=r_w4/A_w)
      annotation (Placement(transformation(extent={{-152,-18},{-132,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(fixed=
            true, start=Tw2))
      annotation (Placement(transformation(extent={{-100,-36},{-80,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{94,-18},{114,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw2(C=c_iw2*A_i, T(fixed=
            true, start=Ti2))
      annotation (Placement(transformation(extent={{74,-40},{94,-60}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-174},{-228,-134}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-29,84},{-20,84}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-210,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-29,112},{-20,112}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-66,-8},{-58,-8},{-58,-36}}, color={191,0,0}));
    connect(Riw2.port_a, Cz.port)
      annotation (Line(points={{40,-8},{6,-8},{6,-36}}, color={191,0,0}));
    connect(Rw1.port_a, Cw1.port)
      annotation (Line(points={{-50,-8},{-58,-8},{-58,-36}}, color={191,0,0}));
    connect(Rw1.port_b, Cz.port)
      annotation (Line(points={{-30,-8},{6,-8},{6,-36}}, color={191,0,0}));
    connect(preRad.port, Ciw1.port)
      annotation (Line(points={{0,112},{124,112},{124,-40}}, color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{0,84},{6,84},{6,-36}},   color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,
            -162},{42,-36},{6,-36}}, color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {6,-36}},                  color={191,0,0}));
    connect(Rw3.port_b, Rw2.port_a)
      annotation (Line(points={{-94,-8},{-86,-8}}, color={191,0,0}));
    connect(Ta.port,Rw4. port_a) annotation (Line(points={{-188,0},{-170,0},{-170,
            -8},{-152,-8}}, color={191,0,0}));
    connect(Rw4.port_b,Rw3. port_a)
      annotation (Line(points={{-132,-8},{-114,-8}}, color={191,0,0}));
    connect(Cw3.port,Rw4. port_b) annotation (Line(points={{-128,-34},{-128,-8},
            {-132,-8}},          color={191,0,0}));
    connect(Rw3.port_b, Cw2.port) annotation (Line(points={{-94,-8},{-92,-8},{-92,
            -36},{-90,-36}}, color={191,0,0}));
    connect(Riw2.port_b, Riw1.port_a)
      annotation (Line(points={{60,-8},{94,-8}}, color={191,0,0}));
    connect(Riw1.port_b, Ciw1.port)
      annotation (Line(points={{114,-8},{124,-8},{124,-40}}, color={191,0,0}));
    connect(Ciw2.port, Riw2.port_b)
      annotation (Line(points={{84,-40},{84,-8},{60,-8}}, color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-150,
            118},{-150,112},{-52,112}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,84},{-52,84}}, color={0,0,127}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-154},{-108,
            -154},{-108,-178},{-98,-178}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C6_G;

  model C5_G
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,74},{0,94}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-50,74},{-30,94}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-208,-10},{-188,10}})));
    parameter Integer n_ext = 3 "the number of capacity of external wall";
    parameter Integer n_int = 1 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti1 = 293.15 "Temperature Ti1";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw3 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w3=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w4=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_iw1=1 "Resistence of internal wall";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w2=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w3=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_iw1=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-50,102},{-30,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,102},{0,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=c_iw1*A_i, T(fixed=
            true, start=Ti1))
      annotation (Placement(transformation(extent={{114,-40},{134,-60}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-4,-36},{16,-56}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(
          fixed=true, start=Tw1))
      annotation (Placement(transformation(extent={{-68,-36},{-48,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-86,-18},{-66,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-50,-18},{-30,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw3(C=c_w3*A_w, T(
          fixed=true, start=Tw3))
      annotation (Placement(transformation(extent={{-138,-34},{-118,-54}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=r_w3/A_w)
      annotation (Placement(transformation(extent={{-114,-18},{-94,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw4(R=r_w4/A_w)
      annotation (Placement(transformation(extent={{-152,-18},{-132,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(fixed=
            true, start=Tw2))
      annotation (Placement(transformation(extent={{-102,-36},{-82,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{94,-18},{114,2}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-172},{-228,-132}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-29,84},{-20,84}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-210,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-29,112},{-20,112}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-66,-8},{-58,-8},{-58,-36}}, color={191,0,0}));
    connect(Rw1.port_a, Cw1.port)
      annotation (Line(points={{-50,-8},{-58,-8},{-58,-36}}, color={191,0,0}));
    connect(Rw1.port_b, Cz.port)
      annotation (Line(points={{-30,-8},{6,-8},{6,-36}}, color={191,0,0}));
    connect(preRad.port, Ciw1.port)
      annotation (Line(points={{0,112},{124,112},{124,-40}}, color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{0,84},{6,84},{6,-36}},   color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,
            -162},{42,-36},{6,-36}}, color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {6,-36}},                  color={191,0,0}));
    connect(Rw3.port_b, Rw2.port_a)
      annotation (Line(points={{-94,-8},{-86,-8}}, color={191,0,0}));
    connect(Ta.port,Rw4. port_a) annotation (Line(points={{-188,0},{-170,0},{-170,
            -8},{-152,-8}}, color={191,0,0}));
    connect(Rw4.port_b,Rw3. port_a)
      annotation (Line(points={{-132,-8},{-114,-8}}, color={191,0,0}));
    connect(Cw3.port,Rw4. port_b) annotation (Line(points={{-128,-34},{-128,-8},
            {-132,-8}},          color={191,0,0}));
    connect(Rw3.port_b, Cw2.port) annotation (Line(points={{-94,-8},{-92,-8},{-92,
            -36}},           color={191,0,0}));
    connect(Riw1.port_b, Ciw1.port)
      annotation (Line(points={{114,-8},{124,-8},{124,-40}}, color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-150,
            118},{-150,112},{-52,112}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,84},{-52,84}}, color={0,0,127}));
    connect(Riw1.port_a, Cz.port)
      annotation (Line(points={{94,-8},{6,-8},{6,-36}}, color={191,0,0}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-152},{-108,
            -152},{-108,-178},{-98,-178}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C5_G;

  model C41_G
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,74},{0,94}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-50,74},{-30,94}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-208,-10},{-188,10}})));
    parameter Integer n_ext = 2 "the number of capacity of external wall";
    parameter Integer n_int = 1 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti1 = 293.15 "Temperature Ti1";
      parameter Modelica.SIunits.Temperature Ti2 = 293.15 "Temperature Ti2";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w3=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_iw1=1 "Resistence of internal wall";
    parameter Units.HeatResistanceCoefficient r_iw2=1 "Resistence of internal wall";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w2=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_iw1=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_iw2=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-50,102},{-30,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,102},{0,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=c_iw1*A_i, T(fixed=
            true, start=Ti1))
      annotation (Placement(transformation(extent={{114,-40},{134,-60}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-4,-36},{16,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-86,-18},{-66,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(
          fixed=true, start=Tw2))
      annotation (Placement(transformation(extent={{-138,-34},{-118,-54}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-114,-18},{-94,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=r_w3/A_w)
      annotation (Placement(transformation(extent={{-152,-18},{-132,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(
          fixed=true, start=Tw1))
      annotation (Placement(transformation(extent={{-102,-36},{-82,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{94,-18},{114,2}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-174},{-228,-134}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw2(R=r_iw2/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{44,-18},{64,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw2(C=c_iw2*A_i, T(
          fixed=true, start=Ti2))
      annotation (Placement(transformation(extent={{72,-42},{92,-62}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-29,84},{-20,84}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-210,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-29,112},{-20,112}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(preRad.port, Ciw1.port)
      annotation (Line(points={{0,112},{124,112},{124,-40}}, color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{0,84},{6,84},{6,-36}},   color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,
            -162},{42,-36},{6,-36}}, color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {6,-36}},                  color={191,0,0}));
    connect(Rw2.port_b, Rw1.port_a)
      annotation (Line(points={{-94,-8},{-86,-8}}, color={191,0,0}));
    connect(Ta.port,Rw3. port_a) annotation (Line(points={{-188,0},{-170,0},{-170,
            -8},{-152,-8}}, color={191,0,0}));
    connect(Rw3.port_b, Rw2.port_a)
      annotation (Line(points={{-132,-8},{-114,-8}}, color={191,0,0}));
    connect(Cw2.port,Rw3. port_b) annotation (Line(points={{-128,-34},{-128,-8},
            {-132,-8}},          color={191,0,0}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-94,-8},{-92,-8},{-92,-36}}, color={191,0,0}));
    connect(Riw1.port_b, Ciw1.port)
      annotation (Line(points={{114,-8},{124,-8},{124,-40}}, color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-150,
            118},{-150,112},{-52,112}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,84},{-52,84}}, color={0,0,127}));
    connect(Cz.port, Rw1.port_b)
      annotation (Line(points={{6,-36},{6,-8},{-66,-8}}, color={191,0,0}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-154},{-172,
            -154},{-172,-178},{-98,-178}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    connect(Riw1.port_a, Riw2.port_b)
      annotation (Line(points={{94,-8},{64,-8}}, color={191,0,0}));
    connect(Riw2.port_a, Cz.port)
      annotation (Line(points={{44,-8},{6,-8},{6,-36}}, color={191,0,0}));
    connect(Ciw2.port, Riw2.port_b)
      annotation (Line(points={{82,-42},{82,-8},{64,-8}}, color={191,0,0}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C41_G;

  model C4_G
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,74},{0,94}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-50,74},{-30,94}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-208,-10},{-188,10}})));
    parameter Integer n_ext = 2 "the number of capacity of external wall";
    parameter Integer n_int = 1 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti1 = 293.15 "Temperature Ti1";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w3=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_iw1=1 "Resistence of internal wall";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w2=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_iw1=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-50,102},{-30,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,102},{0,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=c_iw1*A_i, T(fixed=
            true, start=Ti1))
      annotation (Placement(transformation(extent={{114,-40},{134,-60}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-4,-36},{16,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-86,-18},{-66,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(
          fixed=true, start=Tw2))
      annotation (Placement(transformation(extent={{-138,-34},{-118,-54}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-114,-18},{-94,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=r_w3/A_w)
      annotation (Placement(transformation(extent={{-152,-18},{-132,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(
          fixed=true, start=Tw1))
      annotation (Placement(transformation(extent={{-102,-36},{-82,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{94,-18},{114,2}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-174},{-228,-134}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-29,84},{-20,84}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-210,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-29,112},{-20,112}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(preRad.port, Ciw1.port)
      annotation (Line(points={{0,112},{124,112},{124,-40}}, color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{0,84},{6,84},{6,-36}},   color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,
            -162},{42,-36},{6,-36}}, color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {6,-36}},                  color={191,0,0}));
    connect(Rw2.port_b, Rw1.port_a)
      annotation (Line(points={{-94,-8},{-86,-8}}, color={191,0,0}));
    connect(Ta.port,Rw3. port_a) annotation (Line(points={{-188,0},{-170,0},{-170,
            -8},{-152,-8}}, color={191,0,0}));
    connect(Rw3.port_b, Rw2.port_a)
      annotation (Line(points={{-132,-8},{-114,-8}}, color={191,0,0}));
    connect(Cw2.port,Rw3. port_b) annotation (Line(points={{-128,-34},{-128,-8},
            {-132,-8}},          color={191,0,0}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-94,-8},{-92,-8},{-92,-36}}, color={191,0,0}));
    connect(Riw1.port_b, Ciw1.port)
      annotation (Line(points={{114,-8},{124,-8},{124,-40}}, color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-150,
            118},{-150,112},{-52,112}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,84},{-52,84}}, color={0,0,127}));
    connect(Riw1.port_a, Cz.port)
      annotation (Line(points={{94,-8},{6,-8},{6,-36}}, color={191,0,0}));
    connect(Cz.port, Rw1.port_b)
      annotation (Line(points={{6,-36},{6,-8},{-66,-8}}, color={191,0,0}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-154},{-172,
            -154},{-172,-178},{-98,-178}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C4_G;

  model C31_G
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,80},{4,100}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-46,80},{-26,100}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-222,-10},{-202,10}})));
    parameter Integer n_ext = 1 "the number of capacity of external wall";
    parameter Integer n_int = 2 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti1 = 293.15 "Temperature Ti1";
    parameter Modelica.SIunits.Temperature Ti2 = 293.15 "Temperature Ti2";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_iw1=1 "Resistence of internal wall";
    parameter Units.HeatResistanceCoefficient r_iw2=1 "Resistence of internal wall layer 2";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_iw1=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_iw2=112000 "Capacity of internal wall layer 2";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-46,108},{-26,128}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,108},{4,128}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=c_iw1*A_i, T(fixed=
            true, start=Ti1))
      annotation (Placement(transformation(extent={{114,-40},{134,-60}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-6,-36},{14,-56}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(fixed=
            true, start=Tw1))
      annotation (Placement(transformation(extent={{-68,-36},{-48,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-86,-18},{-66,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-50,-18},{-30,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{88,-18},{108,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw2(C=c_iw2*A_i, T(
          fixed=true, start=Ti2))
      annotation (Placement(transformation(extent={{68,-40},{88,-60}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw2(R=r_iw2/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{38,-18},{58,2}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-172},{-228,-132}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-25,90},{-16,90}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-224,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-25,118},{-16,118}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-66,-8},{-58,-8},{-58,-36}}, color={191,0,0}));
    connect(Ta.port,Rw2. port_a) annotation (Line(points={{-202,0},{-146,0},{-146,
            -8},{-86,-8}}, color={191,0,0}));
    connect(Rw1.port_a, Cw1.port)
      annotation (Line(points={{-50,-8},{-58,-8},{-58,-36}}, color={191,0,0}));
    connect(Rw1.port_b, Cz.port)
      annotation (Line(points={{-30,-8},{4,-8},{4,-36}}, color={191,0,0}));
    connect(Riw1.port_b, Ciw1.port)
      annotation (Line(points={{108,-8},{124,-8},{124,-40}},color={191,0,0}));
    connect(preRad.port, Ciw1.port)
      annotation (Line(points={{4,118},{124,118},{124,-40}}, color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{4,90},{4,-36}},          color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,-162},{42,
            -36},{4,-36}},           color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {4,-36}},                  color={191,0,0}));
    connect(intRad_zone, areRad.u)
      annotation (Line(points={{-244,118},{-48,118}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-144,82},
            {-144,90},{-48,90}}, color={0,0,127}));
    connect(Riw1.port_a, Riw2.port_b)
      annotation (Line(points={{88,-8},{58,-8}}, color={191,0,0}));
    connect(Riw2.port_a, Cz.port)
      annotation (Line(points={{38,-8},{4,-8},{4,-36}}, color={191,0,0}));
    connect(Ciw2.port, Riw2.port_b)
      annotation (Line(points={{78,-40},{78,-8},{58,-8}}, color={191,0,0}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-152},{-108,
            -152},{-108,-178},{-98,-178}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C31_G;

  model C3_G
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,80},{4,100}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-46,80},{-26,100}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-222,-10},{-202,10}})));
    parameter Integer n_ext = 1 "the number of capacity of external wall";
    parameter Integer n_int = 1 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_iw1=1 "Resistence of internal wall";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_iw1=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-46,108},{-26,128}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,108},{4,128}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=c_iw1*A_i, T(fixed=
            true, start=Ti1))
      annotation (Placement(transformation(extent={{114,-40},{134,-60}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-6,-36},{14,-56}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(fixed=
            true, start=Tw1))
      annotation (Placement(transformation(extent={{-68,-36},{-48,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-86,-18},{-66,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-50,-18},{-30,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{62,-16},{82,4}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-174},{-228,-134}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-25,90},{-16,90}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-224,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-25,118},{-16,118}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-66,-8},{-58,-8},{-58,-36}}, color={191,0,0}));
    connect(Riw1.port_a, Cz.port)
      annotation (Line(points={{62,-6},{4,-6},{4,-36}}, color={191,0,0}));
    connect(Ta.port,Rw2. port_a) annotation (Line(points={{-202,0},{-146,0},{-146,
            -8},{-86,-8}}, color={191,0,0}));
    connect(Rw1.port_a, Cw1.port)
      annotation (Line(points={{-50,-8},{-58,-8},{-58,-36}}, color={191,0,0}));
    connect(Rw1.port_b, Cz.port)
      annotation (Line(points={{-30,-8},{4,-8},{4,-36}}, color={191,0,0}));
    connect(Riw1.port_b, Ciw1.port)
      annotation (Line(points={{82,-6},{124,-6},{124,-40}}, color={191,0,0}));
    connect(preRad.port, Ciw1.port)
      annotation (Line(points={{4,118},{124,118},{124,-40}}, color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{4,90},{4,-36}},          color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,-162},{42,
            -36},{4,-36}},           color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {4,-36}},                  color={191,0,0}));
    connect(intRad_zone, areRad.u)
      annotation (Line(points={{-244,118},{-48,118}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-144,82},
            {-144,90},{-48,90}}, color={0,0,127}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-154},{-108,
            -154},{-108,-178},{-98,-178}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C3_G;

  model C21_G
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,78},{4,98}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-46,78},{-26,98}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-222,-10},{-202,10}})));
    parameter Integer n_ext = 0 "the number of capacity of external wall";
    parameter Integer n_int = 1 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti2 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_iw1=1 "Resistence of internal wall";
    parameter Units.HeatCapacityCoefficient c_iw1=112000 "Capacity of internal wall";
    parameter Units.HeatResistanceCoefficient r_iw2=1 "Resistence of internal wall";
    parameter Units.HeatCapacityCoefficient c_iw2=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-46,106},{-26,126}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,106},{4,126}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-94,-194},{-74,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=c_iw1*A_i, T(fixed=
            true, start=Ti1))
      annotation (Placement(transformation(extent={{124,-40},{144,-60}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_w,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-6,-36},{14,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{98,-18},{118,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-110,-18},{-90,2}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-174},{-228,-134}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw2(C=c_iw2*A_i, T(
          fixed=true, start=Ti2))
      annotation (Placement(transformation(extent={{64,-40},{84,-60}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw2(R=r_iw2/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{42,-18},{62,2}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-25,88},{-16,88}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-224,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-25,116},{-16,116}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-73,-184}}, color={0,0,127}));
    connect(Riw1.port_b, Ciw1.port)
      annotation (Line(points={{118,-8},{134,-8},{134,-40}},color={191,0,0}));
    connect(preRad.port, Ciw1.port)
      annotation (Line(points={{4,116},{134,116},{134,-40}}, color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{4,88},{4,-36}},          color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,-162},
            {42,-36},{4,-36}},       color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{
            42,-36},{4,-36}},          color={191,0,0}));
    connect(Ta.port, Rw1.port_a) annotation (Line(points={{-202,0},{-148,0},{-148,
            -8},{-110,-8}}, color={191,0,0}));
    connect(Rw1.port_b, Cz.port)
      annotation (Line(points={{-90,-8},{4,-8},{4,-36}}, color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-148,
            118},{-148,116},{-48,116}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,88},{-48,88}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-96,-190}}, color={0,0,127}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-154},{-108,
            -154},{-108,-178},{-96,-178}}, color={0,0,127}));
    connect(Riw1.port_a, Riw2.port_b)
      annotation (Line(points={{98,-8},{62,-8}}, color={191,0,0}));
    connect(Riw2.port_a, Cz.port)
      annotation (Line(points={{42,-8},{4,-8},{4,-36}}, color={191,0,0}));
    connect(Ciw2.port, Riw2.port_b)
      annotation (Line(points={{74,-40},{74,-8},{62,-8}}, color={191,0,0}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C21_G;

  model C2_G
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,78},{4,98}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-46,78},{-26,98}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-222,-10},{-202,10}})));
    parameter Integer n_ext = 0 "the number of capacity of external wall";
    parameter Integer n_int = 1 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_iw1=1 "Resistence of internal wall";
    parameter Units.HeatCapacityCoefficient c_iw1=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-46,106},{-26,126}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-16,106},{4,126}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-94,-194},{-74,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=c_iw1*A_i, T(fixed=
            true, start=Ti1))
      annotation (Placement(transformation(extent={{124,-40},{144,-60}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_w,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-6,-36},{14,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{70,-18},{90,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-110,-18},{-90,2}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-174},{-228,-134}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-25,88},{-16,88}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-224,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-25,116},{-16,116}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-73,-184}}, color={0,0,127}));
    connect(Riw1.port_a, Cz.port)
      annotation (Line(points={{70,-8},{4,-8},{4,-36}}, color={191,0,0}));
    connect(Riw1.port_b, Ciw1.port)
      annotation (Line(points={{90,-8},{134,-8},{134,-40}}, color={191,0,0}));
    connect(preRad.port, Ciw1.port)
      annotation (Line(points={{4,116},{134,116},{134,-40}}, color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{4,88},{4,-36}},          color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,-162},
            {42,-36},{4,-36}},       color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{
            42,-36},{4,-36}},          color={191,0,0}));
    connect(Ta.port, Rw1.port_a) annotation (Line(points={{-202,0},{-148,0},{-148,
            -8},{-110,-8}}, color={191,0,0}));
    connect(Rw1.port_b, Cz.port)
      annotation (Line(points={{-90,-8},{4,-8},{4,-36}}, color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-148,
            118},{-148,116},{-48,116}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,88},{-48,88}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-96,-190}}, color={0,0,127}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-154},{-108,
            -154},{-108,-178},{-96,-178}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C2_G;

  model glo
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end glo;
model C21_G_glo
  extends C21_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C21_G_glo;

model C41_G_glo
  extends C41_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C41_G_glo;

model C4_E_glo
  extends C4_E;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C4_E_glo;

model C3_E_glo
  extends C3_E;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C3_E_glo;

model C2_E_glo
  extends C2_E;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C2_E_glo;

model C1_E_glo
  extends C1_E;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C1_E_glo;

model C31_G_glo
  extends C31_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C31_G_glo;

model C4_G_glo
  extends C4_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C4_G_glo;

model C5_G_glo
  extends C5_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C5_G_glo;

model C2_G_glo
  extends C2_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C2_G_glo;

model C3_G_glo
  extends C3_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C3_G_glo;

model C6_G_glo
  extends C6_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-138},{-202,
            -138},{-202,-104},{-112,-104},{-112,-102},{-78,-102}},
                                                        color={0,0,127}));
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
  end C6_G_glo;


  model adj
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-58,-172},{-38,-152}})));
    Modelica.Blocks.Math.Gain solWin(k=g) "diret solar gain"
      annotation (Placement(transformation(extent={{-126,-174},{-106,-154}})));
    Modelica.Blocks.Interfaces.RealInput u_rad2 "Input signal connector"
      annotation (Placement(transformation(extent={{-262,-150},{-222,-110}})));
    Modelica.Blocks.Interfaces.RealInput u_rad1 "Input signal connector"
      annotation (Placement(transformation(extent={{-264,-116},{-224,-76}})));
    Modelica.Blocks.Math.Gain solWin1(k=0.42) "diret solar gain"
      annotation (Placement(transformation(extent={{-126,-138},{-106,-118}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-82,-140},{-62,-120}})));
    Modelica.Blocks.Math.Add add1(k2=-1)
      annotation (Placement(transformation(extent={{-158,-138},{-138,-118}})));

    Modelica.Blocks.Math.Gain solWin2(k=abs) "diret solar gain"
      annotation (Placement(transformation(extent={{-152,-94},{-132,-74}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol1(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-110,-94},{-90,-74}})));
  equation
    connect(u_rad1, solWin.u) annotation (Line(points={{-244,-96},{-174,-96},{-174,
            -164},{-128,-164}}, color={0,0,127}));
    connect(solWin1.y, add.u1) annotation (Line(points={{-105,-128},{-104,
            -128},{-104,-124},{-84,-124}},
                               color={0,0,127}));
    connect(solWin.y, add.u2) annotation (Line(points={{-105,-164},{-105,-165},
            {-84,-165},{-84,-136}},
                               color={0,0,127}));
    connect(add.y, preSol.Q_flow) annotation (Line(points={{-61,-130},{-61,-149},{
            -58,-149},{-58,-162}}, color={0,0,127}));
    connect(solWin1.u, add1.y) annotation (Line(points={{-128,-128},{-137,
            -128}}, color={0,0,127}));
    connect(add1.u1, u_rad2) annotation (Line(points={{-160,-122},{-190,-122},{-190,
            -130},{-242,-130}}, color={0,0,127}));
    connect(add1.u2, u_rad1) annotation (Line(points={{-160,-134},{-194,-134},{-194,
            -96},{-244,-96}}, color={0,0,127}));
    connect(solWin2.u, u_rad2) annotation (Line(points={{-154,-84},{-172,-84},{-172,
            -130},{-242,-130}}, color={0,0,127}));
    connect(preSol1.Q_flow, solWin2.y)
      annotation (Line(points={{-110,-84},{-131,-84}}, color={0,0,127}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end adj;

  model glodir
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end glodir;
model C21_G_glodir
  extends C21_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C21_G_glodir;

model C41_G_glodir
  extends C41_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C41_G_glodir;

model C4_E_glodir
  extends C4_E;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C4_E_glodir;

model C3_E_glodir
  extends C3_E;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C3_E_glodir;

model C2_E_glodir
  extends C2_E;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C2_E_glodir;

model C1_E_glodir
  extends C1_E;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C1_E_glodir;

model C31_G_glodir
  extends C31_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C31_G_glodir;

model C4_G_glodir
  extends C4_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C4_G_glodir;

model C5_G_glodir
  extends C5_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C5_G_glodir;

model C2_G_glodir
  extends C2_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C2_G_glodir;

model C3_G_glodir
  extends C3_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C3_G_glodir;

model C6_G_glodir
  extends C6_G;
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input direct normal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-128},{-20,-108}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDirNor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{
            -48,-112},{-42,-112}},
                               color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{
            -50,-124},{-42,-124}},
                               color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},
            {-14,-118},{-19,-118}},
                               color={0,0,127}));
  end C6_G_glodir;


  model glodif
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDifHor
      "Input diffuse horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-126},{-20,-106}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDifHor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{-48,
            -110},{-42,-110}}, color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{-50,
            -122},{-42,-122}}, color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},{-14,
            -116},{-19,-116}}, color={0,0,127}));
  end glodif;

  model dirdif
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHDirNor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHDifHor
      "Input diffuse horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-126},{-20,-106}})));
  equation
    connect(weaHDirNor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHDifHor, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{-48,
            -110},{-42,-110}}, color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{-50,
            -122},{-42,-122}}, color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},{-14,
            -116},{-19,-116}}, color={0,0,127}));
  end dirdif;

  model glohor
    parameter Real abs=0.7 "absorb coefficient for the exteriors in exterior material (solar)";
    parameter Real g=0.7 "Window g value: get from the database";
    Modelica.Blocks.Math.Gain solWin(k=abs*A_win)
      annotation (Placement(transformation(extent={{-74,-112},{-54,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-8,-112},{12,-92}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-268,-124},{-228,-84}})));
    Modelica.Blocks.Interfaces.RealInput weaHHorIR
      "Input horizontal infrared irradiation"
      annotation (Placement(transformation(extent={{-268,-156},{-228,-116}})));
    Modelica.Blocks.Math.Gain solWin1(k=g*A_win)
      annotation (Placement(transformation(extent={{-76,-146},{-56,-126}})));
    Modelica.Blocks.Math.Add add
      annotation (Placement(transformation(extent={{-40,-126},{-20,-106}})));
  equation
    connect(weaHGloHor,solWin. u) annotation (Line(points={{-248,-104},{-112,-104},
            {-112,-102},{-76,-102}},                    color={0,0,127}));
    connect(weaHHorIR, solWin1.u)
      annotation (Line(points={{-248,-136},{-78,-136}}, color={0,0,127}));
    connect(solWin.y, add.u1) annotation (Line(points={{-53,-102},{-48,-102},{-48,
            -110},{-42,-110}}, color={0,0,127}));
    connect(solWin1.y, add.u2) annotation (Line(points={{-55,-136},{-50,-136},{-50,
            -122},{-42,-122}}, color={0,0,127}));
    connect(preSol.Q_flow, add.y) annotation (Line(points={{-8,-102},{-14,-102},{-14,
            -116},{-19,-116}}, color={0,0,127}));
  end glohor;

  model actrad

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end actrad;
model C21_G_actrad
  extends C21_G;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C21_G_actrad;

model C41_G_actrad
  extends C41_G;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C41_G_actrad;

model C4_E_actrad
  extends C4_E;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C4_E_actrad;

model C3_E_actrad
  extends C3_E;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C3_E_actrad;

model C2_E_actrad
  extends C2_E;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C2_E_actrad;

model C1_E_actrad
  extends C1_E;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C1_E_actrad;

model C31_G_actrad
  extends C31_G;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C31_G_actrad;

model C4_G_actrad
  extends C4_G;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C4_G_actrad;

model C5_G_actrad
  extends C5_G;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C5_G_actrad;

model C2_G_actrad
  extends C2_G;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C2_G_actrad;

model C3_G_actrad
  extends C3_G;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C3_G_actrad;

model C6_G_actrad
  extends C6_G;

    Modelica.Blocks.Math.Add3 solWin
      annotation (Placement(transformation(extent={{-76,-112},{-56,-92}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-14,-112},{6,-92}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo "sol_flo"
      annotation (Placement(transformation(extent={{-268,-158},{-228,-118}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal "sol_wal"
      annotation (Placement(transformation(extent={{-268,-120},{-228,-80}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo
      "Input global horizontal irradiation"
      annotation (Placement(transformation(extent={{-268,-84},{-228,-44}})));
  equation
    connect(solWin.y,preSol. Q_flow)
      annotation (Line(points={{-55,-102},{-14,-102}}, color={0,0,127}));
    connect(sol_roo, solWin.u1) annotation (Line(points={{-248,-64},{-84,-64},{
            -84,-94},{-78,-94}}, color={0,0,127}));
    connect(sol_wal, solWin.u2) annotation (Line(points={{-248,-100},{-84,-100},
            {-84,-102},{-78,-102}}, color={0,0,127}));
    connect(sol_flo, solWin.u3) annotation (Line(points={{-248,-138},{-120,-138},
            {-120,-120},{-84,-120},{-84,-110},{-78,-110}}, color={0,0,127}));
  end C6_G_actrad;


  model sinzon
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end sinzon;
model C21_G_actrad_sinzon
  extends C21_G_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C21_G_actrad_sinzon;

model C21_G_glodir_sinzon
  extends C21_G_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C21_G_glodir_sinzon;

model C21_G_glo_sinzon
  extends C21_G_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C21_G_glo_sinzon;

model C41_G_actrad_sinzon
  extends C41_G_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C41_G_actrad_sinzon;

model C41_G_glodir_sinzon
  extends C41_G_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C41_G_glodir_sinzon;

model C41_G_glo_sinzon
  extends C41_G_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C41_G_glo_sinzon;

model C4_E_actrad_sinzon
  extends C4_E_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C4_E_actrad_sinzon;

model C4_E_glodir_sinzon
  extends C4_E_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C4_E_glodir_sinzon;

model C4_E_glo_sinzon
  extends C4_E_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C4_E_glo_sinzon;

model C3_E_actrad_sinzon
  extends C3_E_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C3_E_actrad_sinzon;

model C3_E_glodir_sinzon
  extends C3_E_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C3_E_glodir_sinzon;

model C3_E_glo_sinzon
  extends C3_E_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C3_E_glo_sinzon;

model C2_E_actrad_sinzon
  extends C2_E_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C2_E_actrad_sinzon;

model C2_E_glodir_sinzon
  extends C2_E_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C2_E_glodir_sinzon;

model C2_E_glo_sinzon
  extends C2_E_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C2_E_glo_sinzon;

model C1_E_actrad_sinzon
  extends C1_E_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C1_E_actrad_sinzon;

model C1_E_glodir_sinzon
  extends C1_E_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C1_E_glodir_sinzon;

model C1_E_glo_sinzon
  extends C1_E_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C1_E_glo_sinzon;

model C31_G_actrad_sinzon
  extends C31_G_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C31_G_actrad_sinzon;

model C31_G_glodir_sinzon
  extends C31_G_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C31_G_glodir_sinzon;

model C31_G_glo_sinzon
  extends C31_G_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C31_G_glo_sinzon;

model C4_G_actrad_sinzon
  extends C4_G_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C4_G_actrad_sinzon;

model C4_G_glodir_sinzon
  extends C4_G_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C4_G_glodir_sinzon;

model C4_G_glo_sinzon
  extends C4_G_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C4_G_glo_sinzon;

model C5_G_actrad_sinzon
  extends C5_G_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C5_G_actrad_sinzon;

model C5_G_glodir_sinzon
  extends C5_G_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C5_G_glodir_sinzon;

model C5_G_glo_sinzon
  extends C5_G_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C5_G_glo_sinzon;

model C2_G_actrad_sinzon
  extends C2_G_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C2_G_actrad_sinzon;

model C2_G_glodir_sinzon
  extends C2_G_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C2_G_glodir_sinzon;

model C2_G_glo_sinzon
  extends C2_G_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C2_G_glo_sinzon;

model C3_G_actrad_sinzon
  extends C3_G_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C3_G_actrad_sinzon;

model C3_G_glodir_sinzon
  extends C3_G_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C3_G_glodir_sinzon;

model C3_G_glo_sinzon
  extends C3_G_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C3_G_glo_sinzon;

model C6_G_actrad_sinzon
  extends C6_G_actrad;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C6_G_actrad_sinzon;

model C6_G_glodir_sinzon
  extends C6_G_glodir;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C6_G_glodir_sinzon;

model C6_G_glo_sinzon
  extends C6_G_glo;
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{12,-102},{42,-102},{42,
            -94},{20,-94}},color={191,0,0}));
  end C6_G_glo_sinzon;


  model sinint
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end sinint;
model C21_G_actrad_sinint
  extends C21_G_actrad;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C21_G_actrad_sinint;

model C21_G_glodir_sinint
  extends C21_G_glodir;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C21_G_glodir_sinint;

model C21_G_glo_sinint
  extends C21_G_glo;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C21_G_glo_sinint;

model C41_G_actrad_sinint
  extends C41_G_actrad;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C41_G_actrad_sinint;

model C41_G_glodir_sinint
  extends C41_G_glodir;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C41_G_glodir_sinint;

model C41_G_glo_sinint
  extends C41_G_glo;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C41_G_glo_sinint;

model C31_G_actrad_sinint
  extends C31_G_actrad;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C31_G_actrad_sinint;

model C31_G_glodir_sinint
  extends C31_G_glodir;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C31_G_glodir_sinint;

model C31_G_glo_sinint
  extends C31_G_glo;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C31_G_glo_sinint;

model C4_G_actrad_sinint
  extends C4_G_actrad;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C4_G_actrad_sinint;

model C4_G_glodir_sinint
  extends C4_G_glodir;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C4_G_glodir_sinint;

model C4_G_glo_sinint
  extends C4_G_glo;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C4_G_glo_sinint;

model C5_G_actrad_sinint
  extends C5_G_actrad;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C5_G_actrad_sinint;

model C5_G_glodir_sinint
  extends C5_G_glodir;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C5_G_glodir_sinint;

model C5_G_glo_sinint
  extends C5_G_glo;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C5_G_glo_sinint;

model C2_G_actrad_sinint
  extends C2_G_actrad;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C2_G_actrad_sinint;

model C2_G_glodir_sinint
  extends C2_G_glodir;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C2_G_glodir_sinint;

model C2_G_glo_sinint
  extends C2_G_glo;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C2_G_glo_sinint;

model C3_G_actrad_sinint
  extends C3_G_actrad;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C3_G_actrad_sinint;

model C3_G_glodir_sinint
  extends C3_G_glodir;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C3_G_glodir_sinint;

model C3_G_glo_sinint
  extends C3_G_glo;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C3_G_glo_sinint;

model C6_G_actrad_sinint
  extends C6_G_actrad;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C6_G_actrad_sinint;

model C6_G_glodir_sinint
  extends C6_G_glodir;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C6_G_glodir_sinint;

model C6_G_glo_sinint
  extends C6_G_glo;
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{12,-102},{42,-102},{
            42,-40},{124,-40}},
                           color={191,0,0}));
  end C6_G_glo_sinint;


  model sinext
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end sinext;
model C41_G_actrad_sinext
  extends C41_G_actrad;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C41_G_actrad_sinext;

model C41_G_glodir_sinext
  extends C41_G_glodir;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C41_G_glodir_sinext;

model C41_G_glo_sinext
  extends C41_G_glo;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C41_G_glo_sinext;

model C4_E_actrad_sinext
  extends C4_E_actrad;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C4_E_actrad_sinext;

model C4_E_glodir_sinext
  extends C4_E_glodir;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C4_E_glodir_sinext;

model C4_E_glo_sinext
  extends C4_E_glo;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C4_E_glo_sinext;

model C3_E_actrad_sinext
  extends C3_E_actrad;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C3_E_actrad_sinext;

model C3_E_glodir_sinext
  extends C3_E_glodir;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C3_E_glodir_sinext;

model C3_E_glo_sinext
  extends C3_E_glo;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C3_E_glo_sinext;

model C2_E_actrad_sinext
  extends C2_E_actrad;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C2_E_actrad_sinext;

model C2_E_glodir_sinext
  extends C2_E_glodir;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C2_E_glodir_sinext;

model C2_E_glo_sinext
  extends C2_E_glo;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C2_E_glo_sinext;

model C31_G_actrad_sinext
  extends C31_G_actrad;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C31_G_actrad_sinext;

model C31_G_glodir_sinext
  extends C31_G_glodir;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C31_G_glodir_sinext;

model C31_G_glo_sinext
  extends C31_G_glo;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C31_G_glo_sinext;

model C4_G_actrad_sinext
  extends C4_G_actrad;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C4_G_actrad_sinext;

model C4_G_glodir_sinext
  extends C4_G_glodir;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C4_G_glodir_sinext;

model C4_G_glo_sinext
  extends C4_G_glo;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C4_G_glo_sinext;

model C5_G_actrad_sinext
  extends C5_G_actrad;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C5_G_actrad_sinext;

model C5_G_glodir_sinext
  extends C5_G_glodir;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C5_G_glodir_sinext;

model C5_G_glo_sinext
  extends C5_G_glo;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C5_G_glo_sinext;

model C3_G_actrad_sinext
  extends C3_G_actrad;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C3_G_actrad_sinext;

model C3_G_glodir_sinext
  extends C3_G_glodir;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C3_G_glodir_sinext;

model C3_G_glo_sinext
  extends C3_G_glo;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C3_G_glo_sinext;

model C6_G_actrad_sinext
  extends C6_G_actrad;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C6_G_actrad_sinext;

model C6_G_glodir_sinext
  extends C6_G_glodir;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C6_G_glodir_sinext;

model C6_G_glo_sinext
  extends C6_G_glo;
  equation
    connect(preSol.port, Cw1.port) annotation (Line(points={{12,-102},{12,-36},{-48,-36},{-48,-28}}, color={191,0,0}));
  end C6_G_glo_sinext;


  model duazon
  equation
    connect(preSol.port, Cz.port) annotation (Line(points={{-38,-162},{42,-162},
            {42,-36},{6,-36}},
                           color={191,0,0}));
    connect(preSol1.port, Cw1.port) annotation (Line(points={{-90,-84},{-84,-84},
            {-84,-70},{-142,-70},{-142,-32},{-124,-32},{-124,-36}}, color={191,
            0,0}));
  end duazon;

  model duaint
  equation
    connect(preSol.port, Ciw1.port) annotation (Line(points={{-38,-162},{42,-162},
            {42,-40},{124,-40}},
                           color={191,0,0}));
    connect(preSol1.port, Cw1.port) annotation (Line(points={{-90,-84},{-84,-84},
            {-84,-70},{-142,-70},{-142,-32},{-124,-32},{-124,-36}}, color={191,
            0,0}));
  end duaint;

  model duaflo
  equation
    connect(preSol.port, flo.port1) annotation (Line(points={{-38,-162},{42,-162},
            {42,-40},{124,-40}},
                           color={191,0,0}));
    connect(preSol1.port, Cw1.port) annotation (Line(points={{-90,-84},{-84,-84},
            {-84,-70},{-142,-70},{-142,-32},{-124,-32},{-124,-36}}, color={191,
            0,0}));
  end duaflo;

  model sininf
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end sininf;
model C21_G_actrad_sinint_ful_sininf
  extends C21_G_actrad_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C21_G_actrad_sinint_ful_sininf;

model C21_G_actrad_sinzon_ful_sininf
  extends C21_G_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C21_G_actrad_sinzon_ful_sininf;

model C21_G_glodir_sinint_ful_sininf
  extends C21_G_glodir_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C21_G_glodir_sinint_ful_sininf;

model C21_G_glodir_sinzon_ful_sininf
  extends C21_G_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C21_G_glodir_sinzon_ful_sininf;

model C21_G_glo_sinint_ful_sininf
  extends C21_G_glo_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C21_G_glo_sinint_ful_sininf;

model C21_G_glo_sinzon_ful_sininf
  extends C21_G_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C21_G_glo_sinzon_ful_sininf;

model C41_G_actrad_sinext_ful_sininf
  extends C41_G_actrad_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C41_G_actrad_sinext_ful_sininf;

model C41_G_actrad_sinint_ful_sininf
  extends C41_G_actrad_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C41_G_actrad_sinint_ful_sininf;

model C41_G_actrad_sinzon_ful_sininf
  extends C41_G_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C41_G_actrad_sinzon_ful_sininf;

model C41_G_glodir_sinext_ful_sininf
  extends C41_G_glodir_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C41_G_glodir_sinext_ful_sininf;

model C41_G_glodir_sinint_ful_sininf
  extends C41_G_glodir_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C41_G_glodir_sinint_ful_sininf;

model C41_G_glodir_sinzon_ful_sininf
  extends C41_G_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C41_G_glodir_sinzon_ful_sininf;

model C41_G_glo_sinext_ful_sininf
  extends C41_G_glo_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C41_G_glo_sinext_ful_sininf;

model C41_G_glo_sinint_ful_sininf
  extends C41_G_glo_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C41_G_glo_sinint_ful_sininf;

model C41_G_glo_sinzon_ful_sininf
  extends C41_G_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C41_G_glo_sinzon_ful_sininf;

model C4_E_actrad_sinext_ful_sininf
  extends C4_E_actrad_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_E_actrad_sinext_ful_sininf;

model C4_E_actrad_sinzon_ful_sininf
  extends C4_E_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_E_actrad_sinzon_ful_sininf;

model C4_E_glodir_sinext_ful_sininf
  extends C4_E_glodir_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_E_glodir_sinext_ful_sininf;

model C4_E_glodir_sinzon_ful_sininf
  extends C4_E_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_E_glodir_sinzon_ful_sininf;

model C4_E_glo_sinext_ful_sininf
  extends C4_E_glo_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_E_glo_sinext_ful_sininf;

model C4_E_glo_sinzon_ful_sininf
  extends C4_E_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_E_glo_sinzon_ful_sininf;

model C3_E_actrad_sinext_ful_sininf
  extends C3_E_actrad_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_E_actrad_sinext_ful_sininf;

model C3_E_actrad_sinzon_ful_sininf
  extends C3_E_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_E_actrad_sinzon_ful_sininf;

model C3_E_glodir_sinext_ful_sininf
  extends C3_E_glodir_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_E_glodir_sinext_ful_sininf;

model C3_E_glodir_sinzon_ful_sininf
  extends C3_E_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_E_glodir_sinzon_ful_sininf;

model C3_E_glo_sinext_ful_sininf
  extends C3_E_glo_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_E_glo_sinext_ful_sininf;

model C3_E_glo_sinzon_ful_sininf
  extends C3_E_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_E_glo_sinzon_ful_sininf;

model C2_E_actrad_sinext_ful_sininf
  extends C2_E_actrad_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_E_actrad_sinext_ful_sininf;

model C2_E_actrad_sinzon_ful_sininf
  extends C2_E_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_E_actrad_sinzon_ful_sininf;

model C2_E_glodir_sinext_ful_sininf
  extends C2_E_glodir_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_E_glodir_sinext_ful_sininf;

model C2_E_glodir_sinzon_ful_sininf
  extends C2_E_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_E_glodir_sinzon_ful_sininf;

model C2_E_glo_sinext_ful_sininf
  extends C2_E_glo_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_E_glo_sinext_ful_sininf;

model C2_E_glo_sinzon_ful_sininf
  extends C2_E_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_E_glo_sinzon_ful_sininf;

model C1_E_actrad_sinzon_ful_sininf
  extends C1_E_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C1_E_actrad_sinzon_ful_sininf;

model C1_E_glodir_sinzon_ful_sininf
  extends C1_E_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C1_E_glodir_sinzon_ful_sininf;

model C1_E_glo_sinzon_ful_sininf
  extends C1_E_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C1_E_glo_sinzon_ful_sininf;

model C31_G_actrad_sinext_ful_sininf
  extends C31_G_actrad_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C31_G_actrad_sinext_ful_sininf;

model C31_G_actrad_sinint_ful_sininf
  extends C31_G_actrad_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C31_G_actrad_sinint_ful_sininf;

model C31_G_actrad_sinzon_ful_sininf
  extends C31_G_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C31_G_actrad_sinzon_ful_sininf;

model C31_G_glodir_sinext_ful_sininf
  extends C31_G_glodir_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C31_G_glodir_sinext_ful_sininf;

model C31_G_glodir_sinint_ful_sininf
  extends C31_G_glodir_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C31_G_glodir_sinint_ful_sininf;

model C31_G_glodir_sinzon_ful_sininf
  extends C31_G_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C31_G_glodir_sinzon_ful_sininf;

model C31_G_glo_sinext_ful_sininf
  extends C31_G_glo_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C31_G_glo_sinext_ful_sininf;

model C31_G_glo_sinint_ful_sininf
  extends C31_G_glo_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C31_G_glo_sinint_ful_sininf;

model C31_G_glo_sinzon_ful_sininf
  extends C31_G_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C31_G_glo_sinzon_ful_sininf;

model C4_G_actrad_sinext_ful_sininf
  extends C4_G_actrad_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_G_actrad_sinext_ful_sininf;

model C4_G_actrad_sinint_ful_sininf
  extends C4_G_actrad_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_G_actrad_sinint_ful_sininf;

model C4_G_actrad_sinzon_ful_sininf
  extends C4_G_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_G_actrad_sinzon_ful_sininf;

model C4_G_glodir_sinext_ful_sininf
  extends C4_G_glodir_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_G_glodir_sinext_ful_sininf;

model C4_G_glodir_sinint_ful_sininf
  extends C4_G_glodir_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_G_glodir_sinint_ful_sininf;

model C4_G_glodir_sinzon_ful_sininf
  extends C4_G_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_G_glodir_sinzon_ful_sininf;

model C4_G_glo_sinext_ful_sininf
  extends C4_G_glo_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_G_glo_sinext_ful_sininf;

model C4_G_glo_sinint_ful_sininf
  extends C4_G_glo_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_G_glo_sinint_ful_sininf;

model C4_G_glo_sinzon_ful_sininf
  extends C4_G_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C4_G_glo_sinzon_ful_sininf;

model C5_G_actrad_sinext_ful_sininf
  extends C5_G_actrad_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C5_G_actrad_sinext_ful_sininf;

model C5_G_actrad_sinint_ful_sininf
  extends C5_G_actrad_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C5_G_actrad_sinint_ful_sininf;

model C5_G_actrad_sinzon_ful_sininf
  extends C5_G_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C5_G_actrad_sinzon_ful_sininf;

model C5_G_glodir_sinext_ful_sininf
  extends C5_G_glodir_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C5_G_glodir_sinext_ful_sininf;

model C5_G_glodir_sinint_ful_sininf
  extends C5_G_glodir_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C5_G_glodir_sinint_ful_sininf;

model C5_G_glodir_sinzon_ful_sininf
  extends C5_G_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C5_G_glodir_sinzon_ful_sininf;

model C5_G_glo_sinext_ful_sininf
  extends C5_G_glo_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C5_G_glo_sinext_ful_sininf;

model C5_G_glo_sinint_ful_sininf
  extends C5_G_glo_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C5_G_glo_sinint_ful_sininf;

model C5_G_glo_sinzon_ful_sininf
  extends C5_G_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C5_G_glo_sinzon_ful_sininf;

model C2_G_actrad_sinint_ful_sininf
  extends C2_G_actrad_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_G_actrad_sinint_ful_sininf;

model C2_G_actrad_sinzon_ful_sininf
  extends C2_G_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_G_actrad_sinzon_ful_sininf;

model C2_G_glodir_sinint_ful_sininf
  extends C2_G_glodir_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_G_glodir_sinint_ful_sininf;

model C2_G_glodir_sinzon_ful_sininf
  extends C2_G_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_G_glodir_sinzon_ful_sininf;

model C2_G_glo_sinint_ful_sininf
  extends C2_G_glo_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_G_glo_sinint_ful_sininf;

model C2_G_glo_sinzon_ful_sininf
  extends C2_G_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C2_G_glo_sinzon_ful_sininf;

model C3_G_actrad_sinext_ful_sininf
  extends C3_G_actrad_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_G_actrad_sinext_ful_sininf;

model C3_G_actrad_sinint_ful_sininf
  extends C3_G_actrad_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_G_actrad_sinint_ful_sininf;

model C3_G_actrad_sinzon_ful_sininf
  extends C3_G_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_G_actrad_sinzon_ful_sininf;

model C3_G_glodir_sinext_ful_sininf
  extends C3_G_glodir_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_G_glodir_sinext_ful_sininf;

model C3_G_glodir_sinint_ful_sininf
  extends C3_G_glodir_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_G_glodir_sinint_ful_sininf;

model C3_G_glodir_sinzon_ful_sininf
  extends C3_G_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_G_glodir_sinzon_ful_sininf;

model C3_G_glo_sinext_ful_sininf
  extends C3_G_glo_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_G_glo_sinext_ful_sininf;

model C3_G_glo_sinint_ful_sininf
  extends C3_G_glo_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_G_glo_sinint_ful_sininf;

model C3_G_glo_sinzon_ful_sininf
  extends C3_G_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C3_G_glo_sinzon_ful_sininf;

model C6_G_actrad_sinext_ful_sininf
  extends C6_G_actrad_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C6_G_actrad_sinext_ful_sininf;

model C6_G_actrad_sinint_ful_sininf
  extends C6_G_actrad_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C6_G_actrad_sinint_ful_sininf;

model C6_G_actrad_sinzon_ful_sininf
  extends C6_G_actrad_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C6_G_actrad_sinzon_ful_sininf;

model C6_G_glodir_sinext_ful_sininf
  extends C6_G_glodir_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C6_G_glodir_sinext_ful_sininf;

model C6_G_glodir_sinint_ful_sininf
  extends C6_G_glodir_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C6_G_glodir_sinint_ful_sininf;

model C6_G_glodir_sinzon_ful_sininf
  extends C6_G_glodir_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C6_G_glodir_sinzon_ful_sininf;

model C6_G_glo_sinext_ful_sininf
  extends C6_G_glo_sinext_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C6_G_glo_sinext_ful_sininf;

model C6_G_glo_sinint_ful_sininf
  extends C6_G_glo_sinint_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C6_G_glo_sinint_ful_sininf;

model C6_G_glo_sinzon_ful_sininf
  extends C6_G_glo_sinzon_ful;
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-90,36},{-70,56}})));
  equation
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-90,46},{-170,46},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{-70,46},{6,46},{6,-36}},   color={191,0,0}));
  end C6_G_glo_sinzon_ful_sininf;


  model duainf
    parameter Units.HeatResistanceCoefficient r_inf=0.65 "Resistence of infiltration: Q=cm*deltaT";
    parameter Units.HeatResistanceCoefficient r_mev=1/((1000*0.492)) "Resistence of mechanical ventilation: Q=cm*deltaT  (whether I need it)";
    BaseClass.ThermalResistor                                Rinf(R=r_inf/A_z,
        R1=r_mev/A_z)
      annotation (Placement(transformation(extent={{-74,30},{-54,50}})));
    Modelica.Blocks.Interfaces.RealInput occ_zone
      annotation (Placement(transformation(extent={{-280,42},{-240,82}})));
  equation
    connect(Rinf.port_b,Cz. port)
      annotation (Line(points={{-54,40},{6,40},{6,-36}},   color={191,0,0}));
    connect(Rinf.port_a,Ta. port) annotation (Line(points={{-74,40},{-170,40},{-170,
            0},{-188,0}},color={191,0,0}));
    connect(occ_zone, Rinf.u) annotation (Line(points={{-260,62},{-160,62},{
            -160,45.4},{-74.6,45.4}},
                           color={0,0,127}));
  end duainf;

  model noinf

  end noinf;
model C21_G_actrad_sinint_ful_noinf
  extends C21_G_actrad_sinint_ful;

  end C21_G_actrad_sinint_ful_noinf;

model C21_G_actrad_sinzon_ful_noinf
  extends C21_G_actrad_sinzon_ful;

  end C21_G_actrad_sinzon_ful_noinf;

model C21_G_glodir_sinint_ful_noinf
  extends C21_G_glodir_sinint_ful;

  end C21_G_glodir_sinint_ful_noinf;

model C21_G_glodir_sinzon_ful_noinf
  extends C21_G_glodir_sinzon_ful;

  end C21_G_glodir_sinzon_ful_noinf;

model C21_G_glo_sinint_ful_noinf
  extends C21_G_glo_sinint_ful;

  end C21_G_glo_sinint_ful_noinf;

model C21_G_glo_sinzon_ful_noinf
  extends C21_G_glo_sinzon_ful;

  end C21_G_glo_sinzon_ful_noinf;

model C41_G_actrad_sinext_ful_noinf
  extends C41_G_actrad_sinext_ful;

  end C41_G_actrad_sinext_ful_noinf;

model C41_G_actrad_sinint_ful_noinf
  extends C41_G_actrad_sinint_ful;

  end C41_G_actrad_sinint_ful_noinf;

model C41_G_actrad_sinzon_ful_noinf
  extends C41_G_actrad_sinzon_ful;

  end C41_G_actrad_sinzon_ful_noinf;

model C41_G_glodir_sinext_ful_noinf
  extends C41_G_glodir_sinext_ful;

  end C41_G_glodir_sinext_ful_noinf;

model C41_G_glodir_sinint_ful_noinf
  extends C41_G_glodir_sinint_ful;

  end C41_G_glodir_sinint_ful_noinf;

model C41_G_glodir_sinzon_ful_noinf
  extends C41_G_glodir_sinzon_ful;

  end C41_G_glodir_sinzon_ful_noinf;

model C41_G_glo_sinext_ful_noinf
  extends C41_G_glo_sinext_ful;

  end C41_G_glo_sinext_ful_noinf;

model C41_G_glo_sinint_ful_noinf
  extends C41_G_glo_sinint_ful;

  end C41_G_glo_sinint_ful_noinf;

model C41_G_glo_sinzon_ful_noinf
  extends C41_G_glo_sinzon_ful;

  end C41_G_glo_sinzon_ful_noinf;

model C4_E_actrad_sinext_ful_noinf
  extends C4_E_actrad_sinext_ful;

  end C4_E_actrad_sinext_ful_noinf;

model C4_E_actrad_sinzon_ful_noinf
  extends C4_E_actrad_sinzon_ful;

  end C4_E_actrad_sinzon_ful_noinf;

model C4_E_glodir_sinext_ful_noinf
  extends C4_E_glodir_sinext_ful;

  end C4_E_glodir_sinext_ful_noinf;

model C4_E_glodir_sinzon_ful_noinf
  extends C4_E_glodir_sinzon_ful;

  end C4_E_glodir_sinzon_ful_noinf;

model C4_E_glo_sinext_ful_noinf
  extends C4_E_glo_sinext_ful;

  end C4_E_glo_sinext_ful_noinf;

model C4_E_glo_sinzon_ful_noinf
  extends C4_E_glo_sinzon_ful;

  end C4_E_glo_sinzon_ful_noinf;

model C3_E_actrad_sinext_ful_noinf
  extends C3_E_actrad_sinext_ful;

  end C3_E_actrad_sinext_ful_noinf;

model C3_E_actrad_sinzon_ful_noinf
  extends C3_E_actrad_sinzon_ful;

  end C3_E_actrad_sinzon_ful_noinf;

model C3_E_glodir_sinext_ful_noinf
  extends C3_E_glodir_sinext_ful;

  end C3_E_glodir_sinext_ful_noinf;

model C3_E_glodir_sinzon_ful_noinf
  extends C3_E_glodir_sinzon_ful;

  end C3_E_glodir_sinzon_ful_noinf;

model C3_E_glo_sinext_ful_noinf
  extends C3_E_glo_sinext_ful;

  end C3_E_glo_sinext_ful_noinf;

model C3_E_glo_sinzon_ful_noinf
  extends C3_E_glo_sinzon_ful;

  end C3_E_glo_sinzon_ful_noinf;

model C2_E_actrad_sinext_ful_noinf
  extends C2_E_actrad_sinext_ful;

  end C2_E_actrad_sinext_ful_noinf;

model C2_E_actrad_sinzon_ful_noinf
  extends C2_E_actrad_sinzon_ful;

  end C2_E_actrad_sinzon_ful_noinf;

model C2_E_glodir_sinext_ful_noinf
  extends C2_E_glodir_sinext_ful;

  end C2_E_glodir_sinext_ful_noinf;

model C2_E_glodir_sinzon_ful_noinf
  extends C2_E_glodir_sinzon_ful;

  end C2_E_glodir_sinzon_ful_noinf;

model C2_E_glo_sinext_ful_noinf
  extends C2_E_glo_sinext_ful;

  end C2_E_glo_sinext_ful_noinf;

model C2_E_glo_sinzon_ful_noinf
  extends C2_E_glo_sinzon_ful;

  end C2_E_glo_sinzon_ful_noinf;

model C1_E_actrad_sinzon_ful_noinf
  extends C1_E_actrad_sinzon_ful;

  end C1_E_actrad_sinzon_ful_noinf;

model C1_E_glodir_sinzon_ful_noinf
  extends C1_E_glodir_sinzon_ful;

  end C1_E_glodir_sinzon_ful_noinf;

model C1_E_glo_sinzon_ful_noinf
  extends C1_E_glo_sinzon_ful;

  end C1_E_glo_sinzon_ful_noinf;

model C31_G_actrad_sinext_ful_noinf
  extends C31_G_actrad_sinext_ful;

  end C31_G_actrad_sinext_ful_noinf;

model C31_G_actrad_sinint_ful_noinf
  extends C31_G_actrad_sinint_ful;

  end C31_G_actrad_sinint_ful_noinf;

model C31_G_actrad_sinzon_ful_noinf
  extends C31_G_actrad_sinzon_ful;

  end C31_G_actrad_sinzon_ful_noinf;

model C31_G_glodir_sinext_ful_noinf
  extends C31_G_glodir_sinext_ful;

  end C31_G_glodir_sinext_ful_noinf;

model C31_G_glodir_sinint_ful_noinf
  extends C31_G_glodir_sinint_ful;

  end C31_G_glodir_sinint_ful_noinf;

model C31_G_glodir_sinzon_ful_noinf
  extends C31_G_glodir_sinzon_ful;

  end C31_G_glodir_sinzon_ful_noinf;

model C31_G_glo_sinext_ful_noinf
  extends C31_G_glo_sinext_ful;

  end C31_G_glo_sinext_ful_noinf;

model C31_G_glo_sinint_ful_noinf
  extends C31_G_glo_sinint_ful;

  end C31_G_glo_sinint_ful_noinf;

model C31_G_glo_sinzon_ful_noinf
  extends C31_G_glo_sinzon_ful;

  end C31_G_glo_sinzon_ful_noinf;

model C4_G_actrad_sinext_ful_noinf
  extends C4_G_actrad_sinext_ful;

  end C4_G_actrad_sinext_ful_noinf;

model C4_G_actrad_sinint_ful_noinf
  extends C4_G_actrad_sinint_ful;

  end C4_G_actrad_sinint_ful_noinf;

model C4_G_actrad_sinzon_ful_noinf
  extends C4_G_actrad_sinzon_ful;

  end C4_G_actrad_sinzon_ful_noinf;

model C4_G_glodir_sinext_ful_noinf
  extends C4_G_glodir_sinext_ful;

  end C4_G_glodir_sinext_ful_noinf;

model C4_G_glodir_sinint_ful_noinf
  extends C4_G_glodir_sinint_ful;

  end C4_G_glodir_sinint_ful_noinf;

model C4_G_glodir_sinzon_ful_noinf
  extends C4_G_glodir_sinzon_ful;

  end C4_G_glodir_sinzon_ful_noinf;

model C4_G_glo_sinext_ful_noinf
  extends C4_G_glo_sinext_ful;

  end C4_G_glo_sinext_ful_noinf;

model C4_G_glo_sinint_ful_noinf
  extends C4_G_glo_sinint_ful;

  end C4_G_glo_sinint_ful_noinf;

model C4_G_glo_sinzon_ful_noinf
  extends C4_G_glo_sinzon_ful;

  end C4_G_glo_sinzon_ful_noinf;

model C5_G_actrad_sinext_ful_noinf
  extends C5_G_actrad_sinext_ful;

  end C5_G_actrad_sinext_ful_noinf;

model C5_G_actrad_sinint_ful_noinf
  extends C5_G_actrad_sinint_ful;

  end C5_G_actrad_sinint_ful_noinf;

model C5_G_actrad_sinzon_ful_noinf
  extends C5_G_actrad_sinzon_ful;

  end C5_G_actrad_sinzon_ful_noinf;

model C5_G_glodir_sinext_ful_noinf
  extends C5_G_glodir_sinext_ful;

  end C5_G_glodir_sinext_ful_noinf;

model C5_G_glodir_sinint_ful_noinf
  extends C5_G_glodir_sinint_ful;

  end C5_G_glodir_sinint_ful_noinf;

model C5_G_glodir_sinzon_ful_noinf
  extends C5_G_glodir_sinzon_ful;

  end C5_G_glodir_sinzon_ful_noinf;

model C5_G_glo_sinext_ful_noinf
  extends C5_G_glo_sinext_ful;

  end C5_G_glo_sinext_ful_noinf;

model C5_G_glo_sinint_ful_noinf
  extends C5_G_glo_sinint_ful;

  end C5_G_glo_sinint_ful_noinf;

model C5_G_glo_sinzon_ful_noinf
  extends C5_G_glo_sinzon_ful;

  end C5_G_glo_sinzon_ful_noinf;

model C2_G_actrad_sinint_ful_noinf
  extends C2_G_actrad_sinint_ful;

  end C2_G_actrad_sinint_ful_noinf;

model C2_G_actrad_sinzon_ful_noinf
  extends C2_G_actrad_sinzon_ful;

  end C2_G_actrad_sinzon_ful_noinf;

model C2_G_glodir_sinint_ful_noinf
  extends C2_G_glodir_sinint_ful;

  end C2_G_glodir_sinint_ful_noinf;

model C2_G_glodir_sinzon_ful_noinf
  extends C2_G_glodir_sinzon_ful;

  end C2_G_glodir_sinzon_ful_noinf;

model C2_G_glo_sinint_ful_noinf
  extends C2_G_glo_sinint_ful;

  end C2_G_glo_sinint_ful_noinf;

model C2_G_glo_sinzon_ful_noinf
  extends C2_G_glo_sinzon_ful;

  end C2_G_glo_sinzon_ful_noinf;

model C3_G_actrad_sinext_ful_noinf
  extends C3_G_actrad_sinext_ful;

  end C3_G_actrad_sinext_ful_noinf;

model C3_G_actrad_sinint_ful_noinf
  extends C3_G_actrad_sinint_ful;

  end C3_G_actrad_sinint_ful_noinf;

model C3_G_actrad_sinzon_ful_noinf
  extends C3_G_actrad_sinzon_ful;

  end C3_G_actrad_sinzon_ful_noinf;

model C3_G_glodir_sinext_ful_noinf
  extends C3_G_glodir_sinext_ful;

  end C3_G_glodir_sinext_ful_noinf;

model C3_G_glodir_sinint_ful_noinf
  extends C3_G_glodir_sinint_ful;

  end C3_G_glodir_sinint_ful_noinf;

model C3_G_glodir_sinzon_ful_noinf
  extends C3_G_glodir_sinzon_ful;

  end C3_G_glodir_sinzon_ful_noinf;

model C3_G_glo_sinext_ful_noinf
  extends C3_G_glo_sinext_ful;

  end C3_G_glo_sinext_ful_noinf;

model C3_G_glo_sinint_ful_noinf
  extends C3_G_glo_sinint_ful;

  end C3_G_glo_sinint_ful_noinf;

model C3_G_glo_sinzon_ful_noinf
  extends C3_G_glo_sinzon_ful;

  end C3_G_glo_sinzon_ful_noinf;

model C6_G_actrad_sinext_ful_noinf
  extends C6_G_actrad_sinext_ful;

  end C6_G_actrad_sinext_ful_noinf;

model C6_G_actrad_sinint_ful_noinf
  extends C6_G_actrad_sinint_ful;

  end C6_G_actrad_sinint_ful_noinf;

model C6_G_actrad_sinzon_ful_noinf
  extends C6_G_actrad_sinzon_ful;

  end C6_G_actrad_sinzon_ful_noinf;

model C6_G_glodir_sinext_ful_noinf
  extends C6_G_glodir_sinext_ful;

  end C6_G_glodir_sinext_ful_noinf;

model C6_G_glodir_sinint_ful_noinf
  extends C6_G_glodir_sinint_ful;

  end C6_G_glodir_sinint_ful_noinf;

model C6_G_glodir_sinzon_ful_noinf
  extends C6_G_glodir_sinzon_ful;

  end C6_G_glodir_sinzon_ful_noinf;

model C6_G_glo_sinext_ful_noinf
  extends C6_G_glo_sinext_ful;

  end C6_G_glo_sinext_ful_noinf;

model C6_G_glo_sinint_ful_noinf
  extends C6_G_glo_sinint_ful;

  end C6_G_glo_sinint_ful_noinf;

model C6_G_glo_sinzon_ful_noinf
  extends C6_G_glo_sinzon_ful;

  end C6_G_glo_sinzon_ful_noinf;


  model ful

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end ful;
model C21_G_actrad_sinint_ful
  extends C21_G_actrad_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C21_G_actrad_sinint_ful;

model C21_G_actrad_sinzon_ful
  extends C21_G_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C21_G_actrad_sinzon_ful;

model C21_G_glodir_sinint_ful
  extends C21_G_glodir_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C21_G_glodir_sinint_ful;

model C21_G_glodir_sinzon_ful
  extends C21_G_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C21_G_glodir_sinzon_ful;

model C21_G_glo_sinint_ful
  extends C21_G_glo_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C21_G_glo_sinint_ful;

model C21_G_glo_sinzon_ful
  extends C21_G_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C21_G_glo_sinzon_ful;

model C41_G_actrad_sinext_ful
  extends C41_G_actrad_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C41_G_actrad_sinext_ful;

model C41_G_actrad_sinint_ful
  extends C41_G_actrad_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C41_G_actrad_sinint_ful;

model C41_G_actrad_sinzon_ful
  extends C41_G_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C41_G_actrad_sinzon_ful;

model C41_G_glodir_sinext_ful
  extends C41_G_glodir_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C41_G_glodir_sinext_ful;

model C41_G_glodir_sinint_ful
  extends C41_G_glodir_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C41_G_glodir_sinint_ful;

model C41_G_glodir_sinzon_ful
  extends C41_G_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C41_G_glodir_sinzon_ful;

model C41_G_glo_sinext_ful
  extends C41_G_glo_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C41_G_glo_sinext_ful;

model C41_G_glo_sinint_ful
  extends C41_G_glo_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C41_G_glo_sinint_ful;

model C41_G_glo_sinzon_ful
  extends C41_G_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C41_G_glo_sinzon_ful;

model C4_E_actrad_sinext_ful
  extends C4_E_actrad_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_E_actrad_sinext_ful;

model C4_E_actrad_sinzon_ful
  extends C4_E_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_E_actrad_sinzon_ful;

model C4_E_glodir_sinext_ful
  extends C4_E_glodir_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_E_glodir_sinext_ful;

model C4_E_glodir_sinzon_ful
  extends C4_E_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_E_glodir_sinzon_ful;

model C4_E_glo_sinext_ful
  extends C4_E_glo_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_E_glo_sinext_ful;

model C4_E_glo_sinzon_ful
  extends C4_E_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_E_glo_sinzon_ful;

model C3_E_actrad_sinext_ful
  extends C3_E_actrad_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_E_actrad_sinext_ful;

model C3_E_actrad_sinzon_ful
  extends C3_E_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_E_actrad_sinzon_ful;

model C3_E_glodir_sinext_ful
  extends C3_E_glodir_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_E_glodir_sinext_ful;

model C3_E_glodir_sinzon_ful
  extends C3_E_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_E_glodir_sinzon_ful;

model C3_E_glo_sinext_ful
  extends C3_E_glo_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_E_glo_sinext_ful;

model C3_E_glo_sinzon_ful
  extends C3_E_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_E_glo_sinzon_ful;

model C2_E_actrad_sinext_ful
  extends C2_E_actrad_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_E_actrad_sinext_ful;

model C2_E_actrad_sinzon_ful
  extends C2_E_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_E_actrad_sinzon_ful;

model C2_E_glodir_sinext_ful
  extends C2_E_glodir_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_E_glodir_sinext_ful;

model C2_E_glodir_sinzon_ful
  extends C2_E_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_E_glodir_sinzon_ful;

model C2_E_glo_sinext_ful
  extends C2_E_glo_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_E_glo_sinext_ful;

model C2_E_glo_sinzon_ful
  extends C2_E_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_E_glo_sinzon_ful;

model C1_E_actrad_sinzon_ful
  extends C1_E_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C1_E_actrad_sinzon_ful;

model C1_E_glodir_sinzon_ful
  extends C1_E_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C1_E_glodir_sinzon_ful;

model C1_E_glo_sinzon_ful
  extends C1_E_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C1_E_glo_sinzon_ful;

model C31_G_actrad_sinext_ful
  extends C31_G_actrad_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C31_G_actrad_sinext_ful;

model C31_G_actrad_sinint_ful
  extends C31_G_actrad_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C31_G_actrad_sinint_ful;

model C31_G_actrad_sinzon_ful
  extends C31_G_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C31_G_actrad_sinzon_ful;

model C31_G_glodir_sinext_ful
  extends C31_G_glodir_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C31_G_glodir_sinext_ful;

model C31_G_glodir_sinint_ful
  extends C31_G_glodir_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C31_G_glodir_sinint_ful;

model C31_G_glodir_sinzon_ful
  extends C31_G_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C31_G_glodir_sinzon_ful;

model C31_G_glo_sinext_ful
  extends C31_G_glo_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C31_G_glo_sinext_ful;

model C31_G_glo_sinint_ful
  extends C31_G_glo_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C31_G_glo_sinint_ful;

model C31_G_glo_sinzon_ful
  extends C31_G_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C31_G_glo_sinzon_ful;

model C4_G_actrad_sinext_ful
  extends C4_G_actrad_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_G_actrad_sinext_ful;

model C4_G_actrad_sinint_ful
  extends C4_G_actrad_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_G_actrad_sinint_ful;

model C4_G_actrad_sinzon_ful
  extends C4_G_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_G_actrad_sinzon_ful;

model C4_G_glodir_sinext_ful
  extends C4_G_glodir_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_G_glodir_sinext_ful;

model C4_G_glodir_sinint_ful
  extends C4_G_glodir_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_G_glodir_sinint_ful;

model C4_G_glodir_sinzon_ful
  extends C4_G_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_G_glodir_sinzon_ful;

model C4_G_glo_sinext_ful
  extends C4_G_glo_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_G_glo_sinext_ful;

model C4_G_glo_sinint_ful
  extends C4_G_glo_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_G_glo_sinint_ful;

model C4_G_glo_sinzon_ful
  extends C4_G_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C4_G_glo_sinzon_ful;

model C5_G_actrad_sinext_ful
  extends C5_G_actrad_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C5_G_actrad_sinext_ful;

model C5_G_actrad_sinint_ful
  extends C5_G_actrad_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C5_G_actrad_sinint_ful;

model C5_G_actrad_sinzon_ful
  extends C5_G_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C5_G_actrad_sinzon_ful;

model C5_G_glodir_sinext_ful
  extends C5_G_glodir_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C5_G_glodir_sinext_ful;

model C5_G_glodir_sinint_ful
  extends C5_G_glodir_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C5_G_glodir_sinint_ful;

model C5_G_glodir_sinzon_ful
  extends C5_G_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C5_G_glodir_sinzon_ful;

model C5_G_glo_sinext_ful
  extends C5_G_glo_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C5_G_glo_sinext_ful;

model C5_G_glo_sinint_ful
  extends C5_G_glo_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C5_G_glo_sinint_ful;

model C5_G_glo_sinzon_ful
  extends C5_G_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C5_G_glo_sinzon_ful;

model C2_G_actrad_sinint_ful
  extends C2_G_actrad_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_G_actrad_sinint_ful;

model C2_G_actrad_sinzon_ful
  extends C2_G_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_G_actrad_sinzon_ful;

model C2_G_glodir_sinint_ful
  extends C2_G_glodir_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_G_glodir_sinint_ful;

model C2_G_glodir_sinzon_ful
  extends C2_G_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_G_glodir_sinzon_ful;

model C2_G_glo_sinint_ful
  extends C2_G_glo_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_G_glo_sinint_ful;

model C2_G_glo_sinzon_ful
  extends C2_G_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C2_G_glo_sinzon_ful;

model C3_G_actrad_sinext_ful
  extends C3_G_actrad_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_G_actrad_sinext_ful;

model C3_G_actrad_sinint_ful
  extends C3_G_actrad_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_G_actrad_sinint_ful;

model C3_G_actrad_sinzon_ful
  extends C3_G_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_G_actrad_sinzon_ful;

model C3_G_glodir_sinext_ful
  extends C3_G_glodir_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_G_glodir_sinext_ful;

model C3_G_glodir_sinint_ful
  extends C3_G_glodir_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_G_glodir_sinint_ful;

model C3_G_glodir_sinzon_ful
  extends C3_G_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_G_glodir_sinzon_ful;

model C3_G_glo_sinext_ful
  extends C3_G_glo_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_G_glo_sinext_ful;

model C3_G_glo_sinint_ful
  extends C3_G_glo_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_G_glo_sinint_ful;

model C3_G_glo_sinzon_ful
  extends C3_G_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C3_G_glo_sinzon_ful;

model C6_G_actrad_sinext_ful
  extends C6_G_actrad_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C6_G_actrad_sinext_ful;

model C6_G_actrad_sinint_ful
  extends C6_G_actrad_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C6_G_actrad_sinint_ful;

model C6_G_actrad_sinzon_ful
  extends C6_G_actrad_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C6_G_actrad_sinzon_ful;

model C6_G_glodir_sinext_ful
  extends C6_G_glodir_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C6_G_glodir_sinext_ful;

model C6_G_glodir_sinint_ful
  extends C6_G_glodir_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C6_G_glodir_sinint_ful;

model C6_G_glodir_sinzon_ful
  extends C6_G_glodir_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C6_G_glodir_sinzon_ful;

model C6_G_glo_sinext_ful
  extends C6_G_glo_sinext;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C6_G_glo_sinext_ful;

model C6_G_glo_sinint_ful
  extends C6_G_glo_sinint;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C6_G_glo_sinint_ful;

model C6_G_glo_sinzon_ful
  extends C6_G_glo_sinzon;

    Modelica.Blocks.Math.Gain areLat(k=A_z)
      annotation (Placement(transformation(extent={{-72,162},{-52,182}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preLat(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-42,162},{-22,182}})));
  equation
    connect(intLat_zone,areLat. u) annotation (Line(points={{-266,174},{-170,
            174},{-170,172},{-74,172}}, color={0,0,127}));
    connect(areLat.y,preLat. Q_flow)
      annotation (Line(points={{-51,172},{-42,172}}, color={0,0,127}));
    connect(preLat.port, Cz.port)
      annotation (Line(points={{-22,172},{-2,172},{-2,-68}},
                                                           color={191,0,0}));
  end C6_G_glo_sinzon_ful;


  model sen

  end sen;

  model C8_DS
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,256},{-10,276}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-68,254},{-48,274}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-202,12},{-182,32}})));
    parameter Integer n_ext = 3 "the number of capacity of external wall";
    parameter Integer n_roo = 3 "the number of capacity of roof";
    parameter Integer n_flo = 1 "the number of capacity of floor";
    parameter Modelica.SIunits.Area A_w = 6*2.7+6*2.7+8*2.7+8*2.7 - 12 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone or roof or floor";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tf2 = 293.15 "Temperature Tf2";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw3 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr2 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr3 = 293.15 "Starting temperature";

    parameter Units.HeatResistanceCoefficient h_owc=0.085 "Resistence of outdoor convective coeffircient";
    parameter Units.HeatResistanceCoefficient h_iw=0.556 "Resistence of interior coefficient";
    parameter Units.HeatResistanceCoefficient h_of=0.192 "Resistence of outdoor coefficient";
    parameter Units.HeatResistanceCoefficient h_if=0.270 "Resistence of interior coefficient";
    parameter Units.HeatResistanceCoefficient h_orc=0.069 "Resistence of outdoor convective coefficient";
    parameter Units.HeatResistanceCoefficient h_ir=0.588 "Resistence of interior coefficient";

    parameter Units.HeatResistanceCoefficient r_w1=0.064 "Resistence of external wall 1";
    parameter Units.HeatResistanceCoefficient r_w2=1.537 "Resistence of external wall 2";
    parameter Units.HeatResistanceCoefficient r_w3=0.196 "Resistence of external wall 3";
    parameter Units.HeatCapacityCoefficient c_w1=4293 "Capacity of external wall 1";
    parameter Units.HeatCapacityCoefficient c_w2=861 "Capacity of external wall 2";
    parameter Units.HeatCapacityCoefficient c_w3=140000 "Capacity of external wall 3";

    parameter Units.HeatResistanceCoefficient r_r1=0.136 "Resistence of roof 1";
    parameter Units.HeatResistanceCoefficient r_r2=2.794 "Resistence of roof 2";
    parameter Units.HeatResistanceCoefficient r_r3=0.063 "Resistence of roof 3";
    parameter Units.HeatCapacityCoefficient c_r1=9063 "Capacity of roof 1";
    parameter Units.HeatCapacityCoefficient c_r2=1126.9 "Capacity of roof 2";
    parameter Units.HeatCapacityCoefficient c_r3=7980 "Capacity of roof 3";

    parameter Units.HeatResistanceCoefficient r_f1=25.175 "Resistence of floor";
    parameter Units.HeatResistanceCoefficient r_f2=0.071 "Resistence of floor layer 2";
    parameter Units.HeatCapacityCoefficient c_f2=112000 "Capacity of floor layer 2";

    parameter Units.HeatCapacityCoefficient c_z=2.7*1.0156*1015 "Capacity of zone air (3030)";

    parameter Units.HeatResistanceCoefficient r_inf=1/2.7/0.5*3600/1.0156/1015 "Resistence of infiltration (2.16)";
    parameter Units.HeatResistanceCoefficient r_win=1/25.184*12 "Resistence of window (0.476)";

    parameter Real g=0.670 "Window g value: get from the database";
    parameter Real abs_roo = 0.6 "solar absorption for the roof";
    parameter Real abs_wal = 0.6 "solar absorption for the wall";
    parameter Real abs_win = 0.6 "solar absorption for the windows";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-278,4},{-242,39}}),
          iconTransformation(extent={{-258,5},{-242,39}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,251},{-240,277}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,287},{-240,313}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,317},{-240,343}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-202,290},{-182,310}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,284},{-10,304}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-198},{-14,-178}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{58,-48},{78,-68}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw3(C=c_w3*A_w, T(fixed=
            true, start=Tw3))
      annotation (Placement(transformation(extent={{-8,-42},{12,-62}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=(r_w2 + r_w3)/
          A_w/2)
      annotation (Placement(transformation(extent={{-26,-24},{-6,-4}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(fixed=
            true, start=Tw1))
      annotation (Placement(transformation(extent={{-78,-40},{-58,-60}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=(r_w1 + r_w2)/
          A_w/2)
      annotation (Placement(transformation(extent={{-58,-24},{-38,-4}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w/2)
      annotation (Placement(transformation(extent={{-100,-24},{-80,-4}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(fixed=
            true, start=Tw2))
      annotation (Placement(transformation(extent={{-40,-42},{-20,-62}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho1_conv(R=h_owc/
          A_w) "convective external wall outdoor coefficient"
      annotation (Placement(transformation(extent={{-150,-14},{-130,6}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi1(R=h_iw/A_w)
      annotation (Placement(transformation(extent={{38,-24},{58,-4}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw4(R=r_w3/A_w/2)
      annotation (Placement(transformation(extent={{12,-24},{32,-4}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr3(C=c_r3*A_z,
                  T(fixed=true, start=Tr3))
      annotation (Placement(transformation(extent={{-8,32},{12,12}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr3(R=(r_r2 + r_r3)/
          A_z/2)
      annotation (Placement(transformation(extent={{-26,50},{-6,70}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr1(C=c_r1*A_z,
                  T(fixed=true, start=Tr1))
      annotation (Placement(transformation(extent={{-78,34},{-58,14}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr2(R=(r_r1 + r_r2)/
          A_z/2)
      annotation (Placement(transformation(extent={{-58,50},{-38,70}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr1(R=r_r1/A_z/2)
      annotation (Placement(transformation(extent={{-100,50},{-80,70}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr2(C=c_r2*A_z,
                  T(fixed=true, start=Tr2))
      annotation (Placement(transformation(extent={{-40,32},{-20,12}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho2_conv(R=h_orc/
          A_z)
      annotation (Placement(transformation(extent={{-150,50},{-130,70}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi2(R=h_ir/A_z)
      annotation (Placement(transformation(extent={{40,50},{60,70}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr4(R=r_r3/A_z/2)
      annotation (Placement(transformation(extent={{8,50},{28,70}})));
    Modelica.Blocks.Interfaces.RealInput Tflo_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-268,121},{-240,147}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi3(R=h_if/A_z)
      annotation (Placement(transformation(extent={{40,122},{60,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf1(R=r_f1/A_z/2)
      annotation (Placement(transformation(extent={{-104,122},{-84,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf2(R=(r_f1 + r_f2)/
          A_z/2)
      annotation (Placement(transformation(extent={{-62,122},{-42,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf3(R=r_f2/A_z/2)
      annotation (Placement(transformation(extent={{6,122},{26,142}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cf2(C=c_f2*A_z, T(
          fixed=true, start=Tf2))
      annotation (Placement(transformation(extent={{-20,104},{0,84}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta1
      annotation (Placement(transformation(extent={{-190,122},{-170,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-12,176},{8,196}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rwin(R=r_win/A_win)
      annotation (Placement(transformation(extent={{-14,204},{6,224}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-68,188},{-48,208}})));
    Modelica.Blocks.Math.Gain solWin(k=g*A_win) "diret solar gain"
      annotation (Placement(transformation(extent={{-218,190},{-198,210}})));
    Modelica.Blocks.Interfaces.RealInput radwin_zone "Input signal connector"
      annotation (Placement(transformation(extent={{-282,180},{-242,220}})));
    Modelica.Blocks.Math.Add add_con(k1=-1)
      annotation (Placement(transformation(extent={{-84,-198},{-64,-178}})));
    Modelica.Blocks.Math.Add add_p
      annotation (Placement(transformation(extent={{-84,-170},{-64,-150}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-280,-208},{-240,-168}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-280,-180},{-240,-140}})));
    Modelica.Blocks.Interfaces.RealOutput P_zone
      "Connector of Real output signal"
      annotation (Placement(transformation(extent={{220,-106},{240,-86}})));
    Modelica.Blocks.Interfaces.RealOutput conCool_zone
      "Output signal connector"
      annotation (Placement(transformation(extent={{220,-142},{240,-122}})));
    Modelica.Blocks.Interfaces.RealOutput conHeat_zone
      "Output signal connector"
      annotation (Placement(transformation(extent={{220,-126},{240,-106}})));
    Modelica.Blocks.Math.Gain copcoo(k=1/3)   "Heating efficiency"
      annotation (Placement(transformation(extent={{-122,-154},{-106,-138}})));
    Modelica.Blocks.Math.Gain effhea(k=1/0.9)
                                            "Cooling COP"
      annotation (Placement(transformation(extent={{-122,-178},{-106,-162}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-274,80},{-242,112}}),
          iconTransformation(extent={{-274,80},{-242,112}})));
    Modelica.Blocks.Math.Gain solRoo(k=abs_roo*A_z)
                                                "diret solar gain"
      annotation (Placement(transformation(extent={{-202,84},{-182,104}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol1(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-158,84},{-138,104}})));
    Modelica.Blocks.Interfaces.RealInput radwal_zone "Input wall radiation"
    annotation (Placement(transformation(extent={{-272,-80},{-240,-48}}),
          iconTransformation(extent={{-274,80},{-242,112}})));
    Modelica.Blocks.Math.Gain solWal(k=abs_wal*A_w)
                                                "direct solar gain"
      annotation (Placement(transformation(extent={{-200,-76},{-180,-56}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol2(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-150,-76},{-130,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho3(R=h_of/A_z)
      annotation (Placement(transformation(extent={{-142,122},{-122,142}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol3(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-68,158},{-48,178}})));
    Modelica.Blocks.Math.Gain solWin1(k=0.642)  "diret solar gain"
      annotation (Placement(transformation(extent={{-96,188},{-76,208}})));
    Modelica.Blocks.Math.Gain solWin2(k=0.167)  "diret solar gain"
      annotation (Placement(transformation(extent={{-96,158},{-76,178}})));
    Modelica.Blocks.Math.Gain solWin3(k=0.156)  "diret solar gain"
      annotation (Placement(transformation(extent={{-96,220},{-76,240}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol4(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-68,220},{-48,240}})));
    Modelica.Blocks.Math.Gain areRad1(k=A_z/(A_z + A_z + A_w + A_win))
      annotation (Placement(transformation(extent={{-68,284},{-48,304}})));
    Modelica.Blocks.Math.Gain areRad2(k=A_z/(A_z + A_z + A_w + A_win))
      annotation (Placement(transformation(extent={{-68,312},{-48,332}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad1(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,312},{-10,332}})));
    Modelica.Blocks.Math.Gain areRad3(k=A_w/(A_z + A_z + A_w + A_win))
      annotation (Placement(transformation(extent={{-66,346},{-46,366}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad2(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-32,346},{-12,366}})));
    Modelica.Blocks.Interfaces.RealInput raddifwin_zone
      "Input signal connector"
      annotation (Placement(transformation(extent={{-280,210},{-240,250}})));
    Modelica.Blocks.Math.Gain solWin4(k=abs_win*A_win)
                                                "diret solar gain"
      annotation (Placement(transformation(extent={{-220,220},{-200,240}})));
    Modelica.Blocks.Math.Add add_dif "diffuse radiation together"
      annotation (Placement(transformation(extent={{-140,202},{-120,222}})));
    Modelica.Blocks.Interfaces.RealInput weaTBlaSky(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-276,-50},{-240,-15}}),
          iconTransformation(extent={{-258,5},{-242,39}})));
    BaseClass.RadCoeff radCoeff_wal(
      A=A_w,
      vieFacSky=0.5,
      absIR=abs_wal) "Wall radiative coefficient"
      annotation (Placement(transformation(extent={{-150,-48},{-126,-24}})));
    BaseClass.RadCoeff radCoeff_roo(
      A=A_z,
      vieFacSky=1,
      absIR=abs_roo) "Roof radiative coefficient"
      annotation (Placement(transformation(extent={{-152,16},{-128,40}})));
    Modelica.Blocks.Interfaces.RealInput incAng annotation (Placement(
          transformation(rotation=0, extent={{-276,152},{-240,187}}),
          iconTransformation(extent={{-258,5},{-242,39}})));
    Modelica.Blocks.Math.Product soldirwin
      annotation (Placement(transformation(extent={{-178,176},{-158,196}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-47,264},{-38,
            264},{-38,266},{-30,266}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-260,21.5},{-260,22},{-204,22}},
                                                   color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(Rw3.port_b, Cw3.port)
      annotation (Line(points={{-6,-14},{2,-14},{2,-42}},    color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{-10,266},{68,266},{68,-48}},
                                                         color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{146,-162},{
            146,-14},{68,-14},{68,-48}},
                                     color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-188},{146,-188},{146,
            -14},{68,-14},{68,-48}},   color={191,0,0}));
    connect(Rw2.port_b, Rw3.port_a)
      annotation (Line(points={{-38,-14},{-26,-14}},
                                                   color={191,0,0}));
    connect(Rw1.port_b, Rw2.port_a)
      annotation (Line(points={{-80,-14},{-58,-14}}, color={191,0,0}));
    connect(Cw1.port, Rw1.port_b) annotation (Line(points={{-68,-40},{-68,-14},{-80,
            -14}},               color={191,0,0}));
    connect(Rw2.port_b, Cw2.port) annotation (Line(points={{-38,-14},{-32,-14},{-32,
            -42},{-30,-42}}, color={191,0,0}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-254,264},{-70,264}},
                                 color={0,0,127}));
    connect(Ta.port, Rho1_conv.port_a) annotation (Line(points={{-182,22},{-164,22},
            {-164,-4},{-150,-4}}, color={191,0,0}));
    connect(Rhi1.port_b, Cz.port)
      annotation (Line(points={{58,-14},{68,-14},{68,-48}},
                                                        color={191,0,0}));
    connect(Rw3.port_b, Rw4.port_a)
      annotation (Line(points={{-6,-14},{12,-14}}, color={191,0,0}));
    connect(Rw4.port_b, Rhi1.port_a)
      annotation (Line(points={{32,-14},{38,-14}}, color={191,0,0}));
    connect(Rr3.port_b,Cr3. port)
      annotation (Line(points={{-6,60},{2,60},{2,32}},       color={191,0,0}));
    connect(Rr2.port_b,Rr3. port_a)
      annotation (Line(points={{-38,60},{-26,60}}, color={191,0,0}));
    connect(Rr1.port_b,Rr2. port_a)
      annotation (Line(points={{-80,60},{-58,60}},   color={191,0,0}));
    connect(Cr1.port,Rr1. port_b) annotation (Line(points={{-68,34},{-68,60},{-80,
            60}},                color={191,0,0}));
    connect(Rr2.port_b,Cr2. port) annotation (Line(points={{-38,60},{-32,60},{-32,
            32},{-30,32}},   color={191,0,0}));
    connect(Rho2_conv.port_b, Rr1.port_a)
      annotation (Line(points={{-130,60},{-100,60}}, color={191,0,0}));
    connect(Rr3.port_b,Rr4. port_a)
      annotation (Line(points={{-6,60},{8,60}},    color={191,0,0}));
    connect(Rr4.port_b,Rhi2. port_a)
      annotation (Line(points={{28,60},{40,60}},   color={191,0,0}));
    connect(Ta.port, Rho2_conv.port_a) annotation (Line(points={{-182,22},{-162,
            22},{-162,60},{-150,60}},
                                  color={191,0,0}));
    connect(Rhi2.port_b, Cz.port)
      annotation (Line(points={{60,60},{68,60},{68,-48}},color={191,0,0}));
    connect(Tflo_zone, Ta1.T)
      annotation (Line(points={{-254,134},{-212,134},{-212,132},{-192,132}},
                                                       color={0,0,127}));
    connect(Rf1.port_b, Rf2.port_a)
      annotation (Line(points={{-84,132},{-62,132}},   color={191,0,0}));
    connect(Rf2.port_b, Rf3.port_a)
      annotation (Line(points={{-42,132},{6,132}},    color={191,0,0}));
    connect(Rf2.port_b, Cf2.port) annotation (Line(points={{-42,132},{-10,132},
            {-10,104}}, color={191,0,0}));
    connect(Rf3.port_b, Rhi3.port_a)
      annotation (Line(points={{26,132},{40,132}},   color={191,0,0}));
    connect(Rhi3.port_b, Cz.port)
      annotation (Line(points={{60,132},{68,132},{68,-48}},color={191,0,0}));
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-12,186},{-20,186},
            {-20,146},{-70,146},{-70,84},{-162,84},{-162,22},{-182,22}},
                         color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{8,186},{68,186},{68,-48}}, color={191,0,0}));
    connect(Rwin.port_b, Cz.port)
      annotation (Line(points={{6,214},{68,214},{68,-48}},  color={191,0,0}));
    connect(radwin_zone, solWin.u)
      annotation (Line(points={{-262,200},{-220,200}}, color={0,0,127}));
    connect(add_con.y, Hea.Q_flow) annotation (Line(points={{-63,-188},{-34,-188}},
                         color={0,0,127}));
    connect(conCoo_zone,add_con. u1) annotation (Line(points={{-260,-160},{-152,-160},
            {-152,-182},{-86,-182}},      color={0,0,127}));
    connect(conHea_zone,add_con. u2)
      annotation (Line(points={{-260,-188},{-174,-188},{-174,-194},{-86,-194}},
                                                        color={0,0,127}));
    connect(conHeat_zone,conHea_zone)  annotation (Line(points={{230,-116},{-182,-116},
            {-182,-188},{-260,-188}},            color={0,0,127}));
    connect(conCool_zone,conCoo_zone)  annotation (Line(points={{230,-132},{-206,-132},
            {-206,-160},{-260,-160}},            color={0,0,127}));
    connect(add_p.y,P_zone)  annotation (Line(points={{-63,-160},{148,-160},{148,-96},
            {230,-96}},            color={0,0,127}));
    connect(conCoo_zone,copcoo. u) annotation (Line(points={{-260,-160},{-152,-160},
            {-152,-146},{-123.6,-146}}, color={0,0,127}));
    connect(copcoo.y, add_p.u1) annotation (Line(points={{-105.2,-146},{-94,-146},
            {-94,-154},{-86,-154}}, color={0,0,127}));
    connect(conHea_zone,effhea. u) annotation (Line(points={{-260,-188},{-130,-188},
            {-130,-170},{-123.6,-170}}, color={0,0,127}));
    connect(effhea.y, add_p.u2) annotation (Line(points={{-105.2,-170},{-96,-170},
            {-96,-166},{-86,-166}}, color={0,0,127}));
    connect(solRoo.u, weaHGloHor)
      annotation (Line(points={{-204,94},{-244,94},{-244,96},{-258,96}},
                                                     color={0,0,127}));
    connect(solRoo.y, preSol1.Q_flow)
      annotation (Line(points={{-181,94},{-158,94}}, color={0,0,127}));
    connect(solWal.u, radwal_zone)
      annotation (Line(points={{-202,-66},{-242,-66},{-242,-64},{-256,-64}},
                                                       color={0,0,127}));
    connect(solWal.y, preSol2.Q_flow)
      annotation (Line(points={{-179,-66},{-150,-66}}, color={0,0,127}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-254,300},{-204,
            300}},               color={0,0,127}));
    connect(Ta1.port, Rho3.port_a)
      annotation (Line(points={{-170,132},{-142,132}}, color={191,0,0}));
    connect(Rho3.port_b, Rf1.port_a)
      annotation (Line(points={{-122,132},{-104,132}}, color={191,0,0}));
    connect(solWin1.y, preSol.Q_flow)
      annotation (Line(points={{-75,198},{-68,198}},   color={0,0,127}));
    connect(preSol3.Q_flow, solWin2.y)
      annotation (Line(points={{-68,168},{-75,168}},   color={0,0,127}));
    connect(solWin3.y, preSol4.Q_flow)
      annotation (Line(points={{-75,230},{-68,230}},   color={0,0,127}));
    connect(areRad1.y, preRad.Q_flow)
      annotation (Line(points={{-47,294},{-30,294}}, color={0,0,127}));
    connect(areRad2.y, preRad1.Q_flow)
      annotation (Line(points={{-47,322},{-30,322}}, color={0,0,127}));
    connect(areRad3.y, preRad2.Q_flow)
      annotation (Line(points={{-45,356},{-32,356}}, color={0,0,127}));
    connect(solWin4.u, raddifwin_zone) annotation (Line(points={{-222,230},{-260,230}},
                                   color={0,0,127}));
    connect(preSol2.port, Rw1.port_a) annotation (Line(points={{-130,-66},{-108,-66},
            {-108,-14},{-100,-14}},                                         color=
           {191,0,0}));
    connect(preSol1.port, Rr1.port_a) annotation (Line(points={{-138,94},{-106,94},
            {-106,60},{-100,60}},                     color={191,0,0}));
    connect(areRad.y, areRad1.u) annotation (Line(points={{-181,300},{-80,300},
            {-80,294},{-70,294}}, color={0,0,127}));
    connect(areRad.y, areRad2.u) annotation (Line(points={{-181,300},{-80,300},
            {-80,322},{-70,322}}, color={0,0,127}));
    connect(areRad.y, areRad3.u) annotation (Line(points={{-181,300},{-80,300},
            {-80,356},{-68,356}}, color={0,0,127}));
    connect(solWin3.u, add_dif.y) annotation (Line(points={{-98,230},{-108,230},
            {-108,212},{-119,212}},
                         color={0,0,127}));
    connect(solWin4.y, add_dif.u1) annotation (Line(points={{-199,230},{-176,
            230},{-176,218},{-142,218}}, color={0,0,127}));
    connect(add_dif.y, solWin1.u) annotation (Line(points={{-119,212},{-108,212},
            {-108,198},{-98,198}},                        color={0,0,127}));
    connect(add_dif.y, solWin2.u) annotation (Line(points={{-119,212},{-108,212},
            {-108,168},{-98,168}},                        color={0,0,127}));
    connect(Rwin.port_a, Ta.port) annotation (Line(points={{-14,214},{-20,214},
            {-20,146},{-70,146},{-70,84},{-162,84},{-162,22},{-182,22}},color={191,
            0,0}));
    connect(Rho1_conv.port_b, Rw1.port_a) annotation (Line(points={{-130,-4},{-110,
            -4},{-110,-14},{-100,-14}}, color={191,0,0}));
    connect(radCoeff_wal.TOut, weaTDryBul) annotation (Line(points={{-152.4,-40.8},
            {-222,-40.8},{-222,21.5},{-260,21.5}}, color={0,0,127}));
    connect(radCoeff_wal.TBlaSky, weaTBlaSky) annotation (Line(points={{-152.4,-31.2},
            {-168,-31.2},{-168,-32.5},{-258,-32.5}}, color={0,0,127}));
    connect(radCoeff_wal.port, Rw1.port_a) annotation (Line(points={{-126,-36},{-108,
            -36},{-108,-14},{-100,-14}}, color={191,0,0}));
    connect(radCoeff_roo.port, Rr1.port_a) annotation (Line(points={{-128,28},{-106,
            28},{-106,60},{-100,60}}, color={191,0,0}));
    connect(radCoeff_roo.TBlaSky, weaTBlaSky) annotation (Line(points={{-154.4,32.8},
            {-172,32.8},{-172,-32},{-210,-32},{-210,-32.5},{-258,-32.5}}, color={0,
            0,127}));
    connect(radCoeff_roo.TOut, weaTDryBul) annotation (Line(points={{-154.4,23.2},
            {-168,23.2},{-168,-10},{-222,-10},{-222,21.5},{-260,21.5}}, color={0,0,
            127}));
    connect(soldirwin.u1, solWin.y) annotation (Line(points={{-180,192},{-190,
            192},{-190,200},{-197,200}}, color={0,0,127}));
    connect(soldirwin.y, add_dif.u2) annotation (Line(points={{-157,186},{-146,
            186},{-146,206},{-142,206}}, color={0,0,127}));
    connect(soldirwin.u2, incAng) annotation (Line(points={{-180,180},{-218,180},
            {-218,169.5},{-258,169.5}}, color={0,0,127}));
    connect(preRad1.port, Cf2.port) annotation (Line(points={{-10,322},{146,322},
            {146,156},{-10,156},{-10,104}}, color={191,0,0}));
    connect(preSol.port, Cf2.port) annotation (Line(points={{-48,198},{146,198},
            {146,156},{-10,156},{-10,104}}, color={191,0,0}));
    connect(preRad.port, Cr3.port) annotation (Line(points={{-10,294},{118,294},
            {118,94},{2,94},{2,32}}, color={191,0,0}));
    connect(preSol3.port, Cr3.port) annotation (Line(points={{-48,168},{118,168},
            {118,94},{2,94},{2,32}}, color={191,0,0}));
    connect(preRad2.port, Cw3.port) annotation (Line(points={{-12,356},{170,356},
            {170,10},{2,10},{2,-42}}, color={191,0,0}));
    connect(preSol4.port, Cw3.port) annotation (Line(points={{-48,230},{170,230},
            {170,10},{2,10},{2,-42}}, color={191,0,0}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,380}})),
                                        Icon(coordinateSystem(extent={{-240,-200},
              {220,380}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C8_DS;

  model C8_DP
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,256},{-10,276}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-68,254},{-48,274}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-202,12},{-182,32}})));
    parameter Integer n_ext = 3 "the number of capacity of external wall";
    parameter Integer n_roo = 3 "the number of capacity of roof";
    parameter Integer n_flo = 1 "the number of capacity of floor";
    parameter Modelica.SIunits.Area A_w = 6*2.7+6*2.7+8*2.7+8*2.7 - 12 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone or roof or floor";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tf2=293.15   "Temperature Tf2";
    parameter Modelica.SIunits.Temperature Tw1=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw3=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw4=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr1=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr2=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr3=293.15   "Starting temperature";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_owc=0.085
      "Resistence of outdoor convective coeffircient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_iw=0.556
      "Resistence of interior coefficient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_of=0.192
      "Resistence of outdoor coefficient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_if=0.270
      "Resistence of interior coefficient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_orc=0.16
      "Resistence of outdoor convective coefficient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_ir=0.588
      "Resistence of interior coefficient";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_w1=0.064
      "Resistence of external wall 1";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_w2=1.537
      "Resistence of external wall 2";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_w3=0.196
      "Resistence of external wall 3";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_w1=4293
      "Capacity of external wall 1";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_w2=861
      "Capacity of external wall 2";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_w3=140000
      "Capacity of external wall 3";
      parameter RC_BESTEST.Units.HeatCapacityCoefficient c_w4=5551
      "Capacity of windows";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_r1=0.136
      "Resistence of roof 1";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_r2=2.794
      "Resistence of roof 2";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_r3=0.063
      "Resistence of roof 3";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_r1=9063
      "Capacity of roof 1";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_r2=1126.9
      "Capacity of roof 2";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_r3=7980
      "Capacity of roof 3";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_f1=25.175
      "Resistence of floor";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_f2=0.071
      "Resistence of floor layer 2";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_f2=112000
      "Capacity of floor layer 2";

    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_z=2.7*1.2*1015
      "Capacity of zone air (3030)";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_inf=1/2.7/0.5*3600/
        1.2/1015 "Resistence of infiltration (2.16)";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_win=0.2482 + 0.2222
      "Resistence of window";

    parameter Real g=0.670 "Window g value: get from the database";
    parameter Real abs_roo = 0.6 "solar absorption for the roof";
    parameter Real abs_wal = 0.6 "solar absorption for the wall";
    parameter Real abs_win = 0.6 "solar absorption for the windows";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-276,2},{-240,37}}),
          iconTransformation(extent={{-256,3},{-240,37}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,251},{-240,277}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,287},{-240,313}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,317},{-240,343}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-202,290},{-182,310}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,284},{-10,304}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-198},{-14,-178}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{58,-48},{78,-68}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw3(C=c_w3*A_w/2,
                                                                           T(fixed=
            true, start=Tw3))
      annotation (Placement(transformation(extent={{-8,-42},{12,-62}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=(r_w2 + r_w3)/
          A_w/2)
      annotation (Placement(transformation(extent={{-26,-24},{-6,-4}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(fixed=
            true, start=Tw1))
      annotation (Placement(transformation(extent={{-78,-40},{-58,-60}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=(r_w1 + r_w2)/
          A_w/2)
      annotation (Placement(transformation(extent={{-58,-24},{-38,-4}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w/2)
      annotation (Placement(transformation(extent={{-100,-24},{-80,-4}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(fixed=
            true, start=Tw2))
      annotation (Placement(transformation(extent={{-40,-42},{-20,-62}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho1_conv(R=h_owc/
          A_w) "convective external wall outdoor coefficient"
      annotation (Placement(transformation(extent={{-150,-14},{-130,6}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi1(R=h_iw/A_w)
      annotation (Placement(transformation(extent={{38,-24},{58,-4}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw4(R=r_w3/A_w/2)
      annotation (Placement(transformation(extent={{8,-24},{28,-4}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr3(C=c_r3*A_z/2,
                  T(fixed=true, start=Tr3))
      annotation (Placement(transformation(extent={{-8,32},{12,12}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr3(R=(r_r2 + r_r3)/
          A_z/2)
      annotation (Placement(transformation(extent={{-26,50},{-6,70}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr1(C=c_r1*A_z,
                  T(fixed=true, start=Tr1))
      annotation (Placement(transformation(extent={{-78,34},{-58,14}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr2(R=(r_r1 + r_r2)/
          A_z/2)
      annotation (Placement(transformation(extent={{-58,50},{-38,70}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr1(R=r_r1/A_z/2)
      annotation (Placement(transformation(extent={{-100,50},{-80,70}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr2(C=c_r2*A_z,
                  T(fixed=true, start=Tr2))
      annotation (Placement(transformation(extent={{-40,32},{-20,12}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho2_conv(R=h_orc/
          A_z)
      annotation (Placement(transformation(extent={{-150,50},{-130,70}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi2(R=h_ir/A_z)
      annotation (Placement(transformation(extent={{40,50},{60,70}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr4(R=r_r3/A_z/2)
      annotation (Placement(transformation(extent={{8,50},{28,70}})));
    Modelica.Blocks.Interfaces.RealInput Tflo_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-268,121},{-240,147}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi3(R=h_if/A_z)
      annotation (Placement(transformation(extent={{40,122},{60,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf1(R=r_f1/A_z/2)
      annotation (Placement(transformation(extent={{-104,122},{-84,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf2(R=(r_f1 + r_f2)/
          A_z/2)
      annotation (Placement(transformation(extent={{-62,122},{-42,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf3(R=r_f2/A_z/2)
      annotation (Placement(transformation(extent={{6,122},{26,142}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cf2(C=c_f2*A_z/2,
                                                                           T(
          fixed=true, start=Tf2))
      annotation (Placement(transformation(extent={{-20,104},{0,84}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta1
      annotation (Placement(transformation(extent={{-190,122},{-170,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-12,176},{8,196}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rwin(R=r_win/A_win)
      annotation (Placement(transformation(extent={{-12,202},{8,222}})));
    Modelica.Blocks.Math.Add add_con(k1=-1)
      annotation (Placement(transformation(extent={{-84,-198},{-64,-178}})));
    Modelica.Blocks.Math.Add add_p
      annotation (Placement(transformation(extent={{-84,-170},{-64,-150}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-280,-208},{-240,-168}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-280,-180},{-240,-140}})));
    Modelica.Blocks.Interfaces.RealOutput P_zone
      "Connector of Real output signal"
      annotation (Placement(transformation(extent={{220,-106},{240,-86}})));
    Modelica.Blocks.Interfaces.RealOutput conCool_zone
      "Output signal connector"
      annotation (Placement(transformation(extent={{220,-142},{240,-122}})));
    Modelica.Blocks.Interfaces.RealOutput conHeat_zone
      "Output signal connector"
      annotation (Placement(transformation(extent={{220,-126},{240,-106}})));
    Modelica.Blocks.Math.Gain copcoo(k=1/3)   "Heating efficiency"
      annotation (Placement(transformation(extent={{-122,-154},{-106,-138}})));
    Modelica.Blocks.Math.Gain effhea(k=1/0.9)
                                            "Cooling COP"
      annotation (Placement(transformation(extent={{-122,-178},{-106,-162}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-274,80},{-242,112}}),
          iconTransformation(extent={{-274,80},{-242,112}})));
    Modelica.Blocks.Math.Gain solRoo(k=abs_roo*A_z)
                                                "diret solar gain"
      annotation (Placement(transformation(extent={{-202,84},{-182,104}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol1(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-158,84},{-138,104}})));
    Modelica.Blocks.Interfaces.RealInput radwal_zone "Input wall radiation"
    annotation (Placement(transformation(extent={{-272,-80},{-240,-48}}),
          iconTransformation(extent={{-274,38},{-242,70}})));
    Modelica.Blocks.Math.Gain solWal(k=abs_wal*A_w)
                                                "direct solar gain"
      annotation (Placement(transformation(extent={{-200,-76},{-180,-56}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol2(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-150,-76},{-130,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho3(R=h_of/A_z)
      annotation (Placement(transformation(extent={{-142,122},{-122,142}})));
    Modelica.Blocks.Math.Gain areRad1(k=A_z/(A_z + A_z + A_w + A_win))
      annotation (Placement(transformation(extent={{-68,284},{-48,304}})));
    Modelica.Blocks.Math.Gain areRad2(k=A_z/(A_z + A_z + A_w + A_win))
      annotation (Placement(transformation(extent={{-68,312},{-48,332}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad1(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,312},{-10,332}})));
    Modelica.Blocks.Math.Gain areRad3(k=A_w/(A_z + A_z + A_w + A_win))
      annotation (Placement(transformation(extent={{-66,346},{-46,366}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad2(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-32,346},{-12,366}})));
    Modelica.Blocks.Interfaces.RealInput weaTBlaSky(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-276,-50},{-240,-15}}),
          iconTransformation(extent={{-256,-91},{-240,-57}})));
    RC_BESTEST.BaseClass.RadCoeff radCoeff_wal(
      A=A_w,
      vieFacSky=0.5,
      absIR=0.9) "Wall radiative coefficient"
      annotation (Placement(transformation(extent={{-150,-48},{-126,-24}})));
    RC_BESTEST.BaseClass.RadCoeff radCoeff_roo(
      A=A_z,
      vieFacSky=1,
      absIR=0.9) "Roof radiative coefficient"
      annotation (Placement(transformation(extent={{-152,16},{-128,40}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo annotation (Placement(
          transformation(rotation=0, extent={{-276,220},{-240,255}}),
          iconTransformation(extent={{-256,-43},{-240,-9}})));
    Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_flo
      annotation (Placement(transformation(extent={{212,138},{232,158}})));
    Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_roo
      annotation (Placement(transformation(extent={{212,84},{232,104}})));
    Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_wal
      annotation (Placement(transformation(extent={{212,0},{232,20}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cf1(C=c_f2*A_z/2, T(
          fixed=true, start=Tf2))
      annotation (Placement(transformation(extent={{22,106},{42,86}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr4(C=c_r3*A_z/2, T(
          fixed=true, start=Tr3))
      annotation (Placement(transformation(extent={{24,32},{44,12}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw4(C=c_w3*A_w/2, T(
          fixed=true, start=Tw3))
      annotation (Placement(transformation(extent={{24,-42},{44,-62}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol3(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-192,226},{-172,246}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo annotation (Placement(
          transformation(rotation=0, extent={{-276,190},{-240,225}}),
          iconTransformation(extent={{-256,-43},{-240,-9}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol4(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-192,198},{-172,218}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal annotation (Placement(
          transformation(rotation=0, extent={{-276,160},{-240,195}}),
          iconTransformation(extent={{-256,-43},{-240,-9}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol5(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-192,166},{-172,186}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-47,264},{-38,
            264},{-38,266},{-30,266}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-258,19.5},{-258,22},{-204,22}},
                                                   color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{-10,266},{68,266},{68,-48}},
                                                         color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{146,-162},{
            146,-14},{68,-14},{68,-48}},
                                     color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-188},{146,-188},{146,
            -14},{68,-14},{68,-48}},   color={191,0,0}));
    connect(Rw2.port_b, Rw3.port_a)
      annotation (Line(points={{-38,-14},{-26,-14}},
                                                   color={191,0,0}));
    connect(Rw1.port_b, Rw2.port_a)
      annotation (Line(points={{-80,-14},{-58,-14}}, color={191,0,0}));
    connect(Cw1.port, Rw1.port_b) annotation (Line(points={{-68,-40},{-68,-14},{-80,
            -14}},               color={191,0,0}));
    connect(Rw2.port_b, Cw2.port) annotation (Line(points={{-38,-14},{-32,-14},{-32,
            -42},{-30,-42}}, color={191,0,0}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-254,264},{-70,264}},
                                 color={0,0,127}));
    connect(Ta.port, Rho1_conv.port_a) annotation (Line(points={{-182,22},{-164,22},
            {-164,-4},{-150,-4}}, color={191,0,0}));
    connect(Rhi1.port_b, Cz.port)
      annotation (Line(points={{58,-14},{68,-14},{68,-48}},
                                                        color={191,0,0}));
    connect(Rw3.port_b, Rw4.port_a)
      annotation (Line(points={{-6,-14},{8,-14}},  color={191,0,0}));
    connect(Rw4.port_b, Rhi1.port_a)
      annotation (Line(points={{28,-14},{38,-14}}, color={191,0,0}));
    connect(Rr2.port_b,Rr3. port_a)
      annotation (Line(points={{-38,60},{-26,60}}, color={191,0,0}));
    connect(Rr1.port_b,Rr2. port_a)
      annotation (Line(points={{-80,60},{-58,60}},   color={191,0,0}));
    connect(Cr1.port,Rr1. port_b) annotation (Line(points={{-68,34},{-68,60},{-80,
            60}},                color={191,0,0}));
    connect(Rr2.port_b,Cr2. port) annotation (Line(points={{-38,60},{-32,60},{-32,
            32},{-30,32}},   color={191,0,0}));
    connect(Rho2_conv.port_b, Rr1.port_a)
      annotation (Line(points={{-130,60},{-100,60}}, color={191,0,0}));
    connect(Rr3.port_b,Rr4. port_a)
      annotation (Line(points={{-6,60},{8,60}},    color={191,0,0}));
    connect(Rr4.port_b,Rhi2. port_a)
      annotation (Line(points={{28,60},{40,60}},   color={191,0,0}));
    connect(Ta.port, Rho2_conv.port_a) annotation (Line(points={{-182,22},{-162,
            22},{-162,60},{-150,60}},
                                  color={191,0,0}));
    connect(Rhi2.port_b, Cz.port)
      annotation (Line(points={{60,60},{68,60},{68,-48}},color={191,0,0}));
    connect(Tflo_zone, Ta1.T)
      annotation (Line(points={{-254,134},{-212,134},{-212,132},{-192,132}},
                                                       color={0,0,127}));
    connect(Rf1.port_b, Rf2.port_a)
      annotation (Line(points={{-84,132},{-62,132}},   color={191,0,0}));
    connect(Rf2.port_b, Rf3.port_a)
      annotation (Line(points={{-42,132},{6,132}},    color={191,0,0}));
    connect(Rf3.port_b, Rhi3.port_a)
      annotation (Line(points={{26,132},{40,132}},   color={191,0,0}));
    connect(Rhi3.port_b, Cz.port)
      annotation (Line(points={{60,132},{68,132},{68,-48}},color={191,0,0}));
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-12,186},{-70,186},
            {-70,84},{-162,84},{-162,22},{-182,22}},
                         color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{8,186},{68,186},{68,-48}}, color={191,0,0}));
    connect(add_con.y, Hea.Q_flow) annotation (Line(points={{-63,-188},{-34,-188}},
                         color={0,0,127}));
    connect(conCoo_zone,add_con. u1) annotation (Line(points={{-260,-160},{-152,-160},
            {-152,-182},{-86,-182}},      color={0,0,127}));
    connect(conHea_zone,add_con. u2)
      annotation (Line(points={{-260,-188},{-174,-188},{-174,-194},{-86,-194}},
                                                        color={0,0,127}));
    connect(conHeat_zone,conHea_zone)  annotation (Line(points={{230,-116},{-182,-116},
            {-182,-188},{-260,-188}},            color={0,0,127}));
    connect(conCool_zone,conCoo_zone)  annotation (Line(points={{230,-132},{-206,-132},
            {-206,-160},{-260,-160}},            color={0,0,127}));
    connect(add_p.y,P_zone)  annotation (Line(points={{-63,-160},{148,-160},{148,-96},
            {230,-96}},            color={0,0,127}));
    connect(conCoo_zone,copcoo. u) annotation (Line(points={{-260,-160},{-152,-160},
            {-152,-146},{-123.6,-146}}, color={0,0,127}));
    connect(copcoo.y, add_p.u1) annotation (Line(points={{-105.2,-146},{-94,-146},
            {-94,-154},{-86,-154}}, color={0,0,127}));
    connect(conHea_zone,effhea. u) annotation (Line(points={{-260,-188},{-130,-188},
            {-130,-170},{-123.6,-170}}, color={0,0,127}));
    connect(effhea.y, add_p.u2) annotation (Line(points={{-105.2,-170},{-96,-170},
            {-96,-166},{-86,-166}}, color={0,0,127}));
    connect(solRoo.u, weaHGloHor)
      annotation (Line(points={{-204,94},{-244,94},{-244,96},{-258,96}},
                                                     color={0,0,127}));
    connect(solRoo.y, preSol1.Q_flow)
      annotation (Line(points={{-181,94},{-158,94}}, color={0,0,127}));
    connect(solWal.u, radwal_zone)
      annotation (Line(points={{-202,-66},{-242,-66},{-242,-64},{-256,-64}},
                                                       color={0,0,127}));
    connect(solWal.y, preSol2.Q_flow)
      annotation (Line(points={{-179,-66},{-150,-66}}, color={0,0,127}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-254,300},{-204,
            300}},               color={0,0,127}));
    connect(Ta1.port, Rho3.port_a)
      annotation (Line(points={{-170,132},{-142,132}}, color={191,0,0}));
    connect(Rho3.port_b, Rf1.port_a)
      annotation (Line(points={{-122,132},{-104,132}}, color={191,0,0}));
    connect(areRad1.y, preRad.Q_flow)
      annotation (Line(points={{-47,294},{-30,294}}, color={0,0,127}));
    connect(areRad2.y, preRad1.Q_flow)
      annotation (Line(points={{-47,322},{-30,322}}, color={0,0,127}));
    connect(areRad3.y, preRad2.Q_flow)
      annotation (Line(points={{-45,356},{-32,356}}, color={0,0,127}));
    connect(preSol2.port, Rw1.port_a) annotation (Line(points={{-130,-66},{-108,-66},
            {-108,-14},{-100,-14}},                                         color=
           {191,0,0}));
    connect(preSol1.port, Rr1.port_a) annotation (Line(points={{-138,94},{-106,94},
            {-106,60},{-100,60}},                     color={191,0,0}));
    connect(areRad.y, areRad1.u) annotation (Line(points={{-181,300},{-80,300},
            {-80,294},{-70,294}}, color={0,0,127}));
    connect(areRad.y, areRad2.u) annotation (Line(points={{-181,300},{-80,300},
            {-80,322},{-70,322}}, color={0,0,127}));
    connect(areRad.y, areRad3.u) annotation (Line(points={{-181,300},{-80,300},
            {-80,356},{-68,356}}, color={0,0,127}));
    connect(Rwin.port_a, Ta.port) annotation (Line(points={{-12,212},{-70,212},
            {-70,84},{-162,84},{-162,22},{-182,22}},                    color={191,
            0,0}));
    connect(Rho1_conv.port_b, Rw1.port_a) annotation (Line(points={{-130,-4},{-110,
            -4},{-110,-14},{-100,-14}}, color={191,0,0}));
    connect(radCoeff_wal.TOut, weaTDryBul) annotation (Line(points={{-152.4,-40.8},
            {-222,-40.8},{-222,19.5},{-258,19.5}}, color={0,0,127}));
    connect(radCoeff_wal.TBlaSky, weaTBlaSky) annotation (Line(points={{-152.4,-31.2},
            {-168,-31.2},{-168,-32.5},{-258,-32.5}}, color={0,0,127}));
    connect(radCoeff_wal.port, Rw1.port_a) annotation (Line(points={{-126,-36},{-108,
            -36},{-108,-14},{-100,-14}}, color={191,0,0}));
    connect(radCoeff_roo.port, Rr1.port_a) annotation (Line(points={{-128,28},{-106,
            28},{-106,60},{-100,60}}, color={191,0,0}));
    connect(radCoeff_roo.TBlaSky, weaTBlaSky) annotation (Line(points={{-154.4,
            32.8},{-168,32.8},{-168,-32},{-216,-32},{-216,-32.5},{-258,-32.5}},
                                                                          color={0,
            0,127}));
    connect(radCoeff_roo.TOut, weaTDryBul) annotation (Line(points={{-154.4,23.2},
            {-168,23.2},{-168,-10},{-222,-10},{-222,19.5},{-258,19.5}}, color={0,0,
            127}));
    connect(port_flo, Rhi3.port_a) annotation (Line(points={{222,148},{32,148},
            {32,132},{40,132}}, color={191,0,0}));
    connect(preRad1.port, Rhi3.port_a) annotation (Line(points={{-10,322},{144,
            322},{144,148},{32,148},{32,132},{40,132}}, color={191,0,0}));
    connect(port_roo, Rhi2.port_a) annotation (Line(points={{222,94},{128,94},{
            128,80},{34,80},{34,60},{40,60}},
                             color={191,0,0}));
    connect(preRad.port, Rhi2.port_a) annotation (Line(points={{-10,294},{116,
            294},{116,80},{34,80},{34,60},{40,60}}, color={191,0,0}));
    connect(port_wal, Rhi1.port_a) annotation (Line(points={{222,10},{34,10},{
            34,-14},{38,-14}}, color={191,0,0}));
    connect(preRad2.port, Rhi1.port_a) annotation (Line(points={{-12,356},{164,
            356},{164,10},{34,10},{34,-14},{38,-14}}, color={191,0,0}));
    connect(Cf2.port, Rf3.port_a)
      annotation (Line(points={{-10,104},{-10,132},{6,132}}, color={191,0,0}));
    connect(Cf1.port, Rhi3.port_a)
      annotation (Line(points={{32,106},{32,132},{40,132}}, color={191,0,0}));
    connect(Cr3.port, Rr4.port_a)
      annotation (Line(points={{2,32},{2,60},{8,60}}, color={191,0,0}));
    connect(Cr4.port, Rhi2.port_a)
      annotation (Line(points={{34,32},{34,60},{40,60}}, color={191,0,0}));
    connect(Cw4.port, Rhi1.port_a)
      annotation (Line(points={{34,-42},{34,-14},{38,-14}}, color={191,0,0}));
    connect(Cw3.port, Rw4.port_a)
      annotation (Line(points={{2,-42},{2,-14},{8,-14}}, color={191,0,0}));
    connect(Rwin.port_b, Cz.port)
      annotation (Line(points={{8,212},{68,212},{68,-48}},   color={191,0,0}));
    connect(preSol3.port, Rhi3.port_a) annotation (Line(points={{-172,236},{144,
            236},{144,148},{32,148},{32,132},{40,132}}, color={191,0,0}));
    connect(sol_flo, preSol3.Q_flow) annotation (Line(points={{-258,237.5},{
            -258,236},{-192,236}}, color={0,0,127}));
    connect(preSol4.Q_flow, sol_roo)
      annotation (Line(points={{-192,208},{-258,207.5}}, color={0,0,127}));
    connect(preSol4.port, Rhi2.port_a) annotation (Line(points={{-172,208},{
            -100,208},{-100,168},{116,168},{116,80},{34,80},{34,60},{40,60}},
          color={191,0,0}));
    connect(sol_wal, preSol5.Q_flow) annotation (Line(points={{-258,177.5},{
            -258,176},{-192,176}}, color={0,0,127}));
    connect(preSol5.port, Rhi1.port_a) annotation (Line(points={{-172,176},{
            -134,176},{-134,158},{164,158},{164,10},{34,10},{34,-14},{38,-14}},
          color={191,0,0}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,380}}),
          graphics={
          Rectangle(
            extent={{-222,146},{66,78}},
            lineColor={255,255,255},
            fillColor={170,213,255},
            fillPattern=FillPattern.Solid),
          Rectangle(
            extent={{-224,72},{76,8}},
            lineColor={255,255,255},
            fillColor={255,170,255},
            fillPattern=FillPattern.Solid),
          Text(
            extent={{-66,96},{-20,82}},
            lineColor={0,0,0},
            textString="Floor"),
          Text(
            extent={{-120,24},{-74,10}},
            lineColor={0,0,0},
            textString="Roof"),
          Rectangle(
            extent={{-224,6},{60,-76}},
            lineColor={255,255,255},
            fillColor={213,170,255},
            fillPattern=FillPattern.Solid),
          Text(
            extent={{-112,-60},{-66,-74}},
            lineColor={0,0,0},
            textString="Wall")}),       Icon(coordinateSystem(extent={{-240,-200},
              {220,380}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C8_DP;

  model C8_DW
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,256},{-10,276}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-68,254},{-48,274}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-202,12},{-182,32}})));
    parameter Integer n_ext = 3 "the number of capacity of external wall";
    parameter Integer n_roo = 3 "the number of capacity of roof";
    parameter Integer n_flo = 1 "the number of capacity of floor";
    parameter Modelica.SIunits.Area A_w = 6*2.7+6*2.7+8*2.7+8*2.7 - 12 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone or roof or floor";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tf2=293.15   "Temperature Tf2";
    parameter Modelica.SIunits.Temperature Tw1=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw3=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw4=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr1=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr2=293.15   "Starting temperature";
    parameter Modelica.SIunits.Temperature Tr3=293.15   "Starting temperature";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_owc=0.085
      "Resistence of outdoor convective coeffircient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_iw=0.556
      "Resistence of interior coefficient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_of=0.192
      "Resistence of outdoor coefficient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_if=0.270
      "Resistence of interior coefficient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_orc=0.16
      "Resistence of outdoor convective coefficient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient h_ir=0.588
      "Resistence of interior coefficient";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_w1=0.064
      "Resistence of external wall 1";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_w2=1.537
      "Resistence of external wall 2";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_w3=0.196
      "Resistence of external wall 3";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_w1=4293
      "Capacity of external wall 1";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_w2=861
      "Capacity of external wall 2";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_w3=140000
      "Capacity of external wall 3";
      parameter RC_BESTEST.Units.HeatCapacityCoefficient c_w4=5551
      "Capacity of windows";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_r1=0.136
      "Resistence of roof 1";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_r2=2.794
      "Resistence of roof 2";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_r3=0.063
      "Resistence of roof 3";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_r1=9063
      "Capacity of roof 1";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_r2=1126.9
      "Capacity of roof 2";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_r3=7980
      "Capacity of roof 3";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_f1=25.175
      "Resistence of floor";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_f2=0.071
      "Resistence of floor layer 2";
    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_f2=112000
      "Capacity of floor layer 2";

    parameter RC_BESTEST.Units.HeatCapacityCoefficient c_z=2.7*1.2*1015
      "Capacity of zone air (3030)";

    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_inf=1/2.7/0.5*3600/
        1.2/1015 "Resistence of infiltration (2.16)";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_win=0.173
      "Resistence of window";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_winext=0.056
      "Resistence of window exterior coefficient";
    parameter RC_BESTEST.Units.HeatResistanceCoefficient r_winint=0.222
      "Resistence of window interior coefficient";

    parameter Real g=0.670 "Window g value: get from the database";
    parameter Real abs_roo = 0.6 "solar absorption for the roof";
    parameter Real abs_wal = 0.6 "solar absorption for the wall";
    parameter Real abs_win = 0.6 "solar absorption for the windows";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-276,2},{-240,37}}),
          iconTransformation(extent={{-256,3},{-240,37}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,251},{-240,277}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,287},{-240,313}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-268,317},{-240,343}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-202,290},{-182,310}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,284},{-10,304}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-198},{-14,-178}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{58,-48},{78,-68}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw3(C=c_w3*A_w*2/3,
                                                                           T(fixed=
            true, start=Tw3))
      annotation (Placement(transformation(extent={{-8,-42},{12,-62}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=(r_w2 + r_w3)/
          A_w/2)
      annotation (Placement(transformation(extent={{-26,-24},{-6,-4}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(fixed=
            true, start=Tw1))
      annotation (Placement(transformation(extent={{-78,-40},{-58,-60}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=(r_w1 + r_w2)/
          A_w/2)
      annotation (Placement(transformation(extent={{-58,-24},{-38,-4}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w/2)
      annotation (Placement(transformation(extent={{-100,-24},{-80,-4}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(fixed=
            true, start=Tw2))
      annotation (Placement(transformation(extent={{-40,-42},{-20,-62}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho1_conv(R=h_owc/
          A_w) "convective external wall outdoor coefficient"
      annotation (Placement(transformation(extent={{-150,-14},{-130,6}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi1(R=h_iw/A_w)
      annotation (Placement(transformation(extent={{38,-24},{58,-4}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw4(R=r_w3/A_w/2)
      annotation (Placement(transformation(extent={{8,-24},{28,-4}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr3(C=c_r3*A_z*2/3,
                  T(fixed=true, start=Tr3))
      annotation (Placement(transformation(extent={{-8,32},{12,12}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr3(R=(r_r2 + r_r3)/
          A_z/2)
      annotation (Placement(transformation(extent={{-26,50},{-6,70}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr1(C=c_r1*A_z,
                  T(fixed=true, start=Tr1))
      annotation (Placement(transformation(extent={{-78,34},{-58,14}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr2(R=(r_r1 + r_r2)/
          A_z/2)
      annotation (Placement(transformation(extent={{-58,50},{-38,70}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr1(R=r_r1/A_z/2)
      annotation (Placement(transformation(extent={{-100,50},{-80,70}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr2(C=c_r2*A_z,
                  T(fixed=true, start=Tr2))
      annotation (Placement(transformation(extent={{-40,32},{-20,12}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho2_conv(R=h_orc/
          A_z)
      annotation (Placement(transformation(extent={{-150,50},{-130,70}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi2(R=h_ir/A_z)
      annotation (Placement(transformation(extent={{40,50},{60,70}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr4(R=r_r3/A_z/2)
      annotation (Placement(transformation(extent={{8,50},{28,70}})));
    Modelica.Blocks.Interfaces.RealInput Tflo_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-268,121},{-240,147}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rhi3(R=h_if/A_z)
      annotation (Placement(transformation(extent={{40,122},{60,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf1(R=r_f1/A_z/2)
      annotation (Placement(transformation(extent={{-104,122},{-84,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf2(R=(r_f1 + r_f2)/
          A_z/2)
      annotation (Placement(transformation(extent={{-62,122},{-42,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rf3(R=r_f2/A_z/2)
      annotation (Placement(transformation(extent={{6,122},{26,142}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cf2(C=c_f2*A_z*2/3,
                                                                           T(
          fixed=true, start=Tf2))
      annotation (Placement(transformation(extent={{-20,104},{0,84}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta1
      annotation (Placement(transformation(extent={{-190,122},{-170,142}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rinf(R=r_inf/A_z)
      annotation (Placement(transformation(extent={{-12,176},{8,196}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rwin(R=r_winext/
          A_win)
      annotation (Placement(transformation(extent={{-56,202},{-36,222}})));
    Modelica.Blocks.Math.Add add_con(k1=-1)
      annotation (Placement(transformation(extent={{-84,-198},{-64,-178}})));
    Modelica.Blocks.Math.Add add_p
      annotation (Placement(transformation(extent={{-84,-170},{-64,-150}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-280,-208},{-240,-168}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-280,-180},{-240,-140}})));
    Modelica.Blocks.Interfaces.RealOutput P_zone
      "Connector of Real output signal"
      annotation (Placement(transformation(extent={{220,-106},{240,-86}})));
    Modelica.Blocks.Interfaces.RealOutput conCool_zone
      "Output signal connector"
      annotation (Placement(transformation(extent={{220,-142},{240,-122}})));
    Modelica.Blocks.Interfaces.RealOutput conHeat_zone
      "Output signal connector"
      annotation (Placement(transformation(extent={{220,-126},{240,-106}})));
    Modelica.Blocks.Math.Gain copcoo(k=1/3)   "Heating efficiency"
      annotation (Placement(transformation(extent={{-122,-154},{-106,-138}})));
    Modelica.Blocks.Math.Gain effhea(k=1/0.9)
                                            "Cooling COP"
      annotation (Placement(transformation(extent={{-122,-178},{-106,-162}})));
    Modelica.Blocks.Interfaces.RealInput weaHGloHor
      "Input global horizontal irradiation"
    annotation (Placement(transformation(extent={{-274,80},{-242,112}}),
          iconTransformation(extent={{-274,80},{-242,112}})));
    Modelica.Blocks.Math.Gain solRoo(k=abs_roo*A_z)
                                                "diret solar gain"
      annotation (Placement(transformation(extent={{-202,84},{-182,104}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol1(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-158,84},{-138,104}})));
    Modelica.Blocks.Interfaces.RealInput radwal_zone "Input wall radiation"
    annotation (Placement(transformation(extent={{-272,-80},{-240,-48}}),
          iconTransformation(extent={{-274,38},{-242,70}})));
    Modelica.Blocks.Math.Gain solWal(k=abs_wal*A_w)
                                                "direct solar gain"
      annotation (Placement(transformation(extent={{-200,-76},{-180,-56}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol2(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-150,-76},{-130,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rho3(R=h_of/A_z)
      annotation (Placement(transformation(extent={{-142,122},{-122,142}})));
    Modelica.Blocks.Math.Gain areRad1(k=A_z/(A_z + A_z + A_w + A_win))
      annotation (Placement(transformation(extent={{-68,284},{-48,304}})));
    Modelica.Blocks.Math.Gain areRad2(k=A_z/(A_z + A_z + A_w + A_win))
      annotation (Placement(transformation(extent={{-68,312},{-48,332}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad1(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-30,312},{-10,332}})));
    Modelica.Blocks.Math.Gain areRad3(k=A_w/(A_z + A_z + A_w + A_win))
      annotation (Placement(transformation(extent={{-66,346},{-46,366}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad2(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-32,346},{-12,366}})));
    Modelica.Blocks.Interfaces.RealInput weaTBlaSky(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-276,-50},{-240,-15}}),
          iconTransformation(extent={{-256,-91},{-240,-57}})));
    RC_BESTEST.BaseClass.RadCoeff radCoeff_wal(
      A=A_w,
      vieFacSky=0.5,
      absIR=0.9) "Wall radiative coefficient"
      annotation (Placement(transformation(extent={{-150,-48},{-126,-24}})));
    RC_BESTEST.BaseClass.RadCoeff radCoeff_roo(
      A=A_z,
      vieFacSky=1,
      absIR=0.9) "Roof radiative coefficient"
      annotation (Placement(transformation(extent={{-152,16},{-128,40}})));
    Modelica.Blocks.Interfaces.RealInput sol_flo annotation (Placement(
          transformation(rotation=0, extent={{-276,204},{-240,239}}),
          iconTransformation(extent={{-256,-43},{-240,-9}})));
    Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_flo
      annotation (Placement(transformation(extent={{212,138},{232,158}})));
    Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_roo
      annotation (Placement(transformation(extent={{212,84},{232,104}})));
    Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a port_wal
      annotation (Placement(transformation(extent={{212,0},{232,20}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cf1(C=c_f2*A_z*1/3,
                                                                             T(
          fixed=true, start=Tf2))
      annotation (Placement(transformation(extent={{22,106},{42,86}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cr4(C=c_r3*A_z*1/3,
                                                                             T(
          fixed=true, start=Tr3))
      annotation (Placement(transformation(extent={{24,32},{44,12}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw4(C=c_w3*A_w*1/3,
                                                                             T(
          fixed=true, start=Tw3))
      annotation (Placement(transformation(extent={{24,-42},{44,-62}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol3(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-192,210},{-172,230}})));
    Modelica.Blocks.Interfaces.RealInput sol_roo annotation (Placement(
          transformation(rotation=0, extent={{-276,174},{-240,209}}),
          iconTransformation(extent={{-256,-43},{-240,-9}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol4(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-192,182},{-172,202}})));
    Modelica.Blocks.Interfaces.RealInput sol_wal annotation (Placement(
          transformation(rotation=0, extent={{-276,144},{-240,179}}),
          iconTransformation(extent={{-256,-43},{-240,-9}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol5(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-192,150},{-172,170}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rwin1(R=r_win/A_win/2)
      annotation (Placement(transformation(extent={{-24,202},{-4,222}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rwin2(R=r_win/A_win/2)
      annotation (Placement(transformation(extent={{8,202},{28,222}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rwin3(R=r_winint/
          A_win)
      annotation (Placement(transformation(extent={{36,202},{56,222}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preSol6(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-192,234},{-172,254}})));
    Modelica.Blocks.Interfaces.RealInput sol_win annotation (Placement(
          transformation(rotation=0, extent={{-276,226},{-240,261}}),
          iconTransformation(extent={{-256,-43},{-240,-9}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-47,264},{-38,
            264},{-38,266},{-30,266}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-258,19.5},{-258,22},{-204,22}},
                                                   color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{-10,266},{68,266},{68,-48}},
                                                         color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{146,-162},{
            146,-14},{68,-14},{68,-48}},
                                     color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-188},{146,-188},{146,
            -14},{68,-14},{68,-48}},   color={191,0,0}));
    connect(Rw2.port_b, Rw3.port_a)
      annotation (Line(points={{-38,-14},{-26,-14}},
                                                   color={191,0,0}));
    connect(Rw1.port_b, Rw2.port_a)
      annotation (Line(points={{-80,-14},{-58,-14}}, color={191,0,0}));
    connect(Cw1.port, Rw1.port_b) annotation (Line(points={{-68,-40},{-68,-14},{-80,
            -14}},               color={191,0,0}));
    connect(Rw2.port_b, Cw2.port) annotation (Line(points={{-38,-14},{-32,-14},{-32,
            -42},{-30,-42}}, color={191,0,0}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-254,264},{-70,264}},
                                 color={0,0,127}));
    connect(Ta.port, Rho1_conv.port_a) annotation (Line(points={{-182,22},{-164,22},
            {-164,-4},{-150,-4}}, color={191,0,0}));
    connect(Rhi1.port_b, Cz.port)
      annotation (Line(points={{58,-14},{68,-14},{68,-48}},
                                                        color={191,0,0}));
    connect(Rw3.port_b, Rw4.port_a)
      annotation (Line(points={{-6,-14},{8,-14}},  color={191,0,0}));
    connect(Rw4.port_b, Rhi1.port_a)
      annotation (Line(points={{28,-14},{38,-14}}, color={191,0,0}));
    connect(Rr2.port_b,Rr3. port_a)
      annotation (Line(points={{-38,60},{-26,60}}, color={191,0,0}));
    connect(Rr1.port_b,Rr2. port_a)
      annotation (Line(points={{-80,60},{-58,60}},   color={191,0,0}));
    connect(Cr1.port,Rr1. port_b) annotation (Line(points={{-68,34},{-68,60},{-80,
            60}},                color={191,0,0}));
    connect(Rr2.port_b,Cr2. port) annotation (Line(points={{-38,60},{-32,60},{-32,
            32},{-30,32}},   color={191,0,0}));
    connect(Rho2_conv.port_b, Rr1.port_a)
      annotation (Line(points={{-130,60},{-100,60}}, color={191,0,0}));
    connect(Rr3.port_b,Rr4. port_a)
      annotation (Line(points={{-6,60},{8,60}},    color={191,0,0}));
    connect(Rr4.port_b,Rhi2. port_a)
      annotation (Line(points={{28,60},{40,60}},   color={191,0,0}));
    connect(Ta.port, Rho2_conv.port_a) annotation (Line(points={{-182,22},{-162,
            22},{-162,60},{-150,60}},
                                  color={191,0,0}));
    connect(Rhi2.port_b, Cz.port)
      annotation (Line(points={{60,60},{68,60},{68,-48}},color={191,0,0}));
    connect(Tflo_zone, Ta1.T)
      annotation (Line(points={{-254,134},{-212,134},{-212,132},{-192,132}},
                                                       color={0,0,127}));
    connect(Rf1.port_b, Rf2.port_a)
      annotation (Line(points={{-84,132},{-62,132}},   color={191,0,0}));
    connect(Rf2.port_b, Rf3.port_a)
      annotation (Line(points={{-42,132},{6,132}},    color={191,0,0}));
    connect(Rf3.port_b, Rhi3.port_a)
      annotation (Line(points={{26,132},{40,132}},   color={191,0,0}));
    connect(Rhi3.port_b, Cz.port)
      annotation (Line(points={{60,132},{68,132},{68,-48}},color={191,0,0}));
    connect(Rinf.port_a, Ta.port) annotation (Line(points={{-12,186},{-70,186},
            {-70,84},{-162,84},{-162,22},{-182,22}},
                         color={191,0,0}));
    connect(Rinf.port_b, Cz.port)
      annotation (Line(points={{8,186},{68,186},{68,-48}}, color={191,0,0}));
    connect(add_con.y, Hea.Q_flow) annotation (Line(points={{-63,-188},{-34,-188}},
                         color={0,0,127}));
    connect(conCoo_zone,add_con. u1) annotation (Line(points={{-260,-160},{-152,-160},
            {-152,-182},{-86,-182}},      color={0,0,127}));
    connect(conHea_zone,add_con. u2)
      annotation (Line(points={{-260,-188},{-174,-188},{-174,-194},{-86,-194}},
                                                        color={0,0,127}));
    connect(conHeat_zone,conHea_zone)  annotation (Line(points={{230,-116},{-182,-116},
            {-182,-188},{-260,-188}},            color={0,0,127}));
    connect(conCool_zone,conCoo_zone)  annotation (Line(points={{230,-132},{-206,-132},
            {-206,-160},{-260,-160}},            color={0,0,127}));
    connect(add_p.y,P_zone)  annotation (Line(points={{-63,-160},{148,-160},{148,-96},
            {230,-96}},            color={0,0,127}));
    connect(conCoo_zone,copcoo. u) annotation (Line(points={{-260,-160},{-152,-160},
            {-152,-146},{-123.6,-146}}, color={0,0,127}));
    connect(copcoo.y, add_p.u1) annotation (Line(points={{-105.2,-146},{-94,-146},
            {-94,-154},{-86,-154}}, color={0,0,127}));
    connect(conHea_zone,effhea. u) annotation (Line(points={{-260,-188},{-130,-188},
            {-130,-170},{-123.6,-170}}, color={0,0,127}));
    connect(effhea.y, add_p.u2) annotation (Line(points={{-105.2,-170},{-96,-170},
            {-96,-166},{-86,-166}}, color={0,0,127}));
    connect(solRoo.u, weaHGloHor)
      annotation (Line(points={{-204,94},{-244,94},{-244,96},{-258,96}},
                                                     color={0,0,127}));
    connect(solRoo.y, preSol1.Q_flow)
      annotation (Line(points={{-181,94},{-158,94}}, color={0,0,127}));
    connect(solWal.u, radwal_zone)
      annotation (Line(points={{-202,-66},{-242,-66},{-242,-64},{-256,-64}},
                                                       color={0,0,127}));
    connect(solWal.y, preSol2.Q_flow)
      annotation (Line(points={{-179,-66},{-150,-66}}, color={0,0,127}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-254,300},{-204,
            300}},               color={0,0,127}));
    connect(Ta1.port, Rho3.port_a)
      annotation (Line(points={{-170,132},{-142,132}}, color={191,0,0}));
    connect(Rho3.port_b, Rf1.port_a)
      annotation (Line(points={{-122,132},{-104,132}}, color={191,0,0}));
    connect(areRad1.y, preRad.Q_flow)
      annotation (Line(points={{-47,294},{-30,294}}, color={0,0,127}));
    connect(areRad2.y, preRad1.Q_flow)
      annotation (Line(points={{-47,322},{-30,322}}, color={0,0,127}));
    connect(areRad3.y, preRad2.Q_flow)
      annotation (Line(points={{-45,356},{-32,356}}, color={0,0,127}));
    connect(preSol2.port, Rw1.port_a) annotation (Line(points={{-130,-66},{-108,-66},
            {-108,-14},{-100,-14}},                                         color=
           {191,0,0}));
    connect(preSol1.port, Rr1.port_a) annotation (Line(points={{-138,94},{-106,94},
            {-106,60},{-100,60}},                     color={191,0,0}));
    connect(areRad.y, areRad1.u) annotation (Line(points={{-181,300},{-80,300},
            {-80,294},{-70,294}}, color={0,0,127}));
    connect(areRad.y, areRad2.u) annotation (Line(points={{-181,300},{-80,300},
            {-80,322},{-70,322}}, color={0,0,127}));
    connect(areRad.y, areRad3.u) annotation (Line(points={{-181,300},{-80,300},
            {-80,356},{-68,356}}, color={0,0,127}));
    connect(Rwin.port_a, Ta.port) annotation (Line(points={{-56,212},{-74,212},{-74,
            80},{-132,80},{-132,76},{-160,76},{-160,60},{-162,60},{-162,22},{-182,
            22}},                                                       color={191,
            0,0}));
    connect(Rho1_conv.port_b, Rw1.port_a) annotation (Line(points={{-130,-4},{-110,
            -4},{-110,-14},{-100,-14}}, color={191,0,0}));
    connect(radCoeff_wal.TOut, weaTDryBul) annotation (Line(points={{-152.4,-40.8},
            {-222,-40.8},{-222,19.5},{-258,19.5}}, color={0,0,127}));
    connect(radCoeff_wal.TBlaSky, weaTBlaSky) annotation (Line(points={{-152.4,-31.2},
            {-168,-31.2},{-168,-32.5},{-258,-32.5}}, color={0,0,127}));
    connect(radCoeff_wal.port, Rw1.port_a) annotation (Line(points={{-126,-36},{-108,
            -36},{-108,-14},{-100,-14}}, color={191,0,0}));
    connect(radCoeff_roo.port, Rr1.port_a) annotation (Line(points={{-128,28},{-106,
            28},{-106,60},{-100,60}}, color={191,0,0}));
    connect(radCoeff_roo.TBlaSky, weaTBlaSky) annotation (Line(points={{-154.4,
            32.8},{-168,32.8},{-168,-32},{-216,-32},{-216,-32.5},{-258,-32.5}},
                                                                          color={0,
            0,127}));
    connect(radCoeff_roo.TOut, weaTDryBul) annotation (Line(points={{-154.4,23.2},
            {-168,23.2},{-168,-10},{-222,-10},{-222,19.5},{-258,19.5}}, color={0,0,
            127}));
    connect(port_flo, Rhi3.port_a) annotation (Line(points={{222,148},{32,148},
            {32,132},{40,132}}, color={191,0,0}));
    connect(preRad1.port, Rhi3.port_a) annotation (Line(points={{-10,322},{144,
            322},{144,148},{32,148},{32,132},{40,132}}, color={191,0,0}));
    connect(port_roo, Rhi2.port_a) annotation (Line(points={{222,94},{128,94},{
            128,78},{34,78},{34,60},{40,60}},
                             color={191,0,0}));
    connect(preRad.port, Rhi2.port_a) annotation (Line(points={{-10,294},{116,
            294},{116,78},{34,78},{34,60},{40,60}}, color={191,0,0}));
    connect(port_wal, Rhi1.port_a) annotation (Line(points={{222,10},{34,10},{
            34,-14},{38,-14}}, color={191,0,0}));
    connect(preRad2.port, Rhi1.port_a) annotation (Line(points={{-12,356},{164,
            356},{164,10},{34,10},{34,-14},{38,-14}}, color={191,0,0}));
    connect(Cf2.port, Rf3.port_a)
      annotation (Line(points={{-10,104},{-10,132},{6,132}}, color={191,0,0}));
    connect(Cf1.port, Rhi3.port_a)
      annotation (Line(points={{32,106},{32,132},{40,132}}, color={191,0,0}));
    connect(Cr3.port, Rr4.port_a)
      annotation (Line(points={{2,32},{2,60},{8,60}}, color={191,0,0}));
    connect(Cr4.port, Rhi2.port_a)
      annotation (Line(points={{34,32},{34,60},{40,60}}, color={191,0,0}));
    connect(Cw4.port, Rhi1.port_a)
      annotation (Line(points={{34,-42},{34,-14},{38,-14}}, color={191,0,0}));
    connect(Cw3.port, Rw4.port_a)
      annotation (Line(points={{2,-42},{2,-14},{8,-14}}, color={191,0,0}));
    connect(preSol3.port, Rhi3.port_a) annotation (Line(points={{-172,220},{-90,220},
            {-90,162},{32,162},{32,132},{40,132}},      color={191,0,0}));
    connect(sol_flo, preSol3.Q_flow) annotation (Line(points={{-258,221.5},{-258,220},
            {-192,220}},           color={0,0,127}));
    connect(preSol4.Q_flow, sol_roo)
      annotation (Line(points={{-192,192},{-258,191.5}}, color={0,0,127}));
    connect(preSol4.port, Rhi2.port_a) annotation (Line(points={{-172,192},{-100,192},
            {-100,152},{116,152},{116,78},{34,78},{34,60},{40,60}},
          color={191,0,0}));
    connect(sol_wal, preSol5.Q_flow) annotation (Line(points={{-258,161.5},{-258,160},
            {-192,160}},           color={0,0,127}));
    connect(preSol5.port, Rhi1.port_a) annotation (Line(points={{-172,160},{-134,160},
            {-134,142},{164,142},{164,-6},{34,-6},{34,-14},{38,-14}},
          color={191,0,0}));
    connect(Rwin.port_b, Rwin1.port_a)
      annotation (Line(points={{-36,212},{-24,212}}, color={191,0,0}));
    connect(Rwin1.port_b, Rwin2.port_a)
      annotation (Line(points={{-4,212},{8,212}}, color={191,0,0}));
    connect(Rwin2.port_b, Rwin3.port_a)
      annotation (Line(points={{28,212},{36,212}}, color={191,0,0}));
    connect(Rwin3.port_b, Cz.port)
      annotation (Line(points={{56,212},{68,212},{68,-48}}, color={191,0,0}));
    connect(preSol6.Q_flow, sol_win) annotation (Line(points={{-192,244},{-192,243.5},
            {-258,243.5}}, color={0,0,127}));
    connect(preSol6.port, Rwin3.port_a) annotation (Line(points={{-172,244},{32,
            244},{32,212},{36,212}}, color={191,0,0}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,380}})),
                                        Icon(coordinateSystem(extent={{-240,-200},
              {220,380}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C8_DW;

  model C4_S
    Modelica.Thermal.HeatTransfer.Sensors.TemperatureSensor temSen
      "Room air temperature sensor"
      annotation (Placement(transformation(extent={{158,-172},{178,-152}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preCon(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,74},{0,94}})));
    Modelica.Blocks.Math.Gain areCon(k=A_z)
      annotation (Placement(transformation(extent={{-50,74},{-30,94}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedTemperature Ta
      annotation (Placement(transformation(extent={{-208,-10},{-188,10}})));
    parameter Integer n_ext = 2 "the number of capacity of external wall";
    parameter Integer n_int = 1 "the number of capacity of internal wall";
    parameter Modelica.SIunits.Area A_w = 48+6*2.7+6*2.7+8*2.7+8*2.7 "Area of external wall";
    parameter Modelica.SIunits.Area A_z = 48 "Area of zone";
    parameter Modelica.SIunits.Area A_i = 48 "Area of internal surface";
    parameter Modelica.SIunits.Area A_win = 12 "Area of window surface (0.5 glazing ratio and 0.5 for the solar angle.";
    parameter Modelica.SIunits.Temperature To = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Ti1 = 293.15 "Temperature Ti1";
    parameter Modelica.SIunits.Temperature Tw1 = 293.15 "Starting temperature";
    parameter Modelica.SIunits.Temperature Tw2 = 293.15 "Starting temperature";
    parameter Units.HeatResistanceCoefficient r_w1=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w2=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_w3=1 "Resistence of external wall";
    parameter Units.HeatResistanceCoefficient r_iw1=1 "Resistence of internal wall";
    parameter Units.HeatCapacityCoefficient c_w1=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_w2=163000 "Capacity of external wall";
    parameter Units.HeatCapacityCoefficient c_iw1=112000 "Capacity of internal wall";
    parameter Units.HeatCapacityCoefficient c_z=3290 "Capacity of zone air";
    Modelica.Blocks.Interfaces.RealInput weaTDryBul(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{-258,-13},{-230,13}})));
    Modelica.Blocks.Interfaces.RealInput intCon_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,69},{-230,95}})));
    Modelica.Blocks.Interfaces.RealInput intRad_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,105},{-230,131}})));
    Modelica.Blocks.Interfaces.RealOutput Tdb_zone(unit="K") annotation (
        Placement(transformation(rotation=0, extent={{220,-175},{248,-149}})));

    Modelica.Blocks.Interfaces.RealInput intLat_zone annotation (Placement(
          transformation(rotation=0, extent={{-258,135},{-230,161}})));
    Modelica.Blocks.Math.Gain areRad(k=A_z)
      annotation (Placement(transformation(extent={{-50,102},{-30,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow preRad(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-20,102},{0,122}})));
    Modelica.Thermal.HeatTransfer.Sources.PrescribedHeatFlow Hea(T_ref(
          displayUnit="K"))
      annotation (Placement(transformation(extent={{-34,-194},{-14,-174}})));
    Modelica.Blocks.Interfaces.RealInput conHea_zone
      annotation (Placement(transformation(extent={{-268,-204},{-228,-164}})));
    Modelica.Blocks.Math.Add  HeaCap(k1=-1)   "heating capacity"
      annotation (Placement(transformation(extent={{-96,-194},{-76,-174}})));

    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Ciw1(C=c_iw1*A_i, T(fixed=
            true, start=Ti1))
      annotation (Placement(transformation(extent={{114,-40},{134,-60}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cz(C=c_z*A_z,
                                                                     T(fixed=
            true, start=To))
      annotation (Placement(transformation(extent={{-4,-36},{16,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-86,-18},{-66,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw2(C=c_w2*A_w, T(
          fixed=true, start=Tw2))
      annotation (Placement(transformation(extent={{-138,-34},{-118,-54}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw2(R=r_w2/A_w)
      annotation (Placement(transformation(extent={{-114,-18},{-94,2}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rw3(R=r_w3/A_w)
      annotation (Placement(transformation(extent={{-152,-18},{-132,2}})));
    Modelica.Thermal.HeatTransfer.Components.HeatCapacitor Cw1(C=c_w1*A_w, T(
          fixed=true, start=Tw1))
      annotation (Placement(transformation(extent={{-102,-36},{-82,-56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Riw1(R=r_iw1/A_i)
      "Internal resistance (inside)"
      annotation (Placement(transformation(extent={{94,-18},{114,2}})));
    Modelica.Blocks.Interfaces.RealInput conCoo_zone
      annotation (Placement(transformation(extent={{-268,-174},{-228,-134}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr1(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{-38,36},{-18,56}})));
    Modelica.Thermal.HeatTransfer.Components.ThermalResistor Rr2(R=r_w1/A_w)
      annotation (Placement(transformation(extent={{40,36},{60,56}})));
  equation
    connect(areCon.y,preCon. Q_flow) annotation (Line(points={{-29,84},{-20,84}},
                          color={0,0,127}));
    connect(weaTDryBul, Ta.T)
      annotation (Line(points={{-244,0},{-210,0}}, color={0,0,127}));
    connect(Tdb_zone, temSen.T)
      annotation (Line(points={{234,-162},{178,-162}}, color={0,0,127}));
    connect(areRad.y, preRad.Q_flow)
      annotation (Line(points={{-29,112},{-20,112}}, color={0,0,127}));
    connect(Hea.Q_flow, HeaCap.y)
      annotation (Line(points={{-34,-184},{-75,-184}}, color={0,0,127}));
    connect(preRad.port, Ciw1.port)
      annotation (Line(points={{0,112},{124,112},{124,-40}}, color={191,0,0}));
    connect(preCon.port, Cz.port)
      annotation (Line(points={{0,84},{6,84},{6,-36}},   color={191,0,0}));
    connect(temSen.port, Cz.port) annotation (Line(points={{158,-162},{42,
            -162},{42,-36},{6,-36}}, color={191,0,0}));
    connect(Hea.port, Cz.port) annotation (Line(points={{-14,-184},{42,-184},{42,-36},
            {6,-36}},                  color={191,0,0}));
    connect(Rw2.port_b, Rw1.port_a)
      annotation (Line(points={{-94,-8},{-86,-8}}, color={191,0,0}));
    connect(Ta.port,Rw3. port_a) annotation (Line(points={{-188,0},{-170,0},{-170,
            -8},{-152,-8}}, color={191,0,0}));
    connect(Rw3.port_b, Rw2.port_a)
      annotation (Line(points={{-132,-8},{-114,-8}}, color={191,0,0}));
    connect(Cw2.port,Rw3. port_b) annotation (Line(points={{-128,-34},{-128,-8},
            {-132,-8}},          color={191,0,0}));
    connect(Rw2.port_b, Cw1.port)
      annotation (Line(points={{-94,-8},{-92,-8},{-92,-36}}, color={191,0,0}));
    connect(Riw1.port_b, Ciw1.port)
      annotation (Line(points={{114,-8},{124,-8},{124,-40}}, color={191,0,0}));
    connect(intRad_zone, areRad.u) annotation (Line(points={{-244,118},{-150,
            118},{-150,112},{-52,112}}, color={0,0,127}));
    connect(intCon_zone,areCon. u) annotation (Line(points={{-244,82},{-148,82},
            {-148,84},{-52,84}}, color={0,0,127}));
    connect(Riw1.port_a, Cz.port)
      annotation (Line(points={{94,-8},{6,-8},{6,-36}}, color={191,0,0}));
    connect(Cz.port, Rw1.port_b)
      annotation (Line(points={{6,-36},{6,-8},{-66,-8}}, color={191,0,0}));
    connect(conCoo_zone, HeaCap.u1) annotation (Line(points={{-248,-154},{-172,
            -154},{-172,-178},{-98,-178}}, color={0,0,127}));
    connect(conHea_zone, HeaCap.u2) annotation (Line(points={{-248,-184},{-106,
            -184},{-106,-190},{-98,-190}}, color={0,0,127}));
    connect(Rr1.port_a, Cw1.port)
      annotation (Line(points={{-38,46},{-92,46},{-92,-36}}, color={191,0,0}));
    connect(Rr1.port_b, Rr2.port_a)
      annotation (Line(points={{-18,46},{40,46}}, color={191,0,0}));
    connect(Rr2.port_b, Ciw1.port)
      annotation (Line(points={{60,46},{124,46},{124,-40}}, color={191,0,0}));
    annotation (Diagram(coordinateSystem(extent={{-240,-200},{220,180}})),
                                        Icon(coordinateSystem(extent={{-240,
              -200},{220,180}})),
      experiment(
        StartTime=8985600,
        StopTime=10454400,
        Interval=59.9999616,
        __Dymola_Algorithm="Dassl"));
  end C4_S;
  annotation (uses(Modelica(version="3.2.3"), Buildings(version="8.1.0")));
end RC_BESTEST;
