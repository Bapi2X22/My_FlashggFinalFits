import os

# Years and mass points
years = ["2016", "2017", "2018"]
mass_points = list(range(20, 65, 5))  # 20 to 60 inclusive

# Read template
with open("config_test_2018_mine.py", "r") as f:
    template = f.read()

for year in years:
    for m in mass_points:
        content = template


        content = content.replace(
            "_mass = '60'",
            f"_mass ='{m}'"
        )

        # Replace year definition
        content = content.replace(
            "_year = '2018'",
            f"_year = '{year}'"
        )

        ul_year = year[-2:]

        # Replace inputWSDir
        content = content.replace(
            "WHM60-RunIISummer20UL18NanoAODv2/ws_WHM60Y2018/",
            f"WHM{m}-RunIISummer20UL{ul_year}NanoAODv2/ws_WHM{m}Y{year}/"
        )

        # Replace year field explicitly (safe)
        content = content.replace(
            "'year':'%s'%_year",
            f"'year':'{year}'"
        )

        # Replace massPoints
        content = content.replace(
            "'massPoints':'60'",
            f"'massPoints':'{m}'"
        )

        # Output filename
        outname = f"config_test_{year}_M{m}.py"

        with open(outname, "w") as fout:
            fout.write(content)

        print(f"Created {outname}")

