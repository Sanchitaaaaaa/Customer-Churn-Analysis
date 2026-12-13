
import os
import csv
import shutil

from pyspark.sql import SparkSession
from pyspark.sql.functions import (
    col,
    trim,
    when,
    count,
    sum as spark_sum,
    round as spark_round
)

# ==================================================
# 1. START SPARK
# ==================================================

spark = SparkSession.builder \
    .appName("Customer Churn Medallion Pipeline") \
    .master("local[*]") \
    .getOrCreate()

spark.sparkContext.setLogLevel("ERROR")


# ==================================================
# 2. PROJECT PATHS
# ==================================================

project_path = os.path.dirname(
    os.path.dirname(os.path.abspath(__file__))
)

source_file = os.path.join(
    project_path, "data", "customer_churn.csv"
)

bronze_path = os.path.join(
    project_path, "data", "bronze"
)

silver_path = os.path.join(
    project_path, "data", "silver"
)

gold_path = os.path.join(
    project_path, "data", "gold"
)

reports_path = os.path.join(
    project_path, "reports", "pyspark_results"
)

for folder in [
    bronze_path,
    silver_path,
    gold_path,
    reports_path
]:
    os.makedirs(folder, exist_ok=True)


# ==================================================
# 3. BRONZE LAYER - RAW DATA
# ==================================================

print("\n========== BRONZE LAYER ==========")

bronze_file = os.path.join(
    bronze_path, "customer_churn_raw.csv"
)

shutil.copy2(source_file, bronze_file)

bronze_df = spark.read.csv(
    bronze_file,
    header=True,
    inferSchema=True
)

print("Raw Customers:", bronze_df.count())
print("Raw Columns:", len(bronze_df.columns))
print("Bronze data saved successfully.")


# ==================================================
# 4. SILVER LAYER - CLEANED DATA
# ==================================================

print("\n========== SILVER LAYER ==========")

silver_df = bronze_df.withColumn(
    "TotalCharges",
    when(
        trim(col("TotalCharges")) == "",
        None
    ).otherwise(
        trim(col("TotalCharges")).cast("double")
    )
)

silver_df = silver_df.dropDuplicates(
    ["customerID"]
)

# Add tenure groups
silver_df = silver_df.withColumn(
    "Tenure_Group",
    when(col("tenure") <= 12, "0-12 Months")
    .when(col("tenure") <= 24, "13-24 Months")
    .when(col("tenure") <= 48, "25-48 Months")
    .otherwise("49-72 Months")
)

silver_output = os.path.join(
    silver_path, "customer_churn_cleaned"
)

silver_df.write \
    .mode("overwrite") \
    .option("header", True) \
    .csv(silver_output)

print("Cleaned Customers:", silver_df.count())

print(
    "Missing TotalCharges:",
    silver_df.filter(
        col("TotalCharges").isNull()
    ).count()
)

print("Silver data saved successfully.")


# ==================================================
# 5. GOLD LAYER - BUSINESS AGGREGATIONS
# ==================================================

print("\n========== GOLD LAYER ==========")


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
            col("Total_Customers"),
            2
        )
    )

    print(f"\n========== {analysis_name} ==========")

    result.orderBy(
        col("Churn_Rate_Percent").desc()
    ).show(truncate=False)

    # Save aggregated data in Gold
    gold_output = os.path.join(
        gold_path, file_name
    )

    result.write \
        .mode("overwrite") \
        .option("header", True) \
        .csv(gold_output)

    # Preserve existing single CSV report format
    report_file = os.path.join(
        reports_path, file_name + ".csv"
    )

    with open(
        report_file,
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

    print("Gold data saved:", gold_output)
    print("Report saved:", report_file)


# ==================================================
# 6. GENERATE GOLD BUSINESS REPORTS
# ==================================================

analyse_churn(
    silver_df,
    "Contract",
    "CHURN BY CONTRACT",
    "churn_by_contract"
)

analyse_churn(
    silver_df,
    "Tenure_Group",
    "CHURN BY TENURE GROUP",
    "churn_by_tenure"
)

analyse_churn(
    silver_df,
    "PaymentMethod",
    "CHURN BY PAYMENT METHOD",
    "churn_by_payment"
)

analyse_churn(
    silver_df,
    "InternetService",
    "CHURN BY INTERNET SERVICE",
    "churn_by_internet"
)


# ==================================================
# 7. STOP SPARK
# ==================================================

spark.stop()

print("\n======================================")
print("MEDALLION PIPELINE COMPLETED!")
print("Bronze: Raw customer data")
print("Silver: Cleaned customer data")
print("Gold: Aggregated churn analysis")
print("Reports: reports/pyspark_results")
print("======================================")
