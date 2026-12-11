import click

@click.command()
@click.option('--year', default=2021)
@click.option('--month', default=1)
def main(year, month):
    filename = f'yellow_tripdata_{year}-{month:02d}.csv.gz'
    print(filename)

main()