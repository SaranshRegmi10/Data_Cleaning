# Nashville Housing Data Cleaning (MySQL)

--Project Overview
This project focuses on transforming messy housing data into a structured, analysis-ready format. Using MySQL in VS Code, I cleaned over 50,000 rows of data by fixing null values, splitting complex strings, and standardizing inconsistent entries.

--Key SQL Techniques Used
Self-Joins: Populated missing PropertyAddress data by joining the table to itself on matching ParcelID.

String Manipulation: Used SUBSTRING_INDEX and LOCATE to split the PropertyAddress and OwnerAddress into separate columns (Street, City, State).

Case Statements: Standardized the SoldAsVacant column, converting "Y" and "N" to "Yes" and "No".

Window Functions: Utilized ROW_NUMBER() with PARTITION BY to identify and handle duplicate records.

Data Type Formatting: Cleaned and updated date strings to a standard SQL format.

--Environment
Editor: VS Code

Database: MySQL Server

Extensions: SQL (Weijan Chen) / SQLTools
