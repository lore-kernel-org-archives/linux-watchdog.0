Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798451480;
	b=mEu1LG+C41QK3943AnuAA5po5NnUBH7qcUh1Y+svHhYbHi/itGFVPorELbP9OwK8418j
	 9Klw7hI8qkVq92UML7a384EZg3vt3xwGWO0tOUyqJHS5dAP/biPgupbMpcYA7YI5RXZxY
	 9cvEgHNsxjCnWiddVCtRVzdQDY73iuo1+Lrax02y0CRP+xp7Pa0+B/a+UjDYXtvSvTiu6
	 gJiZ5Z5bVEHQjk+Et7SW2e8P3tb2ZIV/AA4wW4coT98g6+R/FSLR0gKj4DyzTdh+bjdpt
	 ZDp37bnDOydYdi+jWpGWwJcuW/A+5gvpDuULVYMnN9Dr2A11JX/Cd1KVoc1eGTrjkRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451480;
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
	bh=NJIfqJ1ew7wSE21SZoJgI+ZGPU6YAxAMZybbAllRLOQ=;
	b=ixUrHBdGgAEUBVmTMOb9d30ILl/Ze/a4vE8MvfdQaBAGeWemiMoKYbvlK40fJEg1i2yX
	 u2R+sjh93lxnc7czoLqpZXdjn4iSFeypahoUdEuEII/q05pzKZxVx080P78VaUJvnizw/
	 pVnmXfMa2IXG+laMiCqjPfiuGADthVZwT0HAippldp0S/lINaE6MHqlp5Gbz1lwGytNXX
	 tnkVdk9Dt7Oyd0OgWcL0bnSW3o5Ce2C31+Z6oybjgkKzOVLtUxt5KiAG08I6Q+n5T2m50
	 ucYhC1VPyDsFmQKYhHXAncLacX5rclJ+dVQCguK9toBZwSoWNVqY/ux116H46AxNyeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=f+QFD2rs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.8
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011008.outbound.protection.outlook.com [52.101.70.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E30606A31F;
	Mon, 28 Dec 2026 09:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=f+QFD2rs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U0ATi70z6StPMhky6xuUYIZ6xVdt6RKRLBEdAqdeJs4xt3Ap1MZHiZ2fUecOtFpeSGtn6vg5LhGW6MagHdpeZ/HPNiu1UqSz4y1gKwozgmjTzpQifa9sy4qMy4Z53MRCIPB/mDf6Z+u9U1J9OLZejPrbYo6SntWhbHcHbfsemoBmVwW/HWCJzPYfc4HnS/ONFbD0loEQFtnl+k5gyMGKIKjjMWJGLC3Q+A5nAwLg0w5qdTwcecy3FrR80rsjCkfj0sMaKrKafOSyQT/KciJsZKDRYQZfif6x5jQl9LE+yuos6mhxW+383CVF02xIivnyHTV1G89vie1HDPYgGtPJ2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NJIfqJ1ew7wSE21SZoJgI+ZGPU6YAxAMZybbAllRLOQ=;
 b=XXvahv1USJlGjvkYVK6gt4t4FuMTrSAXFMOZx7ElaAiuhNtHQArJfYyypwBZp61UmZZLH27DDEUGEdTKt1M6osTpRZtkcRvWfF35pPi/xPqD1ed1VAay6yuKlAyZhbyWhklZ0xpn+RS84pnWLqPL/9R6Eyi8pq9luNPdmuGtZvbx6yZl11WBJTTPbGzbRhj2ik2SFmIaBpdcS/AkG8iSh/B/Jw+IgBn/5Jf2+GgNJijXFrMqV8w1RrigchVIRSXgM/K1eADNS9F7Y0BWVENMvAw02L23J7Zz1e5zNB4Qe1jV2vR/sCOAASlx3hdd1OEhEtQVHlITXhhr7G8xdN3icg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NJIfqJ1ew7wSE21SZoJgI+ZGPU6YAxAMZybbAllRLOQ=;
 b=f+QFD2rsvpbZ0loPC9tiGF6FSS9Luu1ABzcUD8QKI9hqrWMIlqKmiJ58TFDxtuwPKdHHif1qzvonY/ACZn/FQ/YH2OwzV+nXCAN5ri27oQYrocWll+Y/IUWZOfLxWs/JCIWdOKM0MkiTm9rBMRMmXsTI8znlr2IpMsDA70mFSR8=
Received: from DB9PR05CA0005.eurprd05.prod.outlook.com (2603:10a6:10:1da::10)
 by AMBPR02MB12041.eurprd02.prod.outlook.com (2603:10a6:20b:730::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:51:15 +0000
Received: from MA3PEPF00000407.eurprd04.prod.outlook.com
 (2603:10a6:10:1da:cafe::47) by DB9PR05CA0005.outlook.office365.com
 (2603:10a6:10:1da::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 09:51:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MA3PEPF00000407.mail.protection.outlook.com (10.167.241.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 09:51:14 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 28 Dec
 2026 10:51:13 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 28 Dec 2026 10:51:13 +0100
Received: from pc66231-2602.sto.se.axis.com (pc66231-2602.sto.se.axis.com [10.133.4.42])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 114A1B13;
	Mon, 28 Dec 2026 10:51:13 +0100 (CET)
Received: by pc66231-2602.sto.se.axis.com (Postfix, from userid 21940)
	id 041E7305D283; Mon, 28 Dec 2026 10:51:13 +0100 (CET)
From: Kanak Shilledar <kanak.shilledar@axis.com>
Subject: [PATCH 0/3] Add watchdog support for Axis ARTPEC-8
Date: Mon, 28 Dec 2026 10:51:00 +0100
Message-ID: <20261228-artpec8-wdt-update-v1-0-35cb63fb00dd@axis.com>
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
X-B4-Tracking: v=1; b=H4sIAAQxMmsC/yWMwQrCMBAFf6Xs2YVmi1r8FfGwJk9dkRiStAql/
 27U4zDMLFSQDYUO3UIZsxV7xgZu05G/abyCLTQm6WXnxDnWXBP8yK9QeUpBKxhuHFT32wHSUwt
 TxsXev+mRLFbkqA+ehU5/WabzHb5+t7SuH/RA/yCDAAAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1145;
 i=kanak.shilledar@axis.com; h=from:subject:message-id;
 bh=rfl+CfVzxRFnfzvLy8/M3OSLnSz31sMfVZGpZax+qxU=;
 b=owGbwMvMwCV2JPnG7+2HZqUznlZLYsg2MmRLuXiV5eglAW67u4nLrWZPstCMODnjZ49bo29i9
 rSI/b99OyayMIhxMViKKbKcM9oevT/5n+4caadLMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU/3+FMN/P6ueR9MZ3kxgYmWcqrCC4x3vv2oTpzmqP1Q8WjzmTOmQYPgfJLCdzUT
 x9Gb2lNo5y5q2desHBBtunxKbY/tcMTS24AkjAA==
X-Developer-Key: i=kanak.shilledar@axis.com; a=openpgp;
 fpr=CDB0F1C8EAD5B522C7B3A77928221FF065DB55F9
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000407:EE_|AMBPR02MB12041:EE_
X-MS-Office365-Filtering-Correlation-Id: dbad9260-47b4-4435-521e-08df64c81ca1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|7416014|23010399003|261223233116899003|82310400026|1800799024|18002099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	I487YIyOUiMNJVmBy0uXRg928EyreVb9z0eWnaov9cVmiY+tgTR/uOV9sB+mEvWdfTTC2l1t8JiCv0n9OpwvrcmMgcDpQksHcNaOydvHoAFISIfCZdZ9fPX/mMmeWOp9UsbglUQ42xhbnwf9KlJ4RBdxc+RukGG/36A02m2l+L6HkrU0Rc93x8EHyeAFjsn+woxc2/DJSqwNiN40Wm71TPcL9P5qsCeClkbo8hov+5e41/idch+u1iBVOggJRpb3nZheK3RiPGfl4ZAr1mO7IpDTavGtjzErllrINsm7b8X/abW+nXOM7nT02//uRTfaqJFnmMON9erBb4XigYnAPy/IpjiVoZ+bT+e6NTHQHmlSZHkMhA3N0Gko1K3h+kYdSoJgfGL6xaBPzFJ4xUOy4PECr3pzPCS753/xUtOmXpg+HxJ9up0znhcPHekQuy5LvDEJDIEBysqbyKkAnFPce0tJmvarzvpYg8fb9AcXDsELYfw+TqQ/rIwiRT2uX1/Fw6QXTI53wEMQ1t2Vji6P5s+qrrqUVrhBoDxkEzaIDeXj1UvJ2UdB1/Dk5fnxvmOiKqKnY8PSjubpuGSdPRh/iop+RdLzNHBG9Y/nnm3T29xhLY34btMLLc2jqPstmJrbHkLAvGZDvQBaPL1vf/ElIZU1j0oBmW1cF1d5s/6KnPrrP/L7NRsmn+gkp7lVPMbXGrMTUzPzCs5Bw+dcWtYs+w==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(7416014)(23010399003)(261223233116899003)(82310400026)(1800799024)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vfiGWgOsilfqw5LWdHEhNHJxOoTH3Di1YSe0q5VCO+lzhHQjN39xeR8/QYOxdTTtSCLw6Nv81QZK1CK94IODXYHOyMq7YamCb0bFNxveQhzHCkt3GGwHE+rU5glnyRsxJ55BfWg/hFHlr4EFCplag6pa/aU8fGUZgdfxNhgg1iAhdhSZd7A72ClVDhhP+w3+/xMGpJoqxYq/ITiy4msg0ZUYkPuZqRcm+t53M6S2Oorj4V9h28ci6qsOynJ7ZX0sKtn6nT8Ji3LnsB2W3gXynOQxeY6fzGkN+kRRSf/dYoOHGx4GduHIMpdQ6/+xyW183S6+3gAN4/6+rkTEmNy++eUXt2rx9T2GB+uk6Zz+IwsnHdVhDHP9W3fX91eV5N7XGTh1s+ksUN6PKXoAIafhXDg/uVL/PIdMzX7aK5QtqMNTyG6ShcOCSvNMzIj0eg6D
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 09:51:14.5566
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dbad9260-47b4-4435-521e-08df64c81ca1
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MA3PEPF00000407.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR02MB12041

Axis, ARTPEC-8 SoC has a Samsung style watchdog timer. Add the missing
watchdog and pmu controller nodes which stops the device from resetting
after some time if and only if the watchdog is enabled by bootloader.
ARTPEC-8 watchdog timer and pmu is similar to exynos7-wdt and
exynos7-pmu respectively, thus use it as a fallback compatible.

These patches have been tested on the ARTPEC-8 Grizzly development
board.

Signed-off-by: Kanak Shilledar <kanak.shilledar@axis.com>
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

