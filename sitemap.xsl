<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
	xmlns:sitemap="http://www.sitemaps.org/schemas/sitemap/0.9"
	exclude-result-prefixes="sitemap">
	<xsl:output method="html" version="1.0" encoding="UTF-8" indent="yes" />
	<xsl:template match="/">
		<html lang="en">
			<head>
				<meta charset="UTF-8" />
				<meta name="viewport" content="width=device-width, initial-scale=1.0" />
				<title>XML Sitemap | Gunal K</title>
				<style>
					:root {
						--bg: #000000;
						--surface: #141416;
						--elevated: #1c1c1e;
						--border: rgba(255, 255, 255, 0.09);
						--text: #f5f5f7;
						--muted: #a1a1a6;
						--accent: #0a84ff;
					}
					* { box-sizing: border-box; margin: 0; padding: 0; }
					body {
						font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "Inter", sans-serif;
						background: var(--bg);
						color: var(--text);
						padding: 48px 24px;
						line-height: 1.6;
					}
					.wrap {
						max-width: 880px;
						margin: 0 auto;
					}
					.eyebrow {
						color: var(--accent);
						font-size: 0.85rem;
						font-weight: 600;
						margin-bottom: 6px;
					}
					h1 {
						font-size: 2rem;
						letter-spacing: -0.03em;
						margin-bottom: 8px;
					}
					.desc {
						color: var(--muted);
						font-size: 0.95rem;
						margin-bottom: 28px;
					}
					.card {
						background: var(--surface);
						border: 1px solid var(--border);
						border-radius: 18px;
						overflow: hidden;
					}
					table {
						width: 100%;
						border-collapse: collapse;
						text-align: left;
					}
					th, td {
						padding: 14px 18px;
						border-bottom: 1px solid var(--border);
						font-size: 0.9rem;
					}
					th {
						background: var(--elevated);
						color: var(--muted);
						font-size: 0.76rem;
						text-transform: uppercase;
						letter-spacing: 0.06em;
					}
					tr:last-child td { border-bottom: none; }
					a {
						color: var(--accent);
						text-decoration: none;
						word-break: break-all;
					}
					a:hover { text-decoration: underline; }
				</style>
			</head>
			<body>
				<div class="wrap">
					<p class="eyebrow">XML Sitemap</p>
					<h1>Gunal K - Portfolio Sitemap</h1>
					<p class="desc">
						This XML sitemap lists <xsl:value-of select="count(sitemap:urlset/sitemap:url)" /> URL(s) for search engine indexing.
					</p>
					<div class="card">
						<table>
							<thead>
								<tr>
									<th>URL</th>
									<th>Last Modified</th>
									<th>Change Freq</th>
									<th>Priority</th>
								</tr>
							</thead>
							<tbody>
								<xsl:for-each select="sitemap:urlset/sitemap:url">
									<tr>
										<td>
											<a href="{sitemap:loc}">
												<xsl:value-of select="sitemap:loc" />
											</a>
										</td>
										<td><xsl:value-of select="sitemap:lastmod" /></td>
										<td><xsl:value-of select="sitemap:changefreq" /></td>
										<td><xsl:value-of select="sitemap:priority" /></td>
									</tr>
								</xsl:for-each>
							</tbody>
						</table>
					</div>
				</div>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
