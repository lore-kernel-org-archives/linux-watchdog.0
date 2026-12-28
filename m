Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798451481;
	b=VOf3015G5D4oPTQmYvjnWgOsDZk4HtimNvvRSE80NXnvtwtC4ZpG/KiiI8jkpDQcsnO6
	 FPUcQG7aqj/CoNpatKNflYJVEwDszE8NNLQPbollCzAtiyjZI8rtl+hpKpyeWMWWylL7e
	 SVPrKgL3L5fmJdgT88rXAKJuNZZtskbTtSCULjJIDLqvB3wKjb0a3c9pfyRrPlCVVKDSI
	 zBjjD5/dijtdN72BAtmtQQuwQOTk8wtJ7gYteZheZRWEQ+cGA0pm4OIYepSYqU7Oacghf
	 Fb87c244vAjAXaAFc3IM/hlf3Qjpg6NqQ9Z3wtIO2tPBaOxp92aPzC3ykMf3LG9fNEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451481;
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
	bh=mKI6vBjYNqsxlf7UT7JAk6Dm5YIEf00FAkKJsGmQJG0=;
	b=2T3Ei1nhw6XZWxUQAMI5pcvtERkF8F8MTHMvQ3JZPYY3Skki9B/dciwlC5IeAfv+ys6K
	 GZrgJvS7qwRvqZXXk42US7rtrOcVYMve68MAoojoBZ6WIzGd7v+ALZUFMxSZKD9m1cri+
	 XsEiVlXE+uRG+Ghx66F5HlPdXAFyK7ghQ6Ibrjxz17QBejbT3RbkX1lrYmQju+56GvQgO
	 +2a76fs4vjOeT6lf8W3iGtMFlgvq674abUkIe/QW+GC9DQq4CMaCq/IzlX0T+mpxwYuFf
	 lG2gPDFus7xqDKNvojXmnG6x9cKtxpgI2Hdzk1EncfauJ2rAGWT8HYUJn2wJMFRGeag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=C66utbfZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.19
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013019.outbound.protection.outlook.com [40.107.159.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90883606A686;
	Mon, 28 Dec 2026 09:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90883606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=C66utbfZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DoJ/BJ2XUhA+TqpdN4/X50OlAMhTy/moA+hR5s0kzrDIwxZXn7tfHV8AVFvc+nFTjbT68oyJkFEgTPgLyeTJe6sBhT4Op1bBpMgX5MgNl3hlNNczTLnBwMNnD0n10RfPro19FZqUh7TttoYB4Hef1AlRpSe+/Eveuqj6aYM5ab83ChsZCfC6YWr19VvTpEWaSI0JkEl2K7IZQGWRJX28WVy8NPoY3a4ZHFwQZKQg8bDyabyOSg0lxaehIzNKqBa6pP+POGc6wRed75GlkTmJounwsNPkOGWdlkNbEsQk/3WkRKWbcMGTbOO6hMD1pOg5ACpFbZFEpZQXrllCsKy1Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mKI6vBjYNqsxlf7UT7JAk6Dm5YIEf00FAkKJsGmQJG0=;
 b=tFNahaXAuURf1Z6i8DDcKTa/K/KV8HDH+3+nFk5Z7kdjiletY6bXfVlKw3L1mY3QEUo6X/OeNuW2I2XfJEpWRWyJgKe3BH8y//go5dYrd1/mR+OM+8klcojFYsDW0ONo7lu4ny3yzBdlROwylRr55DMVXq9RFrCgfu9EuqNPjjHw3vfqpVl69Nxf3DtychDBDX6OKUoGOq1MmqKVyA2o5X8JXUrmIXVsLCQU7NOuulphpFZUzEwlX2IUZY4q8j8D8kGl5sD1NqEfoPw7nHJAppuJULIoUhrDOIMv/AdW2DTW2IJYjIBPbFMKfuTZVWcx2Q3yoCScbw5rnOK+1Dy47A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mKI6vBjYNqsxlf7UT7JAk6Dm5YIEf00FAkKJsGmQJG0=;
 b=C66utbfZ+atdv88DAJJkrdbmWUMLvNbrKKwks2FjiOPkaXserrkCwcnExoxO+1g0WKs/eD5AGGJu4YSpolrw1cqfuMMCUWVQhzdcDxd3nUj+7jEwp6vb4dIwd7sRtu5d6tYorqLJMA+LTpBphvbK7z7Epx9F5VuoU9qOXiBEeME=
Received: from DB9PR05CA0022.eurprd05.prod.outlook.com (2603:10a6:10:1da::27)
 by DU0PR02MB7992.eurprd02.prod.outlook.com (2603:10a6:10:353::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:51:16 +0000
Received: from MA3PEPF00000407.eurprd04.prod.outlook.com
 (2603:10a6:10:1da:cafe::17) by DB9PR05CA0022.outlook.office365.com
 (2603:10a6:10:1da::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:51:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MA3PEPF00000407.mail.protection.outlook.com (10.167.241.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:51:16 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 10:51:13 +0100
Received: from se-intmail02x.se.axis.com (10.4.3.243) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 10:51:13 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 169422DA1;
	Mon, 28 Dec 2026 10:51:13 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 07D3A305C428; Mon, 28 Dec 2026 10:51:13 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Date: Mon, 28 Dec 2026 10:51:03 +0100
Subject: [PATCH internal-v2 3/3] arm64: axis: artpec8: Add watchdog and pmu
 nodes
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
Message-ID: <20261228-artpec8-wdt-update-v1-3-35cb63fb00dd@axis.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1556;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=7S+44drVFRum7TXI7IlBZrzLTxpmvNW9AOIWEwXjiFU=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2MuST9ppdw2IvaPz2S7jTlSLzzS+0Sv62rJ/Cdc2mM
 iHBKZC9YyILgxgXg6WYIss5o+3R+5P/6c6RdroEM4eVCWyISAMDELAw8OUm5pUa6RjpmWob6hkC
 GTpGDFycAjDVsw4w/Hc49Om+xdTN68PjglsdwxXFr251sXNhdRJRffo2zEG234SR4VVj6oLlS/X
 jp/j6nA3rnn21yUpjxsXjiodaIpVy/849xwwA
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000407:EE_|DU0PR02MB7992:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cb370f7-3148-4528-f837-08df64c81d8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|23010399003|376014|7416014|1800799024|30052699003|36860700016|11063799006|56012099006|22082099003|18002099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	E0K8+XlH72UIj55Dc5EbfbUaAmEB2UwFQBKVlFrO/v08+n8HnbY+emKotWqgEr08WDDwvKeGJKRItKZNM9p16VOsEeWcas+P11x93OAvBXaV75OFkn0aBnOPExC2chjXjzyXlCTSPLMYFIZX3fuP99uuS380cc4u6K7vV1bu3wcurhydvCdtFNBqZBZTgKAfOJaqbeLz6TX9kA7kKf+eyfE7jYiA3GGCcGf5aMozJbwWuS3ayDxNPSp7RY9ipC3MjFoJx8NKP76H982hHQifRNdHUB5VwTFO1dlCNdhhcon8DY+UVqMTiiHdcXSDlNM3awG6YbHhYcnVo+VGf1yET+5SDNh13F0KSnRheovD8BJDB+cbpgpvGmGz5HS1FjL3Z3Jmyng99jjkdRGp5ytcxq2yoQpJIu3eph2XkhOPX9BRP6MTywK+F1UU/bnlUu+j0RQGCjIKL4+3xibZZ291buE3T5+IRBqy1E7GzcoHFA3oZk/8zfIsa4KW/EkS/6VumCNBnkcAr7+dBt4kV3nZ7qWPgqanJgGRXGNvmNsabw2FheQJEk5ymvrJz04WGRWPWXOWJSstf5oxzbrNb3MHdO+xiRPKU2j6msn8qVs6+qFp9LCF5YyBJqj1WKAN5GziATGgrIE/7q23Qvj860Zh43NdEB+gVsaK2mL9qr4CMvUirhYkDRUUOiXsCKvr7iBHiwETCHWvPR9Q8LxkXCXXuA==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(23010399003)(376014)(7416014)(1800799024)(30052699003)(36860700016)(11063799006)(56012099006)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	2ewusJCwLbmjE/jj9IbHptEfv1W2ObNT/8rsNpKVd3M9eCRXB5+qLSj6UFJmJ5xSMKbbGZ7eML2Nc3RVror8zpw1G9rigSH9KoqgVhw/SaVnlVPeN8vaxeSF/JqBcGSo6DUAL3SZmEHQgjOscD7/Tn0VY9HBnQKbLn3k8Sdp+We8xYqkYTTJdzcvhOFdHLBCNmKl7F731o3/RVHk88462Bwv/0wkqy1jE2N5fKb9l3tT+zqygMEGOdkk9uHL59x5+7tVN9Lg+crwU1FGf51QIZeDeVRaMb0sDqn8ajmxg2phAn6vughoAHxhccBRHvg7ZvjaVeL/iLpt5fEsY1TgNjViT1GhOd2k3UVF+O/RGzlKTM3izMc0/lFT+ZCaoKpWJrInerAqEEQz1m8Ja2XMjQbW9mmLANjNwpoX/GZag7z/Fqv+jFL8f0xrANLawLLR
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:51:16.0892
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cb370f7-3148-4528-f837-08df64c81d8a
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MA3PEPF00000407.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR02MB7992

The devicetree for ARTPEC-8 is missing the watchdog and the PMU system
controller nodes. Add these nodes to prevent the ARTPEC-8 Grizzly
development board from going in boot loop with bootloaders that enable
the watchdog.

Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
---
 arch/arm64/boot/dts/exynos/axis/artpec8.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/axis/artpec8.dtsi b/arch/arm64/boot/dts/exynos/axis/artpec8.dtsi
index 9cfaf4935dd4b..4b93c85735e61 100644
--- a/arch/arm64/boot/dts/exynos/axis/artpec8.dtsi
+++ b/arch/arm64/boot/dts/exynos/axis/artpec8.dtsi
@@ -139,6 +139,15 @@ timer@10040000 {
 				     <GIC_SPI 466 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		watchdog: watchdog@100a0000 {
+			compatible = "axis,artpec8-wdt", "samsung,exynos7-wdt";
+			reg = <0x100a0000 0x100>;
+			clocks = <&fin_pll>;
+			clock-names = "watchdog";
+			interrupts = <GIC_SPI 471 IRQ_TYPE_LEVEL_HIGH>;
+			samsung,syscon-phandle = <&pmu_system_controller>;
+		};
+
 		gic: interrupt-controller@10201000 {
 			compatible = "arm,gic-400";
 			reg = <0x10201000 0x1000>,
@@ -222,6 +231,11 @@ pinctrl_fsys: pinctrl@16c30000 {
 			interrupts = <GIC_SPI 99 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		pmu_system_controller: system-controller@16c40000 {
+			compatible = "axis,artpec8-pmu", "samsung,exynos7-pmu", "syscon";
+			reg = <0x16c40000 0x10000>;
+		};
+
 		serial_0: serial@16cc0000 {
 			compatible = "axis,artpec8-uart";
 			reg = <0x16cc0000 0x100>;

-- 
2.43.0

