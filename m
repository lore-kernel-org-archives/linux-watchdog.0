Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346523;
	b=lYJX+dHXhtFLCz4S0FuINLnZv+oDFNjUB13CFLfsazJ0c+g5didVw3SVXD98SkPdqg9t
	 2v6YImeA7XtpEmNWdJRzqPbwXZEIgbMG5jzbJGIO0nri6acq7PiEtBwXOml/yRC/Gu9Pp
	 1u87M1093Ojd1WzIaeBR3kw/7X67putRPBv8dZxIz27xGTKNzfbgLqpSi6BfmACywQzM+
	 bbshmb9vwDBlNjeyo2DfQthPgDNEY6oSHJs6K/RqwcGnurlhzvc0NdxO6OzCgk199m53v
	 sxFD8UyFX3XlBolFhEWHM6gffHS9KIL7Bk6cd2ykLDn4laaEJvSxR+CrfZgYp4z5bKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346523;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tPDWzQ+3Knvc27OrXeKDkIaxgpuNqClJh1OpL0fgt8M=;
	b=W1tu2nogYv+TVnig4Ta7i5oaz3WlYjU+k7TB23ku2pBjgmtiizJUTifvRNBTk8XqbJ+O
	 XUA1q7lJFZ2kJ9ObzaAaLuhE6NiMmpJF2apI2V2mpKJUPbhJooBX4paLhJDbyU46ur20w
	 xAes33Uy+1NaJbNWmyTfeB4+dhPIeQYrgt2LYCcI0UbCKo80Ec8Zd+IGoSYgNJziRswt/
	 OzAn6QaveXmCw7tkcblZqaJBDK50ct+6qkftUjif280Rt0Gw2iCTTNGQL4dJE5tKjIh/5
	 Xl2DbwoTIyuxG7LHOkQSbNCPrJN5zw9YT2DHzRHx9YKPIRKA/egaErY8I1tAkABlz0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tMLhcmhx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.63
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013063.outbound.protection.outlook.com [40.107.162.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41D3606A31D;
	Tue, 15 Dec 2026 14:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tMLhcmhx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PuDbdei6yZLx9G3SyDKu4wMYZ07H6eNRwPUzH3V7EEFL7/MmaF6n7tHuHV3FataZUFR3hs2ISd45a8b3o9Atp24SHhTdWrFc/RSE3EZVDgsCWDs8xBxIPki5/qvZVYikkBq7UrSfBJlhbd/+5KXaaPqi84HHaJWNr7IHx26VxI6P4ceU7Y5yzFkYkyz0YIYCz2BRVZRbNvxR/LQjjoOow0NaZXdjlTUltYFW1VX/Yxnm3GFRWj/L4LAw7ZPHl1IZ7Q8JXMCFyTCD5tOItDOvZx7ONo8bkHeRqPkYFfQ3YiRg10VWnDxPpZv6MdmQLvytIhrPLsCUzMoQ5Wf9jQpC+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tPDWzQ+3Knvc27OrXeKDkIaxgpuNqClJh1OpL0fgt8M=;
 b=mSSvo4igXCgxRN4ZljTjeMGv09gXiXpvlZWQb9R2CZmFzqVFKYIW+cXfPnJcu0Lvxb26rJv83S13h8ScPRLjWMQ4YdCW1bUYd1fMAR2qrqKUXSQZlYPDYK7kz1EGTnVW7mSD9feDnvNyZT2ky+YL2M0sffZ4aDL8VxZEwCm9KGnyOGMCmmhceYVdihPoGNq/G9SBD6eDQqyJwvMIXApVvvsTWbnx74iyLSJSNpCfwRhFDJ2E4dgfpedz+AbthlCNgZnixUQdnhRPtSJSZv9Cn9r+CrX9VDTRPCNGoZgePr1xJxiNaCkvKTYCdGdqHuK7j/7w5oRZ6MaNsECblRRadQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tPDWzQ+3Knvc27OrXeKDkIaxgpuNqClJh1OpL0fgt8M=;
 b=tMLhcmhx0SDfXCYPql2Kwa9789m48Os6bueYiYaOOlvvzMvvoBvEHlDbV1uG/kECvWnapWfsdi7Eh5DeSVNPJyJ43CPu6imNYwTUVp820odoMxS28lsxCf7rRuhYW08v3A2WE34mGfrjJjSOAR5GZfsUinPfNucvw1DsQ/chldYqHc/H0n56sZlWW2Bs58urlkiVlIM4N6fvIqIBTs/KTTulMsn2Jz4rXVvW6RRjZ/aPQT+OIbhTQ6/nLnHY2PA4YFdoiNhaRBLE+Mr1suKdE0KigpFtLgZ+k5tEa8ysTm+onESpRv9K7f1k1A5Y+mM2DINX9JvfwG97jOw82MkKjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB8PR04MB7129.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:55:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:55:19 +0000
Date: Tue, 15 Dec 2026 08:55:08 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com, linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] watchdog: imx2_wdt: Request the pretimeout IRQ
 after setting driver data
Message-ID: <ayFUzF9AOwuGcjmI@SMW015318>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-3-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215125024.2253228-3-stefan.ghetu@nxp.com>
X-ClientProxiedBy: PH2PEPF00003848.namprd17.prod.outlook.com
 (2603:10b6:518:1::65) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB8PR04MB7129:EE_
X-MS-PublicTrafficType: Email
client-request-id: fada4361-c724-4744-aa14-d9f54c962008
request-id: 801ba045-3f77-4e86-af4f-08df5abb6fcb
X-MS-Office365-Filtering-Correlation-Id: 801ba045-3f77-4e86-af4f-08df5abb6fcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|23010399003|366016|7416014|376014|56012099006|4143699003|11063799006|3023799007|22082099003|18002099003|261021123027099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gz2CL1UmHclpu0LZyNnc2OcLOIHbaOOFFbVLZYermBvdHjpb4oYL6ge9T1Lg3WGcRUdDjI0CJ7KDqDbhnXF4hqNi/dRKq/plsSE9YZWM5+oap1N5rcnbaf5Y7m/seohGG1QeyRqxtzdw9FrQR9eo4tOXV7c/j7wADDGOFjSaDhdoyxoPDfyydBqDzX3Uj/Wn03PEj+gF7g6Y88HvFXki7YMa3aHwKXBi97Ne+QvO2kq1iqXmuI0wilQjNWWmX0ltOiUF4x+Ps5lshcYnJA3LqWFCbJLuSsKBDFXp8UYIsdLfMJX5sh5ookgc8guH2Lbi27pes6MYgm+6d5qb/TSPrUZ0lanAKunQvANb/CFOeWZw4Ib2JDcleuGuEMz1X9whmjeOMBaRLRAj+XoG63XNnm4hAgP4TiVIqmu8TLxpwKTaFQXzSFpdH+iAmRQVzDk69q6FGD8m/pvAlGL4HlTQv9dfiWYUBVqZaBGiltCmQVRk4+bg4jWYB6c9A+pQqI1AbPx4XwaVh6MzPPg2N8R12kg2+kvic77zjtWwSbBqA9EN514pykuNK2+k1N+AxEwR+AT9zJqYQ8isXubMoB1ygbEZGRilCdq3THi2AkpTCz6zIw7eJ0XIagslaaE1G1Evrdi6gZIgKGjPGP93vYflXlBKBiKy1W6IAu3wo6PnxOM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(23010399003)(366016)(7416014)(376014)(56012099006)(4143699003)(11063799006)(3023799007)(22082099003)(18002099003)(261021123027099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ac8UUIQEJ2DiBUYG7wub6Rq+4/uYCkxluziJXPippng2cmixpUUsE9PV/vl/?=
 =?us-ascii?Q?ty33JPslFjYd2L/Z601gPWQuZj4+U9+oG4ZouP1dbt0Ue2kX+tQm+WKgDN9o?=
 =?us-ascii?Q?As/LTnYGkP5VV9sSkR9ThduaWw6Cq7eu2DtJGYKdtlOd3/lSs4nO23IT8VEp?=
 =?us-ascii?Q?bKdOX8m0aSjY63NWsRV/f8cFHCpbjEsJuvhtCDt1Q+FEC1RNDgnmHqJlH/lI?=
 =?us-ascii?Q?KtyxIhvH51yrAEDnS0h9Bl9I1Yn/Kv1mbacoB3NwDbAVutK5bsoCK799Lz85?=
 =?us-ascii?Q?5eBmgXs9o4iIc6vH2Cum7a8HLJVpzlklLbntPqcnVMFD6Bcw+yLzjp3rKmL3?=
 =?us-ascii?Q?qRW52YQhqyOgOW4OQRksm2l+/sRXLjm2BTuUMzOMVwk8ANssN0E8zDw0/sF0?=
 =?us-ascii?Q?JrMogMJjB6OJZxIuqecSMnw7WQx/4/dUbK0wGSS0CmaIMH8kuwxyJjRjWQQP?=
 =?us-ascii?Q?U2PEDihje9UcbUZByKDL/oe2tm70UElibrYVYsdpw32oydPhh9VUY8tCt3Oc?=
 =?us-ascii?Q?u0aYvcEOGGe1LkaQ0RCFEhePhGPGz0BlCoyGNFNnyvBR2GY5HBFMXw1WCJgh?=
 =?us-ascii?Q?Z/y+1+XY8uWLh4hBhrhFkAQ+nJBo/mtqV0/peYEXFtEt5hqFGG05wDoAVa9Q?=
 =?us-ascii?Q?gnh9hEIa2VvWlmn4boM1x2eiMedUPhf7Wcx5GJ06ygswQYFQIGosq7+Qlu6X?=
 =?us-ascii?Q?HMVLmKIxrFXiQabUa5ao3AdVfLx3JQT7s1KF4FGerBYF6nVugum5Kta0W6/9?=
 =?us-ascii?Q?JU+rRO5wFWuoSd/A1viY/RTEF1lDCxWTDVA9iJCQcvAUfcRn6LmuPDOz+Zgn?=
 =?us-ascii?Q?DssEe5f6RxFdXSMZ0uIdLIhAmzBAITTLJnYwqUJgcuu3A+ooXogztYN4HtM9?=
 =?us-ascii?Q?8iIxQCLJSUriR7KSEMoasfO/SCQGG9xJ2qGtOzRAnHGbmYpUu4hjMLzCRECZ?=
 =?us-ascii?Q?OunaGGnVZABIFkQrNzV8VLlnOQtO6qJC2JgaAe/Z6OxpWoBKadFYodbDuOZI?=
 =?us-ascii?Q?UjRHBKcz06iCypMS7loiXwufpAgzEMDuHH4cZTJof63fxf8E+G0F1GQvlICm?=
 =?us-ascii?Q?l/Al3dNh6aV0Hr6gfrQ22IpID+2QOIQz2DAGAvmnFSd3SfNjMDYWyHJrAuqv?=
 =?us-ascii?Q?srDPng1kBgkd3y+kQK94IEGAh6OuBzmYMEn8l5c/QR0Eer/KOAp0zuudao3X?=
 =?us-ascii?Q?TWYXrteJsBVZXL/UjdLio+2QYHRfUfTcQICxcvlICTD0l2snXxs9JVpK5/nK?=
 =?us-ascii?Q?MvhWtdryjRPtAuHAa+o5GQvKt52JBHRUMhfcJv7zTuePbD9U39IeEcGCVc7t?=
 =?us-ascii?Q?3RC2tgyFzvX7rZDVEj9IZZKQX7CrR/O7UKPQTqAaAmDVgXeqtT3ks7nDSiOC?=
 =?us-ascii?Q?Zu+b6DyliXESvvT/etyOY6N0P0Zkw3oElM5lsf3rNRDnOltvme5mRGudmySX?=
 =?us-ascii?Q?KbcyitEAs2z9sG7Hsdl1vDIqKv2C1FFNK6md7kTQm/2zMqQgRr5Fs56YfVjQ?=
 =?us-ascii?Q?p89Ka+e/2yQstUEX6JSj1Q147mekNJa0hnpruoflMoU1LxFn/TEspvWKjiCN?=
 =?us-ascii?Q?/9VIi7PNgKtQTZ61smCXGOu7p7RYHc7DqlgIK9VW/IR1RkdQ+OTAlrNdv46J?=
 =?us-ascii?Q?h/tJAuWkjjLIVNKZPl98LC90P8mYRIr2yOK5kiGQxI/BpsUdCbHxWIS9pVe/?=
 =?us-ascii?Q?/Gimv44nFI22VrqtdjcjzxWsGBcvNmiWp3QthxheRTbrrdR+OBKonK5uSvBM?=
 =?us-ascii?Q?WUyC+Lp7twHRIfNvIU8VKbPNqtta0srOdJ69y2PUc+Q4IC9Iskj8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 801ba045-3f77-4e86-af4f-08df5abb6fcb
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:55:19.2526
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fx4/+nTVQSn80golZYUJYyjW41Z4Aj3h0J6fSM6YCuyI/h/O2J88wMD4pDBRCQHSxGbuRYtShePnzKD3oCqSFMbuj2ErmATgoNwm6BnLOQ7QnREZUf8+d4DB04mlRPjq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB7129

On Tue, Dec 15, 2026 at 02:50:23PM +0200, Stefan Ghetu wrote:
> The pretimeout interrupt is requested before the watchdog clock is
> enabled and before watchdog_set_drvdata() is called. If the interrupt
> is already pending when it is requested, for example because the
> bootloader enabled the pretimeout interrupt, imx2_wdt_isr() runs with
> a NULL driver data pointer and dereferences it.
>
> Request the interrupt at the end of probe, once the clock is enabled
> and the driver data is set. This also means the interrupt is freed
> before the clock is disabled when the devres actions are released.
>
> Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v3:
> - New patch (Sashiko).
>
>  drivers/watchdog/imx2_wdt.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
> index 5edb9ef8c7cd6..1ffe693f832b6 100644
> --- a/drivers/watchdog/imx2_wdt.c
> +++ b/drivers/watchdog/imx2_wdt.c
> @@ -303,12 +303,6 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
>
>  	wdev->data = of_device_get_match_data(dev);
>
> -	ret = platform_get_irq(pdev, 0);
> -	if (ret > 0)
> -		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
> -				      dev_name(dev), wdog))
> -			wdog->info = &imx2_wdt_pretimeout_info;
> -
>  	ret = clk_prepare_enable(wdev->clk);
>  	if (ret)
>  		return ret;
> @@ -358,6 +352,16 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
>  	 */
>  	regmap_write(wdev->regmap, IMX2_WDT_WMCR, 0);
>
> +	/*
> +	 * Request the pretimeout interrupt only after the clock is enabled and
> +	 * the driver data is set, as the interrupt may already be pending.
> +	 */
> +	ret = platform_get_irq(pdev, 0);
> +	if (ret > 0)
> +		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
> +				      dev_name(dev), wdog))
> +			wdog->info = &imx2_wdt_pretimeout_info;
> +
>  	return devm_watchdog_register_device(dev, wdog);
>  }
>
> --
> 2.53.0
>
