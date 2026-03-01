Project Overview

• This project analyzes environmental pollution data of India using MySQL.
• The dataset includes district, state, Current AQI, Most AQI Reached, and Major Source of Pollution.
• The objective was to perform structured data cleaning and analytical querying to identify pollution trends and regional variations.
• SQL was used to transform raw data into meaningful insights for environmental assessment.

Database Modifications

• Added a new column “category” using ALTER TABLE to classify AQI levels into:

Good

Satisfactory

Moderately Polluted

Poor

Very Poor

Severe
• Classification was implemented using a CASE statement based on Current AQI values.
• Added a “base_district” column to clean district names using the SUBSTRING_INDEX function.
• Improved grouping accuracy and consistency of district-level analysis.

SQL Concepts Used

• SELECT statements for data retrieval
• Aggregate functions: AVG, MAX, COUNT
• GROUP BY and ORDER BY clauses
• Subqueries for national average comparison
• CASE statements for AQI categorization
• ALTER TABLE for structural modifications
• String functions for data cleaning

Key Analytical Queries Performed

• Identified top 10 most polluted districts in India based on Current AQI.
• Calculated average AQI for each state.
• Ranked major sources of pollution based on average AQI impact.
• Counted number of districts in high pollution categories.
• Determined districts with highest average Current AQI.
• Measured AQI recovery using difference between Most AQI Reached and Current AQI.
• Identified districts where Current AQI exceeds the national average.

Key Insights

• Certain districts consistently record very high AQI levels.
• Some states show significantly higher pollution averages.
• Major pollution sources strongly influence AQI variation.
• Several districts exceed the national average AQI.
• AQI recovery trends indicate improvement in selected regions.

Conclusion

• This project demonstrates practical application of MySQL for real-world environmental data analysis.
• It highlights database modification, structured querying, and analytical problem-solving skills.
• The analysis supports data-driven understanding of pollution patterns across India.
