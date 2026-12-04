Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392449;
	b=QICqMA6+yWQu5n5lrTWJf49TWMK21x2DrIBN7K/EYoLD4ApsCL3WyUbBxQytLMajlx8J
	 MfWZ1essjKtzYU1ucWiIUePUUXcYBIftHkbS0UTtAsecky0OrMiRSnU9lQe5oGPAITMUx
	 rJ3OsYLY6ap+jQG6Gu8aX/rpXVc1qz/N39tTQoldsjuKwZOp8LIdzzdt+BNrs9kBdTg5O
	 CAcYOFZLJmelzGzFqWF8gQJmLR55SVcsySgbOSdaNghnoFl1T9ucmaD7En/LGcnWybtL/
	 MKh5sao06ffYIQva7KGf38GGC6UlpbxpAzOinXf3xK8Zru4WHMgw5ZoatDIoSgiB19Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392449;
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
	bh=nAxjb9A/19krcOG5YWgtyKjl1r1LwLjAAajwyJN+OYo=;
	b=TEDBqbq+quoYiHaAeF5bdumjXWzE6gPD+To+PzyK6LuYW0HRU/iXZo4m6VgxYuiPUco9
	 w1CTrmiogcHrlxVg9P6sC08vrY24S5YPrZWYV+eI6eS8kMBk9skdodzF+/HSUUiCfDAMr
	 qCWLF7QAELbu7fab0WzXGVXNGa0+c5wA81/CsZ685P5R4ys0qHbybCo4737VuUdq8tz4S
	 q9sUKmPqOdBAKTMKiNcTgZjbRlRLkCmKCTMYOG5IiDdth7XRJjBnSCFLUeX8/oUpHFewN
	 627vosMxt+uSIFM8D/XA5HETiN/d/C0YLsu8AaTT26Zxk/bYx0hL3hHfzjLXiPWc97A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.123
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2123.outbound.protection.partner.outlook.cn [139.219.146.123])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242B6606A32D;
	Fri,  4 Dec 2026 13:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=BBmirAWZoD8CCIRwu1EscJm8ydjcUzMiIxsxrWMDpH6EwFI1TANuTZFrqsi/UOcSL9K+Z7d0QwTAZRVrRkdg+0ZZhNynMXThSr77BuZKXEVHfb0vW0flLYsF73gi5yddOlA06GOd5Vhwn7DxA1i7m89ma80i0KUUSWkGkWGBFmpY6ZjB64Bn6Jpkq/BTpksytZNTMQV8P8ojr9N44+o0b/TjWZ+9MGaSN7r1lE5p/kJrDJOhm2utcnlpXgypNT4eeinx3Nkxh6a6WnFouCCOtGqaRi64BMy63Ul1aBkoL5ByNxpQFCp5RCmjgwd5AXM217wR06gW5f4xH3CAYH1AOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nAxjb9A/19krcOG5YWgtyKjl1r1LwLjAAajwyJN+OYo=;
 b=Yt6wto//3TI22uNDjI/Nf2axf345llEeTvQGQYLlzStAbrDTYPH0icouF/NbB0Di5QVfasYgfM5vVrZL5atKZ4eMIUx7UrvjyP/PSPgDtNnUorV3yFbWRlpFdGvr49uzVSDeiioXHAf0QqlJDSo1cxNTq9eiw3TQdGnWkCEXJCzInomMCRR7DcyZPwn8Ieudj/VnEAu+jcy6YuuRxmYZDF0x372/8cAXwQP9ozoh8GQwXaHf/In9omShmG4fqi36bwtlivUH/KsuJqy69exdDBJu8E3PaD4VkvKMaxkGDmQm4jDc4a2kOR7xtQqfE6OPfPOQpvk35bxwjYm6nGWxVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:17::5) by ZQ4PR01MB1265.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:16::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Fri, 4 Dec
 2026 13:53:57 +0000
Received: from ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3]) by ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
 ([fe80::6bb4:b4cb:348:9af3%6]) with mapi id 15.21.0639.017; Fri, 4 Dec 2026
 13:53:57 +0000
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
Subject: [PATCH 2/3] dt-bindings: watchdog: starfive,jh7100-wdt: Add jhb100 support
Date: Fri,  4 Dec 2026 13:53:35 +0000
Message-Id: <20261204135336.632-3-henry.qin@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 8dbb8afc-28e4-461a-ec96-08df520e0aa0
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|38350700014|56012099006|10067099003|261022105027099003|261026121527099003|261021123027099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|22082099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	IV/hWudTFf73M5y+KHn7OgA8rdPB66nIot7k5JJY1Fpox5D1Oz5pkgCqsy46muVqFrBvotSKTy4347Oq/nzhnXyGN+gIT6fh9ytrU+MEmA+QN/kauumykR8bWWsarPMLvSPXWnI34L3tCO7djw3yd/RDU1kGh50hV0Pwquk7R84+ziCdR5Wog3JbL437QNvTrEznXOV2YywRqTinDsEQbdRYOmmvsU2zd2oBzVtQax1fRGvR7VhtRiPz4uM4LbkmtXBxXMxb5w0D9S5tJdvitYraiuUy6JiszUjJSms/zHjs51FQ8qaD/2HSigHU2iHobFiiKn3Rn3BPPluuN8L+OVl55xzHAMXlt7/TpayMGgGwj0Wwx96ia0aSGBzUu841TH38PY9k5vmXzwSFhT876QPA6y+2OXEIfrPmk2l+H3Ovriyp6BY+/w5c5FZ697Wvu23fFRFnG34bm5Iv2gz37AfSExFwVWKQ26lHyyJL3YAp3cF6bMewHCpa51AtHtMFarbAgNIQVB7+a3uo3t9S3sY+KRD1XIXXf0QkEb3x5Np1Kp7WuKaEc5mnAhYI1CNV
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(38350700014)(56012099006)(10067099003)(261022105027099003)(261026121527099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?30GHMOhiQBfL40tv3AT8FYehuJcTF5k7DyRHAuBzMLgi1+G0RCrT0mUYte7F?=
 =?us-ascii?Q?eVtvGIB/Otkw8xlnCl2bVZ2qgfXeRDNZtKcjS9W8OyKUwxzT5QRKeTvXuvpJ?=
 =?us-ascii?Q?g5G3hxCFHMp+e4Geg0I4YsxDS+GuD6xB3a18XBt5kDRkMpgfQaYl9u8DwRYY?=
 =?us-ascii?Q?zWkqSnVZIvi1frPWcSJqvgrpEh+ZDUC6KKeEAdA/J8lDkHIL07QjdsKd+GOr?=
 =?us-ascii?Q?TCOo0Fv/iOrIVwnW2X11QHxNXbNUdvuquRnqLjLjRDcXkcu+mQwoKbgRNZFF?=
 =?us-ascii?Q?8YUoH8xr0WfMswurL3JUrn7+YbTEBjmeEJ+l/YY9v5veUQ0cZwYt+YPWQkvC?=
 =?us-ascii?Q?tnPLJGKZ5XgKOI+6/LpA9eozDNchF7KGtYvUGIz60YoF8xyV0BCu6aQ3hBv1?=
 =?us-ascii?Q?kYsbK7QDOsfy3Q/e5ANeX4ZIUitbzVUGFXrpAK7e0b1WBQv2nzOCs5p1TV41?=
 =?us-ascii?Q?MGvVHticTrXTtgxkAmKpWJE7JOIY8LNOyu2RopQwuZEPw4Z6uMprpkIBe9Ai?=
 =?us-ascii?Q?fbN47FZHxzuc9pOVrSWyWLIGbs8wApcicv4zPYyvtZ/DPYITWYKOwDSpA7JK?=
 =?us-ascii?Q?J3vEyhg5akvNJc+OlGYJaWbz7lMVHyJOHtrNX/gVJ0gWYHwOCxquS2c2FJn5?=
 =?us-ascii?Q?IonI75ps6WsgHXXt3IyR0kUg9jepa8X58MO+qezzx/5aOI6YS46+lpIxy5lO?=
 =?us-ascii?Q?7gFy8EllEziPSeIiIHcQDt1RhqF3PEMjVhVFmPl+gwUeHhIH+esZ8giyNs93?=
 =?us-ascii?Q?6T30KmDSblPRxTr3PefD2ZCQSKR7aDRyl8RGm2v6TFOcyavaZhdToDBYwNm8?=
 =?us-ascii?Q?AT/jCmlu5tsVFIOZNETOJ/APXcn+DUU9e2GMwQAjeUbTofHIR+ReDi2fCxHk?=
 =?us-ascii?Q?Nh0M2Hz2jN4dR2AIhawOOmAF54wQdIYPriQwosnalggVfFoNCbwpKWxRtK7+?=
 =?us-ascii?Q?MNU8zdUVV0DEn/f6KTeHGDDIHARV2PE3pLlydAUwurxB1FTw7bRt1zA5Ynj/?=
 =?us-ascii?Q?YP/ovRN45Dr3iw33gOVvOgNsd3OjMhkncVEI40IpLsuq+y5qRReQ19+DTN/5?=
 =?us-ascii?Q?JnfManoD2wK9ObBpm35t+Mt1pC4F090rPs973oo5EHDuNd/3ud0MpvqkTyJh?=
 =?us-ascii?Q?YascSMRjXHWZSTN25EWnnpD0+L5NrcQhTZPZANFPi1Vqvh0OPdRLHuVGujB9?=
 =?us-ascii?Q?+EZLjGDQCJ4bUGcMjv24+FSuho5xBdDSuVyx4/4nodpqeJsiifVMgFoWPq2m?=
 =?us-ascii?Q?oRuGnNVT1gKLGI2Mb7bvYcVh0zz10O0WuEBBxNhlN2OF3DV6fFvNL+2PPoKk?=
 =?us-ascii?Q?tDuGA8ugLq1sOHLAvEYIAViUYO3rafvqmn6RsVJJQmchXlC7Xb+FBoHRmcP3?=
 =?us-ascii?Q?LmSl61KIgsOpxi4hW2UVqeUz99dhYKjkwlmt9MaKAy143P8d8/Ovn8Un/Q4S?=
 =?us-ascii?Q?13MXd4I0pCjFYsaeRzt5gwuXCVp8OxKmQUVfbficLfFa6n9XWYQq2+es3UKt?=
 =?us-ascii?Q?Y/2YZP/ssL1YbAdYnAEfriybirOcL3OrVKr/5R2l+rFmmZwphTYkWL4udwy6?=
 =?us-ascii?Q?hHAObQPxkWdZqBP2OQagmYj8tEzgBi+x/EYFvvlYfXiqY8OS+YzEuj1nRGxK?=
 =?us-ascii?Q?h4WN0zCJThABllGs/Q+KpHFrN7F80Hmb8MKTOnMhm095yMlYwhdzmBnbz733?=
 =?us-ascii?Q?22iu+l3Tt5Ez3EyQfaW1M79+xg4hdOfgm6VKksOP6zf4/5VZPem3gCSYW3Vq?=
 =?us-ascii?Q?iNh+Sshk3Bx2B40lpxJuK8lC9x38vYg=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dbb8afc-28e4-461a-ec96-08df520e0aa0
X-MS-Exchange-CrossTenant-AuthSource: ZQ4PR01MB1282.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:53:57.2567
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Lbst7RG4k5XwPIdl/SI73UcTXS3l7QJhUrSfX/brEekHVHnqmprnT1e+uAB9KkWkU1EowZivs6z8L+ZzAe1KyWWSJ9cx72n4sLVgmUHfncg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ4PR01MB1265

Add the compatible for the watchdog in the StarFive JHB100 SoC. It has
an APB and a core clock like the other variants, but only a single core
reset.

The register layout differs from JH7110, so it does not use
starfive,jh7110-wdt as fallback.

Signed-off-by: Henry Qin <henry.qin@starfivetech.com>
---
 .../watchdog/starfive,jh7100-wdt.yaml         | 25 ++++++++++++++++---
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/starfive,jh7100-wdt.yaml b/Documentation/devicetree/bindings/watchdog/starfive,jh7100-wdt.yaml
index ff8d2fa8621e..996218fea802 100644
--- a/Documentation/devicetree/bindings/watchdog/starfive,jh7100-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/starfive,jh7100-wdt.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/watchdog/starfive,jh7100-wdt.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: StarFive Watchdog for JH7100 and JH7110 SoC
+title: StarFive Watchdog for JH7100, JH7110 and JHB100 SoC
 
 maintainers:
   - Xingyu Wu <xingyu.wu@starfivetech.com>
@@ -24,6 +24,7 @@ properties:
     enum:
       - starfive,jh7100-wdt
       - starfive,jh7110-wdt
+      - starfive,jhb100-wdt
 
   reg:
     maxItems: 1
@@ -42,9 +43,8 @@ properties:
       - const: core
 
   resets:
-    items:
-      - description: APB reset
-      - description: Core reset
+    minItems: 1
+    maxItems: 2
 
 required:
   - compatible
@@ -56,6 +56,23 @@ required:
 allOf:
   - $ref: watchdog.yaml#
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: starfive,jhb100-wdt
+    then:
+      properties:
+        resets:
+          items:
+            - description: Core reset
+    else:
+      properties:
+        resets:
+          items:
+            - description: APB reset
+            - description: Core reset
+
 unevaluatedProperties: false
 
 examples:
-- 
2.43.0

