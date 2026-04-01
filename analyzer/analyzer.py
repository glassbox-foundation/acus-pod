"""ACUS Pod - Health Analyzer (placeholder)"""

import os
import logging

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

AI_PROVIDER = os.environ.get("AI_PROVIDER", "none")


def main():
    logger.info("ACUS Pod analyzer starting (AI: %s)...", AI_PROVIDER)
    # TODO: sleep analysis, habit alerts, health snapshot
    # When AI_PROVIDER != "none", use LLM for richer insights


if __name__ == "__main__":
    main()
