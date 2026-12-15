Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339054;
	b=xM/wQGbpNAgZvdCbLstImNxScPkky+kkW9idr56SKKcn5NVArbrOuZpn9oZUnNl/ig9Q
	 3pMivJqLtIsOLXGhajfU0Y2z5NdlJsUCLb7LW08S/DEyDKbU9FulpcmjAMhEgNy8CesIa
	 t1CYQbeKmAMFPDxbCj/L3EqnXLm/gd3FGYY3xN6zgfzpjqxnlWPo9inmgll125kdVZNbZ
	 8f+LHZtkx3iLpR/tg1W6VaWF8apeyfM1v7KxkDVCYSnZqnO/g2mm2KDi4uNxxCnyCF+PM
	 9JIDHRunh82waZUHSNfH2e6O9jHfBHk5YsomZV0INTHMrNBg7mlYre1Q/tfRzP2uVNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339054;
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
	bh=CWjvBmcxQBnJiOxmxQRYQRKnWhhrbmXYR+aURlVYUtQ=;
	b=Y8LqpqT8RNknuP5Tz6nlt6YzNjxh33P6zRLWyEqqQyO/sW9KhvvKq5UOgok4eDyA8X6N
	 uLZs6wwt80z1Y3hdtfXeHVwsv2jlEBdATai0pLLj/p+m8wJ3Y2mJoYA/MV62CRXheTY+9
	 O3fiJSpaM+gWQLVmy2ACDCLOqI2n/0CT/OZJNI8Bzy4ttigJCVepFWeM2i4QDJIrAFDGG
	 1hvzltEb5l60ocIfJeU4pgu/a3U+nc0Bi7SqmMCwyu4euUeNyxZ/uZCyz83V1Vv8wOTpF
	 +PKb8hpEUzQESqzGb6gEakgXMZ10YZ7QLHZ6NDxiYZ8gwlNZpHlxvBppCvTdTIXpLeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AIZua8DI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.66
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013066.outbound.protection.outlook.com [52.101.83.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EA2606A32C;
	Tue, 15 Dec 2026 12:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EA2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AIZua8DI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rFzp4i8HhIgPzmG3dxIWAB4+vCzlG8OLsyto050b/xbzpE84p3wl6WLBT5cNbCy69w450EELLEUe0mAmNjCGZETGSHWREv24ObEqX8/XwdfSPu/ndZmgJWlxwNou5tbwCQzATaN5sccKRFP8CkfVTAOCbyDorXH4TJ5ic9J1pPW1BtBBTWjCnEpnDAA1SRJY7QzRiiyGA01THOuo6IYyVwN9V6TGJW64rbOJPtssR0rIXzR9FYXd7nHASD72nOrNtSRtw0NaagqfEViSZXnKsUGHndhMhNw1DzkICLwaerBrOjFOkDFfqQCW8en2ps8EukNPZzcxSZ7i3jURh5kJJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CWjvBmcxQBnJiOxmxQRYQRKnWhhrbmXYR+aURlVYUtQ=;
 b=MfK94yGTV+tswxUTA7RSIYV0lX5ZQK70bzcsI5MgYGrpdoqNPxLF8TgPQh2eG5zQw1GCfL6SwKWhX0dN2sh/VUS0BKyl+6yeOgvCCgoqksCR+tIOtJfZiMz7/hbzKAFJY6jfnCBmjRPaBR5d/fn8XBbZ7VeKyXCiMxzDDQRnkWX0fLunnTCFD+2+HmQxURuppoyi63xH77wtsP8YIGaV3RPLtiC9H7bmXLFw0c8PzrV8jWBp+BsZMIVJu5PadQ2MsK0zZTsXtNZIj8bviwKforBO2uhHfwxpPpIRDQuDlL9do7hj9DvEU38NancQdNLFRlAXjY1Ss4LPmGTNfAVSRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CWjvBmcxQBnJiOxmxQRYQRKnWhhrbmXYR+aURlVYUtQ=;
 b=AIZua8DIv3twz7qoNWnHAqA/7x9dWMDNOgzROPtSRAmr2IevTKdbdrtMhUx3sfSxEhzISzskSqD8mpvCQGs7tEDpZuNti4FRWMVtI7J0TNlvjVgHs5w8tq/WLhvDdGE8ivqb/GnU97mlyCHe2avCn2EYO3vlPhwg+OTCKCqlIlQgqwlr7rPmx78u6REptoNoBnuCd3xXAOAKF3t9NHAqAYvNpHrYYRGmz6SsopGxs2z3sCEQWbsV+pHFjRUn45f/wnDIApn1Oi2L5ibDS2TIFgouqNvqczpw4kOiIXJyFDckSbEBLkeq8UFh9swMqwPoU0kv3sg8v80K8+BvhwrfXg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AM9PR04MB7699.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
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
Subject: [PATCH v3 3/3] watchdog: imx2_wdt: Allow deferred probe
Date: Tue, 15 Dec 2026 14:50:24 +0200
Message-ID: <20261215125024.2253228-4-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
References: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FRYP281CA0001.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10::11)
 To AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AM9PR04MB7699:EE_
X-MS-PublicTrafficType: Email
client-request-id: ea7035bc-9b0e-4040-bef3-968f467c1c34
request-id: 0d86c46d-ebf5-48f7-a88a-08df5aaa0729
X-MS-Office365-Filtering-Correlation-Id: 0d86c46d-ebf5-48f7-a88a-08df5aaa0729
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261009221227099003|261021123027099003|261022105027099003|261009223327099003|261009221727099003|261009220027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	CjNoPrmgy2y1ApWc/lsAHwhHjReMtd76mb5OXuirj7RtQiXFXIMOO3sPCKcushE3wN2ZVa9m/anm7LD2QDuBusC06gHo4UuNtsKgtJIL68F9sGyGcyoMxM5cn+kabUn9usmGB3E7dcZiADjilOhiJPRZ/RwXNQB7do2Edm5fZjpldUM9PPDCdQOi+R4itrnlIXc40F589D+dHPpGAUdH/HgvSJLxK1filLBwhrBQHpFCUeFXIhaAGo1RfAaCzVosBG6AdKsLgv5Ji3SVDAUSeh4HgeF6t3TSgJ3akW8XDCroyGo5Sw0O6fLfsldPw9JTRElDh/BbENNt9t1e0aMemCnAGpoYx4WlzbLWbDxIYp7F4haemWMZSA3BSeQVyHXjR8u99bbdiori5yHdnLCDDKvUZdFrvItMLhX1VJc6C1yIezpfzi2BxmFgKH7yMF2mdvOsIG63M+ejUqiPEpjo17tsbNHz1zJmGS966LB3oYI6pee6+Y0H+RttHdL9/Zr5xGqRcWIXqPnSOebqUcT8fgz3qW74zz36QzJmbYh2LGqt9tNcCn8EXQELI3rIap/tWGk3EsmGg2ncLFpHbwa/dWbhR6AO+MDhmPzjxqqUv5nbbNGnJmfIMwVDmHu/l/jMA89vTurCecM5/EVlwlYjSsjGk4KH/CsdUqKXEgNbOHg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261009221227099003)(261021123027099003)(261022105027099003)(261009223327099003)(261009221727099003)(261009220027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?D0CuHHRQwSwGeE73KGhrx1/f3X+xkKuTrKYTONbjBllYenqFdxGXRDGdnpzR?=
 =?us-ascii?Q?dG74JnXA1HnXbiueRBfjiw9HBwSXvy862dZTe7qAn5fewWN9h/K3bkjLoZNK?=
 =?us-ascii?Q?WCZUlyJVf8z2018YAGzMhYW0h8laKGBsQUNfziGDFWoWZHfDAuOkzh4B8g3N?=
 =?us-ascii?Q?7JVJQLKqieW+9zr81vm0ts189mjmBXS1142c6SVYNUAiyupyfSkvl6qVdufM?=
 =?us-ascii?Q?dKNBZSKlhrt2AZSybysrQoAqkRHhlIvSRI2mDfuTnXuxNm5IqTFEFazBkWV8?=
 =?us-ascii?Q?PYmlYSfeAbUKRPLbto65nnGy3TkhAjrtMzi/45c4uH0O02fE8ccwhG9IV12O?=
 =?us-ascii?Q?ZV47VkFOGkFg7X9d0jXnVZYQa+VOYL4qjLEuHsFvzaL9VuYTcBDvQrOpDFNN?=
 =?us-ascii?Q?sV1hhe16XEO1MixXyFw0sjOgdAj+8AfAr2B08XyEHEtjN4h/fzCb7/kQT1QT?=
 =?us-ascii?Q?IxNVeyxqvf+ODwd6otOyCOxI3znVB0wiFQF7fJWDD+az0b0u2BfHNw4sBrQt?=
 =?us-ascii?Q?8w9gHzAqKRJbYTkptzAzprQ854qy6QxOx3HBgrZQB3fttxuhjD+NvjVFqntc?=
 =?us-ascii?Q?fw0jNU/KA3OymuGphnjPfChPgVaxqJvkaHe0BpX2nDrL0AeICGusWs1mHA5T?=
 =?us-ascii?Q?/L+8Suovu4K4D6IuWkEg6Q7lbnpuMy+mKNMkVNHz6vVL3OY8nF364fzqIkMh?=
 =?us-ascii?Q?ZBM6Cqcwx3ECBrzEmRg2Bk5iBph+TUmv9xqjpc2erGH89cF20qWepUchXJVo?=
 =?us-ascii?Q?aV7tikMU68N4JExQz0mFNqpB+cHY3yrAjcB8bNCP5+KU1tk/2KRDdA/kJNEC?=
 =?us-ascii?Q?WaH60KiFFobW+fBYHe8Xi0ChsGsEZEC3ThFoiudHBiJ2Y0D/7kmxfa6JnE/D?=
 =?us-ascii?Q?5F6hpuqpSOEzLbkzHR+DhtpyMMcos9CTLWpXdcH7Yy/ZONbeRs5muNzfBgpv?=
 =?us-ascii?Q?60ZeswL2PNK9R25Mvgz2yivWbEw9sr1y2kqW/nkAewhfvwsF+IfGKZ32K48g?=
 =?us-ascii?Q?D2dxVNdH15XYXOFS+8pjZrIFsPJZE/w3HI7NRzTf/+pmPvt4RKr/51T79kdN?=
 =?us-ascii?Q?rYLEpRSlHCpJH1D3JO7jzwCrFnSAL87mEi9hiPS+/tnoe3jna8K8CEOnAdPr?=
 =?us-ascii?Q?SV0T3Kl2IkPOaZV31sd19K6F8I1n+hHuItKmt6qCtHLy5RnfFHV4A8ogyiiV?=
 =?us-ascii?Q?sJSzYHj8q7UtaMhC++9Rr8mo6FwSRIdGcYasYSbpkrf7eWeM3UDHkFpHyLa4?=
 =?us-ascii?Q?j7RzY1lFNA77fnVY7+lFrOsfpmkgqSRpOMZKVXOeg1Vff1NYyV+5m82aBTkU?=
 =?us-ascii?Q?cPs3FfE6X3s6JryvadoLOrcDNX/h/kFQgGCJWDDmlTSP7+D+8uZxnicIUlop?=
 =?us-ascii?Q?ufh9Mt8FDvt2wUdH/9rwWULwyQenyYnLFdKq6xFUnk7PbJ4lxLWYULVCqEZt?=
 =?us-ascii?Q?VGtQXD9fCRCsx90ZEjyb8Nw1p3Zw5VWKrBcFb+QDpYJKMVqYhsW2Hwt9vjrg?=
 =?us-ascii?Q?a0T7D04XAa5rvEVYjLbpVGfMzQV6XOYSdJugK+poDa7PZPwGDIVAoBESlcWs?=
 =?us-ascii?Q?HkD1bxChDa8FlvpF89xwMpK5w7aE09l3iJdJ4LQiDWNBJp0DttDjyf9webwz?=
 =?us-ascii?Q?waBcdFLY6+5fBdG2M2g/CeIicjS7JEILLwpN2FXkFok7NmmF8d+/QgWUa1uw?=
 =?us-ascii?Q?mR6WIQN9r4OA2HVEWnthQElUOynsjdhLdOQoUPpv1JE/CBwyNai08Pbv3VvW?=
 =?us-ascii?Q?1Za9wUHeeQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d86c46d-ebf5-48f7-a88a-08df5aaa0729
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:50:42.2581
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jr/Khq0zC4ugeIP4PBjiSRFh/zNsVJR7xK+0FVGrGVgHUeyAlu43NKN1ZVVw9cHHeId6R99cRuFPhKtjSv4m0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7699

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

module_platform_driver_probe() also set suppress_bind_attrs, which
prevented unbinding the device through sysfs. The hardware watchdog
cannot be stopped once started, and unbinding it while running would
leave it unserviced and leak the watchdog core references. Keep
suppress_bind_attrs set to preserve the current behaviour.

Fixes: bb2fd8a844d3 ("watchdog: Driver for the watchdog timer on Freescale IMX2 (and later) processors.")
Signed-off-by: Alice Guo <alice.guo@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
Changes in v3:
- Keep .suppress_bind_attrs = true, previously set implicitly by
  module_platform_driver_probe() (Sashiko).

Changes in v2:
- Fix the Fixes tag to point to bb2fd8a844d3 (Sashiko, Guenter).

 drivers/watchdog/imx2_wdt.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index 1ffe693f832b6..2cd34810ea485 100644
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
@@ -476,15 +476,17 @@ static const struct of_device_id imx2_wdt_dt_ids[] = {
 MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
 
 static struct platform_driver imx2_wdt_driver = {
+	.probe		= imx2_wdt_probe,
 	.shutdown	= imx2_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.pm     = pm_sleep_ptr(&imx2_wdt_pm_ops),
 		.of_match_table = imx2_wdt_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
+module_platform_driver(imx2_wdt_driver);
 
 MODULE_AUTHOR("Wolfram Sang");
 MODULE_DESCRIPTION("Watchdog driver for IMX2 and later");
-- 
2.53.0

