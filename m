Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796370571;
	b=gp3ke4az0Fy7vQ8u6c2Qilmf0Ijm8Osc2g5PBs8dcPhPPN1k/3AK+LFtwft5Vu0GnWV2
	 c62PXpjmLL0mynbOVmSkNQPVeXtfBe3+vqbiuWvKgiPuHjSYhZI687Wd+asXzeyQDrPGE
	 NfK5tE0y9FgwVJk5ui5MIQA3T603PSn4c2NOBz+mD6cGUVqTCDV0ioRH9/MnV7HBSrq58
	 iCP3x/coOlL5/hubuoeXivmAubH2FWqhe9VGF8bXXO+ajX+JdMq1P1PyWNUCzaJ+0NCua
	 vZ541EVhoFSsQIwZANbmpJKPSj8LvEbwjVgl90Zf3bqOx21ThnK5MjIKYkJniWZElPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370571;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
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
	bh=UDFYJtzBo7cagbJk4GaludVzUboPSMCnsMWwZjdAAHc=;
	b=Y+PBGa1rgHX2MIG3wUhxlmEZ5O2GAOxjy7fTR+iX8F0aVfER8OyUi33HDQnMANpX3Js6
	 gaIE4o0ETXOBVU5QPcog73XhSkjurENiJB4OXO5c0QlQ4twjHVKnDg7SZNaDw+DLJS/oK
	 CRwNDCgjlgrX8bNzYL+rTTJalHATpRzO4Uu+k8r7d8sYFewLjt1o7P8SDJi+v4btIywgv
	 cOyKZRrBtxYnkXo4wbvmCJ0XjcsLqgMlQ7fvQoPEbZREq6CEIyRMBQQTg5g7zgty6waA8
	 XgSBWVR84tMyIcCra0WgFrsh9YObE7iZ1/XeW80kP9oGnb2M9gXYhoYzZO2ghsGc2sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="Bo/CvRmN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.70
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011070.outbound.protection.outlook.com [52.101.70.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31540606A32D;
	Fri,  4 Dec 2026 07:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31540606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Bo/CvRmN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b2bGZfTyCTbp54oMS/L4l1dCzeClWfUq6lK8DYBn49Sf53ou0WlOC1sAJhoAw9C7cYNQ/8KJhG46qPldAk8gryDgdwCOMtFDWXJFp7yC+sa27FNQ0IemiDwjrOGMhQPR5HoGLewUPHyOyrO1TK3MThx3OPuTrsRnu0IiRs1IEdXqJKwR2Sk7UC8UrxpbpRnPUB9/go4t+cROpSSCktrugOggSfRG+nroiQmMwbU/5FmcoMvkEs/AB7prU42O6li22LzbFBi0j4wNmJmp4VU4R7Zi3gsdjfuPoeu7lA3qtvffKp80EUJ9/JPmISidgI43FzZyTE+f4hdfh78pmT92OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UDFYJtzBo7cagbJk4GaludVzUboPSMCnsMWwZjdAAHc=;
 b=D4SeFROrhRQ19oIdn1jOFUxMwf8EtJP0aOramEmRiH2z3FqIThpAjty62KvBmFM5QZinAvRGb249koxBFq4FDFHwyvpK8LQ4U6IDd4DMLZooEQnAquLjfW2d+YZimiYR+QMBRwR1LtbeP0LDAgwvc+TtSdtZ7rtWMGmMEH+Lj90U3usCbsLplH8DGMto1t5YqR3ygWYngsZuW3QMQ6XKcrtMeFj7H67dlVFJ9jJG2BejoSAvc2735FOS/mH2rMyb45n7ERZiW/9GjHIKnYHovLsS87Ec3jljKQRJyQTO2S0wQzKl5M+ddPEttDaX89HGA7uUx+3fG4JRDG8L65G83Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UDFYJtzBo7cagbJk4GaludVzUboPSMCnsMWwZjdAAHc=;
 b=Bo/CvRmN9vxX20L7FAL0TwZ0HZkty6AAporjPCeVYG3etUKXIzK7hPj26alTomruR09yC28NlnmAD2tOdaOZtoaKbTD9xnEi/r9TTbxwubVW/QtwdmlXItHZdTZaMwVmu63o9hPL96TmHz9Y5doIkPtOPvMfiiwiziyS8wcuzudYa1rO0XyOimXYs9CIyjn7zy/fJ6eINS/gA5f4TDtuF1DZjiqpQ1SwlSsu305nX7gUwX/e8c96ObjQnUGED3wShz4IiserFzyj6WMn76EkEmwjpjpoHnRXclS03n2Tvc2QoahFEQNYxu7kczmvhct7v+goJs1W8LuEzCICmpp1AA==
Received: from AS9PR05CA0063.eurprd05.prod.outlook.com (2603:10a6:20b:499::18)
 by AS8PR10MB7970.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:568::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 07:49:26 +0000
Received: from AMS1EPF0000009E.eurprd02.prod.outlook.com
 (2603:10a6:20b:499:cafe::83) by AS9PR05CA0063.outlook.office365.com
 (2603:10a6:20b:499::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 07:49:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF0000009E.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 07:49:26 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 08:50:46 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 08:49:24 +0100
Message-ID: <152c2b9d-6c43-40f4-8216-d666249d216e@foss.st.com>
Date: Fri, 4 Dec 2026 08:49:24 +0100
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/15] Update watchdogs support on STM32MP platforms
To: Antonio Borneo <antonio.borneo@foss.st.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Russell
 King" <linux@armlinux.org.uk>, Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Yannick Fertre
	<yannick.fertre@foss.st.com>, Christophe Roullier
	<christophe.roullier@foss.st.com>, <devicetree@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <linux-watchdog@vger.kernel.org>, =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?=
	<clement.legoffic@foss.st.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>, Sashiko <sashiko-bot@kernel.org>
References: <20261116132416.1184447-1-antonio.borneo@foss.st.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261116132416.1184447-1-antonio.borneo@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009E:EE_|AS8PR10MB7970:EE_
X-MS-Office365-Filtering-Correlation-Id: def72e40-f2d6-4240-a6ff-08df51db1e8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|7416014|376014|82310400026|921020|10067099003|56012099006|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	/lB75Z81DSYNJwEZjUhD47xd66fcAlGcLs06pftNrTgHZnOYqvFZ+PVtmPMwYqlrgEqQ/ZiRQidRk8G/hXyZznZj6FVmNCQ2Y4Dc84ySD6FkzCM9EWrakofqZmLw+4KJ7fiZjx/Gw+QqBdA095bwbqiVQeFzBTLk8vAsOjeSaxS1yD6xVl6FsyT+6AMmuPTbx2cVuFaE7WpXeUT35q5ESwnpPdv3XCVaONxc7D1ObJboW6FHstib8U4126058enLy8SB9xb+ERO833HKhekJcdA5GlCG2CZHHdVcboZSl9i0gNV4hvL4kQBUneb4QZ7vuV9XRvD1TTzDm25cGipOf42TtxHT8TTxe3Bwcae2EQ4+gn1d+7P8FnPPhrLRfe0Huji+48HqVash8yA03ine2L5AHs7hWGCQv/2dv9k1rowEJdf+8OlrY3nM4jBd8FFAPBHYoS1Ydf0OLL9HnmNJKuLvfHtnbAtUP8/6EzQxPvlYqiFO+95Nfu9B6tUsTnUKSYL+3fz14aEilJ4IZS0vycfRYRZt9fL+fPPmYuuOMbtUEJXIgQzi7lNZE2AIvtKJwwzVHyL7ZiIhVujrLjV7cgCyx1uXsSULc3eoPlisK2ib7mbK28ws3WB1l/aIkB8Ac/vQUYEWlTvYDj3tEzAnmaG13MisIpaoWUCxIkss4XBIdscKEUETS0+YuVqteCQvQNyGaqpAVBzaE+QVzBplNg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(7416014)(376014)(82310400026)(921020)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TJYKBz3+W7jWACGT3HsIkGhlWkPuTUKMDYyqGjNJ11qOgwv2yoh5rgcAT4ncrg2qT20DVTzx6Zf9okHFUOvER87eVyBa0c69Shew1zt3vhVYmNrgSyXWOZF/dPtih9Fue/NSSGEvwg+1AbSGdxHLotpqbJp/dMsFyxKW924SLrAyT5XkXkQdQR18lvM1QzyWJY1LMhEIiPYD/yK9zxCk+eNG4dcSeMmyppKOy6L/BXrCFlEc2ASBMxORkZ36+ghyJQFWiAAo2OcojQmZs2P6HxfjM9BqATzRPQOBJvYcUPIuWxw7DgSdjRsoXzhSWwf0qfNDMz4BPzPs/SFd3xFcN5JHV5Yj0bT88POueCUW6YoE1qOr/3wsdzGx1QLxKn6sSVEOHhpLXaq6HAtrh3cKwyBiUGSBzVK30ww8MBWOoTpT+cMu3WWfntRzmcC7vRqH
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:49:26.1157
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: def72e40-f2d6-4240-a6ff-08df51db1e8a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB7970

Hi Antonio

On 11/16/26 14:24, Antonio Borneo wrote:
> This series allows the stm32_iwdg watchdog driver to determine
> whether the watchdog is already running and adds support for
> STM32MP2xx devices.
> 
> It also completes and rationalizes the configuration of secure and
> non-secure watchdogs across STM32MP devices and ST boards.
> 
> For STM32MP1xx devices, it enables the ARM SMC watchdog driver in
> the machine Kconfig.
> 
> Regards,
> Antonio
> 
> 
> Changes in v4:
> - Add two fixes, one detected by Sashiko
> - Add access-contollers property to bindingds
> - Drop update on stm32mp21x DT since clock framework is still missing
> - Add two fixes, one detected by Sashiko
> - Integrate Sashiko comments
> - Patch v4 06/15 (former v3 04/13) reposted unchanged, waiting for reply from Guenter Roeck
> - Link to v3: https://lore.kernel.org/all/20261106163429.618392-1-antonio.borneo@foss.st.com/
> 
> Changes in v3:
> - Add support for detecting watchdog running status
> - Add pretimeout irq support on STM32MP2xx
> - Build ARM SMC watchdog driver on STM32MP1xx
> - Use ARM SMC watchdog on platforms that have secure IWDG1 and use the
>    native stm32_iwdg driver when the IWDG1 is non-secure
> - Add iwdg1 and iwdg2 nodes on STM32MP2xx platforms
> - Add the alias in device trees to have the system watchdog allocated
>    as watchdog0, independently from the probe order
> - Link to v2: https://lore.kernel.org/lkml/20261015154826.1947492-1-antonio.borneo@foss.st.com/
> 
> Changes in v2:
> - Drop addition of iwdg1 DT node, not needed as OP-TEE keep the watchdog
>    secure on all boards;
> - Link to v1: https://lore.kernel.org/lkml/20261007151358.1166329-1-antonio.borneo@foss.st.com/
> 
> Amelie Delaunay (3):
>    ARM: dts: stm32: add iwdg1 node on stm32mp151 SoC
>    ARM: dts: stm32: enable iwdg1 on stm32mp15x ST boards
>    ARM: dts: stm32: enable arm smc watchdog on stm32mp15x scmi boards
> 
> Antonio Borneo (9):
>    watchdog: stm32_iwdg: set driver data before requesting interrupt
>    watchdog: stm32_iwdg: serialize accesses to EWCR register
>    watchdog: stm32_iwdg: add pretimeout support for iwdg v4.0
>    ARM: stm32: enable arm smc watchdog on stm32mp1xx
>    dt-bindings: watchdog: st,stm32-iwdg: add access-controllers property
>    ARM: dts: stm32: move arm smc watchdog to stm32mp151 SoC
>    ARM: dts: stm32: add watchdog0 alias on ST stm32mp1xx boards
>    arm64: dts: st: add iwdg1 and iwdg2 support to stm32mp231
>    arm64: dts: st: enable iwdg2 on stm32mp2xx ST boards
> 
> Clément Le Goffic (3):
>    watchdog: stm32_iwdg: get hardware version during probe
>    watchdog: stm32_iwdg: detect whether the watchdog is running
>    arm64: dts: st: add iwdg1 and iwdg2 support to stm32mp251
> 
>   .../bindings/watchdog/st,stm32-iwdg.yaml      |  3 +
>   arch/arm/boot/dts/st/stm32mp135f-dk.dts       |  1 +
>   arch/arm/boot/dts/st/stm32mp15-scmi.dtsi      |  4 +
>   arch/arm/boot/dts/st/stm32mp151.dtsi          | 16 ++++
>   arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts |  9 ++
>   arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts |  9 ++
>   arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts |  9 ++
>   arch/arm/boot/dts/st/stm32mp157c-ed1.dts      |  6 ++
>   arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts |  9 ++
>   .../arm/boot/dts/st/stm32mp157f-dk2-scmi.dtsi |  7 --
>   arch/arm/boot/dts/st/stm32mp157f-dk2.dts      |  1 +
>   arch/arm/boot/dts/st/stm32mp15xx-dkx.dtsi     |  6 ++
>   arch/arm/mach-stm32/Kconfig                   |  2 +
>   arch/arm64/boot/dts/st/stm32mp231.dtsi        | 20 +++++
>   arch/arm64/boot/dts/st/stm32mp235f-dk.dts     |  6 ++
>   arch/arm64/boot/dts/st/stm32mp251.dtsi        | 20 +++++
>   arch/arm64/boot/dts/st/stm32mp257f-dk.dts     |  8 +-
>   arch/arm64/boot/dts/st/stm32mp257f-ev1.dts    |  6 ++
>   drivers/watchdog/stm32_iwdg.c                 | 86 +++++++++++++++----
>   19 files changed, 201 insertions(+), 27 deletions(-)
> 
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4

DT patches applied on stm32-next. Config patch has been dropped.


regards
Alex


