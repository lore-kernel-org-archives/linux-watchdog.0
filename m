Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627495;
	b=AQKERX3NiPDG3fQAriSfnRaG1XnxhREgty80sQqcQ29liMByx++2lmKHLDjhEQYBut70
	 HrbK7foM4hxiQD6jkMatUuMukkAjG5s2pxUH0XDrIZqSg2mNmV6M2FuzVHJXCQKDsn0r/
	 HpIwWXFN/1L5HTv6iZ+Bmv4+a0Whs7l42MTbUuN7MEg5l0WAk+BoJwi3E0uaTdPiPRpqI
	 +O5t5YWWfa4rWHa1E/6tZmY9MbelfB7cZpTnxyilBBFQ0pD6frpDz/iOhurqamEh1rqsR
	 JvyUOa4gYiXJgWiufsuty3Eru3s80fd5FONIrFguBYpw/3fd53t0uW30e9H9jD8uj3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627495;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HzrSPw62nig1fQ38OcCz4XtJ4nZL8vIGk36T49UZm8U=;
	b=PNXQ8dR9qkf/4EjpAJ2h4hnEoA1ufNh+go1+U9EfIkAzyZMXUA471qdJq4/S55zEDika
	 7luNUQA26FuPDGCrxilCZMIRUo75XH6fXM6NmnXoZP7iDeMtk/1bnHpMmyPbZiecI1fb7
	 PaERxmBM83Otb3gCV7uOV54EkfrqorOtM3dB68UEOk2zWM7XEOYbhE4qxKTCarRuCQo4z
	 kWkIJSqV9E/9iJ/bQ4vPvArS02a3+4BBwODdvqgCHNsKrG4J2wzRApOaRNA22dAshvNja
	 QQqf4iQA2FHSfHT2yzEI4NHAo0v8TrVHY4F6nKSItp86/8/fkLi+dcw2I8MYiRZqE4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="JQpG/YDG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.45
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013045.outbound.protection.outlook.com [40.93.196.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23E0606A32D;
	Fri, 18 Dec 2026 20:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JQpG/YDG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X+N0e1AY3B94GOFJIAZzWvM/9hVkvv+a1J7IRvWeY038kHZcZa2nb2CuOTchv2f4pEABlbDlbIo/9DHlrXFIxIMivuLd/swJiYD/BHy/ZEIcoOi7xBvXdje3TwRrhr0VKPGvRRB5UflIEa9fm0zBq2rqYAZ3eDj9KYnysTkHKmRe430i/YfuDJGSFQ16RX9U2R26U/Jg4RFZ1V/bisCtSRHnNinLTwTQkczlJ+1/o5dnl+h+U+YB1jaK/gN/KP1YZ1FUGt46dXz4UOBGHBkwWydrUs9tLLiujIPGJASK9pyvxGEfX/kcSae8zsgxMqxFgx/maDCW0/r3NGr1/KDnkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HzrSPw62nig1fQ38OcCz4XtJ4nZL8vIGk36T49UZm8U=;
 b=IawTnFJ3Z59/SsK5bj+4MHSQeyFefdloey7HkDoMYJS8cyl6gLBCOWaID4IXRmky3dkl/Kgbn69puGh7dap0rop/jJNRMTFZbSlf55eknKQwKeZNZBQWYgqWaHaZwWaFWgwIgjpHlV8e6Q10lcirGtNBSKEaGoKM5jbVwhyYcke3a9BViCraiQBwD7Sbs5TXMFFUNN9mYAOgTCvG3zkftB5+NhKbWnvvcQYu2nD6yPGPbyUrWi2drY8Vb9abYxueHns5iiYuiQRDR3dqzc9j6rNcBXXLafo6Sunc8OPUcwjVfYOmLFSOqoSPYyHpmILvp/NF9Kh2J92Cx1lIB7x3Vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HzrSPw62nig1fQ38OcCz4XtJ4nZL8vIGk36T49UZm8U=;
 b=JQpG/YDGsaxalc0mW9sLnVIyvyckky157g0pkFZuiAZwoJHzuN6ZBtDCR4NwSi+WrqfwlUFdAAXN18xnaQlUuoXK1FAkZ3hakDaymHd8ay6wftVP7YsHq0872BhuIS2E+zV7u2ivebCG9PzMJVRCvbyQz19hsVnRkS2wlOmg0mBvi8fPIQeq/webDisxHOqWRr0l5DIADmbPD8WbZwVkXsdoEc1AejOB8C8dYsP/lFPpbmenVFdmVVcrLblvFM4n0iVYkabx70UC8gE7YNVeTY4tf616YCjACct5Oo6e2TMoNQj5mpPb3hwIyqf3S7K1d7+I+hyT1C505y83eDsqDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by CY8PR12MB7146.namprd12.prod.outlook.com (2603:10b6:930:5e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 20:58:11 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 20:58:10 +0000
From: David Cemin <dcemin@nvidia.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bharat Dintakurti <bdintakurti@nvidia.com>
Subject: [PATCH 0/2] watchdog: sbsa_gwdt: system sleep on the MediaTek implementation
Date: Fri, 18 Dec 2026 12:58:04 -0800
Message-ID: <20261218205806.1983388-1-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0113.namprd05.prod.outlook.com
 (2603:10b6:a03:334::28) To CH0PR12MB5089.namprd12.prod.outlook.com
 (2603:10b6:610:bc::8)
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
X-MS-TrafficTypeDiagnostic: CH0PR12MB5089:EE_|CY8PR12MB7146:EE_
X-MS-Office365-Filtering-Correlation-Id: 99c98676-5384-4235-927d-08df5d499ff4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|10067099003|56012099006|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	yq/eftlMRp89fqhAmOTaljEcDMQPJpzPhPiJjEEa1iLwM3hVBJ1iaSzeFFKk7RsQtHtD8MYRnhD6EPXJqE+ogAWuSGFpMJhuMa+q9U40KPeV65X0J6v9mhtqXUVxcSFbgPFqqPvlrH+Uj105kFWtyqh4qXJKZ01DASJmoyOcI5w3c5cTnv/8AnMH2dtx/rt6Onk98WRiVOamQqwKNz3DK6Qff+lIIvKSqwKCYBQlrnUot2Vw9EJwvDcthK05GzKve5rpNUwvdaK3v6KB4zQeGjiVI66DvWzebXznF+xWwOeAOJEExUiu9FH3X8usEx8rzZVh/A11wVU05Ypel0nyCDKgVWVYn40CLPxmTUCMEqvpbpIo1ME9BPARg/rsewkLZQtEuZhFyijAWTmECWTv98wKWn+HpqgC/Qd/dsUKNXL0OETjc3IUVsOEbfYL+JatzcrfF6tOaOzdk/eEXFM6qTVrhVzBISuPjhxHyCFaiAeCSkfZ0K3iz0soItEVFzo7Ts+452t8sB7BkMXyAE9TcWCjAQoeXDWdzST7IGF/eqbY+LgQs08CU/rGUl2iBOwg7yUWgwkbaIIGIJtOJ+arv+EkHuyM6/KJVpQ4HX/qqC6h449nBI0YkLzJZBxNe1BL7eG3welfFUO7jpFdoODzQIwf9Pg6VpSL58Mq/gQYSw4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZOq8NHU8tgYIb+NS7vHTET/8akpolsxdS5NntQ8CpEcrY7otzkYSPWwK1G4r?=
 =?us-ascii?Q?1zbKNeHfNVrw01QoFPrx6eAOtpNIRm4zfCvyHq3EHFH9tqgJdjxKGlj6g2eT?=
 =?us-ascii?Q?aW6UQqyvoj/3t6ItWeBrlfQ66tTWPKDhXyQ2/99aMIqeAwutDpSYZBjlOhsZ?=
 =?us-ascii?Q?nCrEqEF5c+WJlnVBzHABJBhS+F3VVYOoNOGPEOu8LFPhOLS7FWBSmisZa9Vc?=
 =?us-ascii?Q?4sDMWIB2GrSmp7YNu13knV/4TuZ79VtTK0m8uZcSE4goOOsp0IZKvKB/0TjQ?=
 =?us-ascii?Q?1YiyHsCTzdd2zATW76FGIL7wruQSZRWjchbOhub0PMSQ7Y1v0xFhoXMDAnn4?=
 =?us-ascii?Q?oP8upptSsaJUthqeKEZ5eP09gKj/J6gyZreTYYm1Gkc3PjOAcAXK+ontjk+3?=
 =?us-ascii?Q?aKkvuIfJL3tmAZsqURgMscaZTalKPN/KrDlPvL0+8wHh5FPC9KpTHxuICCZl?=
 =?us-ascii?Q?c7HSoYsXQSEVg2VMtiYUuZIkKiuaVpVlS83YJ80jv8KS11K/6BXFzYOyfzTC?=
 =?us-ascii?Q?k+qt0fa0yJ4v7+sSbGDwUjeIcMbE5M1kSKCyY6s9HSPlfP2vFEIaqRTzzcEd?=
 =?us-ascii?Q?r7oYR8+qa1UMZbzshyxhUqpSGl3zoszKSede8HbX6kHbj069+MKuzdGfngJs?=
 =?us-ascii?Q?iXRGX6V45kQuyFdWZoib6LivV7GzTNlUKDmHEgiirU+KBzmrmlQ1vOvUjM/6?=
 =?us-ascii?Q?BFoKeW+Kb+F/gyel0fDiFb9W24hcpz88M8j4J5Utt95cWL8fzOy6Un4x260j?=
 =?us-ascii?Q?gQ+Tn0N4jNS6cT7c+tGvhfedT/gZylSN2XIBLpLx0GQA+lrjgGb2ZRNc1cCx?=
 =?us-ascii?Q?tPJocg2y20lby9XbOdJx6On8LrapstpKK04Ji6aT3l0NjUdmbyYhg0fNaK5l?=
 =?us-ascii?Q?QT+xXYMY4VcO1DR2Sad0+KdZz+03akRdJx7k4Z35BSXqomAQi8zIdSu+CRBe?=
 =?us-ascii?Q?gbC3PcpyNfBRJ3A3q00B3iza1s4SZP95AXXipWINfdy4tY3UDyp9hgAIaGLS?=
 =?us-ascii?Q?6QJk7xaptO4iGSxLH0EvVHXt4zaxnC69T5jBqgp3VX0La7Ohcoaw7HBrKP7v?=
 =?us-ascii?Q?jG58wvkb2EevV+DS45gGTl1zt2hkq8U8FIlWXuh3POXO5wxA/xKtSM+ebNlA?=
 =?us-ascii?Q?jeLsUrxERJP6CriVhc0kLyybFf4pEwkNiWckPQxetbZL58UtdxW2HyxfXRdm?=
 =?us-ascii?Q?hZe0Ux6PALVysVgJydFD1LnbmFhTxq+mN9rJjlpuX5hZtm3BHB7/dWhDMz0M?=
 =?us-ascii?Q?OoiMhMDnK8Yb1eoSv3bo2qIYB3SYKc15efpRNO4FPft7uxSxtADwY28vC9EF?=
 =?us-ascii?Q?YFOKhaZd/w0B/Wa8miMBDdov0lmoojo2M620uFJ8ztyuMPczY4f9AmzTTLLP?=
 =?us-ascii?Q?YhOnFzd5n3zGcnthlLjADX6FKB6pc5iaX9/XUYU3kSXgtKv1UT7Tyok9Ft0Y?=
 =?us-ascii?Q?LP8jUwLErn+hRT2Dzp7bBk9NRxbbMKoPKrS1TP4PQonaivVVBPPPBN/S2Jjh?=
 =?us-ascii?Q?JtWqEcUOVWgKEWFFXf7zWmxEJzWgIFz2+fmXwwESB63CYPecmYJnVw+BzIjN?=
 =?us-ascii?Q?0ML1bJ+PWyAc617fJvUn9Jo+nwHgz8GySVn95zZiAsZkN5nlaWBhY+J68nIx?=
 =?us-ascii?Q?MekLFEh+oCrtgQwQLrYxRy6Pvf6785lxOxCgAoHiW+6USCdvlrz02ZpGkQEY?=
 =?us-ascii?Q?/WbRhYJV3ZUZjkGdyTQij48s2Zidm3DnRDFqOHj9BfQW30FfgEgXG7Xpx4Tj?=
 =?us-ascii?Q?scr8n5nB0g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99c98676-5384-4235-927d-08df5d499ff4
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:58:10.9086
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i7+DNcGD8GvTxCX77fFYpdRYXh2mk8XqUjEJaLcXQsAU8965SyXJZ9MXvaeHrfKc2r4g6qNIP40V/r9NxjcyMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7146

The MediaTek implementation of the SBSA Generic Watchdog is used on
arm64 laptops, where system sleep matters. Two things in the driver end
the sleep early there, and neither shows up as a wake source in the
kernel.

Patch 1 makes the two stages mode the default on that implementation.
Its firmware treats WS0 as a wake capable system event, and the single
stage mode asserts WS0 in normal operation.

Patch 2 stops the keepalive worker of the core across system sleep. The
driver already stops the hardware in its suspend callback, so the worker
has nothing to refresh, and its timer wakes the system.

This replaces the earlier attempt to stop the watchdog from a PM
notifier [1], following the review there: no notifier, no new stop
logic, only the default mode and watchdog_stop_ping_on_suspend().

Tested on an arm64 laptop that uses this implementation, with the driver
from watchdog-next backported to a 7.0 based kernel: with no module
option set the driver comes up in the two stages mode, and with the
watchdog enabled at its 10 s timeout, ten suspend to RAM cycles of 30 to
80 seconds and one suspend of more than eight minutes completed with no
early wake and no reset. Compile tested on watchdog-next.

[1] https://lore.kernel.org/r/20260912182107.1156221-1-dcemin@nvidia.com

David Cemin (2):
  watchdog: sbsa_gwdt: Default to the two stages mode on MediaTek
  watchdog: sbsa_gwdt: Stop the keepalive worker during system sleep

 drivers/watchdog/sbsa_gwdt.c | 41 +++++++++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 8 deletions(-)


base-commit: 679a863b3e2f20e25e510d628fc27b610d618517
-- 
2.56.1

