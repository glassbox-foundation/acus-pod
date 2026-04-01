"""ACUS Pod - Telegram Bot (placeholder)"""

import os
import logging

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)


def main():
    token = os.environ.get("TELEGRAM_TOKEN")
    if not token:
        logger.error("TELEGRAM_TOKEN not set")
        return
    logger.info("ACUS Pod bot starting...")
    # TODO: implement commands (/waga, /cisnienie, /dieta, /nawyk, /status)


if __name__ == "__main__":
    main()
