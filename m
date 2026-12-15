Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339053;
	b=RVoVkr5KN1ry/mTR15ZjgOIFmTp3cyKE3ekKJm4h7lKmPYEPeVmL2aUa8G3T62c6Hs7m
	 haqBXOCfVEf9BiArq8UP8atL8atlbU14+esKfe2DzMs5yDnzLgzSdVkwmCDqP1bIhjReV
	 hVIL6fvTzH4ef4inkOiOLUQPTN1bPdsxzGn1k4x/Lxeth1AqvFstie/vKISQfMyXzUQLu
	 AGCVZ+Q5/c8d3KbTzxDiPCM/73ezdXH/d4TLVH+CIa8HVSZ/7G/SHk9xGAOjLmJqKD4qA
	 Ddoi8qlutxe+6xlKrBAppwYU5N1tjTJ9Gs9lxqz5gHQtUh6pS2Gbof8kAzB2zLxWCgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339053;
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
	bh=UB4UHR3YmVYQxY1niejyWxNQ1s9TSxoVuBRUHPyuyNY=;
	b=cFBetUcy3yFxq+rAY747OZb77S8crvHyiBoq6TREF05i+p5Rfhla+PtqTH9yym6DdOSF
	 pDslqylBCN9+HnMMBvRv5AeaAsttTfqxqdG0IK7ZWJXb/mRJTPgVjc7l4qr4TJ0YyedX5
	 pc8H0nu7y89T9c40deMS5j8NtayuFqhjH615hpIJFNLHkHg0OANJTRPxMFwjSTe5+86FT
	 5Sdrcy9kcOLk/i4hhMT5yk5+8OVRt+rxUQsZgVnAJndpGsN73LotDnLBf027Eoj1vov/c
	 7XIQiRoqsTM8UfFaPjqG3P/sxUewq1vwK9XJCFy4EEWYkWj+rHb3aCTMvstTiUgBZCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=IOcp1EFq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.61
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011061.outbound.protection.outlook.com [52.101.65.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83CA606A31D;
	Tue, 15 Dec 2026 12:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=IOcp1EFq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kPG1epabkYVPep/Fvi92R1dvJiEfYe+f/x0Fohyy1H7QkVFYspsvbTgJnpU2RzdsMP5+3WVjU6Wbjl/Y/0ldL2Ja1zyLCtf8Forp9/Af/VMJ3mSDLIoODH49lRkKN37o7jVh6scifLJVQGea2L+a8GVyWOR7s3OCWV1bTJUaFSpCvIE86MiRrQ9EJJXiqdlLDwP+gNMksRJrRGyWp4brHtCdUp2yyX12w4erS4qXUFU1ggHrR5/apNIi5DQ/Ppp+0vQAcJG5Eyl+eLVRna9G/0vXOPkmrSjHK7twMEc/4cvadiJ2xx+elEWttYACzrz9oVl1NQH2ORv2VSTg6rD7Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UB4UHR3YmVYQxY1niejyWxNQ1s9TSxoVuBRUHPyuyNY=;
 b=rEG43GiSWzGUacivbz9Wqt3ktHxgs88bN1G99umJcPiH89JRqel6IZyDi1FwI+qk4MbOQp/No0cPF/oSLl02J3HMrB29w32tVWltnZZv2zrUfcFTRqyHKky80q4keYXzfZndsLeg7oY3hoJA50UeOBIE/Ex2/JO4zqIgnTJ7ZkljCnVvp9GEjRsC/e3tbcBHhbop5WgCLNZp5LQUvTmaeqcpIRjxFlrSE6fzJA+v1h3XVxAoNknWgkPXA7xYs8oIHKL1KPczP5A/pETLPWuCSUAjdfl3bQaFTxL+cnExezVAjRyhHyCAtZ9MEJDlXlzci/2MMpNg+31pyH7E/+bxOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UB4UHR3YmVYQxY1niejyWxNQ1s9TSxoVuBRUHPyuyNY=;
 b=IOcp1EFqiQO9MAB/XtTK2DgNGKdPqEEPX3oapozMRAmumGk0/mZxGdmcyaQCdwi3djcCy49IAcEgQGjLbViJswzPQMH5Tnb6XjI2iLBprDYsFqSnsG5QINN9sHV/SrXoKG6sn4BiCiplmEyKM0IBlI902f6QxiUvd5blJXMNcJ0waPtCzHll5wJIdw1zLr3e4NLoWJ/Nfh1RhWiPL3LeS4vTMUje3ij2SAS03DVrWO35xJi4hoIVzgQ9FIwXzHjsiqCZA8WbuTssXamGov43Gbx/7Uskwi4Y7UEZbfqH1rc8vA3Tauk9IINe0TS1fsR9M42LnlmeuWNmZHmRvGfEPg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DU2PR04MB8565.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:50:49 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:50:49 +0000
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
Subject: [PATCH v3 2/3] watchdog: imx2_wdt: Request the pretimeout IRQ after setting driver data
Date: Tue, 15 Dec 2026 14:50:23 +0200
Message-ID: <20261215125024.2253228-3-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0061.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:93::18) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DU2PR04MB8565:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9fbc0984-91ba-4972-9ea9-03233e855ba9
request-id: 6f6f8bed-3607-48bc-538a-08df5aaa05df
X-MS-Office365-Filtering-Correlation-Id: 6f6f8bed-3607-48bc-538a-08df5aaa05df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|7416014|376014|11063799006|261009223027099003|3023799007|18002099003|22082099003|56012099006|261021121427099003|261102123227099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	p4LUX1kaX9G4Mv3OAtm+F+y/fASeReNEbPWumHkq3nmkF2AvQ5riXO2WiYZURQXqDaaLejF8Wa1LFJ4B0Oa7aZo+hMKx+76kvnzeRDI8BfIDIR450LlKTQmU/DUOggCaZgGCOA69iKCM3zaQMiJA8jgrunGl8ExExIvwqw/0XXrg52eVX0QRm1wcYj2tx35iHugOZBm2WslnEo/ugZS2k1q5JRiOjrNGAZv32MPzgt5zQ5G79n/j9q9KXUNmvVUlS2+sVshFpZQN6cwuddnP9lvujMAEv+zJrszHa2SLuJX97cQnsLvW9zzCrgqF3hgRRR090DSJ2d99TTuGaHhF99/UMrYlwk60S2OtIokXG+0D8SZm7l2eDD6QGdr88D2eMIF8eIpLecR+B3tQokfcmXY4EzY/BVKXPnt4Z1vVT9JB7QHMu9/KAXQX7oh6UQkDv5j0j7orz+xdcNfMK1Rz+5KR2U93Imso5VNHzvvMNhFQY2saVuiFkBOwnEvkZ/07ZwUurEXJz5PihyZjz1YXljqJmyA/6eZdx13EsUDQbJDUz38siarCBBBJDU0zaLlbXOV7IF03jTOhRIJ30qjyqMZzoUtB8YZSLTnSC6i18ez7BKWtlxQotRdsFcGmm8SAMpOVZrMOEfxSrkYPDefvuksvJw3beFNF9lSvdre3pEs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3snTneW+dnxOkAmNVYjLBUjR5Cg3olsmbL3y4wOCgOgwh09iS+bM8t+q/Qrq?=
 =?us-ascii?Q?hIHZ43RoUuSMn3NmLBNfx5dUyvLRVAMzUwvw3IEfQZqBjw5OE5zxhLvQA2tT?=
 =?us-ascii?Q?lp6eCBJh5XoqcfIeMNI7nalqk7zVuM8U0nKV2zMhFu2Sk+273/EhSqh+Dle0?=
 =?us-ascii?Q?1Mf31LHJ1FrEdo8FHjKW/0eR2ziuoXjEXr0G2WPFjxhE7CY2ExFhn725t4L0?=
 =?us-ascii?Q?9S7aC/7lMvHEWUI8QSPoM2XGSCcg1yZt2cP0yLQ8ThkngLCq0SBR94YkGaPy?=
 =?us-ascii?Q?nHCugH7fBaUBFgaTiqCcLrAorau+zPQPyJFjG/xVieQePWaV8qV9nogN6gU5?=
 =?us-ascii?Q?TbHOfhQ0s3lqqYFT9izpk2NRkE/BJleH67D6Zi4FNSIudzoPsMhppVDrnmtU?=
 =?us-ascii?Q?XSWq6Bpp1I4ZuYYtbGSesMfetX09hHWwajoCqz+VvWpDKguEoeQubcIpYEdA?=
 =?us-ascii?Q?BkFKRlXJ49cQj3WWNxESrS+5AxamF7ss8Nm0K5pkya7IjUDgE9ZfmqFxcJPw?=
 =?us-ascii?Q?dRUp4kfs5I90TgzC4Kkq7htauRYzWrpLx1J+1imQ0GtMRsfHTt/xfUkJNSuE?=
 =?us-ascii?Q?rPMuFVJ4g1ruLm2uUR+hYO364jofxEYJnmPv0k6LGr+zdPGCq+WqjkaSpwGl?=
 =?us-ascii?Q?EoEBNoDkPhPbdaQHzcYEo98WyEikKnN7eDYrXAaAaOpGrQvdzB9JH2JfTYx9?=
 =?us-ascii?Q?3AmDuQJr3H3L8kbxwzN2cHv8tNQ5wiq1zd0e3NExi1CMTm40rc9BvUXIJTnk?=
 =?us-ascii?Q?aKfDa6sjsfXQAM8yFgQBJv18tbj84wqSvAOaiuquFmDOSfsuEw6vcqAMLbGe?=
 =?us-ascii?Q?zFiHNDl+xkhav/fT1ZLGQnVy7z3LKIcvf3BREIwcmrbkwmaFtaKTItO63Gim?=
 =?us-ascii?Q?qHb/PGOY9NplALBSVquiEnWHhJZI9hjOHCBtHKC9U/KmtYYrK5xmLxbkjZaq?=
 =?us-ascii?Q?dH3WPGaHyeGscKb2BZK2jSCPlrX96iiVqzj3vnvLNT6crrTEbJEgvoDtichs?=
 =?us-ascii?Q?Ltpo2ZPS80nbchZ56/7r9ix1niPWA3Ao8ndsKd1h2QmkRSa/d4XR/ObOSFmc?=
 =?us-ascii?Q?Hzrx4YwlcBho8PlGPZk4QZGvoCTyF711MK7zOefGRR1hGaml6WG6AmDeViR5?=
 =?us-ascii?Q?80OF0Z2e9JfhsquIKhVMVdlAdjwXVFj9gqLRO4xgvmGkh8ByqZ7GAubau1B+?=
 =?us-ascii?Q?T3LBqdvLl5f5eNSKMLc2yUzLeMDTQDc7bADiXoQXbOB8tHFMSY4/31rN/x0v?=
 =?us-ascii?Q?nOZg1/pMfY34kM1qbly1zQLPiGDO/lQUpFU0cpyiAOQqcn+bYwh++E8mgrHQ?=
 =?us-ascii?Q?Blnw9G2vgac1uKGopuiBlB3171zU0Vc0pzjGs9wmSVNJsK5F5TQjOJqcU3p7?=
 =?us-ascii?Q?X3YvywDUGTw49KB9qh4O4S1ll76WnPP+gLeHzV+WoGNJpqOZnAtRO8hOklqW?=
 =?us-ascii?Q?jn52Amfpzgzp/U1JFlSdO33/BQMrsB1N/L4ET5Ssvi4nge6Hb4A6gzclzMZt?=
 =?us-ascii?Q?NcKXLLx8bB6H0D0x9vyQCCDMvTewky6GUmewUYDYnFwwMgtlMtFFhcESdgIO?=
 =?us-ascii?Q?p8doxcb9kAd+kDB0UVpZS9yVxPHYxB84CraBrKJtY0XZNR9o9ipRshV+B48W?=
 =?us-ascii?Q?QWi2d3dY1vphrP/iKjInA59MJ94T70+Pj71bLW0aMAMjs7ZMl4A0wPWJ+WX1?=
 =?us-ascii?Q?IP+GLSnb5WagwIuaMsTcRjvrkquwAf+LqJ9d4V/5FfQrQK+d?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f6f8bed-3607-48bc-538a-08df5aaa05df
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:50:40.0858
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XgR005A3blMj/MdyRZCuip8bh+qfJlt4J5AhCN4iUzhfRaZ/8/0uZAjgKxS09ZxG1ES+5gliAx/Tn4lLgs1bIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8565

The pretimeout interrupt is requested before the watchdog clock is
enabled and before watchdog_set_drvdata() is called. If the interrupt
is already pending when it is requested, for example because the
bootloader enabled the pretimeout interrupt, imx2_wdt_isr() runs with
a NULL driver data pointer and dereferences it.

Request the interrupt at the end of probe, once the clock is enabled
and the driver data is set. This also means the interrupt is freed
before the clock is disabled when the devres actions are released.

Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v3:
- New patch (Sashiko).

 drivers/watchdog/imx2_wdt.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 5edb9ef8c7cd6..1ffe693f832b6 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -303,12 +303,6 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 
 	wdev->data = of_device_get_match_data(dev);
 
-	ret = platform_get_irq(pdev, 0);
-	if (ret > 0)
-		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
-				      dev_name(dev), wdog))
-			wdog->info = &imx2_wdt_pretimeout_info;
-
 	ret = clk_prepare_enable(wdev->clk);
 	if (ret)
 		return ret;
@@ -358,6 +352,16 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 	 */
 	regmap_write(wdev->regmap, IMX2_WDT_WMCR, 0);
 
+	/*
+	 * Request the pretimeout interrupt only after the clock is enabled and
+	 * the driver data is set, as the interrupt may already be pending.
+	 */
+	ret = platform_get_irq(pdev, 0);
+	if (ret > 0)
+		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
+				      dev_name(dev), wdog))
+			wdog->info = &imx2_wdt_pretimeout_info;
+
 	return devm_watchdog_register_device(dev, wdog);
 }
 
-- 
2.53.0

