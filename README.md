# EV Battery Pack Modeling and Powertrain Simulation
### Formula Student Electric Vehicle – MATLAB, Simulink & Simscape
<img width="1784" height="646" alt="image" src="https://github.com/user-attachments/assets/8baff72d-fb9e-406d-a2ba-1f590be1789b" />

## Project Overview

This project focuses on the design, modeling, and simulation of a lithium-ion battery pack for a Formula Student Electric Vehicle.

The battery pack was developed using **MATLAB Simscape Battery Builder**, based on Samsung INR21700-40T lithium-ion cells. The generated battery model was integrated into a Simulink-based vehicle powertrain simulation to evaluate its electrical and thermal behavior under realistic driving conditions.

The vehicle simulation uses a driving cycle obtained from **OptimumLap**, based on the Silverstone National Circuit used in Formula Student competitions. This driving cycle provides the vehicle speed profile required to evaluate powertrain performance and battery energy consumption during track operation.

## Project Objectives

- Develop a detailed lithium-ion battery pack model using Simscape Battery Builder.
- Configure the battery hierarchy from individual cells to the complete battery pack.
- Model the electrical and thermal characteristics of the battery.
- Integrate the generated battery model into a complete EV powertrain simulation.
- Evaluate battery and powertrain performance using a Formula Student Silverstone driving cycle.
- Investigate battery thermal behavior and energy consumption under track driving conditions.

## Battery Pack Design

The battery pack is based on the **Samsung INR21700-40T** lithium-ion cell.

| Parameter | Specification |
|---|---|
| Cell Type | Samsung INR21700-40T |
| Cell Chemistry | Lithium-ion |
| Nominal Cell Capacity | 4 Ah |
| Nominal Cell Voltage | 3.6 V |
| Maximum Cell Voltage | 4.2 V |
| Pack Energy | Approximately 8.6 kWh |

### Battery Configuration and Modeling by (Battery Builder)

The battery pack was constructed using **MATLAB Simscape Battery Builder** through a hierarchical modeling approach.

#### 1. Cell Configuration

<table>
<tr>
<td width="55%" valign="middle">
Defining the electrical, thermal, and geometrical characteristics of the Samsung INR21700-40T cell.
</td>
<td width="45%" align="center">
<img src="https://github.com/user-attachments/assets/0c0e7c7e-a094-4d28-a52d-6a4d776527ab" width="100%" />
</td>
</tr>
</table>

#### 2. Segment Configuration

<table>
<tr>
<td width="55%" valign="middle">
Grouping individual cells into battery segments to represent the physical pack arrangement.
</td>
<td width="45%" align="center">
<img src="https://github.com/user-attachments/assets/7c0bca83-e11e-4cf0-80f1-7d6e803869f6" width="100%" />
</td>
</tr>
</table>

#### 3. Pack Assembly

<table>
<tr>
<td width="55%" valign="middle">
Combining the battery segments into the complete battery pack configuration.
</td>
<td width="45%" align="center">
<img src="https://github.com/user-attachments/assets/f0baa627-408f-42b3-a60f-d97cb97e1da8" width="100%" />
</td>
</tr>
</table>

### Simscape Battery Model Generation

Using Battery Builder, the configured battery pack was converted into a **Simscape-compatible battery model**, ready for integration into the overall EV powertrain simulation.

The generated model incorporates the battery's electrical parameters, temperature-dependent open-circuit voltage characteristics, thermal properties, and geometric configuration.

#### Generated Battery Model and Simscape Integration

The first image shows the **generated Simscape-compatible battery block**, while the second image shows the **internal structure of the block**, including its underlying battery model.

<table>
<tr>
<td width="40%" align="center" valign="middle">
<img width="766" height="538" alt="image" src="https://github.com/user-attachments/assets/638f7f72-f73d-4804-a5e0-6b8b17a3e90f" />
</td>
<td width="60%" align="center" valign="middle">
<img src="https://github.com/user-attachments/assets/450ca184-ddfd-45a5-9351-832c8e381817" width="100%" />
</td>
</tr>
</table>
The battery model includes electrical parameters, temperature-dependent open-circuit voltage characteristics, thermal properties, and geometric configuration.

## Battery Thermal Management Model
<img width="400" height="300" alt="image" src="https://github.com/user-attachments/assets/7b9e1aab-40ef-4ee6-bc90-73eca1a26f72" /> <img width="300" height="300" alt="image" src="https://github.com/user-attachments/assets/a4d70481-02a8-4278-b6b5-710705a204a2" /> 

The battery pack is air-cooled using a fan array. The cooling system is modeled
in Simscape and coupled to the battery thermal model, so cell temperature
responds to both heat generation and forced convection.

<table>
<tr>
<td width="50%"><img src="https://github.com/user-attachments/assets/cf87a26a-f291-4c31-9d09-4b1b44fdeed8" width="100%" /></td>
<td width="50%"><img  src="https://github.com/user-attachments/assets/c1b328ed-f0b9-4a58-b7eb-d24d1ef151f8"  width="100%" /></td>
</tr>
</table>
*Left: battery system (pack model, SOC/voltage/temperature outputs). Right: cooling fan subsystem.*

### How it works
1. The battery pack receives the load current from the motor and generates heat.
2. Battery temperature (K) is fed to a relay-based fan controller that switches the fans on and off [thresholds: ON at __ °C, OFF at __ °C].
3. An air-flow block uses the fan air speed and the ambient air temperature (from a temperature sensor) to compute the convective heat transfer coefficient (`HC_air`) and the outlet air temperature (`T_air_out`).
4. Both values return to the battery thermal model, closing the thermal loop.

### Cooling Parameters (`air_variables.m`)

| Parameter | Value |
|---|---|
| Pack dimensions (L × W × H) | 0.21 × 0.42 × 0.21 m |
| Fan model | PFR0912XHE-SP00 (92 mm) |
| Fan airflow (per fan) | 185.55 CFM |
| Fan arrangement | 3 fans per row × 2 rows = 6 fans |
| Total airflow | ≈ 1113 CFM (≈ 0.525 m³/s) |
| Pack flow cross-section | 0.0882 m² (0.42 × 0.21 m) |
| Resulting air speed | ≈ 5.96 m/s |
| Nominal heat transfer coefficient | 25·√v ≈ 61 W/(m²·K) |
| Minimum heat transfer coefficient | 5 W/(m²·K) |
| Air density / specific heat | 1.225 kg/m³ / 1005 J/(kg·K) |

### Assumptions
- Fan airflow is based on the manufacturer's free-air rating; real flow through the pack will be lower because of pressure drop.
- Heat transfer coefficient follows a velocity-dependent correlation with a lower bound to avoid unrealistic values at low air speeds.
- Ambient air temperature is [constant at __ °C].

## Driving Cycle Generation (OptimumLap → Simulink)

To evaluate the powertrain and battery under realistic conditions rather than
constant-speed operation, the vehicle speed profile was generated in **OptimumLap**
on the **Silverstone National Circuit** (Formula Student UK) and used as the
driving-cycle input of the Simulink model.

**Workflow:** Track definition → Lap simulation → Export to Excel → Simulink driver input

### Step 1: Track Definition
The Silverstone National Circuit was defined in OptimumLap as a closed circuit
in the forward direction.

<img src="https://github.com/user-attachments/assets/591f6137-423e-4896-bcaa-f26fe41bcca9" width="100%" />

*OptimumLap track setup: Silverstone National Circuit, United Kingdom.*

### Step 2: Lap Simulation
OptimumLap computes the fastest possible lap from the vehicle dynamics and the
track layout, showing where the car accelerates and brakes to minimize lap time.

<table>
<tr>
<td width="50%" align="center">
<img src="https://github.com/user-attachments/assets/fc164211-7ba4-46f9-8b29-e19832a1da6a" width="100%" />
<br><em>Speed vs. elapsed distance</em>
</td>
<td width="50%" align="center">
<img src="https://github.com/user-attachments/assets/6a192065-9b59-4cc2-b884-0ebd27e9040e" width="100%" />
<br><em>Track map colored by speed (≈ 81 to 106 km/h)</em>
</td>
</tr>
</table>

| Metric | Value |
|---|---|
| Minimum speed | ≈ 80.9 km/h |
| Maximum speed | ≈ 105.7 km/h |
| Lap time | ≈ 90 s |
| Lap distance | ≈ 2.6 km |

### Step 3: Export to Excel
The speed-vs-time data from OptimumLap was exported to an Excel sheet and
formatted as the drive-cycle file for the model.

<img width="1000" height="400" alt="image" src="https://github.com/user-attachments/assets/816311af-8310-4e08-ae6b-ba0ca5ca246d" />

*Drive-cycle data exported from OptimumLap.*

### Step 4: Simulink Driver Input
The file is loaded by the **Driver Input** block as the reference speed (`RefSpd`).
The block compares it with the actual vehicle speed and generates the
accelerator and brake pedal commands.

<img src= "https://github.com/user-attachments/assets/b20009eb-2423-40d3-b7a0-6c98617f1a12"  width="60%" />

*Driver Input block with the reference drive cycle.*

## Endurance Validation: Battery SOC and Thermal Behavior

### Why the Endurance Event?
The Formula Student endurance event is the most demanding test of an electric
vehicle's energy and thermal design:

- **Long continuous duration:** about 22 km (~27 laps of approximately 1 km), with no
  cooling breaks, so heat accumulates in the pack.
- **Hard energy budget:** the whole distance must be completed on the 8.6 kWh pack,
  so the SOC test shows whether the pack is sized correctly.
- **Strict classification rule:** a car that cannot keep its lap times within
  **145% of the fastest lap** must leave the event.

If the battery runs out of energy or overheats, the car fails endurance, which
makes this the right scenario for testing the pack and its cooling system.

### Regulation Limits (Formula Student)

| Item | Value |
|---|---|
| Event distance | ≈ 22 km |
| Lap length | ≈ 1 km |
| Lap time limit | 145% of the fastest lap |
| Maximum time for 22 km | ≈ 2,400 s (40 min) |
| Minimum average speed to stay classified | ≈ 33 km/h (22 km ÷ 2,400 s) |

### Benchmark: Formula Student 2024 Endurance

<table>
<tr>
<td width="55%" valign="top">

Timing data from the 2024 endurance event was used to define realistic targets.

| Item | Value |
|---|---|
| Fastest 22 km finish | ≈ 1,649 s (adjusted 1,655 s) |
| Maximum allowed time (145%) | 2,400 s |
| Winner's average speed | ≈ 48 km/h |

Because the winning average speed is about 48 km/h, a **50 km/h** test target is
slightly more demanding than the best real result, so it is a conservative
(worst-case) test of the battery.

</td>
<td width="45%" align="center" valign="middle">
<img src="https://github.com/user-attachments/assets/a26c98db-5e9a-42e9-a61c-1817fd37c012" width="100%" />
<br><em>Formula Student 2024 endurance results.</em>
</td>
</tr>
</table>

### Test Scenario: 50 km/h Endurance Simulation
The full 22 km endurance distance was simulated with a maximum vehicle speed
of 50 km/h in the Simulink model.

| Result | Value |
|---|---|
| Distance completed | 22 km |
| Total time | ≈ 1,615 s (26 min 55 s) |
| Average speed | ≈ 49 km/h |
| Regulation limit | 2,400 s |
| Margin to limit | ≈ 785 s |
| Peak battery temperature | < 35 °C |
| SOC at end of run | [40] % |

Model Results:
<img  src="https://github.com/user-attachments/assets/1cc1220a-2c7e-43c9-ac14-6e8e840b6303" width="100%" />
*Vehicle speed and cumulative distance over the 22 km run.*

<img src="https://github.com/user-attachments/assets/3dfc4078-801c-4938-86b1-d002e2317548" width="100%" />
*Battery temperature and state of charge during the run.*

### Findings
- **Speed and distance:** the car holds a steady pace close to 50 km/h and
  completes the full distance well inside the regulation limit.
- **Thermal behavior:** battery temperature stays below 35 °C, so the air-cooling
  system is sufficient under sustained operation.
- **State of charge:** SOC falls gradually and predictably, so the pack
  completes the event with [40]% remaining, which validates the energy model.

**Conclusion:** the 8.6 kWh, 120s5p pack and its cooling system can complete
a full Formula Student endurance event within the thermal and energy limits.

## Running the Simulation

### Software Requirements
- OptimumLap
- MATLAB
- Simulink
- Simscape and Simscape Battery

### Execution Procedure

1. Clone or download this repository.
2. Open MATLAB and navigate to the project directory.
3. Run `air_variables.m` to initialize the airflow and thermal-related variables.
4. Navigate to the `PACK_samsung_8.6kwh` directory and execute `Batteries_param.m` to initialize the battery parameters.
5. Return to the main project directory.
6. Open `simscape_model.slx`.
7. Run the Simulink simulation.

**Important:** Preserve the original folder structure and all required Battery Builder-generated files to maintain model dependencies.


