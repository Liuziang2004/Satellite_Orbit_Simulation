# Satellite Orbit Simulation

## Introduction | 项目简介

This project is a MATLAB-based simulation program for visualizing the orbits of different satellites around Earth in a 3D scene.  
The program models multiple satellite types with Keplerian orbital elements and provides an interactive interface for orbit observation.

本项目是一个基于 MATLAB 的卫星轨道仿真程序，用于在三维场景中可视化不同卫星绕地球运行的轨道。  
程序基于开普勒轨道根数对多种类型卫星进行建模，并提供交互式界面，便于观察和分析轨道形状与运动特征。

---

## Features | 主要功能

- 3D visualization of satellites orbiting Earth  
- Real-time simulation with adjustable time speed  
- Multiple orbit types in one scene  
- Built-in Earth model using MATLAB `topo.mat`  
- Satellite visibility control with checkboxes  
- Orbit visibility switch  
- Preset camera views for observing orbital planes  

- 三维显示多颗卫星绕地球运行  
- 支持实时仿真与时间流速调节  
- 可同时展示多种不同轨道类型  
- 使用 MATLAB 内置 `topo.mat` 构建地球模型  
- 支持通过勾选框控制卫星显示与隐藏  
- 支持统一控制轨道显示与隐藏  
- 支持预设相机视角观察轨道平面  

---

## Satellite Types Included | 当前包含的卫星类型

- LEO (Low Earth Orbit)  
- MEO (Medium Earth Orbit)  
- GEO (Geostationary Orbit)  
- IGSO (Inclined Geosynchronous Orbit)  
- HEO (Highly Elliptical Orbit)

- 低轨道（LEO）  
- 中轨道（MEO）  
- 地球静止轨道（GEO）  
- 倾斜地球同步轨道（IGSO）  
- 高椭圆轨道（HEO）

---

## Modeling Method | 建模方法

The simulation uses the Keplerian orbit model.  
Each satellite is described by orbital elements such as semi-major axis, eccentricity, inclination, RAAN, argument of perigee, and mean anomaly.  
The program calculates the satellite position over time and transforms it into the Earth-centered inertial coordinate system for visualization.

本项目采用开普勒轨道模型。  
每颗卫星通过半长轴、偏心率、倾角、升交点赤经、近地点幅角和平均近点角等轨道根数进行描述。  
程序根据时间推进卫星位置，并将其转换到地心惯性坐标系中进行三维可视化。

---

## Requirements | 运行环境

- MATLAB  
- MATLAB built-in `topo.mat` dataset  

- MATLAB  
- MATLAB 内置 `topo.mat` 数据集  

---

## How to Run | 运行方法

1. Open the project in MATLAB.  
2. Make sure the main script/function file is in the current working folder.  
3. Run:

```matlab
simu1_1
