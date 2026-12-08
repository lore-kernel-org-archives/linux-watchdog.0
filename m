Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796732492;
	b=oGqHXUGkUwOgCnMwFC5VoJngB/pms+AuiGksCErvRe1AZs6xlaN6nz4/BZjUB3E4/N0f
	 8JXpyksy+Bqsyavg1kIQfymcX5KineGuR/ekF3sNrrvBbt/dLn/CVQg8S+NCEMQq2ddAp
	 DIelcjljVd+ni87Ev+++lNVj8OzD7zDY/2n8KRumD3GG8OonymZRjiuxVdiiaDe81Fd2x
	 asthv+GpItThhxjsuWw69/Rwsz+sPvhmClLOC/2MhJTIkyd6HQiGnQc4BkttrrWSNtzbN
	 Q5XeX6MRKoilNGh2R6WbBjViWGEcvgkDuBQjRb3fAvngPEozjl/lXNkI8KausILDxtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732492;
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
	bh=oyWPj2WuVFigEnpbfdsSiGUrTvOQo4cU8GMDiWi5QEk=;
	b=5YRBIqGbeQyRUudH4DQut28+MeBdp6YMo57GUaFCvLS9P6Zbj052Ng6cERgMqwuHbZkW
	 SWF2rG8TWBobxcdgWjjtBLd943JhGIBN3F7pWB8UfyqQJ/jHPlQhXPTNscc9IUAplBzro
	 egjV9sNmBpvHtuhakfIZaX5F4cUtmoGewVpdpAkRnKF5Lf/WpBp2kgAheyBvwwGSec5L2
	 kJM0izumgVjYfzBDEq6oH25t8F5ecMc0AuTrO7XZjEL94Ovu4lS0z2PLld9eOUVRFLEge
	 hd29WN8SlVgMBFijyoi56howc5vdHQLb+aMQcmY4R0MmlQTYXc54BOXV+NZiXTfHxPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.112
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2112.outbound.protection.partner.outlook.cn [139.219.146.112])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A533B606A33A
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 12:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A533B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FcxyQj8ypU4oOBLTVcJzPrreId3dNkDvIv/wVYC//Uv07NXXiAJJELnAmkxSKOURPGpqBoRECt1AuY9CTumhVY9kanWe+J2PU79QFlWeslfMtzXhH3HZDN+597jFmcK+xfm9sP5SxKzqKnTk8jTKv2PmOENTaC/SEP297Bhpav0vAX1wXpoK2XVGNTcj1TXPW3CiSPrhsq1V2CqOG4irl7rBkXXBFVw7SgUQyCnNivXgEMx5B/QTZWTuVgPofRxu4vVr/BObZSyNcIGXaMwbWDlEq6CAFdHtxZi8zkt5mfONYr6M6GCASv2QWSQ2WNgszUmzMMO13WGCsMHK13HrCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oyWPj2WuVFigEnpbfdsSiGUrTvOQo4cU8GMDiWi5QEk=;
 b=NXOpRIBt1mVpqId2Sd7ixkS7+/V1XQbbMADZXmmY0VcVnrIRvq9pQ8LhQ2lmiW8CIZg02G5gRAFM3fvcDVo94FuIxRz7wqgVD5dXwcIX3gB/m5LngMEEK1soZHPSschwdfUcR51uCxckijffrhYuresbe15iBTUMd30I6OuaiKVULr4vBTXqnXsLzs+vytF3rE4GpYlGXQtBQRUi9sZdlabp9cktaGRSoE0gIgutRms/gwnxpwuEK0U5/9+c5vqTx76Ax1MYCakzPUYz5wx8c499FZjU+eMFbqFNlPnTZgqlqxZL373i3eijpHJbnyXaTuwoAaDNypsbQtUpGgoJRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::5) by ZQ4PR01MB1251.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:14::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 8 Dec
 2026 12:21:18 +0000
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3]) by ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3%2]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:21:18 +0000
From: Henry Qin <henry.qin@starfivetech.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Xingyu Wu <xingyu.wu@starfivetech.com>,
	Ziv Xu <ziv.xu@starfivetech.com>
Subject: Re: [PATCH v2 0/8] watchdog: starfive-wdt: Fix runtime PM and unclocked register access bugs
Date: Tue,  8 Dec 2026 12:20:56 +0000
Message-Id: <20261208122056.726-1-henry.qin@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261105190530.2371854-1-linux@roeck-us.net>
References: <20261105190530.2371854-1-linux@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJSPR01CA0013.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::25) To ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: ZQ4PR01MB1282:EE_|ZQ4PR01MB1251:EE_
X-MS-Office365-Filtering-Correlation-Id: d3d0174b-0eeb-4b22-0ac2-08df5525c2d0
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|23010399003|366016|1800799024|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|10067099003|261021123027099003|261026140227099003|261026121527099003|261022115727099003|261022105027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	QPOPVLZ01u8bVkn6E2YYbGLx9oD+Rpdh0SZAPAS0+s1vXbyIJMD9ZGq/MUkJPyxu46B5J6N5eAofRHJTmQuhtAvJhBu8sv2Cie8osH5MukflZ7opW0vyOUP04HXICh/OXD76NzWATl6VG/XSyAxiypGhmIuya2H36rCGQej9KjEof0h/7beWXqtnRbbgQAMuQxkpCDBbagLz+5LjqAVl0jDVPtQlIhI/L3zeX+wiUE88wFp7+ya/2WNo3zwraElX3eR8dsMO9SwzQ3l/bdDoGZVZpjXULd1ie4HuJx1UH2O+Bq8HiIMjyabVri7HycjttFW9l2/QRRO9fd7mTGPgPPQo6pt+yrNBBf62WFCJ03oOEaXfiOOm0CByJ569tdrlSJskKcov6VLXefamFLhNawZz7exNwU2b3C1W6AdhyVUiayzW/uQO79lKDlys8TVUWHQ+r2s50srmEjcUpc2aNE5bnAYT0XL3I8Snblmjnvx8Mx8BhyIEQE3BhY2pjE2n4vY058IsIHrcXTFbtq1Z77XcdVJl7eJBp8qeZJYXB/qugkAZDzGZ7KHqGAaUfm9n
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(23010399003)(366016)(1800799024)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(10067099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022115727099003)(261022105027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?sPNW4siemfa954JL0Dupg8w1f/C08GzP2v7CQeY3zE6m+vIG1WfiOWlYWQxv?=
 =?us-ascii?Q?d7+cB7h6AEuHXNwHulZcUAO2V5bEVrinteifEEzi6jOxUEM57qivmP2VZv48?=
 =?us-ascii?Q?4KKBTh4yMYJgVpWPqugPvOQOZcQ0Vw0PD4Mr/xelmMoM/sQtFdN6CrCM0OZo?=
 =?us-ascii?Q?ZgO3k99pQdPfF7hGOak4zp371/dJqh+VKdljIFStjhrDn9Qgi8DlNhH78Eae?=
 =?us-ascii?Q?kNhm2+zOFjDuW8ba+Vyf9omB/Yk04F9xbIaqxNHlKUcptLfnxxyZNeHju3rj?=
 =?us-ascii?Q?4JZJhNanCRa6pUST5paidpPZJXRRRiTT173hbLvWw40qsIyRz4qA+X0UGIfj?=
 =?us-ascii?Q?HHV1A/0SRTYKgn+9OGRqjwiGBP5GXQRs2r+8Qy6aKFRzQnjWDBmemzBMsMN1?=
 =?us-ascii?Q?ZN/kNCv06MhDUOqjYAq2p0G2Zc5GXPXV6CAph0z0gnTuXAowKvH5lC0vf46R?=
 =?us-ascii?Q?YUi6DzDtTwzQbKdcKPAfD+wUsg8v1If4YgN3/ICNqq3iDs9l18NhbFsmZm93?=
 =?us-ascii?Q?1XllXbu8EajTclNi+d+fq5QgfrVLQKx9btcSVuWxasFQcCLpGiwtNtt2qxi+?=
 =?us-ascii?Q?hYbj/5nBITBwjRGEohS4QtymLz95OtBmCneBy/avERCC9uJg+UarG1twxrrE?=
 =?us-ascii?Q?Ld7NJoThohF7q5fQBDn1NHa9eyn1VkFuhM31iOuJPaCPbraUclYHvIRFCbuf?=
 =?us-ascii?Q?FNAvlpsQHW7cfFZG005HU91L8uyLLOPKleF7lnUPS3JujyKXFMbbsFkdc/nT?=
 =?us-ascii?Q?RpzrvVz8mHqIRkFH/x2RXkjzEFaM2X6vcpwBv/gjVNx8K/5+s76AVE2/YKNI?=
 =?us-ascii?Q?Yzq22iktiTCtB7D62G3RtijGDEVoKdt3E5uyyQ7A9m9p3I2M9eMJeBxdLHj/?=
 =?us-ascii?Q?vtcVkyx2rdU+ohRRtu+vYnC1rTm2No6cvoChp1AWkBTAvw+pRK6GMbwCxfOH?=
 =?us-ascii?Q?MM5ReP56dlTqVIDcpZD7k9mnkjoxn9CartMhsGAWdMXibuZlza9MS+N6cJmq?=
 =?us-ascii?Q?2zwNq+5TjlCOp4ZR2V2554dLMJ9IZSC0wJm50ZBuSXCxpjegSjGz3VLD4ku2?=
 =?us-ascii?Q?YoVj19XhzjGra3c/WccuuFSmRm3JnOFHvpxM46NKqrKR9cbveM5e+L82iVoX?=
 =?us-ascii?Q?kfnn2QUbfl9aEzYfQxIsmbprVi9K3zu2I4W9FdU78ZCHIqtq6F/aZ1lENIAi?=
 =?us-ascii?Q?dPlu9zpY17titQOEZMmj2ypJriJsbT3MkLTlbY9kXauyhfmuL1q++kRaWrzR?=
 =?us-ascii?Q?80BBLzgZoCMlRFjtnuupEJkObxUOayUJqSB1lDo64mrHlPA0EL3vbKjdez10?=
 =?us-ascii?Q?nujJnLBPeYKtpiy5oeEJsP31KJARTsJCUPM4D/Pcyx7Vs1btT0z4uDhOVrFa?=
 =?us-ascii?Q?b8ZwO8HCg2ijM04mzlrXIYQKPNxt/tS4dYc/8g4iY4NKwnd1koW/4fkVSFc9?=
 =?us-ascii?Q?0KudDyzs3d+GKt42it/G3XpbovQ75Ivo7rtBvg6KgS07pW/j6VM+NZeX58jI?=
 =?us-ascii?Q?syw3j1yyz+S7YVdYjYuTRWXbR7n+J8MgkRujYX1tVRCCReMQmFF4tzSsuZsW?=
 =?us-ascii?Q?fQipT2DMGJyU/GmUGOQHF4x2k34FReWbPgxF9J6YVFSbyroTMtP3xd8lwKyl?=
 =?us-ascii?Q?B2DR7blNAm6rk/SdbKiLDn7a3uOLJfJRP3yDveFE/XdR73wuJSaORVBn3tba?=
 =?us-ascii?Q?vTAu+0mL0PGmgO+uCuLYxr8TbevWKc5YyOqHKRasZMCELB/WYDyxTsKwigBw?=
 =?us-ascii?Q?H9NNU3UG+IXPHBew+hxP7LqpaWyGKSU=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3d0174b-0eeb-4b22-0ac2-08df5525c2d0
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:21:18.1708
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s+5SCuB4wSRlNRa8ZCuz4nODovfHoA/k/4qeWc+SsWraB6ny3QYVJDYbnNABCS5plKgw39aotWR7yEVnIDjqOlDILZPaqS2wOoVFbHJ2eDU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1251

On Thu, Nov 05, 2026 at 11:05:21AM -0800, Guenter Roeck wrote:
> The StarFive watchdog driver (drivers/watchdog/starfive-wdt.c) gates its
> APB and core clocks via runtime PM callbacks, but has several runtime PM
> reference-counting, ordering, and unclocked MMIO access bugs across
> probe, remove, start/stop, shutdown, ioctl/sysfs, and system sleep paths:

[ ... ]

> This 8-patch series fixes each of these issues in sequence.

Tested patches 1-5, 7 and 8 as queued in watchdog-next on VisionFive 2
(JH7110) with CONFIG_PM=y, together with my jhb100 series:

- probe with the clocks gated while idle, start/stop, ping, changing
  the timeout while running and while stopped, magic close, nowayout,
  early_enable, reboot with the watchdog running and reset on timeout
- 100 open/magic close cycles, ending runtime suspended with both
  clocks gated
- unbind/bind while running, and 12 unbind/bind cycles while stopped,
  each ending runtime suspended with both clocks gated
- suspend to idle with the watchdog stopped, running from userspace,
  and running with early_enable=1 and watchdog.handle_boot_enabled=1
  so the core pings it. Each case was tested with pm_test=devices
  (10 s delay) and with a real suspend to idle, staying suspended for
  27 to 74 s before being woken up by Wake-on-LAN. No unclocked access
  while suspended, no reset while suspended, and the watchdog kept
  running after resume.

No problems seen. The error paths fixed in patches 1, 2 and 4 (start
or probe failure) were not exercised.

Tested-by: Henry Qin <henry.qin@starfivetech.com>

Thanks,
Henry
