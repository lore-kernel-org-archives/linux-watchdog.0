Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392449;
	b=kzULz8IrgNTXZSQ6iuLagJRP4xCjZTKSbPzdlT3B0lzugxJDfectDqpRpTXrAVh4pwGe
	 JJaZW4XVWcMcagXYQ71KERefLjd+AtNkH5hnQRib/XG6q2CYxj6fzEzMWYm4NbJEqpUc4
	 LYc4MFOdrPZbQwT+mVLNt/MnmjMRe/XwiWiSrfWIcT2BguUq3QaZR+2Dao7MLbkB06gCq
	 /CBwKnhUqmk6jsvVfq1S/ZuxgOSOBnz4WB4SiU2u/xg9pGZedqsS8QOIOPgjaD13psJY2
	 k7k84QuB1ABfCKDT9953svUlpF9Ek9GWeuHdWYw7hwMwxVmiUGX27x/B0rS52dOgiiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392449;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=gvEzrS7a1T8M3+UYmzWdaJXdjqPvh/rvy7QGDv68dbs=;
	b=bot7nMsbVH7+4SHgODMBheMpgsAoOJsc1k2JIY62mzL0iQghJLZvvqhAQrXN5GM0Lt7l
	 r6N4d5xBzZ2/VdOBg9F6zTSFHXB5ws9bsLQ8ZybrvmOZbkmN25zyrEVRl11Sbx3bgIjE6
	 7yhErTOObxqV9V3i4YwicaX8LNm/hE2BONDrZEVQsq1xOGZZ7Lg4GaYgIY3oz0O/zCGKm
	 H8DvzXDt2hMaIT229IlwSdA1kSsDtajvaklmdzbUPN6riUE7oqJ4q5KaRX/hL2nWQ15Gs
	 mzK2OHhmclWeEaqOlMR8F0ZywLQUzNx+GSuqIcRX9onHar78CczZvRnupIXThtZq5kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.117
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (unknown [139.219.146.117])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C54F606A32F;
	Fri,  4 Dec 2026 13:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C54F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=K747TdR8udrDPFmlR+IDmj2zUJ6BPwP1Y11ihHuUoQQ04NhRmQDBrEp6iVa1wTvjt0W7EXFC9J4JvgQrLQRTykXQyF1uEs1LlPkt/I2u+AHx0zkoP72PmA2EIrfpnw2dSjbtpsJbEWjsg4kFWLoAdtbhoy+c3e4doTJO2d7oaWOM/YI6HA2ngmLHqGxxlo5blSpGvsEwOuf7pLXv2f0sF+05e4zEZ12Y+PouIkNZgk8QpJxg3bp0xBrHcCkwcvGSrG5EyH6zlY80H2y2wUsXPckEcwvWw93nLNktgiO60WmXEpemlJ7Y8I2jyrrXqvbNH0QJpXy3rDT7EfNz4SSJsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gvEzrS7a1T8M3+UYmzWdaJXdjqPvh/rvy7QGDv68dbs=;
 b=JQrDfTEsMnEnRdGtNYhRfg85/wu74tZ02Zitas7VtiIO9E76JrZQwJf491VQSIrFPqJYJwIA0KHpA2w6cFkbHgw5fGCMUWIWsoZMy4+C13dQGC0EqjjuObPCof+9mHJhNWp0pmdBZPx2iGzFPzeBaIERbDpLWZr4grwhMjOJu1hu+4152bBfjlTPyAmXG+nYav7hEOKnccjNKhwI5N3YkboBbSNaRlCPH+lGaRrPqYQDNqfuBD4e1b7FC8EMpsJZvoXyQz0bnnkKD1BUbmJ7jZBgzjmqq3DQ6/RX+HNPx436kQhWmvhoMz3kDZk5WKH8o1H7hdQJ0qXzXrObzLJ1+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::5) by ZQ4PR01MB1154.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Fri, 4 Dec
 2026 13:53:55 +0000
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3]) by ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3%6]) with mapi id 15.21.0639.017; Fri, 4 Dec 2026
 13:53:55 +0000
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
Subject: [PATCH 0/3] watchdog: starfive: Add jhb100 support
Date: Fri,  4 Dec 2026 13:53:33 +0000
Message-Id: <20261204135336.632-1-henry.qin@starfivetech.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: ZQ4PR01MB1282:EE_|ZQ4PR01MB1154:EE_
X-MS-Office365-Filtering-Correlation-Id: 274b8b68-7269-4e91-e8cb-08df520e0984
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|261022115727099003|38350700014|261028144727099003|261102123227099003|56012099006|10067099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|261021123027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	AcBk7xuasHbyr6oWBNofdXStLFmGHBcYhSO1uK3NE8h8Lr6e8P2ataBqzpdc2JA1cBmq6GqxuuzoZFMPfMakBJGt+ZtM1f4Ax+QWh3mkEbk4A+jAqeTFfbLUCqaO5IUL7SbCgoDl9c1LRjEhb/nzchNEEpJtjTZ7jZLgaFijJ+BUNYTPSA0FDPIg3uUo/ycTGvgp8YkifZ2gV0eW3n1UOjPTl4v7wQVv7bflNKPExqa1IaAKGt1RRKyRALqDgvaxTTpnCkmaepccmlSTVrENEQHd/LXgVfqF9wRr2UmMhKi9XXAYFcToPyrn8r+JS4NtGURiO7slYlWDBfJySqGP9pYyT97GlXVJ07fnzcvb/LKxCQnlpMwfuEfJlf1z7PoJVrs2KzE27oLBd62BEpeIq/Mtg2qHdIpF5zGf0OkuN9RtOsiFNX86az99HmgizJPsNjzMD5lYl7S0CqQ9LNVgHSegk1RA5/Ky0j/HJbYI/kLiSSaX0qfScC4+VKA1zzJpMA5U+GXmtudlz/OeD4lRrG/y144fADd+iKJJxJfjIcJT2USAfDXS9niOOwz6rDGI
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(261022115727099003)(38350700014)(261028144727099003)(261102123227099003)(56012099006)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021123027099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/6y+eXpZKhPgLQC1ASoZPPV5CYa1drVyqxHZBSuQu+4AWt3axwbBCZRIjrL0?=
 =?us-ascii?Q?Roq4sN4HTL4axh9yu6r9MYsjq0YJVgsMe82AehyiupYHPnDT9v4brSfngKoA?=
 =?us-ascii?Q?k1BD2/Q61+QZFme/3H3Xpx8lUPB7WcLrrN681Q4u2tjaE6NMcbr5ha5wEplx?=
 =?us-ascii?Q?u/YySWsZB8Li48LuKsG8FCdMxdkWB2id+ocyiQQEyNPRWOPSKoDsuNo6Z8aY?=
 =?us-ascii?Q?ppYKMAJ2RqYB6GLDXAA2PC6mRkL6sDEsTvxA7Iv4sGmbqlurniV2i8IfYvM8?=
 =?us-ascii?Q?k8zrDEbus+XUvG4HmIeNrldKSHL1AnvZWDSXUtunq1MZPEVsvZUE1Dg/BHNO?=
 =?us-ascii?Q?j7+9X5C9pQCv3NubVK2C392j9Q46XPerNJtE5MIzhjwkPBkt3s0vP4gm5ZiL?=
 =?us-ascii?Q?napt6bgAbctNnU6Bq/i9Adz7z/Mmy3U6Tdbwv8vzyj/2pb2r+fFfghSWA898?=
 =?us-ascii?Q?oKJagywHeB9vFiJOvyGOd6HXJ5jFddRDxIc4w6SdapGiA4FdkfcvibtQezNl?=
 =?us-ascii?Q?m1kG6YDtV3HetSQdmIIznj12m/vUrRjxFF4qScUo56Gp+ghS5hV6uJmpSPxD?=
 =?us-ascii?Q?ju5fQL+WWXQkrDtvC97V//ldQKfmGNTuGyT4sTR36OeWs7rEi20aoOfwN93c?=
 =?us-ascii?Q?dXFlhlmKkb9Hll6UZbI6qsgoxlSpx41Tl98M86gWEVcKtJUX2IDNNDwMcENg?=
 =?us-ascii?Q?9wE2cgV4s6YyHNw11V046VG6OhqEBqzLDHry6SZZwcz+8SkWM3CB4KujrZXA?=
 =?us-ascii?Q?p7qo6S1Jn2S6SaSE3pO18FtM8KVKOY5ER0qKvScVBpikiyVCDgygYLqJLWmU?=
 =?us-ascii?Q?NH2QgRcjZqE9hC/HjNIeHCnpNK4KBObIHt8+8D+7VNSa7aAGTBz7SP1EgGNR?=
 =?us-ascii?Q?Vj4VEBOqgbKGg+tTaFsc1v+F1xaMe0mCtlT0Km2IusoVIOoAH6D6wFyvOJU/?=
 =?us-ascii?Q?1CmuMpfLJoKpzozqTWhWARfblTBhDveAgBX7lP5Toi5SOd0lPkl0+n7gcCGX?=
 =?us-ascii?Q?wOWGoYagmr0kO8vLOtkeSMHbIANKkvr238Q1rgT8DvrNq0HykRSL1W4WiD93?=
 =?us-ascii?Q?3yS8GFxMZ4T84xEbhtrn5xvsDAtffAHtz76xwJSFh3FfPYWHZRMDaPJM2NA3?=
 =?us-ascii?Q?76L3u7g4ATIWrxy7snNaURCyCOkw+GvPjUIeG+0gS2oBYz+kdsMDGDgVggFc?=
 =?us-ascii?Q?ENfPl0EHw4slH5eY993FK7z3liyk6UvKPD2mHDNp97JKbUwcwex37Col0Sq6?=
 =?us-ascii?Q?qpDPRIsJshRqD3VU0Z2KnM7CLFq3Gh7bMfFDeAkRyzhpJVJRgkWxmfhjPhMR?=
 =?us-ascii?Q?ve/00W82jZCDRpvZRI9+KQSY2pvmYa3XRQFXdLBe02rqpBk+oeygzC2//KDL?=
 =?us-ascii?Q?dqdIE1S/PjteFrLo7zhqZZCGyXEl7vF86HqoPOllo+uFhcgTs6DpXu2tPzht?=
 =?us-ascii?Q?Q6qFy4Oayywu6pnehOv3abKnuGf0FcE0mTWUnyNBSkT/jSqRe04nyv5ml6it?=
 =?us-ascii?Q?/+jgoVKJ/qR9DQHUPFP2ub3WW6q2QSboniZhe3GmgFB/+O/UkedogE+eevhS?=
 =?us-ascii?Q?wmMJUfbGZjkkfjJq1XEhAoOHQUFyONe/pulVHJMfOejDNNypwn4Hr0ipp9YT?=
 =?us-ascii?Q?ovgA0gxKlPaXMsn9eIjJVeCuMk3Ikp0n1+AWIXM054VxCC2qLzfj74/22/uJ?=
 =?us-ascii?Q?rPczrcq66iAvnHujtNqaItoS6Zrawx/1etmgsdDmN7ipi+aHo0CTuumohjRR?=
 =?us-ascii?Q?A5GxEXSZuHGgUiQWkreVSWTikvYfHrM=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 274b8b68-7269-4e91-e8cb-08df520e0984
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:53:55.3779
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FPe01h2PuXC4RJ5ZH+tBm6oFTK4djhsdU2TIrlck/ilvMKL6BuuzBeihoqp84bjNAqGsaiZXlXUm1tTsiuiikLfAHT7O0QLW7jR+HTaGSLo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1154

JHB100 is a StarFive RISC-V SoC for datacenter BMC (Baseboard
Management Controller). This series adds support for its watchdog to
the starfive-wdt driver.

Patch 1 removes the jh8100 compatible from the binding. There is no
JH8100 hardware available, no device tree uses it and the driver has no
match entry for it.

Patch 2 adds the jhb100 compatible. The JHB100 watchdog has an APB and a
core clock like the other variants, but only a single core reset.

Patch 3 adds the driver support. Compared to JH7110, the JHB100 watchdog
uses a different register layout and lock key, and restarts the counter
by writing a key to a RESTART register.

The series is based on watchdog-next. The JHB100 device tree nodes for
the watchdog will be sent separately on top of the JHB100 base device
tree series [1].

Testing:

- JHB100 EVB, with CONFIG_PM=y and CONFIG_PM=n. Tested start/stop,
  ping, changing the timeout while running and while stopped, timeleft,
  magic close, nowayout, early_enable, reboot with the watchdog running
  and the system reset on timeout. With CONFIG_PM=y the watchdog clocks
  are gated while the watchdog is stopped.

  The JHB100 clock drivers and device tree are not upstream yet, so
  this was tested on a 6.18 based vendor kernel. The driver is the one
  from this series, except that devm_kzalloc_obj() is replaced by
  devm_kzalloc(), which is what 6.18 provides. The 6.18 watchdog core
  does not have the core changes queued in watchdog-next. In particular,
  without commit 7ad760b1be33 ("watchdog: core: Don't report time left
  for a stopped watchdog") reading timeleft of a stopped watchdog with
  CONFIG_PM=y accesses the clock gated registers and hangs the bus, so
  timeleft was only read while the watchdog was running there.

- VisionFive 2 (JH7110): watchdog-next with this series, CONFIG_PM=y.
  Same tests plus unbind/bind while running, no regression seen.

[1] https://lore.kernel.org/all/20260806122553.182449-1-changhuang.liang@starfivetech.com/

Henry Qin (3):
  dt-bindings: watchdog: starfive,jh7100-wdt: Remove jh8100
  dt-bindings: watchdog: starfive,jh7100-wdt: Add jhb100 support
  watchdog: starfive: Add jhb100 support

 .../watchdog/starfive,jh7100-wdt.yaml         | 17 +++---
 drivers/watchdog/Kconfig                      |  4 +-
 drivers/watchdog/starfive-wdt.c               | 53 ++++++++++++++++++-
 3 files changed, 60 insertions(+), 14 deletions(-)


base-commit: df146790ce61af674924e65a80b71a98484cfc7a
-- 
2.43.0

