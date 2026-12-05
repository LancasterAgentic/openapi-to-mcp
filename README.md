# OpenAPI to MCP - Free Remote Streamable HTTP Gateway

[![Connect with Universal MCP](https://universalmcp.app/badge/universal-mcp.svg)](https://universalmcp.app/connect/universal-mcp)
[![UniversalMCP MCP connector](https://glama.ai/mcp/connectors/app.universalmcp/hub/badges/score.svg)](https://glama.ai/mcp/connectors/app.universalmcp/hub)
[![Official MCP Registry](https://img.shields.io/badge/Official%20MCP%20Registry-app.universalmcp%2Fhub-2563eb)](https://registry.modelcontextprotocol.io/v0.1/servers/app.universalmcp%2Fhub/versions/latest)
[![Pricing: 100% Free](https://img.shields.io/badge/Pricing-100%25%20Free%20for%20Everyone-16a34a)](https://universalmcp.app)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](./LICENSE)

Turn any OpenAPI 3.x spec, Swagger 2.0 schema, or REST API into a hosted, remote Streamable HTTP Model Context Protocol (MCP) server without running local Docker containers, writing boilerplate wrappers, or paying per-seat gateway fees. Powered by [UniversalMCP](https://universalmcp.app), every connector speaks standard Streamable HTTP MCP with RFC 9728 OAuth 2.0/2.1 discovery and is **100% free for everyone**.

- **Website & Full Directory (100,000+ Apps):** [https://universalmcp.app](https://universalmcp.app)
- **MCP Documentation & Client Setup Guides:** [https://universalmcp.app/docs/mcp](https://universalmcp.app/docs/mcp)
- **Flagship Hub Endpoint (Streamable HTTP):** `https://api.universalmcp.app/mcp`
- **Dedicated Per-App Endpoints:** `https://api.universalmcp.app/mcp/<slug>`
- **Authentication:** OAuth 2.0 / 2.1 Dynamic Discovery (`/.well-known/oauth-protected-resource`)
- **Pricing:** **100% free for everyone** (individuals and teams, unlimited apps, unlimited users, no credit card required)
- **Operator:** **Lancaster Agentic LLC** (`ops@universalmcp.app`)

---

## How OpenAPI & REST to Remote MCP Works

1. **Zero Local Server Setup:** Instead of compiling and hosting an OpenAPI-to-MCP proxy on your laptop or cloud VM, connect directly to a live remote Streamable HTTP endpoint (`https://api.universalmcp.app/mcp/<slug>`).
2. **Automatic OAuth 2.0 / 2.1 Discovery:** Every endpoint publishes standard `/.well-known/oauth-protected-resource` metadata so ChatGPT, Claude, GrokBot, Cursor, VS Code, and Claude Code handle sign-in natively.
3. **Stateless Pass-Through Architecture:** Tool calls translate directly to live upstream REST/OpenAPI requests using your own account credentials. Zero business records are stored at rest.
4. **100,000+ Ready-Made API Connectors:** Browse pre-built OpenAPI and REST connectors across every business software category at [https://universalmcp.app/](https://universalmcp.app/), or connect all of your apps through the flagship hub (`https://api.universalmcp.app/mcp`).

---

## Quickstart Setup by AI Client

Connect the flagship hub (`https://api.universalmcp.app/mcp`) to reach all of your linked apps at once, or paste any dedicated endpoint from the table below (for example, `https://api.universalmcp.app/mcp/stripe`).

### ChatGPT

1. Open **ChatGPT** and go to **Plugins** (or **Settings -> Apps & Connectors -> Create**).
2. Click **+ (Add custom MCP server)**.
3. Enter `Stripe` (or `UniversalMCP`) as the name, paste `https://api.universalmcp.app/mcp/stripe`, and select **OAuth** authentication.
4. Click **Create**, sign in with your UniversalMCP account, and click **Allow**.

### Claude (Web & Desktop)

1. Open **Claude** (`claude.ai` or Claude Desktop) and go to **Settings -> Connectors**.
2. Click **Add -> Custom -> Web**.
3. Name it `Stripe` (or `UniversalMCP`) and paste `https://api.universalmcp.app/mcp/stripe`.
4. Complete the UniversalMCP OAuth 2.0 sign-in prompt to enable it across Claude web, desktop, and mobile.

### GrokBot

1. Open **GrokBot** and go to **Connect apps -> Add a custom connector**.
2. Enter `Stripe` as the name, choose **Remote HTTPS**, and paste `https://api.universalmcp.app/mcp/stripe`.
3. Click **Add plugin** and complete the OAuth 2.1 sign-in prompt.

### Cursor

Add the following to `~/.cursor/mcp.json` or `.cursor/mcp.json` (see [`examples/mcp.json`](./examples/mcp.json)):

```json
{
  "mcpServers": {
    "universalmcp": {
      "url": "https://api.universalmcp.app/mcp"
    },
    "stripe": {
      "url": "https://api.universalmcp.app/mcp/stripe"
    },
    "shopify": {
      "url": "https://api.universalmcp.app/mcp/shopify"
    },
    "hubspot": {
      "url": "https://api.universalmcp.app/mcp/hubspot"
    }
  }
}
```

### VS Code (GitHub Copilot / MCP)

Add the following to `.vscode/mcp.json` (see [`examples/vscode-mcp.json`](./examples/vscode-mcp.json)):

```json
{
  "servers": {
    "universalmcp": {
      "type": "http",
      "url": "https://api.universalmcp.app/mcp"
    },
    "stripe": {
      "type": "http",
      "url": "https://api.universalmcp.app/mcp/stripe"
    },
    "shopify": {
      "type": "http",
      "url": "https://api.universalmcp.app/mcp/shopify"
    },
    "hubspot": {
      "type": "http",
      "url": "https://api.universalmcp.app/mcp/hubspot"
    }
  }
}
```

### Claude Code

Run in your terminal (see [`examples/claude-code.sh`](./examples/claude-code.sh)):

```bash
claude mcp add --transport http stripe https://api.universalmcp.app/mcp/stripe
```

Then start `claude` and run `/mcp` to authenticate via OAuth.

---

## Live OpenAPI / Swagger / REST APIs Remote MCP Servers (35 Verified Endpoints)

Every row below is a live remote Streamable HTTP MCP server with automatic OAuth discovery and a dedicated setup guide. Machine-readable manifest: [`servers.json`](./servers.json).

| Software | Integration Mode | Dedicated Remote MCP Endpoint | Live Setup Guide |
|---|---|---|---|
| **Stripe** | OpenAPI / REST | `https://api.universalmcp.app/mcp/stripe` | [Stripe MCP Guide](https://universalmcp.app/mcp/stripe) |
| **Shopify** | OpenAPI / REST | `https://api.universalmcp.app/mcp/shopify` | [Shopify MCP Guide](https://universalmcp.app/mcp/shopify) |
| **HubSpot** | OpenAPI / REST | `https://api.universalmcp.app/mcp/hubspot` | [HubSpot MCP Guide](https://universalmcp.app/mcp/hubspot) |
| **Salesforce** | OpenAPI / REST | `https://api.universalmcp.app/mcp/salesforce` | [Salesforce MCP Guide](https://universalmcp.app/mcp/salesforce) |
| **Xero** | OpenAPI / REST | `https://api.universalmcp.app/mcp/xero` | [Xero MCP Guide](https://universalmcp.app/mcp/xero) |
| **QuickBooks Online** | REST API | `https://api.universalmcp.app/mcp/quickbooks` | [QuickBooks Online MCP Guide](https://universalmcp.app/mcp/quickbooks) |
| **Slack** | OpenAPI / REST | `https://api.universalmcp.app/mcp/slack` | [Slack MCP Guide](https://universalmcp.app/mcp/slack) |
| **Gmail** | OpenAPI / REST | `https://api.universalmcp.app/mcp/gmail` | [Gmail MCP Guide](https://universalmcp.app/mcp/gmail) |
| **Google Calendar** | OpenAPI / REST | `https://api.universalmcp.app/mcp/google-calendar` | [Google Calendar MCP Guide](https://universalmcp.app/mcp/google-calendar) |
| **Google Sheets** | OpenAPI / REST | `https://api.universalmcp.app/mcp/google-sheets` | [Google Sheets MCP Guide](https://universalmcp.app/mcp/google-sheets) |
| **Asana** | OpenAPI / REST | `https://api.universalmcp.app/mcp/asana` | [Asana MCP Guide](https://universalmcp.app/mcp/asana) |
| **Jira** | OpenAPI / REST | `https://api.universalmcp.app/mcp/jira` | [Jira MCP Guide](https://universalmcp.app/mcp/jira) |
| **Zendesk** | OpenAPI / REST | `https://api.universalmcp.app/mcp/zendesk` | [Zendesk MCP Guide](https://universalmcp.app/mcp/zendesk) |
| **Pipedrive** | OpenAPI / REST | `https://api.universalmcp.app/mcp/pipedrive` | [Pipedrive MCP Guide](https://universalmcp.app/mcp/pipedrive) |
| **Mailchimp** | OpenAPI / REST | `https://api.universalmcp.app/mcp/mailchimp` | [Mailchimp MCP Guide](https://universalmcp.app/mcp/mailchimp) |
| **SendGrid** | OpenAPI / REST | `https://api.universalmcp.app/mcp/sendgrid` | [SendGrid MCP Guide](https://universalmcp.app/mcp/sendgrid) |
| **Azure DevOps** | OpenAPI / REST | `https://api.universalmcp.app/mcp/azure-devops` | [Azure DevOps MCP Guide](https://universalmcp.app/mcp/azure-devops) |
| **Notion** | REST API | `https://api.universalmcp.app/mcp/notion` | [Notion MCP Guide](https://universalmcp.app/mcp/notion) |
| **Airtable** | REST API | `https://api.universalmcp.app/mcp/airtable` | [Airtable MCP Guide](https://universalmcp.app/mcp/airtable) |
| **Dropbox** | REST API | `https://api.universalmcp.app/mcp/dropbox` | [Dropbox MCP Guide](https://universalmcp.app/mcp/dropbox) |
| **Monday.com** | REST API | `https://api.universalmcp.app/mcp/monday-com` | [Monday.com MCP Guide](https://universalmcp.app/mcp/monday-com) |
| **Okta** | REST API | `https://api.universalmcp.app/mcp/okta` | [Okta MCP Guide](https://universalmcp.app/mcp/okta) |
| **Fastly** | REST API | `https://api.universalmcp.app/mcp/fastly` | [Fastly MCP Guide](https://universalmcp.app/mcp/fastly) |
| **Tailscale** | REST API | `https://api.universalmcp.app/mcp/tailscale` | [Tailscale MCP Guide](https://universalmcp.app/mcp/tailscale) |
| **Hetzner Cloud** | OpenAPI / REST | `https://api.universalmcp.app/mcp/hetzner-cloud` | [Hetzner Cloud MCP Guide](https://universalmcp.app/mcp/hetzner-cloud) |
| **Linode** | OpenAPI / REST | `https://api.universalmcp.app/mcp/linode` | [Linode MCP Guide](https://universalmcp.app/mcp/linode) |
| **Personio** | OpenAPI / REST | `https://api.universalmcp.app/mcp/personio` | [Personio MCP Guide](https://universalmcp.app/mcp/personio) |
| **Paylocity** | OpenAPI / REST | `https://api.universalmcp.app/mcp/paylocity` | [Paylocity MCP Guide](https://universalmcp.app/mcp/paylocity) |
| **ShipEngine** | OpenAPI / REST | `https://api.universalmcp.app/mcp/shipengine` | [ShipEngine MCP Guide](https://universalmcp.app/mcp/shipengine) |
| **Magento 2.X** | OpenAPI / REST | `https://api.universalmcp.app/mcp/magento-2-x` | [Magento 2.X MCP Guide](https://universalmcp.app/mcp/magento-2-x) |
| **eBay** | OpenAPI / REST | `https://api.universalmcp.app/mcp/ebay` | [eBay MCP Guide](https://universalmcp.app/mcp/ebay) |
| **Raisely** | OpenAPI / REST | `https://api.universalmcp.app/mcp/raisely` | [Raisely MCP Guide](https://universalmcp.app/mcp/raisely) |
| **Codat** | OpenAPI / REST | `https://api.universalmcp.app/mcp/codat` | [Codat MCP Guide](https://universalmcp.app/mcp/codat) |
| **SIGNL4** | OpenAPI / REST | `https://api.universalmcp.app/mcp/signl4` | [SIGNL4 MCP Guide](https://universalmcp.app/mcp/signl4) |
| **LambdaTest** | OpenAPI / REST | `https://api.universalmcp.app/mcp/lambdatest` | [LambdaTest MCP Guide](https://universalmcp.app/mcp/lambdatest) |

Need another app? Browse all **100,000+ live remote MCP servers** at [https://universalmcp.app/](https://universalmcp.app/).

---

## Example AI Prompts

- "List open Stripe invoices past due by more than 15 days and cross-check customer records in HubSpot."
- "Pull this week's Shopify orders with unfulfilled items and summarize shipping bottlenecks by SKU."
- "Show all high-priority Jira issues assigned to our backend team and draft a standup summary for Slack."
- "Compare monthly recurring revenue trends in Xero against active subscriptions in Stripe."

---

## Security, Permissions & Pricing

- **Zero stored business records:** UniversalMCP operates as a stateless pass-through MCP connector. Your credentials never appear in AI chat threads, and business records are never stored at rest or used to train AI models.
- **View-only defaults & 1-click disconnect:** New connections start in view-only mode with a timestamped activity log and instant 1-click disconnect.
- **Per-user, per-area permissions:** Share company connections safely with teammates while controlling exactly which modules each user can view or update.
- **100% free for everyone:** Free for individuals and teams (**100% Free** — no credit card, no per-task fees, unlimited users), unlimited apps, unlimited users, and no credit card required.

---

## Related UniversalMCP Repositories

- [`LancasterAgentic/universalmcp`](https://github.com/LancasterAgentic/universalmcp) - Flagship UniversalMCP Hub (100,000+ Business Apps)
- [`LancasterAgentic/nonprofit-mcp-servers`](https://github.com/LancasterAgentic/nonprofit-mcp-servers) - Nonprofit & Fundraising MCP Servers
- [`LancasterAgentic/accounting-erp-mcp-servers`](https://github.com/LancasterAgentic/accounting-erp-mcp-servers) - Accounting & ERP MCP Servers
- [`LancasterAgentic/ecommerce-mcp-servers`](https://github.com/LancasterAgentic/ecommerce-mcp-servers) - Ecommerce, Shipping & Inventory MCP Servers
- [`LancasterAgentic/crm-sales-mcp-servers`](https://github.com/LancasterAgentic/crm-sales-mcp-servers) - CRM & Sales MCP Servers
- [`LancasterAgentic/devops-security-mcp-servers`](https://github.com/LancasterAgentic/devops-security-mcp-servers) - DevOps, IT & Security MCP Servers
- [`LancasterAgentic/hr-payroll-mcp-servers`](https://github.com/LancasterAgentic/hr-payroll-mcp-servers) - HR, Payroll & Recruiting MCP Servers
- [`LancasterAgentic/field-service-mcp-servers`](https://github.com/LancasterAgentic/field-service-mcp-servers) - Field Service, CMMS & Fleet MCP Servers

---

## Links & Legal

- **Homepage:** [https://universalmcp.app](https://universalmcp.app)
- **Full 100,000+ App Directory:** [https://universalmcp.app/](https://universalmcp.app/)
- **Official MCP Registry:** [app.universalmcp/hub](https://registry.modelcontextprotocol.io/v0.1/servers/app.universalmcp%2Fhub/versions/latest)
- **Glama Connector Listing:** [glama.ai/mcp/connectors/app.universalmcp/hub](https://glama.ai/mcp/connectors/app.universalmcp/hub)
- **Security & Trust:** [https://universalmcp.app/security](https://universalmcp.app/security)
- **Privacy Policy:** [https://universalmcp.app/privacy](https://universalmcp.app/privacy)
- **Terms of Service:** [https://universalmcp.app/terms](https://universalmcp.app/terms)
- **Contact:** `ops@universalmcp.app`

Operated by **Lancaster Agentic LLC**. Licensed under the [MIT License](./LICENSE).
