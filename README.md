<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=folha-scraper"><img src="images/banner.png" alt="Folha de S.Paulo Scraper API by Piloterr – scrape Folha de S.Paulo data as JSON" width="100%"></a>
</p>

# Folha de S.Paulo Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=folha-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Folha de S.Paulo Scraper API** lets you extract public data from Folha de S.Paulo as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Folha de S.Paulo Article API** — Read an article from Folha de S.Paulo, a Brazilian daily, by URL: headline, authors, date, image and paragraphs.
- **Folha de S.Paulo Search API** — List headlines from Folha de S.Paulo, a Brazilian daily, from its front page, a section URL or a keyword, with links.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Folha de S.Paulo Article API](#folha-de-spaulo-article-api) | `/v2/folha/article` | 100 | Read an article from Folha de S.Paulo, a Brazilian daily, by URL |
| [Folha de S.Paulo Search API](#folha-de-spaulo-search-api) | `/v2/folha/search` | 100 | List headlines from Folha de S.Paulo, a Brazilian daily, from its front page, a section URL or a keyword, with links. |

## Table of contents

- [How it works](#how-it-works)
- [Folha de S.Paulo Article API](#folha-de-spaulo-article-api)
- [Folha de S.Paulo Search API](#folha-de-spaulo-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=folha-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Folha de S.Paulo Article API

Read an article from Folha de S.Paulo, a Brazilian daily, by URL: headline, authors, date, image and paragraphs.

`GET | POST https://api.piloterr.com/v2/folha/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a Folha de S.Paulo article, for example one returned by the search endpoint. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/folha/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www1.folha.uol.com.br/mundo/2026/12/eua-atacaram-cuba-com-cacas-avancados-e-32-bombas-guiadas.shtml",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type FolhaDeSPauloArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  image_url?: string;
  paragraphs?: string[];
  description?: string;
  published_at?: string;
};

const params = new URLSearchParams({
  "query": "https://www1.folha.uol.com.br/mundo/2026/12/eua-atacaram-cuba-com-cacas-avancados-e-32-bombas-guiadas.shtml",
});

const response = await fetch(`https://api.piloterr.com/v2/folha/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as FolhaDeSPauloArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/folha/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www1.folha.uol.com.br/mundo/2026/12/eua-atacaram-cuba-com-cacas-avancados-e-32-bombas-guiadas.shtml"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www1.folha.uol.com.br/mundo/2026/12/eua-atacaram-cuba-com-cacas-avancados-e-32-bombas-guiadas.shtml",
  "title": "EUA atacaram Cuba com caças avançados e 32 bombas guiadas",
  "authors": [
    "example"
  ],
  "image_url": "https://f.i.uol.com.br/fotografia/2026/12/28/17984645176b3264059cb6b_1798464517_3x2_md.jpg",
  "paragraphs": [
    "Os detalhes da operação são escassos, mas tudo aponta para uma ação pontual como o presidente Donald Trump tem vendido ao público. Ele af…",
    "A configuração depende do tamanho da bomba e do perfil da missão: a furtividade do F-35 a radares é mais eficaz quando ele carrega armas …"
  ],
  "description": "Detalhes são escassos, mas sugerem ação pontual com F-35 contra defesas que remontam à Guerra Fria",
  "published_at": "2026-12-28T10:30:00Z"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the article on folha.uol.com.br. |
| `title` | string | Headline of the article. |
| `authors` | string[] | Names of the people who signed the article. |
| `image_url` | string | URL of the main image of the article. |
| `paragraphs` | string[] | Text of the page, one string per paragraph, which can include site messages around the article. |
| `description` | string | Standfirst summarising the article, in Portuguese. |
| `published_at` | string | Publication date and time given by the page, in ISO 8601 format. |

## Folha de S.Paulo Search API

List headlines from Folha de S.Paulo, a Brazilian daily, from its front page, a section URL or a keyword, with links.

`GET | POST https://api.piloterr.com/v2/folha/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Empty for the front page, a Folha de S.Paulo page URL, or a keyword matched against front page headlines. |
| `page` | number | — | Page number, starting at 1, with up to 20 results each. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/folha/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www1.folha.uol.com.br/mercado/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type FolhaDeSPauloSearch = {
  results?: {
    url?: string;
    title?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www1.folha.uol.com.br/mercado/",
});

const response = await fetch(`https://api.piloterr.com/v2/folha/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as FolhaDeSPauloSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/folha/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www1.folha.uol.com.br/mercado/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www1.folha.uol.com.br/mundo/2026/12/governo-lula-condena-ataque-dos-eua-contra-cuba-e-fala-em-flagrante-violacao-do-direito-inter…",
      "title": "Governo Lula condena ataque: 'Flagrante violação do direito internacional'"
    },
    {
      "url": "https://www1.folha.uol.com.br/mundo/2026/12/ataque-de-trump-a-cuba-desafia-lula-4.shtml",
      "title": "Aposta previsível contra ditadura decadente desafia Lula 4"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 3,
    "total_pages": 1,
    "total_results": 3
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Headlines of this page: title, URL and, when the page shows one, image URL. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `pagination` | object | Page number, results on this page, total results and pages read from the Folha page, and next, which is null here. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Folha de S.Paulo plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=folha-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Folha de S.Paulo?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/folha/article` **100**, `/v2/folha/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=folha-scraper) for plans.

### What data does the Folha de S.Paulo API return?

Each endpoint returns structured JSON: **Folha de S.Paulo Article** — `url`, `title`, `authors`, `image_url`, `paragraphs`, `description`; **Folha de S.Paulo Search** — `results[]`, `results[].url`, `results[].title`, `pagination`, `pagination.next`, `pagination.page`.

### How do I paginate Folha de S.Paulo results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=folha-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=folha-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=folha-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=folha-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Folha de S.Paulo is a trademark of its respective owner. This repository is not affiliated with or endorsed by Folha de S.Paulo. Examples are released under the MIT license.</sub>
