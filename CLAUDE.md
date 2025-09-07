# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Python package called "agentic-flow" that provides building blocks for agentic systems, specifically focused on Model Control Protocol (MCP) client functionality and LLM message management.

## Development Commands

### Installation and Setup
```bash
pip install -e .                    # Install package in development mode
pip install -e ".[dev]"             # Install with development dependencies
pip install -e ".[test]"            # Install with test dependencies
```

### Building
```bash
python -m build                     # Build the package
```

### Testing
```bash
pytest                              # Run all tests
pytest tests/                       # Run tests in tests directory
```

### Running the Application
```bash
agentic-flow                      # Run main entry point (references agentic_flow.main:app - not yet implemented)
python hello.py                     # Run the hello script
```

## Code Architecture

### Core Components

#### MCPClient (`src/agentic_flow/mcp_client.py`)
- **Purpose**: Simplified client for connecting to MCP (Model Control Protocol) endpoints
- **Transport Types**:
  - SSE endpoints (Server-Sent Events): URLs with `/sse` in path
  - Streamable HTTP endpoints: URLs with `/mcp` in path  
  - Local StdioServer: File paths to Python scripts
- **Key Methods** (sync-by-default):
  - `list_tools()`: Get available tools in OpenAI format
  - `call_tool(tool_name, arguments)`: Execute individual tools
  - `list_tools_async()`: Async version for advanced users
  - `call_tool_async()`: Async version for advanced users
- **Features**: Clean API, automatic transport detection, OpenAI-compatible output

#### Messages (`src/agentic_flow/messages.py`)
- **Purpose**: Simplified conversation history management for LLM interactions
- **Key Methods**:
  - `add_system_message(content)`: Add system messages
  - `add_user_message(content)`: Add user messages  
  - `add_assistant_message(content)`: Add assistant messages
  - `add_tool_call(tool_call)`: Add tool calls to assistant messages
  - `add_tool_response(call_id, content)`: Add individual tool responses
  - `get_messages()`: Get the full conversation history
- **Features**: OpenAI-compatible format, clean string representation, tool call tracking

#### LLM Interface (`src/agentic_flow/llm.py`)
- **Purpose**: Low-level interface to OpenAI-compatible language models
- **Key Function**: `call_llm(messages, tools=None, **kwargs)` 
- **Design Philosophy**: Returns complete OpenAI message objects (not just content) to preserve all information including tool calls, enabling users to understand and work with the full API response structure
- **Educational Value**: Exposes how OpenAI function calling works at the protocol level, making it clear when models request tool calls vs. returning direct responses

### Key Configuration
- Requires Python >=3.11
- Main dependencies: requests, python-dotenv, pytest, openai, mcp (Model Control Protocol)
- Uses setuptools for packaging
- Entry point: `agentic_flow.main:app` (not yet implemented)

### Development Principles
- **Simplicity First**: Keep code simple, readable, and focused on core functionality
- **Sync-by-Default**: Primary methods are synchronous for ease of use, with optional async versions
- **Minimal Dependencies**: Avoid over-engineering and complex error handling unless necessary
- **Clean APIs**: Prefer straightforward method names and clear parameter expectations
- **Maintainable Code**: Favor fewer lines of clear code over comprehensive edge case handling
- **Educational Foundation**: Code and examples prioritize being educational and transparent about how underlying standards work (OpenAI function calling, MCP protocol, etc.). This helps users understand the mechanics before higher-level functionality is built on top, enabling them to choose the right abstraction level for their specific use case. Low-level functions expose complete API responses rather than hiding implementation details.

### Usage Patterns
- Both components support async and sync operations
- MCPClient auto-detects transport type from endpoint URL/path
- Messages class handles the full conversation flow including tool execution
- Designed for integration with OpenAI-style LLM APIs