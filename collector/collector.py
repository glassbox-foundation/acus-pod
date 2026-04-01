"""ACUS Pod - Data Collector (placeholder)"""

import logging

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)


def main():
    logger.info("ACUS Pod collector starting...")
    # TODO: Fitbit sync, Apple Health import, CSV import


if __name__ == "__main__":
    main()
