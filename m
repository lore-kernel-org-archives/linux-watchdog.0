Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796455689;
	b=I+xpPawtHh3M9H4thGuvDaTBmLm5J7qL1TKMaZj4wF5tM5JSM0WOuK6oIvBs27rUaBfH
	 +XdGq9XTCPrrRCH6HCnAvfRIQRAYfqCultcbVczIn1qy/hgrquuXsOb+YeEcM8Zuf+/Ep
	 V4cBw9plYnQ+17CPw9sJlPdt0qZNtnt4NiJPxtis85dN7jT+1AglNilYMJo7QZeLZ2kyQ
	 Ngas8fMEts+NQdUbME5+gUga2ceoxIF78c6CZp6cWN/ANAUJY+iqLYjqRJB3OqrR8A/r+
	 QhIk0l4PChPrT8k2qirUPoJjIRzNtGigPO5DTfoA7f2qYViLv9oY803gMwVchftZAzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455689;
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
	bh=bxIMgNjueXenLiRG6I/0ent67XOPTa8nSk+NgbTqC8k=;
	b=BLol8X16dSAoGGJhAkMs3JR5DQmzecDgfeoLzUUrB3tQbP1zl4ppfx94tTwYFizva1eL
	 BDlcH0ivlmEwbfurhFgZZFMFgwh1BRVNE2pi6FnWnG0SP6OjY8Dpdzmrp3ednH6dC5ohu
	 7VjVDfLxbxLi/zizqa5q96qXRVAy4B6kTg7OrtQnRsWrGSlvRvbs1V3KxBHIlNRuc1Ck7
	 yAtdU9pb8DZvVByC4spHBqcLCKdXF7N8LMCD6U57UXv7BbOCfcL/0Ko0KBb+/VlP4y+3p
	 nDL2rCDQAbg9GaucXDM1Wd2SjRv1L2aCVDr0nJqKPYCndtZrIvKFROK+nsH3h1+x3xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.94
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2094.outbound.protection.partner.outlook.cn [139.219.17.94])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A910D606A322;
	Sat,  5 Dec 2026 07:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A910D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=eeeA6skqAhznE80wFz0ozH1azPTE+hlbw1wKVvrKp4/zCHglwJMNfqg6A1TtcPzIiUCVzpNRjHIy0we8+Smnnub49HeJKIOfKB9kmMpmK2XqdXEvhepjh+UrVorlDFH+d6j2xruTBv1jooPGaGfBsTZkTm09iSyJv5DPjYXvorl5y7uJAqDCy1Ivr/tq6kq4z5zqwWSIkBJ0tM/vPWj9MPEeuk6a8MP+XvQ499rw9A89U71p4K4mbL5FouhHEOFBEXzJuDFYimdUu9/Y684HyCV0yw3HMNo+9CqijCjt7DanxbztXmzb1oWFEeyIC95Poc9AjvEdGHBEWZSfBTVgkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bxIMgNjueXenLiRG6I/0ent67XOPTa8nSk+NgbTqC8k=;
 b=UjGfWgM+jHbg91EyE7JEY8gXNaPxbTtU2qgrVydHPiJk7kIYyq6mNHLqEVtlgJi5UQoRfwHDIdBxK/Z81qugVqF6Zh5a9cz6/82TK1TG1HLqmGxlAdzg+rVlJBrTCMvAhi8eAq73BQYR6iPXskY4ma5MjR8PA2OsV6uUlAtkATkTouw3SO2ZdcOMF0NYOSRut4eXdow14/4V1vkCxWysmUH9CBuLuJ+/MqrXXKgt7F2IJpq/uAnjq+VEFaEQsr3L+ykEqqfV09uKDRwSjHLVUNcNzhZM1M5N6/EgVEnelUeqGCQNr2r+JQUGIgyvvVttQRmSxmJF0vkbJQlpthELUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::5) by ZQ4PR01MB1330.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:16::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Sat, 5 Dec
 2026 07:27:57 +0000
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3]) by ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3%6]) with mapi id 15.21.0639.017; Sat, 5 Dec 2026
 07:27:56 +0000
From: Henry Qin <henry.qin@starfivetech.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xingyu Wu <xingyu.wu@starfivetech.com>,
	Ziv Xu <ziv.xu@starfivetech.com>,
	linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] watchdog: starfive: Add jhb100 support
Date: Sat,  5 Dec 2026 07:27:32 +0000
Message-Id: <20261205072732.682-1-henry.qin@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <d8af04fd-2243-464a-ba7e-0e5b7559c3f9@roeck-us.net>
References: <d8af04fd-2243-464a-ba7e-0e5b7559c3f9@roeck-us.net>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJXPR01CA0058.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:12::25) To ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: ZQ4PR01MB1282:EE_|ZQ4PR01MB1330:EE_
X-MS-Office365-Filtering-Correlation-Id: bd329554-e768-461a-d589-08df52a14838
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|376014|23010399003|366016|22082099003|18002099003|261026121527099003|261026140227099003|56012099006|10067099003|261022105027099003|261028144727099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	qiyeUSP3w6+6GbbhGlbuKIirzIdUQPIAfSUKYgAz+l3NhU6m1GDYq0z+j3zoeKSlCJ7GlB2Ww/mJJ0idCaU10Iw5vvFAgd5CrETXwoSHhuTMYaETXtaruoEbEQ8H3gnNrZj8OONwy6UWEB0oOpDDPh1qbMRh8pomPc8WE9RxNzOXbZ658JsNf/PzrF8BnUsId0+goNMELjHdPWZ3OTAc6OH7X1RxBNCSl4YgGINOvo+7y4mTUe9S4hecPscIZ5hZyTjh7WwJoVJ2ipF+5cO6mRSuh6SI9Nd0m5wt/keCTwF1xO42URYpPdO6vyRSeHJ6V3X0IvQp56pEbY/D31ExWW1OJ9KP+VmtjZtqzDvaWcFb1xMvxK1ri7Pv/DOMPd4JMbpL+oaQGoRPDe9vH5IHh5WDtPjkgmEWvCL3f+dsXAlcReSpdR5b5KNwdHfcKRGNBkkNC1ipFv6ciio0i0J6mmQVcH4Jtr8RYYc/nLnt7zRAjp9N1koLqRF8WS/YanzVdJuPqiP258B1rHP/4TnOiNf6gf4ka4qz+F9ZIda7tsTOJPPEg5VfPunEK3u08GQ2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(23010399003)(366016)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HXhNaaZPzKJ0ShINp5+74El+tllKxTCu6ObfW6eCxaQ0ss6EPCK35jMh2oBS?=
 =?us-ascii?Q?NTV84/QXIi7nP7euyYbfmHLz4Znm3LBVSoDAEnzxVN7f3UIF6HYb4S+zhy4l?=
 =?us-ascii?Q?XyEfLYBkcIgLWWjMtCTQRW2A4XxR1VIU1Qm4g5MngTHtlBCPW0tKRsRromSa?=
 =?us-ascii?Q?AiPelEhjBGpACqqv+BbJj54OhNfzTKFNBX4egzBLlz6Z+CUlEhceuWuONtRi?=
 =?us-ascii?Q?lJtdjh+DQ3RmXRvlyMI/JHKvzBc0ee5nA8KcQog+s844JoJnyigxesnvarAz?=
 =?us-ascii?Q?zURRHsiPJL709ckoL1towi2/JNEhRknFoO37XjJOcefvS/4Jn3qaWIchRGfv?=
 =?us-ascii?Q?6sznkEc++fDBHMAdWftEueWsg9d108hN+2yjhJuaKDg/NdHn9Jay8CX+sTGs?=
 =?us-ascii?Q?7M9hHjVSS5ePd3uXnZSZIEGFyRM0rGwdJZ5xJGQaIUHXRi+vb7LdUC4mhDsa?=
 =?us-ascii?Q?1m3ZHj9D9z8LcxDhJQ1oIk9gNTT+0lZIegXI0yl5+aaeLannPCjApFn0LLuR?=
 =?us-ascii?Q?wE1djFfnLwZKF7RzyjJcZdtN9w+BKdTcIo2feUz6Q0AvmzspTCNxkyHUgb1i?=
 =?us-ascii?Q?AykPgTejj5G/HGd1G4lKuhY2tdobYEgVzCgiVhndTYzo7nFlpSHLsFs3Z2jy?=
 =?us-ascii?Q?U8/hHROr7JbMVAv4lGPGJDcC/VPTRz8yzLOKzssB2Y98xZbmsCC7GssvnPna?=
 =?us-ascii?Q?/7wBOCjLhg0S8mfCtEsnCr5CnTxrF3ses06dUaDijZ1gFej87TdE2cdg9esd?=
 =?us-ascii?Q?tfutokF2MNbbQ06zR2qzK9H0DHKkVQlJF8YPb+/8CMQBYyB3NCbhvordWGf/?=
 =?us-ascii?Q?EoOHtlI/4YEa/RvWlpKJONJQ1IEe/oIudIroXNhPUGr20GBySXNTaLzPy2gB?=
 =?us-ascii?Q?RnQnbfVm1PmLedVr2ghVGeayHJFp4LvDeCVdbn0VxjzOJTdz33OVjqba8fuD?=
 =?us-ascii?Q?oRUpKfuvrou+UvrqBRlcv+CaZEMILtQYA5cW8L93EiqUr8hsIkMbY+UafVso?=
 =?us-ascii?Q?+758GmbbWwUJOehBb9GoTnGFU+KmBNSXu+Gvoa14ApWH1rZlJGQQH90Ljmnd?=
 =?us-ascii?Q?w9V8Y+qQFiVsaBhf3JvbAJl5rm+kKSb8kEXne/JjKtn9IQbNhGTrZDyob2Q7?=
 =?us-ascii?Q?7iaDMsZq3fkLAGDWKOgwxT+KpZJr7+yAgKcPxHTkTiNhvLDRlzgeFMQWHizD?=
 =?us-ascii?Q?Pte4B32O2YehHLgUL7Jao+IIStjPUYmu4Zay9vj0nG76ePY46WHwnlyWAAh8?=
 =?us-ascii?Q?gUkVzYd2V7xF2BzzwSmKAeR8f3J4mrwPH1baNUC1TCKEuB8B4iBWJf0XhZ3F?=
 =?us-ascii?Q?Oee9VvYhLsPtPCXPf2JC5x4Jktbtuo4mb6ZXKE7X5iw8MsXRYqWC4wKRChWQ?=
 =?us-ascii?Q?UejwnqcN1zhIOdu0JozPNEUF6Ah1CRLT6uNHtUQZ6hHy5hPzkC1ti60zDW2N?=
 =?us-ascii?Q?Jspyp3M+/MzrinVvr7Fi0tUfYOlLOM5xutxxNwAY9fNNQQ15FXiEU9aPIL8o?=
 =?us-ascii?Q?qa1bsn7Mbe+gyVfASuZmrALSNX4WjjCu2oYcd+bO4NgUF3LGPX3xNLjbmODq?=
 =?us-ascii?Q?WVEw7zV0p9139qjiOksS0LnmuYFKXZwjWp52rJuCljVsgCaTG6YKcpAyl5wk?=
 =?us-ascii?Q?jcmDSk+Ro7Hn1fs+pHTD7e4jDHUzkEVXkpCC9THE6/bwDJFnEtUQpzlAI6Dy?=
 =?us-ascii?Q?KqGi0G9sD1eIeaFvOGGhNaSHMb0Kzt1Qp+k8yJtdZM05mWNy7q45pNQpAo5q?=
 =?us-ascii?Q?APs8gt7OpZ682MDUxxg+xx1CuI34Dq4=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd329554-e768-461a-d589-08df52a14838
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 07:27:56.6402
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LJWOdEUFP4xBmItGy5elrtjNRFU94ayyIUVttVPQg89aSz6ybXrXGTk6+ql5qQusiGXEJ1Dzh8SxPr/kqJ0AZ3lpQufFeejtQAqVfKUN5yY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1330

On 12/4/26 18:55, Guenter Roeck wrote:
> I never got feedback from anyone at Starfive for the Starfive watchdog
> driver fixes queued in watchdog-next, meaning those fixes won't be
> applied to Linux 7.4 (I had announced that a long time ago).
>
> Given that, I consider adding functional changes to the driver as too
> risky at this point. Any functional changes to the starfive-wdt driver
> will have to wait until after the next commit window has closed.

Thanks, understood, and sorry for the lack of feedback on your fixes.

I have run your starfive-wdt fixes in watchdog-next on VisionFive 2
(JH7110) and saw no problems. I will double check them once more and
then reply to your series with my Tested-by.

I'll resend this series rebased on watchdog-next once the next commit
window has closed, as [PATCH v2 0/3].

Thanks,
Henry
