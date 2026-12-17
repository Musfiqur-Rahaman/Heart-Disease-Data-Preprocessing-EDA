
# Heart Disease Data Preprocessing & Exploratory Data Analysis

## Project Overview

This project focuses on data preprocessing and exploratory data analysis (EDA) of a heart disease dataset using R.

The main objective is to improve data quality, handle missing values, identify and treat outliers, and explore patterns and distributions within the dataset.

## Project Objectives

- Inspect and understand the dataset.
- Identify and handle missing values.
- Detect and treat outliers using the IQR method.
- Handle invalid and inconsistent data.
- Remove duplicate records.
- Perform categorical encoding and numerical normalization.
- Explore data distributions and relationships through visualization.

## Dataset Description

The dataset contains clinical and demographic attributes related to heart disease.

**Main Features:**
- Age
- Sex
- Chest Pain Type (cp)
- Resting Blood Pressure (trestbps)
- Cholesterol (chol)
- Fasting Blood Sugar (fbs)
- Resting ECG (restecg)
- Maximum Heart Rate (thalach)
- Exercise-Induced Angina (exang)
- Oldpeak
- Slope
- Number of Major Vessels (ca)
- Thalassemia (thal)
- Target (Heart Disease Class)

## Data Preprocessing

The following preprocessing techniques were applied:

1. Data Inspection and Understanding
2. Missing Value Detection and Median Imputation
3. Outlier Detection and Treatment using IQR
4. Handling Invalid Blood Pressure Values
5. Duplicate Record Removal
6. Categorical Data Encoding
7. Min-Max Normalization of Numerical Features

## Exploratory Data Analysis (EDA)

Exploratory analysis was performed using:

- Descriptive Statistics
- Histograms
- Bar Charts
- Boxplots
- Feature Distribution Analysis
- Heart Disease Target Distribution
- Comparison of Age, Cholesterol, Heart Rate, and Other Features

## Train-Test Split

The dataset was randomly divided into training and testing subsets using a 70:30 ratio with a fixed random seed.

Note: The split is included as part of the original project workflow. Preprocessing was performed before the split, so the resulting subsets should not be treated as leakage-free inputs for predictive model evaluation.

## Tools & Technologies

- R Programming
- RStudio
- dplyr
- Base R Visualization
- Statistical Data Analysis

## Project Files

- R Script: Main data preprocessing and EDA implementation.
- `heart_dataset_with_issues_final.csv`: Dataset used for analysis.
- `final_project_report.pdf`: Project documentation and report.

## How to Run

1. Download or clone this repository.
2. Open the R script in RStudio.
3. Install the required package if it is not already installed:

   ```r
   install.packages("dplyr")
   ```

4. Run the script.
5. When prompted, select `heart_dataset_with_issues_final.csv` from the project folder.

## Project Scope

This is an academic data preprocessing and exploratory data analysis project. It focuses on data cleaning, statistical exploration, and visualization rather than building a clinical diagnostic or predictive system.

---

**Project Type:** Academic Data Science Project  
**Programming Language:** R
