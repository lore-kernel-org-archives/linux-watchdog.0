Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392455;
	b=wilM6jPaj7tbGQWwJK37mx+dVKHo2XZJFKpxP/J0N56PqlY99frGw84mrOwL5AwLbFNQ
	 F2wHetRsplmkXyOQ9P8d3XKMoSt7i440Tn1MRiaCYX4swN2iNZmENnSl7c4RVkEpsbTMO
	 BNWG3zprr+dVtX6n+Mrm6YI08bF/ztdYMOsZ21V4cpfesZQ0T2qgf45RmSzyVSWuqz3Rx
	 r9VW1TuDN0LWVnQ1WKXjAzhb/KYYLUpPE40petFAijzb+8eA27vxJUBZWZ6LrSTDrljOI
	 wQXWuwGtHy8WRKIwFASDBwR23sEXC4ilM0NzT55TZEQwbk6wyAuMFGU2Sxx+6g03+cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392455;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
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
	bh=RUuQQgatfH2iDAw3iXFVOtuJES7QVuzVnoHCMBit6ks=;
	b=eT9mqgKdG5JnXUh6BSceLjUu2spuomqZ59Yq1gm3YGhU3IAoaR/hADusRJajujZrrLN5
	 HOO1M+bbo3ljPDEmRCpTZbBqcZCwA+ZcyA9vLCILZvw8n6e7eWYCQZW5YxKOAR7jOPhVU
	 N54w76IkfPEs63DeoJldtmHqfz/uTa+zje/lJ+WCcu8CAkpbbQwZNLOujIfHf+kAY+ktf
	 15TrNxX0xJPqu7lHg/3T69nLbJVYB9TxdWwt+ltuN1Vvvg+4lUJ0QGKqilR0Ujg+T6YZQ
	 YyZL1LofyApbWkzd67kj1NvUi1JL/XeS7oe7fhapC7xEn9TbegTFrhx0Ot4VK8/nB9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.123
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2123.outbound.protection.partner.outlook.cn [139.219.146.123])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75EF606A33C;
	Fri,  4 Dec 2026 13:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75EF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ULrKaNcyxBEk8bmdI81gNlOqpokmjfCiAV/ZfDB1Bf0w49lr31qJAwHI/xk48u3MmL2vITqAxx0FmnRPYWvFdQRg1BFjRgmXUCtvRLwjjM7oGo293WvalfHy8OtbP9oNScNC3ziRi6Sfyroj3msk1OYByrReH1RN/fO6NTd2wC/8Pr90M6xxHgOT4dGhUIV47iM+XsHKu9SxkD/V4zyQGDXec2njMweWX3aqRGwyRfqabIbCGkmNTIPCMEDD0K31V0ugOuu3ee9LcoU1oyG/ITANoj+alNfqfegm2Kc0Vwbh8+PhHlq/dqHo1B54Eahi2I+mxIoSoUE7wYRppIoMgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RUuQQgatfH2iDAw3iXFVOtuJES7QVuzVnoHCMBit6ks=;
 b=cwhvxhNroXpi+fEQ5qtwpTTX/F9Vz4Hpagi+6EnNyGvNMHz/ijCxj2QcFFkBBmLLGiD+qnUzkRtvo8ioNYAdxLhdhXPiplPlvFeXgAwksX8vUizL7Q3xtpmQQRuMogX1G/WcXr2v7xMy9XHMPhD+BXUSwz99XBtbDJLhbEe+/c9H1OX1oRupWCt0m7wT96hIGgf1wnkox0BZiQveyzuJ/mlgsO16mLXhov48jGnR6eQmj3v+EI+BZy13s/rKLtlay2pLcc9/SbdM9eAajZxs12Y0BB1zrl98GX/VB09qYgNmFKEkMGLFwerseAbM499b8WX7xB9Pc3vsEuCh70wJ2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::5) by ZQ4PR01MB1265.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:16::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Fri, 4 Dec
 2026 13:53:58 +0000
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3]) by ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3%6]) with mapi id 15.21.0639.017; Fri, 4 Dec 2026
 13:53:58 +0000
From: Henry Qin <henry.qin@starfivetech.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xingyu Wu <xingyu.wu@starfivetech.com>,
	Ziv Xu <ziv.xu@starfivetech.com>
Cc: Henry Qin <henry.qin@starfivetech.com>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] watchdog: starfive: Add jhb100 support
Date: Fri,  4 Dec 2026 13:53:36 +0000
Message-Id: <20261204135336.632-4-henry.qin@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204135336.632-1-henry.qin@starfivetech.com>
References: <20261204135336.632-1-henry.qin@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0024.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::33) To ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::5)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZQ4PR01MB1282:EE_|ZQ4PR01MB1265:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a95f7ad-cc0f-408e-1095-08df520e0b33
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|38350700014|56012099006|10067099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	HCwH5HsQa8DccTV6hg605ZP4PB2oJLk0E6pR3/KEfo4LwcSN/Y+nThGratFMdT9EoCz0PrgWscoxbOIrYaycYn3OsTv3nMrGpKLZ3l6fztvaXNhLcBZ+n+umXz1leY9hhQuomdHJLs1jAd/TO5TuaIM/WXUu6B0i3B3ZIruIu9Ae8SQyDIFIDDdPQxkq51l48xPYMF4KWWVItH+wj92hp010GyS41cR7B7C0cGw/mTWM+cVMWEwwgvxUNig8dNtPymmw8ZzwV3OAuUoOGijk0/hxnzrKxE5FoXSfLreukxe0w9Qjdbt0qMQ5G5zB/0gj5nigAjjLFcsCTYwAf2aG4dAbbx5b+4CQdCkQvCmMl8Tbt9r8ZF0Q1OUjNOw6RbNsCmjMgnQ4F+TdirpwAT5Kj57Vz/7raxcetyQ3eOfO84eD/anv5wC1WrplcyDnkiM3YRjdQ9bhbmwmf2XqNSHXnuO/l9cfBtmHLKFFAqLV5qtySpVgSyO5CVt2Z3lMFxXxPz5IqdaygJ3Ji/bzzBNNLZDIRaF62Y/TOVphCb+a7Ln9QHT5e+Trrve4DGjruzre
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(38350700014)(56012099006)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3rUnvacWZMhJoPlYnqW+pA6eivMqHMMQkBclrC+X7vKMZoD4D+9rNAPEfQ5v?=
 =?us-ascii?Q?B7nerR09/g9Eg5YKhNgeP0mlnDRYAQxx05Hb6GKmWiqSphW1To/vu2hOmW/E?=
 =?us-ascii?Q?9pUmNlrXXruNVtSb2ahEYWyt1x9KYpzIL2NFwVfkZ+nCQLfvPqO0RJvC9YOj?=
 =?us-ascii?Q?7iBjjQcGNZcpOxoypbR3dkq9ebeoHsJS9Iejyx9oEXnLUAHGdVcjZPMXsyun?=
 =?us-ascii?Q?m8VIGPgNO1r2TOh3ZP4FlsMfabnIIzZOWePa2M9rzVueFYq8g4V2GjEsOUnk?=
 =?us-ascii?Q?uN2xDmdp1b5oqBu66LMJOVKwzca0CScR64SNh6hnO8TjwPvDlD8EnUFfIJZr?=
 =?us-ascii?Q?fPuh2RpzHsu2KO6t0GoVfVu8TcPJ5cd05HLlSxLTdrgC0P9xKQne49+ZaTG1?=
 =?us-ascii?Q?KA/kHETZPFfVU9UZqHiWOLFRvDTU2S4i5hpIqwotbGZr3uGZCd3y1OQ1Lx/P?=
 =?us-ascii?Q?nuwJZrCKfRUZlP+gB8Qfi5DqH9KBy7IrMRd26d02JjDek4ZIMk6uURE6sWHW?=
 =?us-ascii?Q?ZK5FGlPggrLXIUCTC2PebzoaQ+W+/mztkUgIxo0ivBHdTalL8YkYJzI/1Ig3?=
 =?us-ascii?Q?G72K9JxlatvR3o3YbHTQrDFkdHeratIbv8s+yBsBRgPMUW2xyfLvxyvwP5Kk?=
 =?us-ascii?Q?C8gBRNkjn10gY7TyNAEmleUii+kjq/FOyCA4OdoJjnDHMfXCSGU6vuMnWAWu?=
 =?us-ascii?Q?Qy/Zsh8jrscLHSmBnaXUvz2X6YXoIHcXCFBKN+Zaz3Pu6/Cs/zTxrKP9t4pP?=
 =?us-ascii?Q?gs44/4GLjDa5k+ObO++dNWdd9bcdD9CoQ0+5ekOvxBs4ib0f2pf9s9BAXSAE?=
 =?us-ascii?Q?ftWJdGS14ort83ApxYxOZYU0+LSBK75/iAMrdbKP09Rj8qZrPxOw+pw4tR7V?=
 =?us-ascii?Q?6PL4LuF911sCbclihJZbe1f6jstfrdpvVbZCHhXnjrrkGDbaxk+nrzxe2aLW?=
 =?us-ascii?Q?qtfdAXUhZXMdwIa5SUqc5c66pC7FCjoHb1V6zp1ux3YwPeFOePdkaaUXTiNt?=
 =?us-ascii?Q?UwPs+k6XwihSJ3qOe795ZjH0KHj9TkutMpkKivl9qFjRPTtx6mFPhsxV6fLt?=
 =?us-ascii?Q?5Vfq3sqIQXTNxiH//SCHCN//B/9DYwGGmO9Uwfhba+vxxbXLFO5dNPSJ/JGL?=
 =?us-ascii?Q?kEMT4ogZ3Sq9pQNcMnkRLNyrrz970Mamk03SHDFa3/PNNY573QCpLvCbbFo4?=
 =?us-ascii?Q?+sgrM3Gl98VI+Zacn2GQ+PI7Ii0rnmuZlwGop4uj1xOLX+ejBiUy/+Uxs3Rh?=
 =?us-ascii?Q?whb8OtVkBsRjXgWLw0enkhHD3WMU7tqrDbDo2qBfVLxmWl10KHZ+j0RpudQH?=
 =?us-ascii?Q?2bzc5yVWerUAVOAD8nZBJpr0aCFB3nzHXcgpSep7+k4MsuBHRo06aaNLK4Ey?=
 =?us-ascii?Q?FO2IaxYPzg+3c3cDZNwdctrOOOXWE76uohPRzIAEOmiJ1RWmSVyZjE4oiwl+?=
 =?us-ascii?Q?lLm5hbUucEiHIPrZ17ZDZzax9aS4VDISy6Ctt3QtqwYOXtfhimWoOCLEY2B4?=
 =?us-ascii?Q?ebGOul3jfKCuQ2ONHFcLv3H7JzaLBHpXlWo8uNQlBGiUst7XY5R+j4Umv4lD?=
 =?us-ascii?Q?ELDFrQxxwUh28niX93GcylT6MB75y6kGMfWM75eLgTHpO5BHJlFXf+kLiYUx?=
 =?us-ascii?Q?atXJJd37BbcP7gfRWTKWfz7GuDXrlTxsH/W1Uj6nkYHe3XxDx/o/X+NZZ+Oh?=
 =?us-ascii?Q?v+F8EDIL80mpgixLzg0hrEnu4dLk3xrcCRFaWU4CeUK89Y4q695OGbtzEqXF?=
 =?us-ascii?Q?FPDRAPkwmnpgtZwcPe2O3zCyap362pg=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a95f7ad-cc0f-408e-1095-08df520e0b33
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:53:58.2957
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eKvs7x0sVjWtijoAYMN1Ik14ztv0ikikgt/LjNr70TUF60/mkRhxeH6+yF2EqvUNWeF7s8HcHRixux1NLGqusiFrmaiRxtQlgsktKH32DHI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1265

Add support for the watchdog in the StarFive JHB100 SoC.

Compared to JH7110, the JHB100 watchdog uses a different register
layout and lock key. The counter is restarted by writing a key to the
RESTART register, and it is reloaded from LOAD when the watchdog is
enabled and whenever the restart key is written.

The CONTROL register is set up so that the watchdog resets the system
on the first timeout.

Signed-off-by: Henry Qin <henry.qin@starfivetech.com>
---
 drivers/watchdog/Kconfig        |  4 +--
 drivers/watchdog/starfive-wdt.c | 53 ++++++++++++++++++++++++++++++++-
 2 files changed, 54 insertions(+), 3 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index 3abbff003fce..88cfee265209 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2169,8 +2169,8 @@ config STARFIVE_WATCHDOG
 	select WATCHDOG_CORE
 	default ARCH_STARFIVE
 	help
-	  Say Y here to support the watchdog of StarFive JH7100 and JH7110
-	  SoC. This driver can also be built as a module if choose M.
+	  Say Y here to support the watchdog of StarFive JH7100, JH7110 and
+	  JHB100 SoC. This driver can also be built as a module if choose M.
 
 # S390 Architecture
 
diff --git a/drivers/watchdog/starfive-wdt.c b/drivers/watchdog/starfive-wdt.c
index 24909afacd4e..045b922c76ab 100644
--- a/drivers/watchdog/starfive-wdt.c
+++ b/drivers/watchdog/starfive-wdt.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2022 StarFive Technology Co., Ltd.
  */
 
+#include <linux/bits.h>
 #include <linux/clk.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
@@ -41,16 +42,38 @@
 #define STARFIVE_WDT_JH7110_IMS		0x014
 #define STARFIVE_WDT_JH7110_LOCK	0xc00	/* write 0x1ACCE551 to unlock */
 
+/*
+ * JHB100 Watchdog register define
+ *
+ * The counter is reloaded from LOAD when the watchdog is enabled and
+ * whenever the restart key is written to RESTART.
+ */
+#define STARFIVE_WDT_JHB100_CONTROL	0x000	/*
+						 * [0]: watchdog enable
+						 * [1]: 1 mean reset on the first timeout
+						 * [4]: reset enable
+						 */
+#define STARFIVE_WDT_JHB100_LOAD	0x00c
+#define STARFIVE_WDT_JHB100_VALUE	0x010
+#define STARFIVE_WDT_JHB100_RESTART	0x014	/* write 0xb8c12ba8 to restart the counter */
+#define STARFIVE_WDT_JHB100_LOCK	0x018	/* write 0xa7a0e19c to unlock */
+
 /* WDOGCONTROL */
 #define STARFIVE_WDT_ENABLE			0x1
 #define STARFIVE_WDT_EN_SHIFT			0
 #define STARFIVE_WDT_RESET_EN			0x1
 #define STARFIVE_WDT_JH7100_RST_EN_SHIFT	0
 #define STARFIVE_WDT_JH7110_RST_EN_SHIFT	1
+#define STARFIVE_WDT_JHB100_RST_EN_SHIFT	4
+#define STARFIVE_WDT_JHB100_RST_MODE		BIT(1)
 
 /* WDOGLOCK */
 #define STARFIVE_WDT_JH7100_UNLOCK_KEY		0x378f0765
 #define STARFIVE_WDT_JH7110_UNLOCK_KEY		0x1acce551
+#define STARFIVE_WDT_JHB100_UNLOCK_KEY		0xa7a0e19c
+
+/* WDOGRESTART */
+#define STARFIVE_WDT_JHB100_RESTART_KEY		0xb8c12ba8
 
 /* WDOGINTCLR */
 #define STARFIVE_WDT_INTCLR			0x1
@@ -89,8 +112,11 @@ struct starfive_wdt_variant {
 	unsigned int int_clr;		/* Watchdog Interrupt Clear Register */
 	unsigned int unlock;		/* Watchdog Lock Register */
 	unsigned int int_status;	/* Watchdog Interrupt Status Register */
+	unsigned int restart;		/* Watchdog Counter Restart Register */
 
 	u32 unlock_key;
+	u32 restart_key;
+	u32 rst_mode;			/* control bits to reset on the first timeout */
 	char enrst_shift;
 	char en_shift;
 	bool intclr_check;		/*  whether need to check it before clearing interrupt */
@@ -144,6 +170,23 @@ static const struct starfive_wdt_variant starfive_wdt_jh7110_variant = {
 	.double_timeout = true,
 };
 
+/* Register layout and configuration for the JHB100 */
+static const struct starfive_wdt_variant starfive_wdt_jhb100_variant = {
+	.control = STARFIVE_WDT_JHB100_CONTROL,
+	.load = STARFIVE_WDT_JHB100_LOAD,
+	.enable = STARFIVE_WDT_JHB100_CONTROL,
+	.value = STARFIVE_WDT_JHB100_VALUE,
+	.unlock = STARFIVE_WDT_JHB100_LOCK,
+	.unlock_key = STARFIVE_WDT_JHB100_UNLOCK_KEY,
+	.restart = STARFIVE_WDT_JHB100_RESTART,
+	.restart_key = STARFIVE_WDT_JHB100_RESTART_KEY,
+	.rst_mode = STARFIVE_WDT_JHB100_RST_MODE,
+	.enrst_shift = STARFIVE_WDT_JHB100_RST_EN_SHIFT,
+	.en_shift = STARFIVE_WDT_EN_SHIFT,
+	.intclr_check = false,
+	.double_timeout = false,
+};
+
 static int starfive_wdt_enable_clock(struct starfive_wdt *wdt)
 {
 	int ret;
@@ -225,6 +268,7 @@ static void starfive_wdt_enable_reset(struct starfive_wdt *wdt)
 
 	val = readl(wdt->base + wdt->variant->control);
 	val |= STARFIVE_WDT_RESET_EN << wdt->variant->enrst_shift;
+	val |= wdt->variant->rst_mode;
 	writel(val, wdt->base + wdt->variant->control);
 }
 
@@ -255,7 +299,12 @@ static int starfive_wdt_int_clr(struct starfive_wdt *wdt)
 			return dev_err_probe(wdt->wdd.parent, ret,
 					     "watchdog is not ready to clear interrupt.\n");
 	}
-	writel(STARFIVE_WDT_INTCLR, wdt->base + wdt->variant->int_clr);
+
+	/* JHB100 restarts the counter by writing the restart key */
+	if (wdt->variant->restart)
+		writel(wdt->variant->restart_key, wdt->base + wdt->variant->restart);
+	else
+		writel(STARFIVE_WDT_INTCLR, wdt->base + wdt->variant->int_clr);
 
 	return 0;
 }
@@ -606,6 +655,7 @@ static const struct dev_pm_ops starfive_wdt_pm_ops = {
 static const struct of_device_id starfive_wdt_match[] = {
 	{ .compatible = "starfive,jh7100-wdt", .data = &starfive_wdt_jh7100_variant },
 	{ .compatible = "starfive,jh7110-wdt", .data = &starfive_wdt_jh7110_variant },
+	{ .compatible = "starfive,jhb100-wdt", .data = &starfive_wdt_jhb100_variant },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, starfive_wdt_match);
@@ -623,5 +673,6 @@ module_platform_driver(starfive_wdt_driver);
 
 MODULE_AUTHOR("Xingyu Wu <xingyu.wu@starfivetech.com>");
 MODULE_AUTHOR("Samin Guo <samin.guo@starfivetech.com>");
+MODULE_AUTHOR("Henry Qin <henry.qin@starfivetech.com>");
 MODULE_DESCRIPTION("StarFive Watchdog Device Driver");
 MODULE_LICENSE("GPL");
-- 
2.43.0

