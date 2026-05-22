import os

# Years and mass points
years = ["2024"]
mass_points = [15, 20, 30, 45, 60]

# Read template
with open("config_test_2024_mine.py", "r") as f:
    template = f.read()

for year in years:
    for m in mass_points:
        content = template


        content = content.replace(
            "_mass = '15'",
            f"_mass ='{m}'"
        )

        # Replace year definition
        content = content.replace(
            "_year = '2018'",
            f"_year = '{year}'"
        )

        # Replace inputWSDir
        content = content.replace(
            "WH-2024M15/diphoton/ws_WHM15Y2024",
            f"WH-2024M{m}/diphoton/ws_WHM{m}Y{year}/"
        )

        # Replace year field explicitly (safe)
        content = content.replace(
            "'year':'%s'%_year",
            f"'year':'{year}'"
        )

        # Replace massPoints
        content = content.replace(
            "'massPoints':'15'",
            f"'massPoints':'{m}'"
        )

        # Output filename
        outname = f"config_test_{year}_M{m}.py"

        with open(outname, "w") as fout:
            fout.write(content)

        print(f"Created {outname}")

