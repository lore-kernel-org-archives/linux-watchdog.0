Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240402;
	b=WnQcxAS0EwZIKdI6OZC5/8NXEur1WNFgvj/rPl7zrs5QIbGDEryRch/v4X/y9G2SpQcT
	 jQ/7nUMkuOVaPRrBM5Umg5o1X5Ekctv7NAChwNEFeZ6B6GfO6oS7cu/DjsgMxhI9Qa4kk
	 CjKsBo3PSYiSk+jFILGCKUUovhA+znEi3nwqdjPb5HI80moQ6rcxLbpDrSkHjRDZCKF0w
	 kwNECG9QMOx1di5sOkh8h2PoHITyRsWyBp8XU+UA+0fpREvgzU7CxCthnMHNXw476kQ6P
	 xF/2e61T8vFohn0yP+OE5VPgyOv6BBmUO3OZMYjGDWVtuRijZK/+AhlY6MNPEQ37jDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240402;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=+xTwZLKKaDqpn6augKBlIklCp/MI0iMglGUQlHmDgmg=;
	b=l89WIVFR97XMaR4fd+KBjxHpe9+tXQDtQ+qT4qXvEPwOqcl8xv0TjZpsMTRmVfE18W30
	 IQ+qZN/rSTdnQDBEfnNnNdxRGYN519D14hJ8w8VLaEp7gfq2D+BF8jb34xau6C90FdU6W
	 pS7CCmwatc1n3nkCsNkphm8uRuL+7scAjZxQ6/Tu9IqgV4de3Ln/suPS7GB9B67ict2//
	 U36WTaR69bKJIstknQ6BaSbjm2NaREPLdtsrhev7IYVHyqlBO0hDby+xptAxzE17fwDrB
	 Vq2TPBFOnHcXuF2QqqqYzJDAl1+8JcBSP0nibvbfWWhxofjPG9tmIFovjT7UAG7JKGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=FvXTgn6+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.47
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013047.outbound.protection.outlook.com [40.107.162.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7615F606A32C;
	Mon, 14 Dec 2026 09:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7615F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=FvXTgn6+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gqYIivJ0fk688A93KrQaM66353AWoKrDbo/mbdmSPgCJV3F0BAbS2aLyMIaMcEcGzUg6RCAP/YWiEP5JcN/misdM3cjpeqc8VWfVqeUPwexkqHab4NMClRlCWX4TrunRGX79NsEfFASmNloy940JuQEoaXgvmNKJ1QGcxFIqCLxW6sZ2aEEQxr/VnD7O+xYixctMaTHVzxeGSnWsmCMbsinkWYmtawkfpnvaUSu2JcJf2P320Ki8JgctjK8mlJLpcDLeEQu3gESMr0JGcfx8FQRXwmZWQRDdAOfccUzjOuMsbxB5T4BmCRcOMBQnhvCOs0u2XNUFd52l5NtoSFnHuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+xTwZLKKaDqpn6augKBlIklCp/MI0iMglGUQlHmDgmg=;
 b=JbGKdL0d3GFujOwt6DU+rjNBxIGn1k7ej4WekJiwjBuTcxbtMjkNoWlxFP/TV5GXdoKaFOjLnJyFcM8ZbeUqWOvJez+/tL1mB+M8AtyQJAy6ROkAZ3E/yLJy0MPmD+rU/SQs4GhBFoxArTxfFfge3o5Wzh1haBPt2HD5IJdqD007Ywpq8iI/OiCUf6Qk0mwbMXu/0Ala5EwuP8U6ULiUawoiwG2EGRrEVGHzOzTMqWRcd/qXNbl+9KZtjSz4NFma6M/3t0j/RxElMSI5AfB40LsowWO6w1qRi5F14AAqh9twci3K1IkPmGTNdS2c6bwqAwj8x/b4DTvkHlX9iUJDMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+xTwZLKKaDqpn6augKBlIklCp/MI0iMglGUQlHmDgmg=;
 b=FvXTgn6+6dayiEf+BToarCpfUlumELqLROyllgWWK9cBTkyL9sIN4Mfa+qVIX+qnIf1vnxqIp1Rfq0qN7AFMa0++Ccjyr1tV4Z8SDQ1o2WieZuVs/lA+63RO+ERiCjpDXfDVjqyc9SbBzPDYmwwt6wdwnlpDbLhlgmLZL4KlgPwcTGt8HCyisH6riCmBz8ktNlCdQmBt2HJUZDKjgejIgYTxk5FYG1NF8UiweDUNjy3KVA3wxCshRiABe9+RMwFGC1AsgG5m0nsiQHsSFZypyrrtJuECCFHzhR0JHjS/s01FHOXW/XbNULR7MIcdQF5b0zok5UZy3oHG0XQJEAY/ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com (2603:10a6:5:3c::17) by
 MI7PR04MB524858.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec 2026
 09:26:36 +0000
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e]) by DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:26:36 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Frank Li <Frank.Li@nxp.com>,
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
Subject: [PATCH] watchdog: imx2_wdt: Allow deferred probe
Date: Mon, 14 Dec 2026 11:26:25 +0200
Message-ID: <20261214092625.1991339-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM9P195CA0008.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:21f::13) To DB7PR04MB4474.eurprd04.prod.outlook.com
 (2603:10a6:5:3c::17)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4474:EE_|MI7PR04MB524858:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0db1afa3-badb-4804-9267-7c40aadf44e1
request-id: bb712ac9-c63f-42d5-6796-08df59c45975
X-MS-Office365-Filtering-Correlation-Id: bb712ac9-c63f-42d5-6796-08df59c45975
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|7416014|56012099006|11063799006|18002099003|261022075727099003|261026121527099003|261022105027099003|261021123027099003|261028144727099003|261026140227099003|261102123227099003|261009220027099003|261009223027099003|261021121427099003|261009223327099003|261009221727099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	diJdzX6aUBoPEvESLCFUidV2bSmbN4Knl2BcNErCLki+GEiupxiyh7fIviEM1xpiW2yOshwpoEeCEnQ1Jnb8RAr5A/dO2r3XBpaz6/L4cb9iQF5MFODiTtjE8C+T/kOYmIFJM+6wb9iJ9timYA8fvgpilyRYC55z23N98o/EdIYFiiOv4dlAcTpyIrUDgfIJN7d4lxwKVFRN+5+3zPyK40RIEObT7Lomb50er4GUwT144YIQRFWVIWYUGOWmGxe83JkF+NLx8bw2WkqRrZvAiYzOPOJOwNT92T6tGoOb3W/xFTf+2Z7yCh7kR+rxPuRjW1h9xbc2Qd+9vGq5FuqPk3SpzAokk7PMeSmL4Hno+OJmM265zsQc9yyDt9eeQBfRe49ygW6SDDE2PaSRPADp4tT7hgQ1BBIDV9TJ3hYUquwiXxyK0tMKUDdqwFzEGt01K1fBOWVmCM0Swj/JIuPVOdJT6l0apmsuANQ0jIzoy3lbdnoUwWI/9ecxCz1bNxIXCxDg5xuDhouEJzIcFeqVjORuRIJ8q1QpiajsZ1ndD4lpeLBYh4U1WQIC4vzdOhpUC+U8HcS/wWqmR1zjaqjjmUe8YswcFDzcjEVokUlMyEpN0Vl/9+2bFhWxlaohvggwojJtJeLLo2GE4uG9L3R9d90UEU4N3kTKKow3ixU0uUU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(11063799006)(18002099003)(261022075727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009220027099003)(261009223027099003)(261021121427099003)(261009223327099003)(261009221727099003)(261009221227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aTeHCEYzdSKXgmocUUIyBH0sPB2IQ6vFrF2ikUdnkL8kCVJDl9Jtv+ycusHk?=
 =?us-ascii?Q?Szw+T2A3wPs523qwpbCSKEAA4qOB5AEUHEuTbezotZHMPkwyWUd+DpBywjtq?=
 =?us-ascii?Q?L+CygHkV7YSnMuSOtrodL43XGZqf/CmyPjawyWzvBauSwrpMjCf9zt/kw4nI?=
 =?us-ascii?Q?u5poo+d5iBhLby53dB3kC1V4GEhcX0Plpl/CbRE33n8q1sKFuAMM7v1vElTN?=
 =?us-ascii?Q?VvN8264lOkvqaqh5WmhESHko48ah55cu7ERtFWAoED8i/6UxchuEmgoHA84m?=
 =?us-ascii?Q?KkmTlCaW03MGr7ggtwJZOQjSt9Umr9uyo2epcNOFwWXO85t+4JPquAmvkMYf?=
 =?us-ascii?Q?DrpQA7dFm/lsyYWnN1NY14Pdy8rNQPACrnAGXI2/R0rI5BhWK4xEwTXaDCO6?=
 =?us-ascii?Q?aaMMRSGi+qEnUXpR7GcifVnsZbCZpWWLb+8SQ1k+31dW1UrvVwwWTE+woxRe?=
 =?us-ascii?Q?uPG2+IF8OZGDG7OcMYvS1vsE3WZk0M6FvV4+v+BJ1RjgrGx4JuCIN3hqKS3U?=
 =?us-ascii?Q?gLifhbyJxP+dJv1Gie/GhAvJ5SLI/48Vtb1foxghhgOnXM9AflF3DWHILY5/?=
 =?us-ascii?Q?gxW0+jSgncUXN3vATD8MfgSoU5U2HozyWcahW3yNQnQdNO909ouXtIbe0Tb7?=
 =?us-ascii?Q?sq05eg6CGi8Y8NvGX+vuTb10q+Li1Uvkan7z/heCbcQfZj+pHsLiAoLaGqYq?=
 =?us-ascii?Q?uCnfwPj62Jg9Ai06Ac+wPvH/euSBv3WRztfuK6IWUdwRsokJ9wlf//r9zIl4?=
 =?us-ascii?Q?RBYfJqid3qIMDwOpeaR7SpvpkFAUXSXKzMXt22Y4OKyTS30CNy9PAOZNBFRs?=
 =?us-ascii?Q?Mb2z/OdFLNeUM+6qlkkjcsCZlLalr+B7eki2Dl+kpDhD7EpTlK5CsvpAOx4G?=
 =?us-ascii?Q?zhtGtCaVwQnMK96mo0jvHKHsl2AU0G/x5fRJKwUiN31EE7nUK/uLlb5BNCXU?=
 =?us-ascii?Q?ZpmvUJr8QcVPvaK86m1TPKrIu9pZQHsAD/2eD6POFQhdBYAO5BoQoXk1adTI?=
 =?us-ascii?Q?pEEvd/nuzG8tBlp79e1L622aeyaxyq86RcCI5GiJ94/JhZ0Hhk2PcfrAWmM4?=
 =?us-ascii?Q?8/bpNRKtDItH6vxhV+QSZjzRMsOnEBPVHxkKw7jCrSl8ZGqRVhhqFcmwRc+C?=
 =?us-ascii?Q?Ym/Tse+Cl/TXb65RZTq+spEkLHtY2o3ZUS4RGILIP5Q6Q4il9KkLSIUDPMYn?=
 =?us-ascii?Q?tRjNQJoLrKOCV++AqiR7jxqbnxiZyUf/SkMK2EzkZTxp4cVzxuribHaR/E34?=
 =?us-ascii?Q?jxEwCPMuwRS/Ek3CrKw148FwjjOalMbPu8YgHJjAhjr8L1ws/cLO4H8fgR8T?=
 =?us-ascii?Q?LN7cBgwxOdAwQZ2I0ooFKs4rZGOHdECCISkNG4LT1Xk1HfZH7/Y+uSMvEFOO?=
 =?us-ascii?Q?NTl+eTRULILaJ0cLdB1xbJeCUWu1vdtaZ5ahWLULgEDYKckR5/Pr65st/skZ?=
 =?us-ascii?Q?ibfic3B1OgdgnT7eG1tmTBZ9rVcnbchbF2E7OkcDe6CE8O2iJupK9HZddyLG?=
 =?us-ascii?Q?na00wKh9jtbOmkx9HMa+yF8fY49wINMT7x5n7XiJdZEHILiV0b7IsPliKxW0?=
 =?us-ascii?Q?+y4VJ8B/5J5VaVoBXUE/ZXIYF8SYm1AyKXEdbndH2bnV/bwSe6ZumGSS600u?=
 =?us-ascii?Q?3LQ31MxFEOIS84MADUZ0JOARjeGxMBIk615OW7H0kXVgtM/+OaAiafUPq8bf?=
 =?us-ascii?Q?m989rNQ0KVrWslm+rPdrQnHNwBlYoMHgsXnbEod2GWdwrY+U3xK0npmLsAhM?=
 =?us-ascii?Q?c6pLZPIEoQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb712ac9-c63f-42d5-6796-08df59c45975
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4474.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:26:36.0539
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +FzwTlwLnNS5aX7b9XjM0z4T6UbsmCpmWn7JqvaADHm9T1GQ+xxZ6r6LC7Mpy7ST+5UtuwHYWYjF78k2FGYCQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB524858

From: Alice Guo <alice.guo@nxp.com>

The driver is registered with module_platform_driver_probe(), which
tries to probe the device only once at registration time and discards
the probe function afterwards. If a resource such as the watchdog
clock is not yet available, devm_clk_get() returns -EPROBE_DEFER and
the device is never probed again.

This is seen on i.MX8MQ when the CCM clock driver is probed after the
watchdog driver, leaving the system without a watchdog.

Switch to module_platform_driver() and drop the __init annotation from
the probe function so that deferred probing works.

Fixes: 1cb9204cc6e2 ("watchdog: convert drivers/watchdog/* to use module_platform_driver_probe")
Signed-off-by: Alice Guo <alice.guo@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/watchdog/imx2_wdt.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 4b3a192ee3e82..b26008f13b52d 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -264,7 +264,7 @@ static void imx2_wdt_action(void *data)
 	clk_disable_unprepare(data);
 }
 
-static int __init imx2_wdt_probe(struct platform_device *pdev)
+static int imx2_wdt_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct imx2_wdt_device *wdev;
@@ -473,6 +473,7 @@ static const struct of_device_id imx2_wdt_dt_ids[] = {
 MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
 
 static struct platform_driver imx2_wdt_driver = {
+	.probe		= imx2_wdt_probe,
 	.shutdown	= imx2_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
@@ -481,7 +482,7 @@ static struct platform_driver imx2_wdt_driver = {
 	},
 };
 
-module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
+module_platform_driver(imx2_wdt_driver);
 
 MODULE_AUTHOR("Wolfram Sang");
 MODULE_DESCRIPTION("Watchdog driver for IMX2 and later");
-- 
2.53.0

