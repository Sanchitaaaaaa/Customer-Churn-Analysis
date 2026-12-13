
import os
import csv

from pyspark.sql import SparkSession
from pyspark.sql.functions import (
    col,
    trim,
    when,
    count,
    sum as spark_sum,
    round as spark_round
)

# 1. Start Spark
spark = SparkSession.builder \
    .appName("Customer Churn Analysis") \
    .master("local[*]") \
    .getOrCreate()

spark.sparkContext.setLogLevel("ERROR")


# 2. Set project paths
project_path = os.path.dirname(
    os.path.dirname(os.path.abspath(__file__))
)

file_path = os.path.join(
    project_path, "data", "customer_churn.csv"
)

output_path = os.path.join(
    project_path, "reports", "pyspark_results"
)

os.makedirs(output_path, exist_ok=True)


# 3. Load customer data
df = spark.read.csv(
    file_path,
    header=True,
    inferSchema=True
)

print("\n========== ORIGINAL DATA ==========")
print("Total Customers:", df.count())
print("Total Columns:", len(df.columns))


# 4. Clean TotalCharges
df = df.withColumn(
    "TotalCharges",
    when(trim(col("TotalCharges")) == "", None)
    .otherwise(trim(col("TotalCharges")).cast("double"))
)


# 5. Remove duplicate customer records
df = df.dropDuplicates(["customerID"])

print("\n========== CLEANED DATA ==========")
print("Total Customers:", df.count())

print(
    "Missing TotalCharges:",
    df.filter(col("TotalCharges").isNull()).count()
)


# 6. Reusable churn analysis function
def analyse_churn(data, group_column, analysis_name, file_name):

    result = data.groupBy(group_column).agg(
        count("*").alias("Total_Customers"),

        spark_sum(
            when(col("Churn") == "Yes", 1).otherwise(0)
        ).alias("Churned_Customers")
    )

    result = result.withColumn(
        "Churn_Rate_Percent",
        spark_round(
            col("Churned_Customers") * 100 /
            col("Total_Customers"), 2
        )
    )

    print(f"\n========== {analysis_name} ==========")

    result.orderBy(
        col("Churn_Rate_Percent").desc()
    ).show(truncate=False)

    # Save results using Python CSV
    save_file = os.path.join(
        output_path, file_name + ".csv"
    )

    with open(
        save_file,
        "w",
        newline="",
        encoding="utf-8"
    ) as file:

        writer = csv.DictWriter(
            file,
            fieldnames=result.columns
        )

        writer.writeheader()

        for row in result.collect():
            writer.writerow(row.asDict())

    print("Results saved to:", save_file)


# 7. Churn by contract
analyse_churn(
    df,
    "Contract",
    "CHURN BY CONTRACT",
    "churn_by_contract"
)


# 8. Create tenure groups
df = df.withColumn(
    "Tenure_Group",

    when(col("tenure") <= 12, "0-12 Months")
    .when(col("tenure") <= 24, "13-24 Months")
    .when(col("tenure") <= 48, "25-48 Months")
    .otherwise("49-72 Months")
)


# 9. Churn by tenure group
analyse_churn(
    df,
    "Tenure_Group",
    "CHURN BY TENURE GROUP",
    "churn_by_tenure"
)


# 10. Churn by payment method
analyse_churn(
    df,
    "PaymentMethod",
    "CHURN BY PAYMENT METHOD",
    "churn_by_payment"
)


# 11. Churn by internet service
analyse_churn(
    df,
    "InternetService",
    "CHURN BY INTERNET SERVICE",
    "churn_by_internet"
)


# 12. Stop Spark
spark.stop()

print("\n======================================")
print("PySpark Analysis Completed Successfully!")
print("All results saved in reports/pyspark_results")
print("======================================")
