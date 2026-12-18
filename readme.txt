# Are We Deep in What We Say, but Shallow in What We Decide? Looking for Love Through the ROC Curve

## Contributors

This project was collaboratively developed as an undergraduate thesis at Marmara University, Department of Statistics.

- **Gökşin Kalyon** – Data analysis, statistical modeling and project development.
- **Enes Cavlı** – Project development,machine learning, data analysis, and research contributions.


Both contributors participated in the research and development of this project.

**An analysis of romantic partner preferences, self-perceptions, and decision-making behavior using statistical and machine learning methods on Speed Dating experiment data.**

## Project Overview

This undergraduate thesis investigates whether the qualities people claim to value in a romantic partner align with the decisions they make during real-life interactions. Using data from a Speed Dating experiment, the project examines participants' stated preferences, their perceptions of the opposite gender's expectations, their self-ratings, and the evaluations and decisions they make during the experiment.

The central research question is:

> Do people actually make romantic partner choices based on the qualities they say they value?

The project follows an analytical workflow that combines exploratory and descriptive analysis, data preprocessing, statistical modeling, and the comparison of classification algorithms.

## Research Questions

- Which qualities do female and male participants report valuing in a potential partner?
- What qualities do participants believe the opposite gender values?
- How do participants rate their own attributes, and do these ratings differ by gender?
- Which attributes stand out among the people participants positively evaluate?
- To what extent do stated preferences differ from evaluations made during actual interactions?
- Can participants' decisions during the experiment be predicted using their evaluations and like scores?

## Dataset

The project uses participant and interaction data from a Speed Dating experiment.

The main groups of variables used in the analysis include:

| Variable group | Description |
|---|---|
| Participant information | Participant ID, partner ID, gender, and experimental wave (`wave`) |
| Stated preferences | Importance assigned to attractiveness, sincerity, intelligence, fun, ambition, and shared interests |
| Perceived expectations | Participants' beliefs about how much the opposite gender values these attributes |
| Self-assessments | Participants' ratings of their own attributes |
| Interaction evaluations | Attribute ratings and like evaluations given to partners |
| Decision variable | The decision made at the end of an interaction (`dec`) |

**Note:** The R script assumes that the dataset has already been loaded into the R environment under the object name `speeddatingdata_proje`. The original dataset source and its usage/license terms should be documented before publishing the repository.

## Analysis Workflow

### 1. Data Preparation and Sample Selection

- Duplicate participant records were checked using participant ID (`iid`).
- Participants and their partners were handled as separate groups and combined into a common structure where required.
- Experimental waves with different rating procedures were separated.
- For selected comparisons, waves with more homogeneous conditions and specific experimental conditions (`condtn`) were used.
- Missing observations were assessed according to the requirements of each analysis.

### 2. Descriptive Analysis and Visualization

The following evaluations were compared across female and male participants:

- Attributes participants reported looking for in the opposite gender
- Attributes participants believed the opposite gender valued
- Participants' ratings of their own attributes
- Attributes of partners who received positive decisions during interactions

Mean values were calculated, and gender-based comparative visualizations were created using `ggplot2`.

### 3. Comparing Stated Preferences with Observed Preferences

Participants' stated preferences were compared with the attributes of partners they evaluated positively during the experiment.

To make comparisons across different rating scales, selected variables were rescaled to a 1–10 range. The comparisons were conducted using observations from the same or similar experimental conditions where possible.

### 4. Missing Data Analysis and Preprocessing

For the classification stage:

- The proportion of missing observations was examined.
- Little's MCAR-related assessment was conducted using the `MissMech` package.
- Predictive Mean Matching (PMM), implemented through the `mice` package, was used for missing-value imputation.
- The class distribution of the target variable was examined.
- The `ROSE` package was used to address class imbalance through resampling.
- Multicollinearity was assessed using Variance Inflation Factor (VIF) values.

### 5. Statistical Modeling and Machine Learning

The target variable is `dec`, representing the decision made at the end of an interaction.

A logistic regression model was first fitted to examine the relationship between the explanatory variables and the decision outcome.

The following classification algorithms were then compared:

| Model | Purpose |
|---|---|
| Logistic Regression | Modeling decision probabilities and examining variable relationships |
| Random Forest | Classification by combining multiple decision trees |
| Support Vector Machine (SVM) | Modeling the separation between classes |
| k-Nearest Neighbors (k-NN) | Classifying observations based on their nearest neighbors |

The data was divided into training and test sets, and model performance was evaluated comparatively.

### 6. Model Evaluation

The following metrics and tools were used to assess classification performance:

- Confusion Matrix
- Accuracy
- Sensitivity and Specificity
- ROC (Receiver Operating Characteristic) Curve
- AUC (Area Under the Curve)

These measures help evaluate not only overall classification accuracy but also how effectively each model distinguishes between positive and negative classes.

## Tools and R Packages

- **R**
- **dplyr:** Data manipulation and transformation
- **ggplot2:** Data visualization
- **gridExtra:** Arranging visualizations
- **MissMech:** Assessing missing-data mechanisms
- **mice:** Missing-data imputation
- **ROSE:** Resampling to address class imbalance
- **car:** VIF and multicollinearity assessment
- **caret:** Model training and performance evaluation
- **randomForest:** Random Forest classification
- **e1071:** SVM implementation
- **class:** k-NN implementation
- **pROC:** ROC and AUC analysis

## How to Run

1. Open R or RStudio.
2. Obtain the Speed Dating dataset and load it into the R environment as `speeddatingdata_proje`.
3. Open `projeescript.R`.
4. Install the required R packages.
5. Run the analysis steps in sequence.

Example package installation:

```r
packages <- c(
  "dplyr", "ggplot2", "gridExtra", "MissMech",
  "mice", "ROSE", "car", "caret",
  "e1071", "randomForest", "pROC", "class"
)

install.packages(packages)
```

**Important:** The R script does not include a command to import the dataset; it assumes the data is already available in the environment. Make sure the dataset is loaded under the expected object name before running the script. Since package installation commands are included within the analysis script, installing dependencies in advance provides a cleaner workflow.

## General Findings and Scope

The descriptive analyses explore differences between female and male participants' stated partner preferences and examine whether their perceptions of the opposite gender's expectations differ from their own preferences.

The interaction data is used to investigate which attributes are associated with partners receiving positive evaluations. This provides a basis for examining potential differences between stated preferences and evaluations made during actual interactions.

The machine learning stage compares the performance of different classification algorithms in predicting the decision variable.

> The R script contains the analysis and modeling workflow. Exact numerical findings and model performance values are not reported here because a final results table and verified metrics are not included in the script itself.

## Limitations and Methodological Considerations

- The analyses are limited to the selected experimental waves and conditions. Not all waves should be assumed to follow the same rating procedure.
- Differences in rating scales and the chosen rescaling approach may affect interpretation.
- Missing-data imputation and class-balancing procedures should be considered when interpreting model performance.
- To prevent data leakage, resampling should be performed only on the training data.
- For ROC/AUC calculations, predicted probabilities for the positive class are generally more informative than predicted class labels.
- In the k-NN stage, the test set should be transformed using the scaling parameters estimated from the training set.

These considerations are important for interpreting the findings and improving the reproducibility of the analysis.

## Repository Structure

```text
.
├── README.md
└── projeescript.R
```

The dataset is not included in this repository. Its source, size, and license terms should be checked before redistribution.

## Keywords

`Statistics` `Data Analysis` `R` `Machine Learning` `Speed Dating` `Logistic Regression` `Random Forest` `SVM` `KNN` `ROC Curve` `AUC` `Classification` `Data Visualization` `Missing Data Analysis` `Imbalanced Data`

---

**Project Type:** Undergraduate Thesis  
**Field:** Statistics, Data Analysis, and Machine Learning  
**University:** Marmara University – Department of Statistics