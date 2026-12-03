# EV Battery Pack Modeling and Powertrain Simulation
### Formula Student Electric Vehicle – MATLAB, Simulink & Simscape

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

### Battery Configuration and Modeling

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

## Electrical and Thermal Modeling

The battery model incorporates:

- State-of-charge-dependent open-circuit voltage characteristics.
- Temperature-dependent battery electrical parameters.
- Electrical behavior and energy storage.
- Thermal mass and heat generation.
- Heat dissipation and cooling considerations.
- Battery geometry and thermal conduction paths.

Cooling fan positioning and airflow considerations were also incorporated into the thermal modeling approach.

## Driving Cycle Generation and Battery Evaluation

The vehicle speed profile obtained from the OptimumLap Silverstone simulation was used as a driving-cycle input for the EV powertrain and battery modelling.

This allowed the battery pack model to be evaluated under a representative Formula Student track-driving scenario rather than relying exclusively on constant-speed operating conditions.
<img width="1088" height="517" alt="image" src="https://github.com/user-attachments/assets/591f6137-423e-4896-bcaa-f26fe41bcca9" />
The simulation computed the fastest possible lap based on vehicle dynamics and track layout, 
highlighting how the car would optimally accelerate and decelerate through different sections 
to minimize lap time

<img width="1068" height="550" alt="image" src="https://github.com/user-attachments/assets/fc164211-7ba4-46f9-8b29-e19832a1da6a" />

<img width="947" height="575" alt="image" src="https://github.com/user-attachments/assets/6a192065-9b59-4cc2-b884-0ebd27e9040e" />

## EV Powertrain Simulation

The generated Simscape battery model was integrated into a larger Simulink vehicle simulation environment.

The integrated simulation includes:

- **Battery Pack Model:** Represents the electrical and thermal behavior of the Samsung 40T battery pack.
- **Motor Model:** Represents the traction motor response to vehicle power and torque demands.
- **Vehicle Dynamics Model:** Simulates vehicle response to traction and braking forces.


## Running the Simulation

### Software Requirements

- MATLAB
- Simulink
- Simscape
- Simscape Battery
- Required MATLAB toolboxes and dependencies for the model

### Execution Procedure

1. Clone or download this repository.
2. Open MATLAB and navigate to the project directory.
3. Run `air_variables.m` to initialize the airflow and thermal-related variables.
4. Navigate to the `PACK_samsung_8.6kwh` directory and execute `Batteries_param.m` to initialize the battery parameters.
5. Return to the main project directory.
6. Open `simscape_model.slx`.
7. Run the Simulink simulation.

**Important:** Preserve the original folder structure and all required Battery Builder-generated files to maintain model dependencies.

## Tools and Technologies

- MATLAB
- Simulink
- Simscape
- Simscape Battery
- Simscape Battery Builder
- OptimumLap
- Formula Student Vehicle Dynamics

## Project Documentation

The accompanying engineering report documents the battery pack design, cell characterization, electrical and thermal modeling, geometric configuration, Simscape model generation, and EV powertrain simulation.

## Application

This project was developed as part of a Formula Student Electric Vehicle powertrain design and simulation study, focusing on battery system modeling and vehicle-level performance evaluation under realistic racing conditions.

---

**Author:** Belal Hossam El-Din Farouk

**Field:** Automotive Engineering | Electric Vehicle Powertrain | Battery Modeling and Simulation
