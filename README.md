# Thank you for reviewing my project!

My main goal with posting this on github is to display how I handle SQL coding tasks by attempting to analyze data. All of this code was written by me.

- The question my teacher provided was to see if we could help  a fraud investigation team best focus their efforts on the most severe  fraud. 
- The original assignment has been provided for added context


## Reviewing the code
- Start by looking at the outlierCounties SQL file.
  - In this file the thought process, was to create my metric of choice in the 1st cte.
  - followed by finding the 1st, 2nd, and 3rd quartiles
  - In the main query a calculation was done to find a metric used to find the outliers themselves.
    - with the metric created a filter was done to only look at the most extreme counties.
- Looking at the Outlierpeople query.
  -  Now that we know what  counties in minnesota,  iowa, and  wisconsin received the most  disproportionate amount of aid
    - we will move onto finding the farmers within those counties that received the most disproportionate amount of aid.
  - The OutlierCounties query was used as the base, and the 1st 3 CTE's are essentially the same the outlier counties query.
    - The output of those 1st 3 CTE's is just used to find the counties that received  a disproportionate amount of aid.
  - From there the same steps were done to create a understanding of which farmers received the most  disproportionate amount of aid.
  - a key difference is that in this case, we only compared farmers within each  county to one another, weather patterns could vary from county to county

Limitations: 
- As part of the class I was forced to  conduct this  analysis inside of SQL.
- However, if I was to do this again, I would  prefer to conduct some form of clustering and dimension reduction analysis in python
  - I really feel that this dataset would be fairly well fit for that type of analysis
- There was a limitation in the data, there was a very small number of farmers that received a disproportionate amount of the financial aid disbursements
  - To use a metric to find the outliers that can be robust against this skewness an Inter Quartile Range metric was used. 

Disclaimer:
- This is public data.
- However, with this being a touchy topic surrounding a statement of potential fraud based soley off of a overly-simplified outlier analysis.
  - Any identifying information from the farmers was redacted, and the raw data will not be provided.
  - Images of the resulting data were provided instead where individual farmers could not be identified.
