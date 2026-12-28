Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798451481;
	b=g+MnmD9segKgrRWq4Z+DWp1apgSCtacmea0rP5FTS0OzWHxklOW0BAFMNfsMx0Iid4BW
	 xZlYCT9nAlgtrNObef8S5E7q5AfQfiVQ7f3CfOit7Z0w6uwxLDcX7ITCXv0QvApQKfTW+
	 D/LGmQMk2DbEMgwrjULMx/qlQ6QrwmXDxFiCOOA9xMIDsV4fQCvPbXpRb8wru4vZTP5RU
	 nbX6bImNvZRw6w2aXlYaEt4/zvZsts9bJ6sRisp0A4V5Hr1NeNGe6sBy+coTXVaNMukQq
	 FdpLnaASJcf5LRbdUQxFWfOv4pibaHG7Uj9TAvsEPs0tflsN/U4LQGik5kVT8gVnGdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451481;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=keNOIqhHYaGxp1fpBIziJFivpZ3etFtMaPwYDbq/800=;
	b=CqoWGEd4CuvWy5Hud48MzaM1Q5PiRpEPbffNUbpEtllwcIl34PUkf+EnICgbSnJYKQNx
	 FCTjgtNUZBmT7Mgdwb62hb45SjlXKR3fFR0UAg306o7Sbk4I46h5K1fALFYHO4jxcqrDs
	 pwMWb5YYStxyIwkO235Mk6m5AUkFmRRpaaUHIbujlbtJxE+GreQDV09eBARV3sup/hC7M
	 C2kPsS9+r2ko77pzBSVZY1zrGG9e7PFiRTl+ehq8ao/NDVLN9XnGduxcSdoQn5YHtqZP/
	 513UfrflJ7sf3dtF0KFs+dgiizseCdNm5AGD9tz+TTSNlgFZa5SyFyoFW0umur7Cy/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=jaWGboVe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.38
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010038.outbound.protection.outlook.com [52.101.69.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF53606A31F;
	Mon, 28 Dec 2026 09:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=jaWGboVe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KoO441HRPR41NRo6BkUOR1zeiVVDX3YRuvgMPIrUFBkl49+L2FY0y+G2ffFBcro9ocfWsakt2soKbw/ppBGUlfOLIfnNvSG54pGPrdzRe6DUnzmw99KAGo6sCX57Dug76WRyoJIgP17Mz6gzAHdUNUO/1xE6WybPqfSMWmcHCVZrTjti3x+UgfEKoKJ/oVHfrsBdH2BMGREpWKt5H25bUa9xzYEjaBO97b6QeR7WyyjzVagP0DB5FWkJVQxA6GfUM7iis5QKwkbddjHifUXx6OouZVbdfD/aVrZ0uFjpOzpqc7N5O6u/WbeKGuLaoKPqfvUFTAMmdBSClGvgK84lRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=keNOIqhHYaGxp1fpBIziJFivpZ3etFtMaPwYDbq/800=;
 b=C2L1lyG7t+iTBKE/6eqDLphDL4fmwGKulpKEYuDkye3V37pNTDkPgtgh98WT1BxAqiWCF3AsZR4O0cn7lCCuZCMPj7EKDmle1N6R++512oib+BnlcX2U3rY9uDyN/05pyaNUPyf8ji9/Ga5xr40OalM1iiX4D8XBqVx92d6/AZbmvRp+DOOKnAxgnLR0WgkDN+WxRHGXWlTYqvZ8fs90NeItbTyEF+4KKRaBxLS/lQp/MVBU2c2GiC/8viw86RVG15Q7SOmwnGSo9BZKCQgNVd0ngvxSNq0H0dcEV16CrrU5D4WESNFglRHgf/z2hScV7aO68KWXbWLmT7928DcIMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=keNOIqhHYaGxp1fpBIziJFivpZ3etFtMaPwYDbq/800=;
 b=jaWGboVeryiBpY7jhHvUmywE3302XBHlGtMAOI4h++goDtsgBFLsUGynfHIkwGZQO3TL1nl9OmJTtKE6IQpLMnq6VOgIl37ZQiHk23ENjHEiRbeZHLQmrIcxWQVwI/ALmooeTHhfmxAWzXKs0MrrmeV5lTk9ZLFjTZIJEXw2M7I=
Received: from AS4P250CA0004.EURP250.PROD.OUTLOOK.COM (2603:10a6:20b:5df::12)
 by AMBPR02MB11908.eurprd02.prod.outlook.com (2603:10a6:20b:763::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:51:13 +0000
Received: from AM2PEPF00070CF9.eurprd02.prod.outlook.com
 (2603:10a6:20b:5df:cafe::5a) by AS4P250CA0004.outlook.office365.com
 (2603:10a6:20b:5df::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:51:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 AM2PEPF00070CF9.mail.protection.outlook.com (10.167.242.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:51:13 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Mon, 28 Dec
 2026 10:51:13 +0100
Received: from se-mail11w.axis.com (10.20.40.11) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Mon, 28 Dec
 2026 10:51:13 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 10:51:13 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 131912D97;
	Mon, 28 Dec 2026 10:51:13 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 06937305C427; Mon, 28 Dec 2026 10:51:13 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Date: Mon, 28 Dec 2026 10:51:02 +0100
Subject: [PATCH internal-v2 2/3] dt-bindings: samsung: exynos-pmu: Add
 compatible for ARTPEC-8 SoC
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261228-artpec8-wdt-update-v1-2-35cb63fb00dd@axis.com>
References: <20261228-artpec8-wdt-update-v1-0-35cb63fb00dd@axis.com>
In-Reply-To: <20261228-artpec8-wdt-update-v1-0-35cb63fb00dd@axis.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
	<linux@roeck-us.net>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Peter Griffin
	<peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, "Jesper
 Nilsson" <jesper.nilsson@axis.com>, Lars Persson <lars.persson@axis.com>
CC: Krzysztof Kozlowski <krzk@kernel.org>, <linux-watchdog@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-samsung-soc@vger.kernel.org>, <linux-arm-kernel@axis.com>, "Kanak
 Shilledar" <kanak.shilledar@axis.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=863;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=Gou210qitXYb9rA2rnEx5n9Q4KZ8riGv+HeHKfl+p8s=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2MuTe6y9nbq+iu0ttcvHWslVRS3OWVH3/cclk5Z3ov
 MmXg39FdUxkYRDjYrAUU2Q5Z7Q9en/yP9050k6XYOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MApnp5PyPDI/H66fz+K8Jqhe3aGGsPXZ9x9WuhR/O0ljixL/mF/Ge7GP4Z9kw1u7b
 6W8re+D0tQTyrFvw4/L13SmaE5sO394p5mXcxAAA=
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF9:EE_|AMBPR02MB11908:EE_
X-MS-Office365-Filtering-Correlation-Id: f42c5808-bb66-4463-1a8f-08df64c81c2d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|7416014|261223233116899003|18002099003|22082099003|261026121527099003|10067099003|261021121427099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	NEOlWcNF39F+BmdW8fh+mu4HFnqQdaINUPnoxmNBT4THO5z0j0oKD1RYYewBfP2zine2af15fI19eE51pZ/sRcxhEWTgAXOJV9+hMASqkuJCd780oZZGZXCmlOOWVnEirboxQqLavnZ1tCMsK+yAzc5iCQjaus5b76eEpJDuYauT6BVUwmuUp5uFN27TEplL0LsdoB9y/+KKUO514EzITk0OZGsznYBuSyvsRmFDXZ/BahzFlpvK3EAJbySia+hlLl3y97DMiFFNP6wwK9IOZES+JBnYF8HJbkrjQVT47SnW0QwA9yXBLZ/aeQt3cSaRlE/9V2F6FcjAhMGAjjw+grCu1zTMtFC7OAAi0NKN9Vty0Rt6xTi6SZ8F2I63l4kXC2EaIXmrw5A00ycY6l1Co0+9u9umAckkHYJ/laaV3SH5FFgrp5lRDPKeZI0z1Y95pLqqretMZmxrX6BNjL1MdFM7xiqiZ5I1r4bc9pUVaOCvAIQg7LlFMBFZCeHHXk2ntPHU5TTB+CIwjx1sFPM3rs8F4nJQsgWKlbeVikyema+z/JVHTq8gt4Tj1Jni60PAufy2uTPRWmErOnQstSC8KsdKFjIYVvvmP01x7j44dzWzBdvXURJFSNvhUuHzWWIWIzcabGbhptD173oevw1F5ze5a9IT7OnwA8N3QC2XPsr+9shUhc0YP+EENVGH5iWZkxAjLVstxnWpA6gWXMYznQ==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qi99I511UWIwXi6Iq/3QiAItpcQonMmD+qck3J2iUs59akRIf4m4OTWY9xOBkIILtaT6FM0Kbycn0JQPSMWPYKaOXrA4gg+9JQ6TFQU9ZdeL4bUByPBeMzdU2FwLzPda1HLDwHoLX+7F3X9yr86Z9Fg5s6S3gWf0ApBuZpMBmEzchvSzUzATG16XFASOnw7B1mmYxi5VSmOCdxkbTUJdYCRk+5WzxtKcz4hdo6zWiuc3Ck8VDIMULOGKcAb6zxBPDsLECHWuqCU5tiAVaIV++MRcSTdNlNY3KeMnaYRItHJG2JLUb8SBRxRNwcC2fqm4tQ7Gvez9+ntYBj8FNPrPHu8i0qz+95vXurXv8M+L9bD0vEfkhj1FC3DmZjKPBgEMWmqUF4EOp2iN6Fo4/6dj7Tl1VbzmZ+u4k8LVzBZqsoZVSZhWpyYJktuHbXMieXLU
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:51:13.8489
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f42c5808-bb66-4463-1a8f-08df64c81c2d
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR02MB11908

Add Axis ARTPEC-8 PMU compatible to the bindings documentation. It
reuses the samsung,exynos7-pmu design.

Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
---
 Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b36..4f97cc3810eef 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -31,6 +31,7 @@ properties:
           - const: syscon
       - items:
           - enum:
+              - axis,artpec8-pmu
               - axis,artpec9-pmu
               - samsung,exynos2200-pmu
               - samsung,exynos7870-pmu

-- 
2.43.0

