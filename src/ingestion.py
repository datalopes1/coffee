from pathlib import Path

import dlt
from dlt.sources.filesystem import filesystem, read_csv
from dotenv import load_dotenv
from loguru import logger

from src.utils import excel_to_csv

PROJECT_DIR = Path(__file__).resolve().parents[1]
load_dotenv(PROJECT_DIR / ".env")
LOG_DIR = PROJECT_DIR / "logs"
RAW_DIR = PROJECT_DIR / "data" / "raw"
BUCKET_DIR = PROJECT_DIR / "data" / "processed"
DATABASE_DIR = PROJECT_DIR / "data" / "database"
BUCKET_URL = str(BUCKET_DIR)

LOG_DIR.mkdir(parents=True, exist_ok=True)
DATABASE_DIR.mkdir(parents=True, exist_ok=True)

logger.add(f"{LOG_DIR}/ingestion.log")


@dlt.source(name="raw")
def load_raw():
    @dlt.resource(name="sales", write_disposition="replace")
    def load_sales():
        source = filesystem(bucket_url=BUCKET_URL, file_glob="*.csv") | read_csv()
        for row in source:
            yield row

    return load_sales()


def main():
    pipeline = dlt.pipeline(
        pipeline_name="coffee",
        destination="postgres",
        dataset_name="raw",
        progress="tqdm",
        dev_mode=False,
    )

    logger.info("Iniciando ingestão de dados.")
    load_info = pipeline.run(data=load_raw())
    logger.info("Load info: {}", load_info)

    try:
        df = pipeline.dataset().sales.df()
        print(f"Total de registros: {len(df)}")
        print(f"Total de transações únicas: {df['transaction_id'].nunique()}")
        print(f"Primeiros registros: \n{df.head()}")
    except Exception as e:
        logger.error("Erro na validação dos dados: {}", e)
        logger.info("Dados carregados, mas validação falhou.")
    return pipeline


if __name__ == "__main__":
    try:
        excel_to_csv(RAW_DIR)
        main()
    except Exception:
        logger.exception("Erro na ingestão dos dados: ")
        raise
