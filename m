Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.117
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392450;
	b=AM7J4lnCbVvbZZa2CNbMI4XMtsJlyuyOZ94qGjFm8Qr6bp9bhDurjVnx/woMo8W1MPKj
	 5rDSKfO1J03yFvt5syTmOr1KLFIt4xg0L+L2hva3aVxZ9x6QV0sqkJ1/tWcZJnoG0o/5/
	 je2Q2p035evK6fLkifkJY8rmZy/S+J6IXcwiie0AaZcimxxWhuHa139KEXQvvooG2ln3f
	 bOxncj3Giu256c4qdxpb563K3BsJUGTOQ7jfwlei87chgpQnXASrmtNXVqq1DhK39TcFM
	 iSvHpZZzKAcWgD/Dn/DcPGnau0GfcDd4gqztvoOXA5uYgD7bLg1QE8nGKRX6LKN8IWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392450;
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
	bh=Yn8sFbhMzwRHTxpydQMzO+MQOTLK8LD8hovKws7k5u8=;
	b=GYw4KBERBUqlDSPKT5z2Iuv8dpgKjf+rtX5PR9qgIcZOhHZrUVEr/DifzvisFpllAT83
	 roO73jiwlV8uZv0WSvsawR/+1PkSJVInhiRylyYdAW4vse0VVElLQ1ozM7Urkm5SFQfQU
	 f/rwzjF4LEmQ0FY0rXD8n18svdw3zqn71eG7JuTH3woypZVRH/W2pDBJJz8pCjdEX4TBY
	 tbOSASMAqjJV3YfvAXWEkABjmn8m4lLEVp24fwwEn6UOnP5kV7jVRbya+IUV5XEx3GGqx
	 JVC764GW88l/k7ajo0hu8HS+UkPuPvH36/2jLX4oT8tNj0GqEATZMMuC3nhX8TvpsMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.117
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (unknown [139.219.146.117])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9F4606A335;
	Fri,  4 Dec 2026 13:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9F4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=YCLUsoTAgHgTLp/yzDeof/vm5ppYkJLaZB/WzC2vVOhF6LnnqJgGPR0wCBd+woLD17CgidcANMN4kxPy1K/qaWkTNxlG1aeQ49nlaUQzQ0RDIsrIew8hWXP8Aow7fyf4RWk5nZpnflvvWvoW5/rsN51otA1oTcuJZdrYlD37z8Uiv4tZHHHSxQIUx59DGQg7grYPC9Px4ecjoypysQAza5Z/gycynWa5eZwSefWPa/oKBpLtBDuNxrl70Tp1806a27mmXm77TMDcBMkJ7lFfvTZB8MgcOEhCby/UUVtnhgRdQph6KKPNkFWbHge6c7rg6RYRic9M3Gc5efThBdhWYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Yn8sFbhMzwRHTxpydQMzO+MQOTLK8LD8hovKws7k5u8=;
 b=oJ8rN7x7NcGt4Jzz8fB+EFrBh+TtbcVxqBxLMldrJv6GMe0+Ogx6S2w56lxELocCjO5dDuUN3iFZwwp7oIuPqYNgJj35trdYk0ZN2cP2vezQEPVFqfxxBKYQjRuEHFRdrOBZiGivpnDRkNNuxAB6tgRrCqvhHZ4LhmnBlhs9lFITdO/U1wBf3bzY1WlC4lZX3z4oCQvb/uvDHq++cM244gt5ALct2KcafUS0uXLvv9GOH9mDCl7cJ+aH2AzlKFJEcHTtiHHCm00I+135jtAlcXGn6QsIPlUzrRDq7YQEcN3XEvtpUsE63MHxaxCZZfYwcpY7DjY/TiRofWiVNKRI/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::5) by ZQ4PR01MB1154.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Fri, 4 Dec
 2026 13:53:56 +0000
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3]) by ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3%6]) with mapi id 15.21.0639.017; Fri, 4 Dec 2026
 13:53:56 +0000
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
Subject: [PATCH 1/3] dt-bindings: watchdog: starfive,jh7100-wdt: Remove jh8100
Date: Fri,  4 Dec 2026 13:53:34 +0000
Message-Id: <20261204135336.632-2-henry.qin@starfivetech.com>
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
X-MS-TrafficTypeDiagnostic: ZQ4PR01MB1282:EE_|ZQ4PR01MB1154:EE_
X-MS-Office365-Filtering-Correlation-Id: eb12037d-4c88-421d-a9bc-08df520e0a14
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|38350700014|261028144727099003|261102123227099003|56012099006|10067099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|261021123027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	G/KFwE7Y6lwMSZNImV0+jcFSWOqbBvb958njg5mj19o12Ab7IP1Kdj5YQnuz9klWNaVvljyHGbbYD0t0YsE3ZMHdDYMmeYgq/167Lz3wi4rQSvch3uRgP6LkPSB98UkY7BKJVopOJQQejjJZSMDnp06b+kfNc/b6nwnaBwUIzt63caHnjRGwzOqYd67HMvrCgNa7LczvKkheOOo4DofGMh9SkCsR8NNxcHgtgPEgUTzt+qp+MDWPwjTWFdhouADv7wZJpjXU/DMU685+TPvwNFLx2odq3MxhhjKHR7+YljL/t4FQqZj3lsPL96gkZcyt9sSqtv7IxFkgCvncmx0XT94btAPQ1mocfWjDtFkZM0QRt8pIeYJevUe9MxBR5owTZOFfmFfK2Jm4/pb+iJd1GxnMbkmPPpZz+wFR4UdPV+nCrDle6OnKALFlGt5C4QHj7TpmbMkP1V8TNtkt6iJDKuw7+1jITFbRdlLuMQptvkaA7USuDV9kNcP8EbuwYb6ZjbSSrhj4I2ZahQX2WGoTa8RaGYfqZM6Cvj3ud/Wwy82iOLQuutopNIh7Q9Kht8Gi
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(38350700014)(261028144727099003)(261102123227099003)(56012099006)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021123027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?N9ESgKk4v6hHH1stsOyPcLr8VmjFBDL2AH5jHSh8kHPpvgLkeyyIRLgeMAlE?=
 =?us-ascii?Q?1yMdqJ1GqE7vPHFDGw5/sODqcoZv/Y8PeZCnK9ZIlimZqc50Jq+1vOa/qVTO?=
 =?us-ascii?Q?Zug3oj1nRvmyRy3+cyaGmpysT9tSub3L8FJakabGVFWdWUvtkekl4dmNSn3y?=
 =?us-ascii?Q?2W4XIRJAxo6WzQHmrCuq7vokJF16LuJS83kEse6vuGEvpr580SBr4dnyBqiJ?=
 =?us-ascii?Q?pmy48VWrfzkMPfiJw1BrMxhqLSY4LE3duwgc9dIyJnsP7AAiwcX8oiX08RsL?=
 =?us-ascii?Q?yNgVpIVsFiFenb+5XTt6KLqUB51L0021EHR3EY34p901R07xqSFY9xmeq0EK?=
 =?us-ascii?Q?KmkC3g7H1/R3JKOXcdt65ZiA/nSw55MEzdGHVDIEvjTIfa5bAIjBlE5W13fK?=
 =?us-ascii?Q?lcFwRUUMmPh9BtA5VgRouYJ7QA7FbslEgjAUe11jgIyi78AAsW0Owk8v9Gh2?=
 =?us-ascii?Q?lAIplMoKBosiDXb8Y5l4aQKxTgIvDZQKtVkkE6hR1hScpGxYWexwWY2OmOzX?=
 =?us-ascii?Q?cQoccBEm773sF7YvjATSWiapBFx+7YgbFJd4TaYPyx7D18/FndvDseAIkzwV?=
 =?us-ascii?Q?PkZSrdt7Hh9RvHR4wqvaKUW6fZO42+h7jKzpkgnX0k7stYpWTTkwnXmTd7WU?=
 =?us-ascii?Q?yITQaou8P17qKLAjWRSTmsQd7nQuN/y4safSudQ44F6stC+Pguuu+4J0M3tR?=
 =?us-ascii?Q?xWSWtvQwLK1gev4Ko2NkVXlnuoQ5yG1/5mjKX3+g0H13hM6fAn0wFGSuzwXl?=
 =?us-ascii?Q?MuzjZbtm8qiJjfAbAYPA02s9AGrOo6g8KkRvKFlZbsJ7cdtjmgm+veFNXCCV?=
 =?us-ascii?Q?nqa6HJZDTxX7QcsVvs/YDn8SJ4OzY/uT+Q7eEJb1717SRLwrYGVDX/00tG3w?=
 =?us-ascii?Q?b0qMAKwF+Mohl+KNuzkOPq5/iu+mSISPgIFoHQVyo7JGx8Kpi062b0ksPYbg?=
 =?us-ascii?Q?D78EUsXCkbFHDi46Ph0cD1OALVjd9UOBYxsjGm++71WJUU554cwv2RBB2HH0?=
 =?us-ascii?Q?TjUH50nWrz4vSo+YZYxQZTjmZFnso3mccl2w86CJaaPdvGJOxQ2W/d+cioni?=
 =?us-ascii?Q?QWm8hnA9CERhvIhS0DYtIys9DuaFHivsMBmop2/MtjdlmTLo5MQzlg6iESLh?=
 =?us-ascii?Q?4dmmqEbUQvdyozeZfYmSId6ioDKVpQV0G2QRXIUSekfzPIUe2r3OUjsP5YbP?=
 =?us-ascii?Q?ulZiWasS1+0C2QIh3NhRSBdmKw4T/X6VGEgFHTA2tuRcY/3Kdc777zZj5WvA?=
 =?us-ascii?Q?nMGU78T8EVAEiPVN7hNupASbVlShK3ni/k2Rk77FqBUCEIGIxtS7MOVPvbb7?=
 =?us-ascii?Q?40KeTH8m7AM1qe1uAVFqYTDAXf4NJbGKULx/sA2Pp9O7lV55UwKhT0VLbJkn?=
 =?us-ascii?Q?XlL9AJ+5eTOlQXA+z5W6EtA2pqZVKXBOiAnC+fvZMKyGAMy8Hy1a/CJstDR3?=
 =?us-ascii?Q?dAsrAyQFIOszatz0LwYPy4mwdd5/Rw5f8/8e6bmU4XFTU43yeDxCC9eOLduI?=
 =?us-ascii?Q?QHKnTF+vaZs2vea9TrMEihrsJDUzqCY3TgehWZRjQJvvoAYQnGJK/zlWF4fw?=
 =?us-ascii?Q?yzAI4fx72AyOUFHoYnNrNm2S4Rs5hdKG1dQz9RnzRz+IX7S2LC3R6uotYBq6?=
 =?us-ascii?Q?RGxocAEhl9uPrCQRqvwygfH5zUU4moRBvwNC2rUs0mt0tcMuOGs08YzjqB+N?=
 =?us-ascii?Q?Hd5G31hupZq1B8AASde+okv4b/SZcE5Dufp5fK+/NnQ263q1DqbEMPcYe3RA?=
 =?us-ascii?Q?uwZDqHi0pLAYW2TR1fUMbbrcu2VVA38=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb12037d-4c88-421d-a9bc-08df520e0a14
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:53:56.3004
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0enzhSPZ4J8BsAYmBOdUJligEMSB2uZy0hRQZRBPSRfbQPwNnfC8w4W6oThqc31pBfZ0Q+v90kcPqQoi/GfJz3sj2WBvuR1+UYQ+tM1wHOk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1154

There is no JH8100 hardware available, no device tree uses
"starfive,jh8100-wdt" and the driver has no match entry for it.
Remove the compatible together with the single reset variant that was
only added for it.

Signed-off-by: Henry Qin <henry.qin@starfivetech.com>
---
 .../watchdog/starfive,jh7100-wdt.yaml         | 34 ++++---------------
 1 file changed, 6 insertions(+), 28 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/starfive,jh7100-wdt.yaml b/Documentation/devicetree/bindings/watchdog/starfive,jh7100-wdt.yaml
index e21f807b0b69..ff8d2fa8621e 100644
--- a/Documentation/devicetree/bindings/watchdog/starfive,jh7100-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/starfive,jh7100-wdt.yaml
@@ -21,14 +21,9 @@ description:
 
 properties:
   compatible:
-    oneOf:
-      - enum:
-          - starfive,jh7100-wdt
-          - starfive,jh7110-wdt
-      - items:
-          - enum:
-              - starfive,jh8100-wdt
-          - const: starfive,jh7110-wdt
+    enum:
+      - starfive,jh7100-wdt
+      - starfive,jh7110-wdt
 
   reg:
     maxItems: 1
@@ -47,8 +42,9 @@ properties:
       - const: core
 
   resets:
-    minItems: 1
-    maxItems: 2
+    items:
+      - description: APB reset
+      - description: Core reset
 
 required:
   - compatible
@@ -60,24 +56,6 @@ required:
 allOf:
   - $ref: watchdog.yaml#
 
-  - if:
-      properties:
-        compatible:
-          contains:
-            enum:
-              - starfive,jh8100-wdt
-    then:
-      properties:
-        resets:
-          items:
-            - description: Core reset
-    else:
-      properties:
-        resets:
-          items:
-            - description: APB reset
-            - description: Core reset
-
 unevaluatedProperties: false
 
 examples:
-- 
2.43.0

