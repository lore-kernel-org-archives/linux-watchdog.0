Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798454201;
	b=4HNaL0SaPQvtaGBQflwfRaCFgb6hfhWEyA1nVcVDurf79LuB0XU6v8UKTspTVYFGsKdf
	 EYgdKVVGA0asJSh2WAB0FO85YTZRIcRYxRD0MyqJCFMrLDG+TCeFnKjjqJRxVp7PV7hNQ
	 p3+/Rd/RimVY8eHOlcE0s7dc9ient2dDkm7roHdyInQ+CrwB2xSy42oDVv9OLCBXexSoD
	 51GW/l60GkvwkJvkBGEXPQpIP/uguCIvVoL1JFgab+xDgFqGPHzsUI5gf/r8DX6CQ6xLg
	 RFGF+0H4g7aGTjbKrQcPXIz3Dk0KwNvTjlQq7uoGvIrZ23JjhiqUudhR/aZE/s5JVEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454201;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=3jIEfpgjE1Il7vWhqHJ1ZL5N55s02fv/tGxnYL5Pruk=;
	b=5Hpo/5Uh1yYp4Gi725Vddpq0rHxAJwL8hoXvy0g66+GPSMKp9Clw17FvQrW6cmYwU+HX
	 W7JKZV0xNxBC87e4xj8u2bA5v1Njgja3q1D6ZbjBwp9EXBEaNAr95ddKF+yUTBtW3eTVk
	 yHgmJ4o8UtbexUJuofsah5sC+3eY7fqDz+cbPvx9jWLclAFTUKUdG/2K4jQ8PHo9JLmcc
	 g8WQLaJQ9TEmi+RoD4EZ+cb5+Xa2MMwa6VdfkJmYnkwrOlvV0wu8h3+TYI5Jk+L+tWNYH
	 FulufI2MJuFc06TvN7xJmefR0k/w3FkLvk/RsZ4QKWK/6ToLxeUsQSg/7am9vcoTaZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=c4GYcymM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.53
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013053.outbound.protection.outlook.com [40.107.159.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338C060A2601;
	Mon, 28 Dec 2026 10:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338C060A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=c4GYcymM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O22gt3bx/oePbSIC/z/3bfODh2UkKLihp1kC4ulnMrJvsOO7wSrYfOem665Dj6p49bBuVAZECbclHBHUiivwJ0TN/7kW2hVnzibiYdMcWdGnXjM+czfeGpATC8upZfzH1iKKNB87bttw/u7caZ798Tqx71tzXTuI5kSu+YyEpS2rV4iO0giBKUYKEmq5DrSZgCFpXlzTi2n/1E6ZXm/iP2KU0J3EMVkMh7HPCxgnHrf1n+SX0ajwiJzqZXIEO0w2KmfY4HioVUeDg4fZLyu84YRl9qS2c+8iNOnHLv2XqcQri1Zr7entyJRA9plz7vk/tU8mrwsYTCB2P110V76F+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3jIEfpgjE1Il7vWhqHJ1ZL5N55s02fv/tGxnYL5Pruk=;
 b=H47LS3qM2ascgGr4OvGn8X87cwg+x+AOXuG5YsLuxU67StdI/XT4whIDmBA2T3OWZAazlSiopaEeS972L9P20UNEVGsljFxqhQSTJwRrjHe6vs8mYeR7qcC2VkhwwRa7CUjwUS76PzjkpvZTp/W/5508+K9pdvTohDs3xPrkdN5FNrrBAzMRbGLK6eeftd/Ti1JO5ZaYqUtvTRLndzMM4oyQZOP1RWRzkrgnjkq0PuKf6/Lz8HsB1TQT4Z5BkQTEHF+wec8Y31NyoWcsNO96kVFlH3pj+dlraIaDeF24t9EQC2SluLpCugLh3X9yONm9FLdtU2pSGX1NbJvPsHGWOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3jIEfpgjE1Il7vWhqHJ1ZL5N55s02fv/tGxnYL5Pruk=;
 b=c4GYcymMYopc2q3WOUQ8LTG5TwP2lCHUCttVJGb5Vkhkuvyf63lXGZz6Ei+nJkIGE5SqPL/xG+7GPBH55PXu4zCM/VN9wU87fBlQkSvuUd1H+dWeTBn5t7PbSZFlYnglaOjYJJAIkP/Qlh3dTfy8b+JdWjXJwCoPWScK74COoKo=
Received: from VE1PR03CA0005.eurprd03.prod.outlook.com (2603:10a6:803:118::19)
 by VI0PR02MB11644.eurprd02.prod.outlook.com (2603:10a6:800:312::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 28 Dec
 2026 10:36:36 +0000
Received: from MI3PEPF00008499.eurprd03.prod.outlook.com
 (2603:10a6:803:118:cafe::66) by VE1PR03CA0005.outlook.office365.com
 (2603:10a6:803:118::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:36:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF00008499.mail.protection.outlook.com (10.167.240.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Mon, 28 Dec 2026 10:36:36 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 11:36:35 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 11:36:35 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 2FED38C3;
	Mon, 28 Dec 2026 11:36:35 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 1DBC4305D284; Mon, 28 Dec 2026 11:36:35 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Subject: [PATCH v2 0/3] Add watchdog support for Axis ARTPEC-8
Date: Mon, 28 Dec 2026 11:35:54 +0100
Message-ID: <20261228-artpec8-wdt-update-v2-0-d3f7a5e7e43f@axis.com>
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
X-B4-Tracking: v=1; b=H4sIAIo7MmsC/22Nyw6CMBBFf4XM2jF9BCSu/A/CorSDjIlA2lIxh
 H8X0KXLk9x7zgKBPFOAa7aAp8SBh34DdcrAdqa/E7LbGJRQhVRSovFxJFviy0WcRmciIclSG3P
 JNSkB23H01PJ8SKv6y2FqHmTjbtoXHYc4+PdRTXLf/QKq/BdIEgXq3DaFbhshnLuZmcPZDk+o1
 3X9AILK4fnFAAAA
X-Change-ID: 20261211-artpec8-wdt-update-e183aa753e20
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1307;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=lvLOilr2AXyqbDAvxtDJf0LngLWURzXeQgJzausKXZE=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2sp6jZrs5vGFXh6JcpvKX808+L9usc8nqedSxWTkWE
 +QnS+kf6pjIwiDGxWAppshyzmh79P7kf7pzpJ0uwcxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATPV5T0aGxb4f5FSqfz7WeXpPqPTA2ko1oTfhTxUWTq5rFJl33H+NOyPDMZXTvc/
 PRK7X+vFX9o3Qk8NZdzZzWW9NM/12arGa/LFuFgA=
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008499:EE_|VI0PR02MB11644:EE_
X-MS-Office365-Filtering-Correlation-Id: 52c1b674-1172-4bb5-77c0-08df64ce72ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|261223233116899003|1800799024|7416014|376014|36860700016|10067099003|261021121427099003|261026121527099003|261009223027099003|261102123227099003|11063799006|56012099006|18002099003;
X-Microsoft-Antispam-Message-Info:
	gE8x03nRJJ/DAIxaqL6Cdcw++XhYKBUlzHZDtBjpBafG//6D5ZwNpnu7HNV7H4Walj/oX4le8pqjM3zh3smy2133OLWG1OSYs9MY4Qzc0NoB4qBqigI3xmzxf5BEUqKPUaR9v44uc2lPA3VP/60yJioCDDjB5PKam+J6t3Sc4Op9LdT3m/oFfYgDvwq2O7hiW8MxvbYEW0+2oTodWRNwhaZzMQjnsFZbv9u5o2MJqUtZOYT3akaFuD4NrqhbHU3eMjoSqhyDQEzzZ/jkkqRYljCWzLF0NARSiu37Xvjz3Yu5mekwr1FOtik5zjRqSVxaclYlz/RILVztDZkdSGWMGz+D/PFWBgXKsMo//jdW2qC2KqCVgpn2rEem/0mSQoY07zKB+orNXtu4kGGoLgmlGFw6uO84F+O8qVQPMnCeF1kygqu+3+WD4Q4e+U8aZah/zoBAB5d/sBXHeJMLorjl2YPvpe8MXaqcEdy7I/OMDKw9sHN/3n+qOgVPKx0JmO2mc65ow9RIoctrf5UC3aS+flRyDgI5a14vnorcZwCDXfD+XjtJaTA0/vU1qKYjcKEo2NoA0PnTlpDgo6tm1/KhKo+C1juPIOekAjmUMY74N9b6UENaMqi0QCXR/4zJdKWPsbq88GE5kJANDQpASkvnM5DWnKna1diQNS42DN/gYx4=
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(261223233116899003)(1800799024)(7416014)(376014)(36860700016)(10067099003)(261021121427099003)(261026121527099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	t4uhD6YhJPPmz7L3Y/uU2Uo/saQaIrnrAZvCe5jguLSGFbH95rbo8kJuJ+nfFyiXFmDBTyQMwzLk++AS5cW8gMjML6O/sCf2k0nyOaC8c3vBRQdYETHWcqfQTVOmUT92k1gpGaBZGEBVMygGBCZf0v0P9cilJujWXGNugWF4MFGwb1u5rjxF0dm+BxP2MPfWVWY2GN3Yu1A+ftfYYdlE1EO2XZ3nQTC4+803ZAkiEHlCHSpwGwBwm67/FMSCkveX6qVCSdPsADxqOs6ES5Y4febyZTFI54gND9Gl4Sh65Fcx9Tud2rwPJuyUsYIzSBC6auN51T4DumNC9mUAYZASLi+gip7BRnREO64tXtAsqjIumtDAJnNEuDnI51tdl2lhKbsQQ+4VAuDQqhGw9ehSvkoW5BDKu9ohP0g5kd28LmdzJCzBmCwGdG8MpDxer3ar
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:36:36.3379
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 52c1b674-1172-4bb5-77c0-08df64ce72ee
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008499.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR02MB11644

Axis, ARTPEC-8 SoC has a Samsung style watchdog timer. Add the missing
watchdog and pmu controller nodes which stops the device from resetting
after some time if and only if the watchdog is enabled by bootloader.
ARTPEC-8 watchdog timer and pmu is similar to exynos7-wdt and
exynos7-pmu respectively, thus use it as a fallback compatible.

These patches have been tested on the ARTPEC-8 Grizzly development
board.

Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
---
Changes in v2:
- Drop the incorrect "internal-v2" prefix.
- Link to v1: https://patch.msgid.link/20261228-artpec8-wdt-update-v1-0-35cb63fb00dd@axis.com

---
Kanak Shilledar (3):
      dt-bindings: watchdog: samsung-wdt: Add compatible for ARTPEC-8
      dt-bindings: samsung: exynos-pmu: Add compatible for ARTPEC-8 SoC
      arm64: axis: artpec8: Add watchdog and pmu nodes

 .../devicetree/bindings/soc/samsung/exynos-pmu.yaml        |  1 +
 .../devicetree/bindings/watchdog/samsung-wdt.yaml          |  1 +
 arch/arm64/boot/dts/exynos/axis/artpec8.dtsi               | 14 ++++++++++++++
 3 files changed, 16 insertions(+)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261211-artpec8-wdt-update-e183aa753e20

Best regards,
--  
Kanak Shilledar <kanak.shilledar@axis.com>

