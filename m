Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337042;
	b=oexvReSYxu40oYL5BrjxUtwd6skp4E2hyhQHymTVOdNsbsVsnyN3RLsvoBDIh6VElgk3
	 Ryo1aSh9KZAOJsZebjUTfxYmhP3VqJwafOnUHjiG7VdrqW4cRbRseyz9JorjCUtHWPay/
	 6x23lSzlzB5s5NJddERdlkc/tYaXOSCGJExv9U5ys/Nhmd6YUrosNhowholaOlkai+Yud
	 eAgCYHj7PjwPSNu4YNf+K+XvIpvOaj3bNFdoxZu0BA5cDmHyfeUVZem5tsHy2GR3MS5wX
	 E5WGLlisY7ycbd/nKE/SWZ2iuluyPkVuBzbUSYXByAj32BUIxWsYhyKYn1yTIE60qww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337042;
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
	bh=+o/Y3lIlqzJqfKloNufZl5hOnQgiHaCveFOYNYk/c90=;
	b=o3UAUIRHBlSOnHZuKQ9Fb1+ro1fxxXmAiCmBv+njk3J6lyHBs17tShG1vgFEQHr385sI
	 OcKGb5fPMjlU+RSosIVmCPuXAYZ4uGdbNqpLQhO5C8XeVObiKWrSD3KO+jn7JBsqvn+ZF
	 NczOxqdWk0EEjDkIGQEqfIAagSQVMeWM+CtvZs3tKT401Qem66k/XqUfS7MHBrVIs15dI
	 lfRh/JXmZeerWYXu6YzDfzK2lqCI+wiINmGOchg4X8yCpv18YYwbmyRHz3CBmh/cphlzH
	 NbdbbhXjd571qlw2kaN8cBA91BThaWvNCXtRZ0ArVXuHeZoZXhW5DQ+wuvfcP+fGnhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b="J409R/+B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.21
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010021.outbound.protection.outlook.com [52.101.84.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F537606A31D;
	Tue, 15 Dec 2026 12:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F537606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=J409R/+B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PWDp8IIx1yOYvISzr4utd/ul0jgygeROituE5xDb0yeWnfI2Ci2DcTkt0n+yEyrdDn4vWF3kbMmB/epWmayGyyD8eu4UvoBGhGCn2z21TITE/hAd4BLWNjQQ7KG5a+uk/Ji6i+6mSlf6uNZtjwOwj/XRYQP10Hf8S8w1euWk6eqgC0e3JtuMp2PEBCehlT7M4qhP7sCY2ugp37hFWnDmJ1MB0s0cLYhoofjE64ottWWFckA9rMzRGu6cQxI4dLUU9r3L2NPlkW9sFykVqjG1lYsKybVRUN63gQM20mis4W73vMN6CYu1ePc1cFpJc4Y3zdahKLTJlCg6CRW2ZRyMBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+o/Y3lIlqzJqfKloNufZl5hOnQgiHaCveFOYNYk/c90=;
 b=srKf7hNvp7YJSrzw4CloskySXIUDnBjkFU25BXsrHVStXgGLdmpbpSiyF6e0xFrTmioszoH0Nwe1wFVIjyfES92o7aLFhcQ/4emf7U4HuZ0aUkXwRC5+L+HIl8w4ZTlcibxiN3S9qv8uzkbeQX1zSpgI2dhwnOa4JZGIARqQdkUgRYqdP38ljoZ4XM6ry0Yfj6AzIcdw7zVcUXSPCbtHl5q9GVihQZRYGcYVZaVfjQgOhOPVIDpjSTJon/RPkJGG3pftNlQBUMqUDdMTC8ZQriZTTgmaHArlwolTkEVPGHAI0jd9S4XvlUMPQ0oRoi+SUsfU+4o0baPqz/QFnRhQvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+o/Y3lIlqzJqfKloNufZl5hOnQgiHaCveFOYNYk/c90=;
 b=J409R/+Bsj/CHrPeTM2Sf1KQPuxgSw46bAAqNOwXOsxYxwfGQngTSdLkkrYjWTT7/F8DU9okOgJKblwDUmqCfs39zloSxQ/VsDm/2whTEyvadRi3UV7yuR+104XBCoEUKJJdNh3AE5Uxlq4jhxb5tyBtauw8QsxAaM+/yG9K3Km0sSlhLqBxaqxe7yninURQx9qPEUkOXWH0epb7/1raYHKA4HhXozE7IW2DQZIC1faGPqZcGjbDRYtCT6zqNFiFbt2NUGGiInyXNEGVAC0d4XZlTflmejtOaGOAUethUaE0gLTNERGZbERVHC7pXDDmZtFGEbPmxu53ArJI/0Ai2w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AMBPR04MB057846.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:17:19 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:17:19 +0000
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
Subject: [PATCH v2 0/2] watchdog: imx2_wdt: Allow deferred probe
Date: Tue, 15 Dec 2026 14:17:06 +0200
Message-ID: <20261215121708.2242505-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS8PR05CA0018.eurprd05.prod.outlook.com
 (2603:10a6:20b:311::23) To AM6PR04MB4472.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AMBPR04MB057846:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1a03585b-aa44-4fef-8f18-8ac37866ac75
request-id: 0f0fef60-0f81-49d1-9a9f-08df5aa55d44
X-MS-Office365-Filtering-Correlation-Id: 0f0fef60-0f81-49d1-9a9f-08df5aa55d44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|23010399003|1800799024|366016|56012099006|11063799006|18002099003|261021123027099003|261009221727099003|261021121427099003|261102123227099003|261022105027099003|261009221227099003|261026140227099003|261009220027099003|261026121527099003|261009223327099003|261009223027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qJKpPXgu8vQnJKsfXvQSk9P0f3bxV+ddTo/xjGeHaLHPtGYnBFR8ubqcWsWD/ttFX9kYPhW4DaOLonNsUFbWZNuHII4JjHxNOUc4n7hDxfIDK2BR8IUhAGblIoBmRSUYhsbC0K8N8ogf7NM4Cln5ffBCenY9FbZuC3VZgQrFxrvU5rE/MdUASJ3dvLsXIZuxhoNnxu/IOGnNDdDpcuPu/s0BaAMu8fnD5VIOzaialMCPE1LuefRvX2r/LZtuv31E0nr0DOwPDG9CHzBZBtOK85a79EKdlyc4V33z4/6sVs4iU0o5Vp24emBhaimjmirNy1Xds9yiEStqD4LUbsfF4sXOjet0CEDpHaM5oRX6/sZlP8J9xqesJxT1AFnc4L/Jx4K63lArubIi4fcx0mDYYH20c+mhJJeyZ+ZbsjGep8WxjfhyvLoCmgHiT4RgFkXKewivifAub6tIstHPDLHRJnhc8hmTQsm6F/ROUA+JdYI78CDjVuCyFFdsbWMkxJQXeGa3fB9hqWYrGpLrLreu2Ytf348gvb2Hqk3P73d3Qf14BQ16M5sUJpS6hK6T5+4OJYCga0szM4wENf3BVpC3KqfvtK/Aox310t362z5nUWKge9AQupy4H3YCO1u/fluT
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(23010399003)(1800799024)(366016)(56012099006)(11063799006)(18002099003)(261021123027099003)(261009221727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009221227099003)(261026140227099003)(261009220027099003)(261026121527099003)(261009223327099003)(261009223027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Km9aX3FlYMaV9NVQ+vvze2vN9DoVo45/Ey3zrLd8I5PWFc9Dt7pc/3pW3q4E?=
 =?us-ascii?Q?X6sgBcr3gukwy/7jPjDGBAO9Io1MOoS/rq1G3PMw+/f2cwqlH1F54j+ObQiP?=
 =?us-ascii?Q?gO/dayzfYfwTc8TQVKRCY3hibTarxu/Wsit2EXcRu28XS6emAXkJtuAhYltu?=
 =?us-ascii?Q?bv9P5JPD4kh7tUNvLAbZ26obdZCtmIe80JAUGtLxOloryfRju12PJKfd1d7X?=
 =?us-ascii?Q?zUC72TJcUJJXd5fz8A7nGP5Pz3ed2YK7BKJIK3krKrgHYGrM1z+m/mFByxAO?=
 =?us-ascii?Q?BThqfzfrYHoOcsU2/vtqJSR1AdFy+Bb7bXFHEgkJuPfgXLpWeopCb0dmir/b?=
 =?us-ascii?Q?ipTcRrRfKljpC9HUgwLxr4SQL25yWIYhhrzRTVREh7iOCNa1kQXAwc2FslR6?=
 =?us-ascii?Q?nkVV9zRxUIOzGaVN4SaJNQYxqVobbPT8bivcXYcMEhl+Rr01i5sATOMS8eNt?=
 =?us-ascii?Q?R5C7cA9953ZIP2Vf9j33yNyFhfvOxTwbgs2TuJPi6asHJFew0YuY5j4wQPCB?=
 =?us-ascii?Q?BSDGjBciIig5iKjHvFpSaWdKzkpYtMhrxF6rB8zhZkj7hhgaTYXs+tZnt6bg?=
 =?us-ascii?Q?A6Hku//aT86rcmmi/6KVsJlzyJIDvYaNspG2/RjEPSiV31rqW87f7DFqE13c?=
 =?us-ascii?Q?ORZVYYjZWltfk+oMyXFqQcnQHI33BdRs+JK6d8nVaw0OIRorPfziqhLUcS+5?=
 =?us-ascii?Q?eCy6VC++eqr+mCz1J9qob8JvPjkd3aG9iDhTnkQ1PNISIWl3vz1GJja9Herl?=
 =?us-ascii?Q?bCCvfZETopDqWcbL1SAputWCp0diL6cRXJKXwvLhku3qqONuXUZVhRG657Q/?=
 =?us-ascii?Q?sGXvZNon4a5NbgkWb70l9cBUMgbMtdqr6uP5S3NO1WxavvMgcTC5q+VYF3SU?=
 =?us-ascii?Q?jZ3QU//JLBcgHy+6I7OWFAxG34yh4AsotzSHhuC3935UBcUV5GZx5UkwMC1I?=
 =?us-ascii?Q?gfKWTxerDmq6tNYrrCoH3IcmQ0RyJ/eYcTSp8XWrc3Yd29lwMEcGl+BGcZcg?=
 =?us-ascii?Q?vxM9tOynYuIFT+SSvURobCDuil8rUiZ+U+J2ZPHnvAC9nUQA1cS3YZdHgeXW?=
 =?us-ascii?Q?23FW3hOvHKA+3r9EMacWqaf7RDdSM0qXswPtPwun1kitZiX8/xtNvNrouXf5?=
 =?us-ascii?Q?t1maq5acExjmIFfqRYcIJS/Uzxh7/Gx/+hId9Mq40+YXuL9OGL5jpOahYTgh?=
 =?us-ascii?Q?Siz8AG1G5EE2dRPomMA3DBKvdTOK9V8RUeJKK3WXRQePhVcVPZTSUMnCh9ck?=
 =?us-ascii?Q?WDwMy+dsYcxMVgDLfpKsI/Lkmlxhgp65QAPflZdHAPi88Jugt0C2dhTj4e1c?=
 =?us-ascii?Q?UGSzHDB5VYSpJ9Qf6yUBa5DzAvesWQYTfwBzErdRm4wA+YHJFVnvAeGDJHJk?=
 =?us-ascii?Q?Iv1OZFrvt4MYqsIR7A+3nxguoHFy3jRCxGmrMg1NPYDR7yaS168arB2W4now?=
 =?us-ascii?Q?L8s1Nq0dDc9e2z4ztXHPxzN70fo8BPizz122UsasP+fRCSS6iJKDQ2G6DvUD?=
 =?us-ascii?Q?xNAkZVlnh3dQOML/zKCepiplwc7G3oeZNlaOZdgMnty2fw+fN2DHJaDAsC2k?=
 =?us-ascii?Q?nQgJEX0IcZhbLyt3yHqeAKl1m5wouGdjqyo+eZfZ2mDwHRHGoeRWMNhW6tsn?=
 =?us-ascii?Q?1I4D4i9h4tagItGaMxfkVd0E0YopP7kDnR4UDs3CiW2W4V3X1e9LAZ53NYZI?=
 =?us-ascii?Q?963f4g/5VRKD/1lO9iYxOT0xRToGXk6XuZ9jFvfUN/JVbD7D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f0fef60-0f81-49d1-9a9f-08df5aa55d44
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:17:19.2663
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kHtGul4Vb/XFEfJq6RfXVC+7FTukvLaYFrgipAtpmMTIW8znDfwsx3+JeijIv90qkQHX5srfc0uxlZu/Ro2C/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB057846

The imx2_wdt driver is registered with module_platform_driver_probe(),
so it is never re-probed if the watchdog clock is not yet available
(-EPROBE_DEFER). This is seen on i.MX8MQ when the CCM clock driver
probes after the watchdog driver.

Patch 1 switches the clock lookup to dev_err_probe() so that a deferral
is not reported as an error. Patch 2 switches the driver to
module_platform_driver() so that deferred probing works.

Changes in v2:
- Fix the Fixes tag to point to the commit that introduced the driver
  (bb2fd8a844d3), as __init and platform_driver_probe() were used from
  the start (Sashiko, Guenter).
- New patch 1: use dev_err_probe() for the clock lookup to avoid a
  spurious error message on -EPROBE_DEFER (Sashiko).

v1: https://lore.kernel.org/all/20261214092625.1991339-1-stefan.ghetu@nxp.com/

Alice Guo (1):
  watchdog: imx2_wdt: Allow deferred probe

Stefan Ghetu (1):
  watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup

 drivers/watchdog/imx2_wdt.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)


base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.53.0

