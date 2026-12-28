Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798454202;
	b=2HijcsY9Wk6gIxTKs2Fu/vy2RwHFJwF6fPoE/2Hm8EvFf/KclcdnivPnAkQ2y2yFsNts
	 QDXLwkeSMjJIr3GXNiZMnHMQxhh5ksB3FK1m362mVFYaIuoW4gFQsl6v3yN0Pjp0Wmy2r
	 x84YJ1SpMk/eLfHYgFMKjn+0YWlVcbvV1fbG92QdfmpLi8mLf1uzbIoPyoYEwqO58HP5N
	 5uEfxVvwL1Bvcr/6iocrPOPpV6l+pRK6Qtt/3Pm88tcLg7a9WlMJjL4hLg2VslCGPSyVN
	 YRoE54pu/cyNHa/m0pFIM9QjB9V4ieMwCUFI8Zqr+pjLFmElcqPiIRCebSLXp4GcJ3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454202;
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
	bh=vsaHDIY3P7GsxytpgAQQKg6fTvzIH9x3+xIi1ERqph8=;
	b=TKZUlmEBz9JKWEeXJKAuPase36KYydsnkFRj9nY2H3JlXcJ8KaXpCA6CVJTFT8mtEDa5
	 AQddJG8wT+lrRgUHGj7O/j4AWUn1OdnyMaSR8+DWbPzyLWWwUkuHTr7EcmEHpTUbBnOHj
	 4AY+4JHkzrL4rcQkhmwrQw1VTvCF7Ag9a+KhM4IZBIXlqABQ0mM1JfHZQa7qRX4LYhv+S
	 dAqDO4oWjVMr+qnc+afmeONoWdqEXo4UDboGgA3fIIXeN9y/m/0Esqe1g77Wf2vt93jH+
	 X6/XjM6PhPHJmyNRMIg7j1Tkxt1kC+yLxS7RUcQG+3S0fEeX1hvDHBw+Deiwuyt4XvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=SQEfDDZk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.36
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013036.outbound.protection.outlook.com [40.107.159.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C210560A260F;
	Mon, 28 Dec 2026 10:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C210560A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=SQEfDDZk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VT/xKnRUVHtYYjKghmmc4+9OijGTefy3gNq48QOKfSZAW5M+SSbEW37W0qGDjTS0h2LKleSPWAEyRqEogAfYXyaB8NZosvFAwXOUjndW6gfEuegDDxyb8UXRbQuI80QgPTdJE+y/fBZ4woFwUGfCqRei7Xlo3AXayNhnK2bMQZ3tTWvrW2tmMZndfRjotqTp9vaxRzEeRMdwlqq7PLNBo0SK+s26FKdy/k50tLWCcaWNjuJHiBDaQpQH2aALdPaK7uFxFQ4qVdwx8dSpNMqAi6Rah/hwxJYo07bWxoAbSdxN1TYHrHdXn4m7SV/8JvmnZMKJQSKWdE9s0Q+52BaQGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vsaHDIY3P7GsxytpgAQQKg6fTvzIH9x3+xIi1ERqph8=;
 b=NX8J5t7OzMkYtwi/d9s6mJPqjbQy/UlAT2T56yXKUXosjoj+3DjXkq4uc/fvulIHOqitje0VE1tCMSaH24c2JGOf7KWliSvo3w2/REX201Lkd9679EpDLP0m+mkWUWQypxLdiMnc8Vqv0U4EqTiQr0B2v+7Dj1w7eSEWPTIcDMh8pgdIPunv59h/Ccy8pdBG7KRkFcKvQWoGmeLyXucwwAWFgvxgGdmZCtBLzBQsp6Q7ggd+lk86fnRoNM9MIdaIJYNy3gaRWM3AQ3Acge4NgaeoAvXC878EkMJyIdLQ9E+ORINvMFHFo1JP8i3KnN3oRR40LxIOvKny4lA+8Wj+tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vsaHDIY3P7GsxytpgAQQKg6fTvzIH9x3+xIi1ERqph8=;
 b=SQEfDDZkUBIY0OyAuIvcBWjvIzwA8jxdmwghOUyI7Ame6thD2id8wwjZRLJCFdZGL9D0y34mQl3v0N7dYfHRYalS67DOxgomBidM/MeBzhqLvwP2JiyCMkecOSjND/E08U9I3kLS4nBeZenQYPTBJpaecJS36zewMZjBR7UCYlI=
Received: from VI0P190CA0014.EURP190.PROD.OUTLOOK.COM (2603:10a6:800:29c::20)
 by DU5PR02MB10777.eurprd02.prod.outlook.com (2603:10a6:10:529::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 10:36:38 +0000
Received: from MI3PEPF0000847F.eurprd02.prod.outlook.com
 (2603:10a6:800:29c:cafe::46) by VI0P190CA0014.outlook.office365.com
 (2603:10a6:800:29c::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:36:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF0000847F.mail.protection.outlook.com (10.167.240.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:36:37 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Mon, 28 Dec
 2026 11:36:35 +0100
Received: from se-mail11w.axis.com (10.20.40.11) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Mon, 28 Dec
 2026 11:36:35 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 11:36:35 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 2AD262DAE;
	Mon, 28 Dec 2026 11:36:35 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 1E9E7305C425; Mon, 28 Dec 2026 11:36:35 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Date: Mon, 28 Dec 2026 11:35:55 +0100
Subject: [PATCH v2 1/3] dt-bindings: watchdog: samsung-wdt: Add compatible
 for ARTPEC-8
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
Message-ID: <20261228-artpec8-wdt-update-v2-1-d3f7a5e7e43f@axis.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=905;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=FS3xxLtvp1JSeYG8zPA0JlNL69cr8BYWUsO+nUkiaPg=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2sl427W5rbOmpZ6pSdZfnR11bde/1togHr/a4CRl9Y
 +M7nr0ks2MiC4MYF4OlmCLLOaPt0fuT/+nOkXa6BDOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkYMXJwCMNWzfRj+WXKej2y4uMzhXLWb28NCn/Wb7qQ/zjVuOVlg5Mxgk2y0l5Fh6/u73hu
 qPpw4f8yk3OuxleiFhy1PZj3sXXBwxv1fP6XrmAA=
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000847F:EE_|DU5PR02MB10777:EE_
X-MS-Office365-Filtering-Correlation-Id: 8274bf1b-5337-481d-6566-08df64ce73bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|261223233116899003|82310400026|23010399003|1800799024|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	p4K51+qds34pEGVvmIs3NUQJ1FDC5NLjG7FHB0tFOhhOlwN11Wm0YF/Xa8H6KzCiU/SI0P5VORF4TNCXDh5Tfh/GUi22mscMOeJCSEBbLMKvON4+U6Wk/0p1BuvUDX/phxMoFeJx0Ct+C4noJ9Yme8sNNsgedH/F34d5TohFD7Q/M9XFZv1dGyQkh44obRIdfIkWuMQ37XX7qrzZoXr1tpJPylzzmdim77w5Cp3I54qWW+8tp1GMUJb3PqV5hg9qfjIR6agWW3jLBRyj3Xa+BLDjWZGTEiUlHjmHNwvmBkcj9k/Aczt606m9rYu/mkmsNHk3fRODetsQzYP+H8ur45iKHAq5pmNOUH/ae/5w4LESYK4lfFaJjC9mQPW6Db8NwCDiosPvdommYrf/rvUMFLwxVHDkDceLt1yTKy403/hvC+pTcOTd3lrL5mT20p9geZljyNquX1vYWbadE2VdVBHtJ/DocHMPONHV+lUsOdnbonqMAdv7vjmn6b+jANC3IOMkq272ZZdeTppdoUWGf3wbHPMbZreRWeHYlrSlH9lQdVpZq/hX6DAYTDbQea1wyfoXLP5E7FjcRleSeAZAw5ggwN4PD+dcWSlMHkFj1wjn/lWbyS/zxpcdPrOmh/biMu8Fac10rQ5HYDCAfp0FuMVpW1RCWHbTpw5FktNjJWvv1x6LQC0QUE0rThvKS2Lk7RgUGsXki+YzzRsaJBmgXw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(261223233116899003)(82310400026)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ai71Pa7n5pyOCvRZ538zSn/IVbdp5RiV51Jv8sZbXwar+jjpqwQQG4OrznfeoEGZd6cyZemLeY1r6c79UUSyiYbZKkOg6EiJ4ZyTlJtdHSerAsoZclM7ngJWgONC83syJAYhxwoxp+eizA2n7EvNM9H3u4CI2szZuu5/rWVhw6DGWcipHsewKighVilksFGW+Q3+VNt0Uq+dh1ybN7H/8BzL0Qd/UscGigveX5U7Q4v8qMySOgyBav4Uf9AttzvH5MUkzX2yc//Wa/9suTmTRw81SqXS5vbrTJDbkZF3NO/EAswXKcijsNxabBL49TyKp+D0vpSjCWLAvs95HzwpdQKE+UQO6m7By+oBpBIARY02Y+1lfRzNbkpDpI3kyI/qJiHd4GySjEFKsYZMRSrvjoujesFXYM0oegPfDZck2/nUHXUqXYUQjVhtSpKNDHQZ
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:36:37.7056
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8274bf1b-5337-481d-6566-08df64ce73bc
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000847F.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU5PR02MB10777

Axis ARTPEC-8 uses the samsung watchdog. Document the specific
`axis,artpec8-wdt` compatible in samsung-wdt binding.

Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
---
 Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index 37d9fc9b68f47..eeffe2a0ba55c 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -31,6 +31,7 @@ properties:
           - samsung,exynosautov920-wdt            # for Exynosautov920
       - items:
           - enum:
+              - axis,artpec8-wdt                  # for Axis ARTPEC-8
               - tesla,fsd-wdt
           - const: samsung,exynos7-wdt
 

-- 
2.43.0

