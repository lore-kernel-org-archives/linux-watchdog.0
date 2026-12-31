Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798722517;
	b=D+kgxG08ltdNZ+BEHl9U5ChqK5931Th0e3VXtLtCYxt+tE/zJQRavmh/H3Sw9urrCvjw
	 qjwnvHfZGomH38ggynWwuOM8u0Bh2yj3Mx3i2TzEJfbCDAOUgDfwXX+RMCVPnlfbjyZdv
	 cKhQ9NpjxxAjDIgM9Mz0CrR6TSoszsaE1yEgjeJX1PJm7zbdCOzAUrkgUwCKyTxeNK5aP
	 8j60S82PDuYz1niV3im5FMLQMq4VqAshp8ajpoJYLoEITdQ1Nw2nMPtb8YsUj5jsUdOfx
	 x+wiKJPiOTTZXEA4LtYZDM3VhGls2suITQnQQmTAusKyDDWMp/EE2v3NT4B64gJyz7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722517;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VAVr3OeMIphVeBdvgeULCo2E6UoZ9S+7rxJyNnIRcEk=;
	b=W4cFlji+c2MAizsPdrzQHTo4YtGLnfooInuxIDdFsObeZBknrZ2O7GuXqagj1pYIXelW
	 29ysyZKBz9Sbge+XiprBcYPlNd2q8bbvvqbj6F+curomS/PTlIl54FFdFsI2cSbMRQWvN
	 LJ84dAhM1JTPzNYWv6Wxp0KtDKeKbQcRNuSXnDzBiwD1eUrCl8FfNyhw8R6rLjOL1ENtL
	 IIsUVJtl9fsLNZtvOZFPlJWo+zea6qkm4OV7JGORkKV9C6oeg15qacfBMdeT+oWJlcIKq
	 93FZsqEuULeoc7wGR04VLNG4ciSwSufwvD3esTrkBSrNxEbCTGJp8iypgtGmOH2t3nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=C0RgdxeI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.47
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012047.outbound.protection.outlook.com [52.101.66.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71D4606A687
	for <linux-watchdog@vger.kernel.org>; Thu, 31 Dec 2026 13:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71D4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=C0RgdxeI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HwWzGPn5woxRoW/Uu2umJ6UNRLjQg/MLaeew0A0Mt9W1E72SMcgh+437B8vRembc3p08omRdAXUZ+PEwo4pXNr2ewi4smp1r7r0y0Zhrd33bQy+Pe3gvaodHEyjUG4XN3JuM9omtb95pNjTcvagFaLtZ5NLDfl9As7p237TaISqJcMojYeee9z7KJFt+09fKArKjCaYL9njPII+Lje8weriMxgYqMGdSPUblp96B5WY5fM3xH+LMf9JNX6tCONqwCpijO7caOAhG87ZroVkCCFIaPbCS43kgSP6sA77q8qtnwuEi9cWlkOjkrs656/CkSKrwAb5Y0+iaqA7dArGcbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VAVr3OeMIphVeBdvgeULCo2E6UoZ9S+7rxJyNnIRcEk=;
 b=Yvthh48iJetmCfATdJbYemkC/wSH7d0TboJn2i158Cu0SuGqYrppt60xcDohlwfqjmhke7C1otAF06ZyQIjd8j0DHZUekbyEPjMAR1f2Xr67OpQB//LsLiFAZ2UMkgKd1lDkmuu/B8mS2bG1cFZgit+f180+IM+teUX4Kz4xjK7tZMgEYOvM4r4iImSsr59ZmsBSr50WUoBOxluILTZEGKaNLvGYMDlsLD48cDMu2exeYxVbBjAzGCNFYmyXS9dj7WIZaYKXPwewH4V2jvMTVdnIqvKHxK1EWYstz0Jx5CL6yNbX+59dEXVBA93rReEH8AxSeWFbWP3RUnX5G+PW2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VAVr3OeMIphVeBdvgeULCo2E6UoZ9S+7rxJyNnIRcEk=;
 b=C0RgdxeI9y+Ul/lDPvGC9rSvfH7dbo6BGJUeicpuHkp7hhCClGF11+Rf8JWe7410PyqRzEDV6Yajm4xFmPw5ZwXZnKotcT1xXOHGviJOGwSji3hHnxklhmKub7pBQqFN6juhMDYQD5JAkiP6LAWT/l+zSvPPlOZp6bXoiNCTzt4=
Received: from OSPP190CA0019.EURP190.PROD.OUTLOOK.COM (2603:10a6:e10:61::16)
 by VI1PR06MB6432.eurprd06.prod.outlook.com (2603:10a6:800:11e::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 13:08:31 +0000
Received: from CPH1EPF0000052D.eurprd05.prod.outlook.com
 (2603:10a6:e10:61:cafe::16) by OSPP190CA0019.outlook.office365.com
 (2603:10a6:e10:61::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 13:08:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 CPH1EPF0000052D.mail.protection.outlook.com (10.167.241.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9 via Frontend Transport; Thu, 31 Dec 2026 13:08:28 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Thu, 31 Dec 2026 14:08:28 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] watchdog: imx2_wdt: Keep the configured timeout over deep suspend
Date: Thu, 31 Dec 2026 13:08:28 +0000
Message-ID: <20261231130828.3643484-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 31 Dec 2026 13:08:28.0552 (UTC) FILETIME=[06F62880:01DD9928]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000052D:EE_|VI1PR06MB6432:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: bc417876-e2a4-4bb0-33dd-08df673f2996
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|376014|261223233116899003|82310400026|18002099003|10067099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	qnM52fym7o/SxQwkwFP73PYceIeUFO0BzCLDstk6jJ7OxZGiuWAfB/dRXgOoKgSY2EqDBrdDXpu+3mIuueDi/jdnKQsPkI25iV5uBa53OVpQpgxksf3gyyplFI47x1Tyd38E8hI8Nim+ceu7aUWL31WbdoCVu7eScMcFdyC7nEAggxJDucmBcPBhmy+kAZH4xUcm08TuwbTCQivrf7P50rNDXAt7RCRB/7uRLYlHJ3f3apctOWLrKm90sL+ApVhAs00bokkKllntYO3bjSm4zp7FSvqLDWwSQ6cNIfIit7bOkJ/SYMFXBTUMU6nNpyOEyjGN236ytx3oXDDViBzExlnbTa6Rmh6dJt4wR8ZmPLlY/gSf2YezcKwC+RlzfvYJ6a/b8PekYumBiRTdQcdzjgzK+3S3usTmwHCjaAYxrcmC9aqdh7szO3axzV4vCMV8PIgHzZ3MuOwz3BnYv0NMLEbf32JNX+Ll2oYzs4j9aAAz+hr5TpEZzT5M/QGa2wPuUN3/9u11WU36/j2U4AicrSSMDoVWqoD1FQvLUyg8Dqhaltj/aI438tpqnFR/AANjbFXurdEgj3HFUz58bKIayW3DUt2tSMLdC/2I3sBYhVFwqI5yOCYaNj02PQIasoNaDggMV3gXmjg7m7FrC3sSK61h2dcCbUbKwKkuo8/ltndjQMFfeScXK74zKUbufdMHKoOGBh9R4meJNdA6AuVu5Q==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(261223233116899003)(82310400026)(18002099003)(10067099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UG12+T+b5za9m09pr6Nmi4Q15gNQihDgGVyW0N+dzOiMUSWg0CWNnx8EQaxJ92u+iwWcNtaubBVEWrPJJt0slfekIHlVW+/iIhh3Qc0cQPSFvTEpdrDMhyvgkFffPJnJ5nd9iCF0XejeOon4Qd/l+shhkHnYRD8pN4uQexYCxuXG258nCt/1CxKRoLqmhyywnpSpiF6xWw2UruALWEk1YYQqtDNmy7NMU2Eta5sYPwuI3tbDsG/8AJfm2ikdqmfNjggta1rqNy8r3QtTN+NZhSC4L8/19L6rYHXWDd9/H9f9actPiuM773cnt2qcJwSKVDr/izQlAtfxQy1BfBR9LkWurpSLk3rHSPtFZ3ErhFBUWKo9qB2bWmZuoxqjVUTqWFJ4CV57jSbwq+Ri4TLKO4ajKTYGYaFAJlim5enBbbRpgpjHpvdgkMyPR1/8B52D
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 13:08:28.7783
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bc417876-e2a4-4bb0-33dd-08df673f2996
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR06MB6432

imx2_wdt_suspend() always sets the hardware maximum of 128 s. When the
system hangs while it suspends or resumes, the watchdog resets it only
after more than two minutes, whatever timeout user space configured.

The maximum is needed where the counter runs on while the system
sleeps. With WCR.WDZST set it stands still in deep suspend, so there the
timeout has to cover only the time the system is awake between the
suspend and the resume callback.

Use the configured timeout for suspend-to-RAM if WDZST is set. Keep the
maximum for suspend-to-idle, where WDZST does not stop the counter, for
hibernation, and where the bootloader started the watchdog without
WDZST, which is write-once.

On an i.MX8MP with a 30 s timeout, a forced hang in suspend is now
reset after 31 to 34 s instead of 130 to 143 s, and 20 suspend cycles
with a 60 s wakeup alarm complete without a reset.

Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>
---
Tested on an i.MX8MP on 7.3 with this patch applied. The v7.4 version is
only compile-tested, with and without CONFIG_SUSPEND. Other SoCs and
suspend-to-idle are not tested.

The hang was forced: a network transmit with the MAC clocks off. The
figures are the time from the last kernel message to the next kernel
start, for five hangs in suspend with the patch and three without.

Claude (claude-opus-5-6) wrote the code and the changelog and helped with
the tests.

 drivers/watchdog/imx2_wdt.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 8ab25505b69f..7f6618244b93 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -30,6 +30,7 @@
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/stringify.h>
+#include <linux/suspend.h>
 #include <linux/watchdog.h>
 
 #define DRIVER_NAME "imx2-wdt"
@@ -382,6 +383,21 @@ static void imx2_wdt_shutdown(struct platform_device *pdev)
 	}
 }
 
+/* The counter must not expire while the system sleeps */
+static unsigned int imx2_wdt_suspend_timeout(struct watchdog_device *wdog)
+{
+	struct imx2_wdt_device *wdev = watchdog_get_drvdata(wdog);
+	u32 val;
+
+	regmap_read(wdev->regmap, IMX2_WDT_WCR, &val);
+
+	if (pm_suspend_target_state == PM_SUSPEND_MEM &&
+	    (val & IMX2_WDT_WCR_WDZST))
+		return min(wdog->timeout, IMX2_WDT_MAX_TIME);
+
+	return IMX2_WDT_MAX_TIME;
+}
+
 /* Disable watchdog if it is active or non-active but still running */
 static int imx2_wdt_suspend(struct device *dev)
 {
@@ -394,7 +410,7 @@ static int imx2_wdt_suspend(struct device *dev)
 		 * Don't update wdog->timeout, we'll restore the current value
 		 * during resume.
 		 */
-		__imx2_wdt_set_timeout(wdog, IMX2_WDT_MAX_TIME);
+		__imx2_wdt_set_timeout(wdog, imx2_wdt_suspend_timeout(wdog));
 		imx2_wdt_ping(wdog);
 	}
 
-- 
2.53.0

