Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798454200;
	b=eO8TyYsnpvqGPqEYSgogkEB8lSbeqlx55P2MkBGgdGLWcBbvh+lH6r+E6A/JZ0clJhRQ
	 LpkqsHK1V1RkMjanUN7wlQfWS6XevPEhcMlppmcCGGUjmDZypMJQbXnVudNxuE3zcKg8t
	 0Xdc6lZzW+EyshYDLi4UPsm5oKHiAEs7CS8eguabEkOSyUzaY4GaCRS1afiYADtiZ5DI2
	 Qfy/34yGLB9AveUGR9fNbRPog4h+eLIKe5NhFMcIWGll4LWqh/fuhRQsM+XT/46xIHUu8
	 AKBLCud8aK1jaUeBco6lBHeDgL9/6oJ4Dw0vV8l02YMgyfxWnkeNE1NupfH9kd23D5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454200;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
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
	b=tXqnzcufbILugBP15IAgp0gnAxCJYK3UzMJhjr0ertB1Cm521tfrlQd2uRWC06whJlel
	 2V6kjYPz8ZzNCZp+dcDZ0kFanIlotdY6b+N1FIQ2Olv5WN4sncu6C8beEx/WJOA/tllrb
	 4ONpAPIFHubT8MrenJDUOO+8tJ2eADygON1tqq5RpvlTdPXcTabrqcKcuCDuhAPR5VWJz
	 40IvhvEN6LuzNKRx+1g25Z4Ref3iB0MnMmncTTMmSQ/oM26sYE2f7uJbEeCUQl09LAg0/
	 UqsMTQrO2xvZ6tgg/3YWU7WLiv+xsgo4GH86FB5lEfTNt+5zqVS6z0h7k90UR9LJx/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b="hJedvl//";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.58
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013058.outbound.protection.outlook.com [52.101.72.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173C9606A31F;
	Mon, 28 Dec 2026 10:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 173C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=hJedvl//
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=urYZIsZvJoAP9tzu3N+jPW2pJL2GEwlkJHVyTy2E4z3nd+4drlY/leGY90NcrQENcPmpS/KEYgubWSmZmem3TXiCfNKrtQtKVe98fAYjpcfe3FiPVxDBsEF7MBB7fUJlCRVuDskpakFSq5Xbmgb2ii7k7vVPQlFMj+u0i/5ed1oY/C24DpxVfRk7xf/K+qeGuyphvxY+bIsGyTo6GTaVTHq+MG0XT4/HT0a6dNS62jK1gzPi+c2y2440ukGC9WFUTqvIjfVx5khiZUjedBzbrDk2SvoTnQpStfCb+YsVRgc52cGX5kXH5000u3eXu5rHY7OKaAVzlpda8Ak7ADdL7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=keNOIqhHYaGxp1fpBIziJFivpZ3etFtMaPwYDbq/800=;
 b=HG2YXZWr6ogErbRBX2t0AnFQm4FMM6vQXl/mKxUzRnbn095XSLDGXL5c0wVXL13ODXh/1G9HUgjYtbMSSaXRodcHRiIW34jlnf80B7m45Bzu2IrFHijQdPZLUKrAgTkMpJpTIxSRFQYz1Z1WPYhE8PT/kS94hqd1NkJ6TJvNpBNI5PwQHW67h26U9X1gatjTleByfshxartj2fc8Yu0Fg9bNWj09KH9YLy/CxP3/faDfUAkcuIgqd8V2yNQQ9BM2r9zqvMQ5XAyWz6w0bhPsILHE0IbsPG2Dkd7yPaDiAoi0AtZcVatErLgKJuBte9rsQ7ITiPxqyAHywgqE4NY/aA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=keNOIqhHYaGxp1fpBIziJFivpZ3etFtMaPwYDbq/800=;
 b=hJedvl//oga2VQcAlAnIVQgdVfqcfgbj4BtgPhQ+jHONzQLcseFquU2B7ld5X/63EVqdLO25fUeq6nZIlgls9QesgwMpbw9G3EPvd/EqK/wbQFD3fTJbJJm5mbatiTGdtw07TUW17PoaMU4XGCs70im3c8niazp+hxDeGAM0W5w=
Received: from VI0P190CA0006.EURP190.PROD.OUTLOOK.COM (2603:10a6:800:29c::14)
 by AS8PR02MB6632.eurprd02.prod.outlook.com (2603:10a6:20b:254::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:36:36 +0000
Received: from MI3PEPF0000847F.eurprd02.prod.outlook.com
 (2603:10a6:800:29c:cafe::26) by VI0P190CA0006.outlook.office365.com
 (2603:10a6:800:29c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:36:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF0000847F.mail.protection.outlook.com (10.167.240.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:36:36 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 11:36:35 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 11:36:35 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 303864013;
	Mon, 28 Dec 2026 11:36:35 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 1F98F305C427; Mon, 28 Dec 2026 11:36:35 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Date: Mon, 28 Dec 2026 11:35:56 +0100
Subject: [PATCH v2 2/3] dt-bindings: samsung: exynos-pmu: Add compatible
 for ARTPEC-8 SoC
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
Message-ID: <20261228-artpec8-wdt-update-v2-2-d3f7a5e7e43f@axis.com>
References: <20261228-artpec8-wdt-update-v2-0-d3f7a5e7e43f@axis.com>
In-Reply-To: <20261228-artpec8-wdt-update-v2-0-d3f7a5e7e43f@axis.com>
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
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2sl4p5y3ns7+uZfPlnxb/7T92bxH7KHc7LD5ghrFNZ
 7jUNO0PHRNZGMS4GCzFFFnOGW2P3p/8T3eOtNMlmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMWLg4hSAqQ66wvDPaGHEBSuGzrX8HUmXy09va01NTy5stjg1tf2Un9468WmpjAxdGumHpWP
 b1M2UVzH2F6lmmn6rYpNKrg9bkCdwNkFnKQMA
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000847F:EE_|AS8PR02MB6632:EE_
X-MS-Office365-Filtering-Correlation-Id: 84fe9c3e-8ad2-4f2b-0bc9-08df64ce730f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|30052699003|376014|7416014|261223233116899003|82310400026|23010399003|1800799024|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	mXhx0w5MN/GCs22VhLSa62xePENxf61yIUaY4GnK862BVcckFMfHyuCyoJJgCrqFBtTl3E07sp9bx2vCAiY9kr5fjdP2hWJmoEGSUpEGuNKY/p4yyZ6FyFxh6EjQMfBIV4yOTdiQcbmEfGE52EtiRx9R8PHrVJgdgR068U8n20uOikh85uwoJ6NfJK8aIQeFurYS2Ik/DUN+ijJ7oHD4OxfZeF+YcqViY+isjuhttntFQBTaj7zNXRp6SpUCIbjgvFGo63bxW6xRRlr8qzXIpTovkio5KZJwGpVdWZidbyf0pTostfU54wzjzPtck5FDIBf1r3I+QrgGW0XAF6I/ODX9SN3fd1ynAdCzN6kFDSu347TF6eYBvh9Ke9fPUzYm+qjIDq4xypI2rq0sjczKSN/H/wXmFw5JyrCbJISgYQt1Hodq9bwMAtASbaGDu/r64hF9R56hf/3Nx/L2mghDQXO7wU1k6hvUMkzqWhPa/y0hrosbcbqM4iyyn27O+wGxqixiqji5qm7ANsDNCfddzvKwPJ+jVNGfqEQH7yCQz/ss+fM1iSDh3vN2PSwPc63K83rJm9VcpE8xTaIApTK0oi9Bq1JE89zvpL/zrI0OF0MkxDz/Gn5a7d6+BF7vKXyAwFGe2+UnJ+iKIlN2GEOS1IDlEyQUZYKz9Snn7gWiukuld+wSQd0i3prNsRWUm0HQI58BLXR9t1l32NJd4b4TWw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(30052699003)(376014)(7416014)(261223233116899003)(82310400026)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pe5uL6XcxphLSuHkHGdeIRVGkXX3nH0vmpZ3DWRtDbnC/0ahDhQ3UvxRE5ZoQHokD0yjoxg0IxMX1yREMqCw43LnyKuEey26AVnHab0g5YyxlEnoxuAXI76OCTUGaGdx6Zu6TQvNLMl4stcuDfMjvoaJs0Mh1pvlibi8a51Hw9YJUc/QQBRvg0FUxs8NaORy54qgFeBk44ms3Joic8sUBjbbWPgFA81IMuPDCz3t3HYOneZcKXCBsRO4YPgBDHihtyZlLypULo4qyPy/7A2Dj94Ids2wedeVKNQsFsJ0wyXFR0XTuBmGohI0gOSZB0PquIHH7KVgJY1JwRGxEbXjyRa/8mgO2LemU3xMuz9/XcUARjLXsvIeeW5pddfnZequrm69AUV64epU4klOrCV7EysanVR4GPF9hNR32JH+EepOCsJzDCYNipfVtcsowTqC
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:36:36.5693
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 84fe9c3e-8ad2-4f2b-0bc9-08df64ce730f
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000847F.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB6632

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

