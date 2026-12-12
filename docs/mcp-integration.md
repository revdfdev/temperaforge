# MCP integration guidance

TemperaForge does not register MCP servers or ship private server definitions. MCP is an integration boundary that each developer or project configures in the client that owns the connection.

## Recommended pattern

1. Keep the server implementation in its own repository or project.
2. Use an explicit command and arguments in the coding agent's MCP configuration.
3. Pass credentials through environment variables or the operating system's secret manager.
4. Never commit tokens, passwords, private keys, account identifiers or real endpoint credentials.
5. Scope tools to the minimum actions required. Prefer read-only tools until write access is necessary.
6. Document the server's purpose, data access, side effects and local prerequisites in the owning project.
7. Verify the configured server with the client's own MCP listing/inspection command.

## Configuration shape

The following is illustrative only; replace the command and path with a server you trust:

```json
{
  "mcpServers": {
    "project-tools": {
      "command": "python3",
      "args": ["/absolute/path/to/server.py"],
      "env": {
        "SERVICE_TOKEN": "${SERVICE_TOKEN}"
      }
    }
  }
}
```

Whether environment-variable interpolation is supported depends on the client. If it is not, use the client's documented secret-injection mechanism; do not paste a real secret into a committed config file.

TemperaForge intentionally does not include the private source repository's MCP registrations, server URLs, credentials or conversation history.
