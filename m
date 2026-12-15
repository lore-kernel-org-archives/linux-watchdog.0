Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339055;
	b=ejsdmB7eAUKs8NhyY3fhhIUgCehTBDCu5BQ4oAe8wyQwDmrd7qCLKrdgVz1i6ZysqWRP
	 UXbnrPMeYnFpRMa83ImD9jbEAKcbsvTFuqP9IZAVHFvWYbSlRu9dJcE51RFzy+/g6tAdd
	 maLuldgtawSlD2dNnd0PWFqrJwF84jj/Btdj6MQfKpOALzGSL00iu0usuN7Q9VKc0Yl2F
	 BwKQrGta+2v0kRcorOr8rlWUkemEIcEAXo1aAxSxHcXD50Q6D/7AonNKGJGgtDMIRMfZh
	 4BA37TpD6bZ/C0uOaFxURA9H4cjKWvncLPvmFhSjQ9f8CxB4Op7o0dYMRHtV7vbCEYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339055;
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
	bh=9A1MwYbJ+/9/CMXuEji3GQjL4RC6NAr0IiHzP4CDKSU=;
	b=Ae/xSwzyhuFR/Ev7xLh1F8fAo9whL5iub0YaRMgb0mmqZR04kQNdZIPncR4TCVHOrhBU
	 iyZfzg28nAdiFoHMgvodwDnHUbAoOC2wEHLCrhZkLmbkBspwFwEz62FQPn60vhMSSBsXl
	 /63suQniPnMEDu7WliYxBnyyoxSIRUiTkJUi3/BOVts1VxRviI0lJd8C5yL/W4jcSeOFi
	 NPv9QgGgxVelX7mwPxgLImTQpVJMJtRENieHi4oxK5Iwyvvnuo4R99pnu7dOhdMWmgiBf
	 tfcOvedO5FU0d9dr/oaSQfEls88AWhUbMI4uipIh5C4bG0PENNyqebaCtR+Zd2FMu/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=T7I9TPP6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013050.outbound.protection.outlook.com [52.101.83.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33248606A326;
	Tue, 15 Dec 2026 12:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33248606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=T7I9TPP6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bydlRnbvrRJkTnAqYyisCujprDfJmTVvrVdIpO/j9oHDOoIr+SWnVrsEnDRG+ClsqP3xlHtKuLBmJj2lNFhYuJI5dX5ZlQrXr1L6oG/xMuXTLAHBHMXXPOCKhEP+WnLVbRDl97nIB99cbjmYkH8thDHBykFTmnKN8JoegYu7Y7g0UZSTUKB5/NLaFZ3uRDNNEk7Dt3N1GAowodSosWXauCpnoDR5uguwING5GeoaILpqmADt85sqXnA93+bOpnuWIRq6m6QaOQ1cGDENcEiHZ7IeWEmP9iV4QSvYWgAkDU/A40SZFdhrme92N0h7+8s0coeO9WKMvSGOiV++4Uj1Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9A1MwYbJ+/9/CMXuEji3GQjL4RC6NAr0IiHzP4CDKSU=;
 b=xu1+EfqI+/ic7VVZfdUakcmPaaHgnlPc++ggktTauJ4GYF6tGKw38vLN9uiq055aZDzvnl0hcITZ3wtUHLhJiG2rAi/pUSf1h+UhILyKlzg2nCkqV0R8sVZY0f2DLNDgImLPTBzmTWGt+5Z9ijTtoGpmgiyEERe9xy9tqDNZd7MwQRWeWF+zFO5K7Joi4L47bl7LPNQLHbWagQd+FXMZoBFjFuzg/nu7So1a3No8yjmCoFatins4o/Fcu7BllnlE0xCQ0FrZyMB2Yd/tQ5/jyZ5LL2WF8Vr1Vao5t/uoFcRQk+SyDD9wGXAJ35Ss+zl5Z7KYEg1iI+C8jDVu6QyCtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9A1MwYbJ+/9/CMXuEji3GQjL4RC6NAr0IiHzP4CDKSU=;
 b=T7I9TPP6wKfudVdCkmrbO+SgRgC3wzynNQKxS1iD/gtrjY8gA16Q2Tyx9OpHn1NBCSoStKfUkYuwllegMKRftB3M0i9vDzYBMnjcg4srauNraoGDsuB/aAEugmNaiqF1xXD7XbCFG9WYJxTjXY0FGSTWef0pyB70kTUdeBG+sppqyTDwWCj4vRy4Yp/esNy83n+zXck+Dv2e8Br0e/7l2KvZlaytMySayk9qFyDDNRiMn8rCDxeGU1PS6cz3Aofez1HRWEH+xpfy/h4V3JUZ3Xhs8/lYHUExhzby/OKuvyUPaX/b1m+tvOXwReOdJyMSxn8HB9V0kh3bRPBfQh903Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by VI2PR04MB10905.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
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
Subject: [PATCH v3 1/3] watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup
Date: Tue, 15 Dec 2026 14:50:22 +0200
Message-ID: <20261215125024.2253228-2-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0042.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::12) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|VI2PR04MB10905:EE_
X-MS-PublicTrafficType: Email
client-request-id: 376a4ae6-ba54-4c0e-93e5-17ffff69bc7a
request-id: ec495056-7e52-4d85-fc14-08df5aaa0493
X-MS-Office365-Filtering-Correlation-Id: ec495056-7e52-4d85-fc14-08df5aaa0493
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|19092799006|1800799024|23010399003|366016|376014|11063799006|22082099003|18002099003|56012099006|10067099003|261021123027099003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261009223027099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	PdNvvbVCGUCpQqzT95DyVZwxr6+SFgBDH2j9WBkaEBqRGPxig1ZPEpSxHcKCSrHgxdukdqIk4T9EkOcqd1PR95h/TzYpQCnAxkZwQPBQ0quE1iFMRZo6ouBFutSqsbZ+TZ0VhgyqbJaAgFpxrtyfycbx1mwetBTsXbgwKTIKZgfPSaPUcr8wVGh+7LIUQZz7fEreu95pgc7PJyWg0cqmduV8zB2wz8PEdQynYFUtQgP3nbWOw/My1iloyVegWxZRQV4r4A/j6bo1w3boBDj0bIPkilUumlIPUXUjVJLbLxNoC91hSLQ9AlfF3cNj5BOLxTzaV4Putv5H9cnv5wdOSZx5bf6Qx2ietyTqTuRSnyzJk14HO0jTIs/kfWZHa/Gn8HCSkaQoAnoSE6kNTtHxaGc14KV9GMo2FKCKm1mRzw8CuV/U/s4pYfzUzU+pKYrfW280xQ3FULJOAeFMS5vG7o7YSv23QRkCwG11wiXbZ9nBFNSTQ4rpHJmR/g5MLdYew4xmqNG5bbckhqyzOQVSe6KenoTlpOBoGL0ilECsTVfyAcu+xZwMrGT5xUPhNXXVaIjKqlVDgWgnZ2RYlHIjBQWfxJOZ7fcMGrosEKcsQ21QaYruCLVMDk3nDJ6Yar4npHu8k7ucWEQ+Algc9mwAFUTfgm2deD17Jpmu1Wl3F7Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(1800799024)(23010399003)(366016)(376014)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261009223027099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3sMJNXja+seuPFHh/VulkWwnIgWJI4GoS1w+XAEW7GXTkmwYYCZ0igr+tkCY?=
 =?us-ascii?Q?tt/HakShbu3nex6OO/eLpCmjUgb5QMGsYAt9IMg4U45K8wX+ByXR6k6jOO6q?=
 =?us-ascii?Q?06kKmAqmY58zLtSyq/lZ/W07idEOu9D4UewEkwxAker0mkRs9VeLI0qNkYup?=
 =?us-ascii?Q?8Fd4lF1UNwQDrwjy5qS1Kb8QqLbEW20fBH+x8FgvWvT6ZkcpwT+pVaTJ+0uN?=
 =?us-ascii?Q?OfinozppEY0unrxiStgIMnMY86FEz03LalnLWREYp6VFidprJfmcTXYIAXcN?=
 =?us-ascii?Q?pRc/1L9emjsw9VWYYgaH7R7ImHnRCsT0/WcUqD/8XWO022oYOhzzSsSyeQ03?=
 =?us-ascii?Q?gAvE2dtqVpq/+tKOyaRzotKVRh+/UX8+U4wacdjwY6eDnMOHvWcOfXiI/1FI?=
 =?us-ascii?Q?yaECNBK4ZuWE5rxzuffqx1NRNyBRN9H7gCHFUDje8w14FfsMXmxTWbMXcSoC?=
 =?us-ascii?Q?JThB3g5pDLjb88JkIc+jyVZAXw0WwXNvhffMfqdZpsF87crUtUjtFH52HiRg?=
 =?us-ascii?Q?HIyyMGQE1VICz3UO2RdL9ncraZPpa2yKm5S8G0Lih+ZoarCVkdoJMVJQ+wu9?=
 =?us-ascii?Q?a0tM7sG2OWBuWOStK8njUp6RPicYRElXmM4UaUF6pUHxNOAtJ7lbPeE8JuYz?=
 =?us-ascii?Q?i8LKwUbd6fbqyPPaBaeXnecEVgTLbhsMYasgsnj5JGOjVtQRIcW6HOE6pHae?=
 =?us-ascii?Q?1VYQu8BavDoq1ehE2SGAwMzu3cZwgYSNfpq22+lEnpgW+qMHg0+Er9W9x6fL?=
 =?us-ascii?Q?Jk5tYBbi8QsDl3H0j4HuXj5UXf7FQLAGXo69JelzP5O11+uauttxX8TRU05b?=
 =?us-ascii?Q?wTHh+XutWIR1lFSNJfNA+FMgYvZ75iZKlGAZZaoVLznNenZ6hYdPym6JMGjN?=
 =?us-ascii?Q?x1uibV8nx3DSLLUgxeRRo/BaIWYpy0vm8D/ywjgGwRHZUtqT421/EVaF4BVR?=
 =?us-ascii?Q?y30X4SE+9KEYkrQ3Nq02+VEYxKqXqeIv0FA19lEC8Q4RtjNhxF9J1DYNwPv4?=
 =?us-ascii?Q?7L3729rBCOfGC+tJlHTaxesAAhiosGkfIIKYMWGco2JM9kYdX9/2HHwkdX8p?=
 =?us-ascii?Q?gJy1RYSZlme6i3j/GvButfK27nA5c4dzrDIO0cQiVoxEmMl47CvcUEayJhCt?=
 =?us-ascii?Q?FvvYmMM5eeo5exPx0RqDaAoE6IGMHWAJ7ivQd5F3kdCq86U8JXnRx31UjAem?=
 =?us-ascii?Q?GfTn8lrVsh1vLE9Zhmw/sdZn9067AdYm086QPwkhhT6nXFQdPBX+bVIuOF86?=
 =?us-ascii?Q?7bnZHS0E9dLzXzUzxjz2fEhtepRLGjDIZGNj/9/+Tn9SM2ojSacDT0ieFe/d?=
 =?us-ascii?Q?nUlUPObJ0hgXWIw28wh8eLKcNCwrS/CQS0Uxp/KmOLvfbMlCXzJ87oJ/IWGs?=
 =?us-ascii?Q?2dh3HPexum14H8rIhS9ZWSnxJLFx/v3e1ye6HM2wCoQ9EwPl4BaekTlnI5ai?=
 =?us-ascii?Q?cXxTfD1LQeOohuqNBYS+x4+S+mqQPNxdePSgB+ixDfq7flW68ycFDYYY+49+?=
 =?us-ascii?Q?FavX8DUITrF+iXBxZIUHJ1+zJEWyLDmk0ZIuc+UF5FDVP/hctSiaFGbZ0C8p?=
 =?us-ascii?Q?OG4l7k5KBjc4hHbdUtF/wgsvKP4GBoKSZ/l289gZq6sT91kDDXi7SibFFDgE?=
 =?us-ascii?Q?A7CycebNowbgfcMPYqWK48tllxklt8+tsYmVS576kYHnAbHuKLfo3NJzzbXQ?=
 =?us-ascii?Q?/Be4jqgNkBL90or0fcCI9a+KFwy5rokzPl8k4Lsq/3IpyVb5?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec495056-7e52-4d85-fc14-08df5aaa0493
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:50:37.9443
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EbtFi2CXU4/F0mYeyIrSDX68qGq5CsuXviVjGyZWDEu7YTH/waCdEh9PUqsY55xXuXrs4v9D8mctOB3zDR9NhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10905

devm_clk_get() can return -EPROBE_DEFER when the clock provider is not
yet available. Use dev_err_probe() so that this case is not logged as an
error and the deferral reason is recorded instead.

This is a preparation for allowing deferred probe of the driver.

Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v3:
- None.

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

