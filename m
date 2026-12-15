Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337047;
	b=VIU2IOv3l6u+yhnTmSJu6AO3KhtAHxDxrd3aH1svGtsjoKD1dh2AJP2KaWZJWPiOVq33
	 wU2DfAI54jhFoAbqBLl6QZz5aYFnF8/SHlSmJqEOAczjwlLgJy5xxH62RyFjm9roVW2IJ
	 afymZ+8P2y9anKcBL8tgbHsjzRoSgnfEH6sfiDZBIFGkQOsc1RUhXCZ3p1mZVivYu1Wty
	 N4+UZdh49jz/zLjtdXKRAihx9EgUizBtHZCqBHnLySyXlqwCJ/9JFs2FKSwDeft0uVJih
	 1mQGj2/UZblVI/iT5GXCkh3v2Y6RcPm79quvSSYp0IS0aCPaKqnPGBm1XA/ZQCMwHxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337047;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=SKrDB2mqu20qCZY7Tbtgz3kTHMOc68MSD7kmGY+yDAU=;
	b=BmegFGIYZmj9p1rQZ8KDwkxrYC3w8ssutupO8gwHz1GoGHHl8a3DNMn6X1qt0tFsO7f+
	 FAwvNq7gG7dlCw3Ko9OS2FeP6DWCDw3ddqcDBtp9dC1SRw5nlhi6rCXP7qykoM+xaf004
	 cfFj6dT7mocZDKpszjPHKVaEHdQGSLIl9MRbfOm2yClGmQDOXHpwyYhItl1JAal+KrOIQ
	 2Uwu9h7hBEqZ6IEMXvsPpoDzGb3AGU1gXAYsG2x96oVQIp3+jVCnJPlePnvsd4diV+jWR
	 SNyd+uOttTfmGl62m0b2ix4gF4Y+6uqU1m9VJxjby4RRZmHfSQVwnW0nUeEzTpht/hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=If5jSQn3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.6
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011006.outbound.protection.outlook.com [40.107.130.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E58606A31F;
	Tue, 15 Dec 2026 12:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E58606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=If5jSQn3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YkV/MAoxs3Yoy2sEZLQpFdqpvbY4Rl1EVbheCvPwf/g60cf4W5AqfyYXeVku65VC0wff5EbJ+C4wEt7elvLTnSJhuOa8WFiAfbweTtLDRpeaFDeaxQccFob1yIWB0Z0BGXo/EAu52TsdnK5MvENCqFplgZoHHtXyLm6DT296mg+aDxk54fLpmcKWxWJvd7aXLZ6TbVaCdQV8gszQSODXkqALl9CUODwi7RBRIMy15V26S6skH+lxH2mxHDAMQzvoadwYRZWM42D8ksG6TNxj4qyz7xGKyhZKixSnIlWB+1YH4IZTbIZwFQA2y+8GxV6tyQZIX/UrL0KpLHOI56gX4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SKrDB2mqu20qCZY7Tbtgz3kTHMOc68MSD7kmGY+yDAU=;
 b=Sbo0OcZSKx+M03NoEbnRCek/ZDg3jiiVzkCrqpaI31FBA8kbC+Qjp7GCkmoCVGLN3bA2c3Y3ipcp5nCled3Pe+CiRlI+SebKE9Z3cM6yK3GAQWjmVCZ+jS3g3Ufmq7VzDngwcDEAF2uUiTYlXNlVcYZl/Bhd3e48HWGbLSVNLkkNdc+WZKZE816ni8OixetDYhbzHgGz9A1UpiKXGoN3JbHGF7yk7hCeh7YQmAhClfqklOlOlJtHEubyHDeRRAecaqWbWRKM8Jh0Ul+ZBATrWsJlfkA2IwuaU1tUxhXn9gEv1K8Koj2teHWEqGDA120BR31egMbF4AAz8UkXKrfomw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SKrDB2mqu20qCZY7Tbtgz3kTHMOc68MSD7kmGY+yDAU=;
 b=If5jSQn3U+WCQY9DCiVVlzoIMIdHugy71/SEx83eUPZcAIdIC22KskYDiM+NQQOsLuguklD1DUixqKhQYgtL36l/3ddXhmGRefPohb2oi5xoEjnU9g+jEb/zS6HCLP0IGOFdU6ClgbXvH1VgChsQK1bmAQdOFppVwQlfE1Mlb0oA8CFVZxubGFTFR/CzBIskW3MYGiaBLkqcKH3U6kUdi5bMe3jDc2kVqMsFWkrNxd7m9B+ZgNpJvHEcB0I8D3gEkhjRN7Vf/j2sbaguK67Cdi8y/9BV0ck9V5yULztHfDqiEfxEWy2st5YovRsSReAH9q7pYdcIZtYJ9Yk9ThjqeA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by OSKPR04MB11318.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:17:20 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:17:20 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com,
	linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v2 1/2] watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup
Date: Tue, 15 Dec 2026 14:17:07 +0200
Message-ID: <20261215121708.2242505-2-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215121708.2242505-1-stefan.ghetu@nxp.com>
References: <20261215121708.2242505-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS9PR06CA0500.eurprd06.prod.outlook.com
 (2603:10a6:20b:49b::25) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|OSKPR04MB11318:EE_
X-MS-PublicTrafficType: Email
client-request-id: f497bbed-aba9-477a-9d32-ea0ed7fca500
request-id: 4ec5ec2d-656c-41e7-a981-08df5aa55e3c
X-MS-Office365-Filtering-Correlation-Id: 4ec5ec2d-656c-41e7-a981-08df5aa55e3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|7416014|376014|11063799006|261026121527099003|261022105027099003|261021121427099003|261026140227099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7pS454BtcT7Tz3qVI6iHN4cjra+GMuP9Emj1b7Qv4pDycJYbZdILTo78JPQLPNzphi+YnlArpiO9q97KST9u7Cgd4FHPBV0Rbmici97v0QPLVpO2ZO6/NzWw34S/VdAVKq1zaZHzklzFh0yNivfKBISs6VsWBrD8md2iS3/ENd/o6cITr4L0VLRkL7G23t6aBDriiQzhgSsu8hCjKPDR+8JYbV1M34UvrJ8AUZlbjJq/E2cOxIhH9U1ATrcQ2sG6sN/5vvojUpfaAG1tHW/fRAfruDqqeU6odyufmX6DZsd2D8XlpCAg4JE+azXLiflVANSUlLHywmFDXuqFg0UjvnC1YeDUdlNfmDlWxVHiolBDlLgn3zqqV5oPBQ3fMdx0/858DHbP+ZKlWZCCjiqclhfAGreoFfua6npPVfIh/UbZgUQjNggKRRFuVJ9KGRtiTNDl6LdlQ0iyLJx6D0aSPxPA699VIvvYl5dkhnpUG/a2FxQbkk1Jv9KFSrKyf5rX53Z1uRCTLxSighNtrcwpKNTW2UGKoie9aNtiZMnshsqlX/zkzAX3+HZ2kslXQZE6/aps/Sn8q22BHPcYWonqUFENhQ2/Xc0te7a6xxgzaOpBjrvPku5vkHt/TjXn6T2N+qEA+vGB/7OP8tJPNs/kWkGLGeZXurFLk/+wtOo/7AE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(7416014)(376014)(11063799006)(261026121527099003)(261022105027099003)(261021121427099003)(261026140227099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IulGFo63/JMG3xJsSm1AULiLWueZYytJ60tkwvEhZAaWcuyIQ0g6E+tyaomR?=
 =?us-ascii?Q?vQw5H/RSIL/o3hhZQ08jhyJQZWqIQbKbE7NMUKBQ/XB1HerE0e4ykczdUKIo?=
 =?us-ascii?Q?P/4Q3nKzooIr1orGbShNMY7NM9+pxQYrjN+2RngtmgJdNw73s5mQ3t/u7PpY?=
 =?us-ascii?Q?kFkCS9nrxPwsYCgtMtWDQQwt43fKRpVpQamImbWJylWTxYo2Gg8h1xlhqJh5?=
 =?us-ascii?Q?iy6C266JbGH1qwRDzyQfOAX5TCf5cki65jcF+Awkx1rIm+ZGu/zXNJS64rFU?=
 =?us-ascii?Q?+KKSswNZQcaesxrEuLpXBVk44jl+4ZIr7vkFbWzkVaHUXkZJ+FxEityFpNif?=
 =?us-ascii?Q?yCUmMueDkgty4p8a4gn8D2iqFFSQ/zFR0D9gV4B27wbHfJTGan71Zke1tMzr?=
 =?us-ascii?Q?4Ux0LRM9a/ONT/mulic4RmRzXeAezIy1ExPuUxf6jexPND0s3e9pnrMzjN9G?=
 =?us-ascii?Q?KxLK44Be/YgmMkUYRHCod+tk9uDoJP36NZysRDztlmHJNb6NHO8K25MCYfU+?=
 =?us-ascii?Q?70/uFsKsNP/jbB/kqxSv7FqW527oj8qRxbgd6I3IxJUbdPpPTxWNgautAsdp?=
 =?us-ascii?Q?M9w8oe0In8EprjOjlgzvG8CKsQt37ujV0is0GZpjA830c13NIQ+KLK//FeTP?=
 =?us-ascii?Q?cGgF4BfhOG/rvKC/1pEgza70HAaWzdQZA4LyaqOKpKDnsi7uxt3zS6uqca1N?=
 =?us-ascii?Q?efSUcfhsvaNY3dIhARP9TNEkU3JUjw++XcJZ4SGyiFiSp7KN14DyvduKhAhi?=
 =?us-ascii?Q?9XOtMZjikyGjH9tuxIkVdzDkSKsLKU55dlKu9oqVRvEKvugcUCKQUMJOxse5?=
 =?us-ascii?Q?jPp1HZYd2ravmZrcM41SXX84p5Iu8BEuM1f8tszv7uSKVIDCsFNfq2vXAgF3?=
 =?us-ascii?Q?spyudm7Wbkj6kY8UDMJqpq2ydQknCRPvm77aGEmWbnuCZEKYAlTVDTi14pOY?=
 =?us-ascii?Q?kYUxbSIvNHTyxcW+I/Wjmow7IqYMr+w9gY+TRCSu1sI2OQkFJVjqi5OxW97f?=
 =?us-ascii?Q?u9eopDc5zWaZ22xuhSPMvwQoeGyBX3Z1e40zh7vFVK90J/bACuCyaku7naVS?=
 =?us-ascii?Q?2Xhhm6JCZpctAO7elhTBSL88uQ7Fmm/TVEZ3lp6oQrK7oHWttLLAjzpjMAbj?=
 =?us-ascii?Q?QJuJxm8VRhuA3heQZKN4JfSD7oYrlrV6njdGLkAUAYXQwFFO0hZVu792w8jN?=
 =?us-ascii?Q?bbYKRlc0YUTefyEbwwVdT78gHOTf4GFsJA7JNtvDyCXQeezEy/ykmXW8JqNP?=
 =?us-ascii?Q?F2RQydxTccW0ziGPbKypSWuGKkDfNcvADBK+cEMGfXikh53NDDkwWsyO8anb?=
 =?us-ascii?Q?glAX/+oRwHKwPaFHOi3hU8iXO1jv/NGAU3/cNFyBxqWbWgZ1USwezkJLjNC8?=
 =?us-ascii?Q?jmkt9sk0wLgxbLR2jsYJVhsUCV83GdrHH3nyKfRusjF00HmAJSUYm8APigly?=
 =?us-ascii?Q?l5Pf7cj5wVcz/Y7gfJoU32HwDVVxZKjn8WyG29kloSFFE1nSMzatrYt4JgUw?=
 =?us-ascii?Q?4nMQNvTyoKxMXbiQDwrMpXdZE2W7TnvwGxgh6E4N/GriCJUMCAjMht9QACn8?=
 =?us-ascii?Q?YF8OVDPIES74FrvTv0Y6LD6cHe6o7bz021a2RkOnWxRdWf9j+Uwv+Go4RK70?=
 =?us-ascii?Q?VcZGwsZdZc5+VPKdFddcYTjnk3K8mcXQbJXBu/vRqtn+qxCoY9V1X8V11DiE?=
 =?us-ascii?Q?JMS7f6epS7/+QblqVGEWHqSHmALVgGuzvRgUOh9IEGvD048K?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ec5ec2d-656c-41e7-a981-08df5aa55e3c
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:17:20.7975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aDdHo/JWEgnPdMhMI2SOwQqw4QI0qkxflF4/RnxMl+bQIjRJ61jcO2vr3s4oBZSQPT54Yp3+dSPD6Ed6+HkGcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSKPR04MB11318

devm_clk_get() can return -EPROBE_DEFER when the clock provider is not
yet available. Use dev_err_probe() so that this case is not logged as an
error and the deferral reason is recorded instead.

This is a preparation for allowing deferred probe of the driver.

Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v2:
- New patch (Sashiko).

 drivers/watchdog/imx2_wdt.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 4b3a192ee3e82..5edb9ef8c7cd6 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -289,10 +289,9 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 	}
 
 	wdev->clk = devm_clk_get(dev, NULL);
-	if (IS_ERR(wdev->clk)) {
-		dev_err(dev, "can't get Watchdog clock\n");
-		return PTR_ERR(wdev->clk);
-	}
+	if (IS_ERR(wdev->clk))
+		return dev_err_probe(dev, PTR_ERR(wdev->clk),
+				     "can't get Watchdog clock\n");
 
 	wdog			= &wdev->wdog;
 	wdog->info		= &imx2_wdt_info;
-- 
2.53.0

