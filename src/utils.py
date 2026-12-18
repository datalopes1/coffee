from pathlib import Path

import pandas as pd
from loguru import logger

PROJECT_DIR = Path(__file__).resolve().parents[1]
OUTPUT_DIR = PROJECT_DIR / "data" / "processed"
LOG_DIR = PROJECT_DIR / "logs"


OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
LOG_DIR.mkdir(parents=True, exist_ok=True)

logger.add(f"{LOG_DIR}/utils.log")


def excel_to_csv(excel_dir: str) -> None:
    input_path = Path(excel_dir)
    try:
        logger.info("Iniciando a conversão dos arquivos Excel para CSV.")
        for file in sorted(input_path.glob("*.xlsx")):
            logger.info("Processando o arquivo: {}", file.name)
            _temp_df = pd.read_excel(file)
            _temp_df.to_csv(f"{OUTPUT_DIR}/{file.stem}.csv", index=False)
        logger.success("Conversão de arquivos bem sucedida.")
        logger.info("Arquivos salvos em: {}", OUTPUT_DIR)
    except Exception:
        logger.exception("Erro na conversão dos dados: ")
        raise
