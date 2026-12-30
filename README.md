<p align="center">
  <a href="https://www.waltrack.dev?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=walmart-search-api"><img src="images/banner.png" alt="Walmart Search API by Waltrack" width="100%"></a>
</p>

# Walmart Search API

[![Get API key](https://img.shields.io/badge/Waltrack-Get%20an%20API%20key-111827)](https://www.waltrack.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://www.waltrack.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Waltrack Walmart Search API** returns Walmart search results (sponsored included) so you can find the item ID of a product, with its title, image, price and rating.

- **Search Walmart** — Walmart search results (sponsored included), to find the item ID of a product.

Use it to let users pick a product by name before tracking it, or to look up item IDs from keywords.

| Endpoint | Request | Cost |
|---|---|---|
| [Search Walmart](#search-walmart) | `GET /search` | Free |

## Table of contents

- [How it works](#how-it-works)
- [Search Walmart](#search-walmart)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why Waltrack?](#why-waltrack)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **[Create a Waltrack account](https://www.waltrack.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api)** and copy your API key from [your account](https://www.waltrack.dev/app?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api#api).
2. **Call `https://www.waltrack.dev/api/v1`** with the header `Authorization: Bearer YOUR_API_KEY`.
3. **Use the result** in your app, or let Waltrack email you when a price moves.

```bash
export WALTRACK_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## Search Walmart

Walmart search results (sponsored included), to find the item ID of a product. Free, limited to 30 searches per hour.

`GET https://www.waltrack.dev/api/v1/search` · **Free** · [API reference](https://www.waltrack.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `query` | query | string | ✅ | Keywords |
| `marketplace` | query | string (`com`) | — | Always com (walmart.com) |

### Python example

```python
import os

import requests

API_KEY = os.environ["WALTRACK_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.waltrack.dev/api/v1/search",
    headers=HEADERS,
    params={
        "query": "wireless earbuds",
        "marketplace": "com",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type SearchWalmart = {
  results?: {
    item_id?: string;
    title?: string;
    image?: string;
    price?: number;
    currency?: string;
    rating?: number;
    reviews_count?: number;
  }[];
};

const headers = { Authorization: `Bearer ${process.env.WALTRACK_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "query": "wireless earbuds",
  "marketplace": "com",
});

const response = await fetch(`https://www.waltrack.dev/api/v1/search?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SearchWalmart;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "results": [
    {
      "item_id": "17835006350",
      "title": "Wireless Earbuds, Bluetooth 5.3, Noise Cancelling",
      "image": "https://i5.walmartimages.com/seo/AirPods-Pro-3.jpeg",
      "price": 79.99,
      "currency": "USD",
      "rating": 4.4,
      "reviews_count": 12873
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].item_id` | string | Walmart item ID (the number at the end of a walmart.com/ip/ link), to track or read its history |
| `results[].title` | string | Product title |
| `results[].image` | string | Main product image |
| `results[].price` | number | Price shown in the results |
| `results[].currency` | string | ISO 4217 code of the marketplace |
| `results[].rating` | number | Average rating out of 5 |
| `results[].reviews_count` | integer | Number of reviews |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); each reads your key from `WALTRACK_API_KEY`.

| Language | `search` |
|---|---|
| cURL (Bash) | [search.sh](examples/curl/search.sh) |
| PHP | [search.php](examples/php/search.php) |
| C# | [Search.cs](examples/csharp/Search.cs) |
| Go | [search.go](examples/go/search.go) |
| Java | [SearchExample.java](examples/java/SearchExample.java) |
| Ruby | [search.rb](examples/ruby/search.rb) |
| Node.js | [search.mjs](examples/nodejs/search.mjs) |

## Use cases

- **Item ID lookup** — Turn a product name into a Walmart item ID.
- **Product pickers** — Let users search Walmart from your app, then track what they choose.
- **Assortment checks** — See what comes up for a keyword on walmart.com.

## Why Waltrack?

- **A watchlist that runs on its own** — each product is checked on schedule, from every 5 minutes to every 24 hours depending on the plan.
- **Price history for any item ID** — read every price Waltrack has seen, free and without tracking the product.
- **Alerts by email** — price drops, target prices and products back in stock.
- **Pay for what you check** — each price check costs 1 credit (about 30 credits a month for a product checked daily) and failed checks are refunded. Free for 50 products.
- **Use it your way** — the same API key works with the REST API, the MCP server and the Chrome extension.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### How do I authenticate?

[Create a Waltrack account](https://www.waltrack.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api), copy your API key from [your account](https://www.waltrack.dev/app?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api#api) and send it as `Authorization: Bearer YOUR_API_KEY` with every request to `https://www.waltrack.dev/api/v1`. Keys start with `wal_`.

### How much does it cost?

`GET /search`: Free. Waltrack is free for 50 products; a product checked daily uses about 30 credits a month and failed checks are refunded. See [Waltrack pricing](https://www.waltrack.dev/pricing?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api).

### Is it really free?

Yes, no credit is used. It is limited to 30 searches per hour.

### Which Walmart stores are supported?

walmart.com, with prices in US dollars. `marketplace` is always `com`.

### Where do I find the item ID?

It is the number at the end of a `walmart.com/ip/` link. You can also send the whole link, a `walmrt.us` short link, or find the item ID with `GET /search`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Waltrack from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@waltrack/sdk`](https://www.npmjs.com/package/@waltrack/sdk) | `npm install @waltrack/sdk` |
| Python | [`waltrack`](https://pypi.org/project/waltrack/) | `pip install waltrack` |
| Go | [`waltrack-go`](https://pkg.go.dev/github.com/waltrack/waltrack-go) | `go get github.com/waltrack/waltrack-go` |
| .NET | [`Waltrack`](https://www.nuget.org/packages/Waltrack) | `dotnet add package Waltrack` |
| Ruby | [`waltrack`](https://rubygems.org/gems/waltrack) | `gem install waltrack` |
| PHP | [`waltrack/sdk`](https://packagist.org/packages/waltrack/sdk) | `composer require waltrack/sdk` |
| Java | [`waltrack-java`](https://github.com/waltrack/waltrack-java) | build from source, see its README |
| CLI | [`@waltrack/cli`](https://www.npmjs.com/package/@waltrack/cli) | `npm install -g @waltrack/cli` |
| MCP server | [`@waltrack/mcp`](https://www.npmjs.com/package/@waltrack/mcp) | `npx -y @waltrack/mcp` |

## Related repositories

- [Walmart Price Tracker API](https://github.com/waltrack/walmart-price-tracker-api)
- [Walmart Price History API](https://github.com/waltrack/walmart-price-history-api)
- [Walmart Price Alerts API](https://github.com/waltrack/walmart-price-alerts-api)
- [All Waltrack repositories](https://github.com/waltrack)

## Support

- 📚 Read the [API reference](https://www.waltrack.dev/docs?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api).
- ✉️ Write to [contact@waltrack.dev](mailto:contact@waltrack.dev).
- 🔑 [Get your API key](https://www.waltrack.dev/signup?utm_source=github&utm_medium=referral&utm_campaign=walmart-search-api).

---

<p align="center">
  <a href="https://www.waltrack.dev?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=walmart-search-api">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Waltrack" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.waltrack.dev?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=walmart-search-api">Waltrack</a>. Examples are released under the MIT license.</sub>
</p>
