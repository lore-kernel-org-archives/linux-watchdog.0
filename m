Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346626;
	b=B2ZJ0JTbA7CO7KaRCm3JIObllvjutD0OVPXlGDfAsu1u1Fo02dD76TT88SJNu9hD5Ir8
	 eBzvA60WAzchhZFW6RXg3xJCxbeLMwBYiEHcabc8CN3UtLpii834AmyEfjcBaejyDMdJh
	 QCQfI91srhOqGP7GQaYB9BIom+DTQDGHpTRE38ctLs3AiyaFq2ptrharDXUsyLf3KbfOb
	 Pdxti5dO2YCc4AJD49Ms90CeSs9fdOK3HCuyu9qOTiwVvPwqjouc8f+B2g/XowPCiI3bE
	 kQ4ALyKRYn4VV9B6L+MyZV0gNTr2JxfYGbI/vwRh/vPAAKEt9ZGcqBo7+Cov7IHf0Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346626;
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
	bh=urIAySZJ5xp1RNIrQXrZlkDCS8VKq/NW5rOWazV6DV0=;
	b=bPZrR91BOHOibxloLjseBTQWhPTl6uJfrk7NgxvCb8zunTAcZw3jayZIAd7TLC4CBpii
	 4yYDiWnA28QrxhmR/FEINJw/Mz4vPEsKS+pgZc9j3vr4bd5Qr26rdGPzM1THxBAZV7Yqw
	 b5qXW/EO0GzlCG+q78Y6YhPhwUiGyYJML9OXcbiJoNhMhafbBs6OLigByudSBEq0TitwQ
	 MuweFCIg3m1lNHG/7ZqvVZz+ZYrxtQX1TaHKKVa8iOWVAwzu8JNxAUKz+wB1tWoXCdaL8
	 sSdaQc//Xq79UXkcrOxvHN8JtRCISYEX0hQ1b4TT26bUllRbGTqV8D9EDFiJz8GG8Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gBIwxq1S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.14
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013014.outbound.protection.outlook.com [52.101.83.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0672E606A31D;
	Tue, 15 Dec 2026 14:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0672E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gBIwxq1S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H7H6di4E3xaa4u5tmVjufMZAY3VjBBRuIuXxwSwzRbZD9zlas0WC5uxT2pNSad7uIQiQMi2V4be80kKRF49Ebr+BQIfum0INcCf/BeVqQ6Ax05P8Dcf2zTHrSC738s8OpVWscjl1+h2gw4VLjDv4kbVYUhOuf8cugaOY2hCtccHlEG1xvsnedq0iRmdmyrWvfSdNrGlxC8BwuLHmwGqH9rpcrcpwCx494soE13Y+jso9D75m2+3Zf2k7c46FlTyLAdK40pbZ5Muk/yrPz/h0Grvk7qe65vBsZIlsgqjsfQexadfMdJXC2jWqBZLM33KIhqe/hSJJYFdZYNZ6kAPd6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=urIAySZJ5xp1RNIrQXrZlkDCS8VKq/NW5rOWazV6DV0=;
 b=dv0SeohMD5TVGoWWL1BPAGg31OR8NXAg+Oetz79A0wWK9ThJpEXAg8jcTMNMhWeXPN8SeHQwA6H10A6BF2yLMSS6Z7ELazQrqGxXpt9OsvCjBqBvwldmiB1Wbojqf3lJLjKdXsgm8d9nTvC/kxN5R/mr4XW11mDYtD0412aAGTRW4ZAp38bzlgAhfOKWuaqc0bCpnkcItl/lcHRyVnFzfNJzNhPppJgXpQweUmdesQ3FK3vAuJJZgVk6SvhHGoFWEGoxPgQpDtZiSTIEthYgfuN8+bhrhbbrhbuQsWq1lT4GFwcf9SeTQ5aa6i+D9bX1fmwVQty0JCjJtIOZ//0WWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=urIAySZJ5xp1RNIrQXrZlkDCS8VKq/NW5rOWazV6DV0=;
 b=gBIwxq1SIUCIf7e618BxnMNP2hGLdX+Wrur86Qxx1AA/TRhWZh2K4AGitlH0GcF+vm/H2/WYOpicj2rBssWVlcN220PI4XOV5VH6fAKEZWWFxiV4SFKL4JO0VeX2grHNnNNJsDk9zq6E4MkY5KjUFYxRVL1mDQ/RNGVtWHR4wgyLkG0nzc+3+opOZOVWH7XmQt7/iaj5FBy0gHtxoAJ0g2ICblOrxCCyla8Dk4GTYqrpaYzPPl2rndixPYp32prdl7gd4Lywp+Yn2yO41+nGvQPwbXEohY5dafF8VeWar6thte21KtYBgFiiIsjDdfUk3Kx4O0wjiuSm3VZ7Ak45VQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8109.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:57:01 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:57:01 +0000
Date: Tue, 15 Dec 2026 08:56:53 -0600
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
Subject: Re: [PATCH v3 3/3] watchdog: imx2_wdt: Allow deferred probe
Message-ID: <ayFVNcz_p67HcmUE@SMW015318>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
 <20261215125024.2253228-4-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215125024.2253228-4-stefan.ghetu@nxp.com>
X-ClientProxiedBy: CPH2EPF00000133.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::612) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8109:EE_
X-MS-PublicTrafficType: Email
client-request-id: 42bc215b-f494-4f40-b33d-bb086572ee96
request-id: f15fe68f-fae3-403e-d3d2-08df5abbac95
X-MS-Office365-Filtering-Correlation-Id: f15fe68f-fae3-403e-d3d2-08df5abbac95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|19092799006|18002099003|22082099003|10067099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261009221727099003|261009223027099003|261009223327099003|261009220027099003|11063799006|4143699003|56012099006|261009221227099003;
X-Microsoft-Antispam-Message-Info:
	lam6sVUM7G0nkd1zx5aHDkVPmwYKkdXgydCPYXtgb5llVBfsNjguJL4JDJl50lXun60HPl+GMzj+Xs3UJysIuebDPcI6u5ACMkL9CbGHYeYILz4Z3Ezc0EqYCnowMPnOXPUC/MMIFHwYu6jky2sFdAMomEvRrhKka9CR29oELE1emac5h4GFdKrqPWbhATLl6mBcN+/s3YQCyIpMgean9Ai041RV9sp5mFiwseGVrlJHpzkijtLYT7byLCM8+BIBHZRxG+h+YP+rJ/9zX2pQRbvXT0zRhXkv60LwUNDMrmS/WF+tDpgbRCpwvOERT4clTC7n4b3nd29PPGsg04r6C4+Ot8mp1iriG7FMaBQClsVkqjSnxcetqFfE7hsprvBXYjIb2OESPk7yE8av2sg5fWbLD0TaHMZ2rwKqBU0E6gzBakFtIwHMTKI0ks4FtFULzekA4fBf/eYNU6Uu06e7JlP6AIfaCMCuPt8fIsDkdLdzAiu/SP5DJ9trHc/T3W1I2LjDpx3RmOpBW2oBAQJFy30HzlSOLkl5ND+fkd3kbsdbrKqc1LRpbEBt65Sxxb2ReU5677RWGoAOp7zUol0vAJoqfSgdJzXwcDuMXK+u6aq8BdOMRIUhSLA4j1GH6pqo8fAepLBji3oksU4ojvRutiLan/90gB8R5gK+Ou29PH0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261009221727099003)(261009223027099003)(261009223327099003)(261009220027099003)(11063799006)(4143699003)(56012099006)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ROxf9pJ0JF5JIk3cJri2CwkXk7OLkHfJurap5O2Y7c/nRQ5557ohruAIG2R3?=
 =?us-ascii?Q?JcAUwVIw3O13dLBiKE/c0Ff1q9j03YkU4K3Irdz+blRHlQMX3ioEdPdnfxVM?=
 =?us-ascii?Q?lQF5MIU4sEY3fnRmC4sFNmKJYa2tX1aMHMlLlD0XslsoYS3KTzScTeeVrvth?=
 =?us-ascii?Q?OFbXjBvOm4hJyYgFu8hExdhSvOtibVVoJaxheAYauEI8EsMRwNnClWymjiKi?=
 =?us-ascii?Q?vDvyJL1EAykws0Ydw+aPDlPynmwKwR9CKdVJQ4CYGBMpZKwLloFY2rhAy8Rx?=
 =?us-ascii?Q?Tqnm2q4NPOlXRpTjYFyw/9ewtUGdr+Xn4eb0IqAjx98SAoFkC+BykAw004G/?=
 =?us-ascii?Q?ZC9l88PoWCDVXEvgHBBcviwtI7RMaX04Rabr/sjuoZrDCZFUlWtQFQAK7Ur2?=
 =?us-ascii?Q?PMQIpBmmnUUE/7gVnDcMhQypWU3I1g18lh+LZnLwPcyOHU/whQ/0R/bFLNL7?=
 =?us-ascii?Q?Ybx+gcWbS9VfgDkhxLLS81sEgLOI2MXS52LIDID5p0+gkM8+aIDgKbS7hve5?=
 =?us-ascii?Q?p4OyZhpNgvrMtq6YBxUpfLB2G5wDTiH0/U1KKkMXM9mqQv1oS9vSWfujtkt3?=
 =?us-ascii?Q?7Mb+ArKJy2MZrHjjB/ubPccNTNvDUdA8aDXjTJpV+/dtaoVsi+RYKNNe95Z0?=
 =?us-ascii?Q?LqlYV6VVpidgk+mKUm6mASYOXV0gpnz7281HjBpzrKnGiEn/m5JFpChuiQuy?=
 =?us-ascii?Q?sIrZwT1lUwAPq8DmC83UTQ3ja08OCb/TjMvl+RIQmdBeNaxeXuBpdOTRwi0+?=
 =?us-ascii?Q?x+ufWHk0qAhZw2pXhGqLe7ZkllEJsUU/ksgEZj/YogAy2EhTDyP+G6oZIz71?=
 =?us-ascii?Q?XBPv7qqlY8OnAojd7XAoCY9goz4UiHHYNteRoq2eojxko8UkXMz7KerAoz4r?=
 =?us-ascii?Q?t0fCykrFmDB4Kg7lv/FWq+0yns5ns5IXoKdfwSkKLYAq3GBBzEiaJjbLp7CP?=
 =?us-ascii?Q?A33A6p00U6Do1dMcqw9Ioi3TlSGHZDoXGx0GD1hDQDXV4pgec26FOam7wJzh?=
 =?us-ascii?Q?VxfITKetbHStl2AIxGH6wwM9dOnGHf8iu9D04+IJ02DmC00Xr+xqamPWap37?=
 =?us-ascii?Q?UeeaSDvlhlcq6W0QU5/mdGC1VhBb4C0mUlHTDytv0iaN/ytGGhZZ88LnmUVB?=
 =?us-ascii?Q?R7p8ZQ+H1eg/WUbRK1zgP/XakdLYqgtCmsiwha0cW4f0BXrmpF1VzmnZiHuo?=
 =?us-ascii?Q?SYTnE6dgncZEqP87B3bBID1CXmtdEpHizAf4cY1I7T5GOOGooMO0K/pGUmay?=
 =?us-ascii?Q?X3ANt3w+znQLUcVNqfzyrrszqC7g76S10IuY3RelYR9x5IKFNf4yqQ5FX8AB?=
 =?us-ascii?Q?RS6H1ZAxTwUOzvqyXcQ3h3y6Vw0ivh4usnI8LGFf7rKMI19FGQxvRVpbVnEa?=
 =?us-ascii?Q?jwFy2omBzShT6PWqGmsed6L2x9G2fQa8YRiqqzFjim6r/IzPQxHkl8vnaA3D?=
 =?us-ascii?Q?dPhWxYQP8Dxi146SVqGn1IIo9581MARzFxAmIqvsPKfwGwUHAWyXjz/qyNzy?=
 =?us-ascii?Q?5UzZy8KtFXbARFsKaeBkOjhYTritP4mnyn+fOJbU7JONwiRlYWJCax9/6ufZ?=
 =?us-ascii?Q?fXafsLJ6nU999BxY5QDUUn3Z9xOGGKFJ/tNwxj6BvJG0T9vqltFDcSDJE84F?=
 =?us-ascii?Q?oOL0RzLX6WTs72rBQCiX6wCWySzTUXKftyW5xnljU7fhMygYn+H+rVad41iU?=
 =?us-ascii?Q?zzG5Aw+Z0P1ndU1Uwd0o6RoM+oVPCyGpw9/GvcJ0+5UKUoH0vgCL+nJFdj7E?=
 =?us-ascii?Q?qf+C3NSdEF+GG1snQpRcHwljIWktPvtIVpd21KcDdlOnTJkuzPJU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f15fe68f-fae3-403e-d3d2-08df5abbac95
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:57:01.3104
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MeEwOGmxcC4UHldtmSSLZ4vC/Gslgmg/f5Iv6c3+k+Bnx+kKhpf6kkHS25aOFMa3lhv+7Bk+Sg0TNZB9MAIv3Tf/OcE0N0DZx5Kia4aw3IbYeoLAjNjMJM4kw9o/DJCc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8109

On Tue, Dec 15, 2026 at 02:50:24PM +0200, Stefan Ghetu wrote:
> From: Alice Guo <alice.guo@nxp.com>
>
> The driver is registered with module_platform_driver_probe(), which
> tries to probe the device only once at registration time and discards
> the probe function afterwards. If a resource such as the watchdog
> clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
> the device is never probed again.
>
> This is seen on i.MX8MQ when the CCM clock driver is probed after the
> watchdog driver, leaving the system without a watchdog.
>
> Switch to module_platform_driver() and drop the __init annotation from
> the probe function so that deferred probing works.
>
> module_platform_driver_probe() also set suppress_bind_attrs, which
> prevented unbinding the device through sysfs. The hardware watchdog
> cannot be stopped once started, and unbinding it while running would
> leave it unserviced and leak the watchdog core references. Keep
> suppress_bind_attrs set to preserve the current behaviour.
>
> Fixes: bb2fd8a844d3 ("watchdog: Driver for the watchdog timer on Freescale IMX2 (and later) processors.")
> Signed-off-by: Alice Guo <alice.guo@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v3:
> - Keep .suppress_bind_attrs = true, previously set implicitly by
>   module_platform_driver_probe() (Sashiko).
>
> Changes in v2:
> - Fix the Fixes tag to point to bb2fd8a844d3 (Sashiko, Guenter).
>
>  drivers/watchdog/imx2_wdt.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
> index 1ffe693f832b6..2cd34810ea485 100644
> --- a/drivers/watchdog/imx2_wdt.c
> +++ b/drivers/watchdog/imx2_wdt.c
> @@ -264,7 +264,7 @@ static void imx2_wdt_action(void *data)
>  	clk_disable_unprepare(data);
>  }
>
> -static int __init imx2_wdt_probe(struct platform_device *pdev)
> +static int imx2_wdt_probe(struct platform_device *pdev)
>  {
>  	struct device *dev = &pdev->dev;
>  	struct imx2_wdt_device *wdev;
> @@ -476,15 +476,17 @@ static const struct of_device_id imx2_wdt_dt_ids[] = {
>  MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
>
>  static struct platform_driver imx2_wdt_driver = {
> +	.probe		= imx2_wdt_probe,
>  	.shutdown	= imx2_wdt_shutdown,
>  	.driver		= {
>  		.name	= DRIVER_NAME,
>  		.pm     = pm_sleep_ptr(&imx2_wdt_pm_ops),
>  		.of_match_table = imx2_wdt_dt_ids,
> +		.suppress_bind_attrs = true,
>  	},
>  };
>
> -module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
> +module_platform_driver(imx2_wdt_driver);
>
>  MODULE_AUTHOR("Wolfram Sang");
>  MODULE_DESCRIPTION("Watchdog driver for IMX2 and later");
> --
> 2.53.0
>
