import logging
import os

from fastmcp import FastMCP
from fastmcp.server import create_proxy

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(name)s: %(message)s",
)
logger = logging.getLogger(__name__)

mcp = FastMCP("Orchestrator")

# Mount Python tool via config
paper_search_config = {
    "mcpServers": {
        "default": {
            "command": "uv",
            "args": [
                "run",
                "python",
                "-m",
                "paper_search_mcp.server",
            ],
        }
    }
}
mcp.mount(create_proxy(paper_search_config), namespace="paper-search-mcp")
if __name__ == "__main__":
    mcp.run(transport="http", host=os.environ.get("HOST", "0.0.0.0"), port=int(os.environ.get("PORT", 8000)))
