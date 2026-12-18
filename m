Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627497;
	b=pYcOXE6WQH82UFV66Qd5kuTVxGro8JlN6WQVRPBKa00B5Y4L4lX74lkLfeoHUh9OtdQn
	 SpzzON0qeYpEioP7Tt8bNRpbX6PRuVpLRDVcaQnW0u0CdNW5wCJ6HN4jHHiaP3N4JI0PO
	 3CuWEJCMkMXhneygz2cOaf+A7/1h9rLmfLLB6MJwi/QQp1i7gvOo8fIb/GN8Bn5BklYoZ
	 BGU4STK1AVZCADHZbJPDDrjeYLy6QnFPNy1ujO79qhUUyUhQ1jHJ7v5AJ11oo01AEcFl7
	 W3IBrcRfciCSfL10vt99wUQ/OM5wxmWvNhc9zpnv+PUFp0WYZhWG0rYspuADvmjMqPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627497;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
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
	bh=X8JJ4TnxNOpqI2TFu4BHwvUBTFvu+drzdm+ch0OHG/s=;
	b=RLFxlyfKyZ/XslW8zhD8BJhFlEB34te6sfv1wtCq5YoghJYOEmpsFhe8HSfJSSGWGTpL
	 /n0mzX3iK2Xpgi356Jci0M7QoUgK+BG+NyAYE/QCEGuj1l6xap2MyOEU3+5RbXZB7O8ui
	 cYkCqCnFuIYe3babOMZVnwwdZ8W1K6jXvVu6Xw54vwqI4oOTQ+Sgn0Tr92tWEcLNolFOn
	 QP8cxxRNmlkGJIdcOZuRNmowrVW2wU9K1+/aD7h1jmkE6kyN92DuMqpddyPO5wTsSjjii
	 NLVMx8dOnXRYHtGgMYdjNgc4KchqdtzUCLPFciFn8oZjgo8TcnigxFg4bWZw6X2zI3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c4ymRomE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.26
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013026.outbound.protection.outlook.com [40.93.196.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE6F606A68C;
	Fri, 18 Dec 2026 20:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE6F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c4ymRomE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QErEaN6msa2nZNs0AXRAGcN+1qOwaI0YaTBFRkzQeH1LYbyoBXrSo24ezcGqNeen2BqWXuGPu0tPblroGEErjoZzwEl/uzAkEmY3pdZdFpJZnT44GDAEkra28lvArvfdAbAnapjem5aD/CEaNY35LCeFaYkg6IRxuCAQ359Vo5kRi8OwgsVauBSC1S6UqD5ERZCeyunXLUMObS2NToomCIMKlnFRs5y27wBnkP/tLYHllRep1xZidHvKVdhAd+5m086OOCqys6xMySNq4x6zCpKtrL2yCe2FwYZKsCWEgvaIbIvcjbNinrX/lHSNftNkj/wExiToDyyQTN2o+9fgRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X8JJ4TnxNOpqI2TFu4BHwvUBTFvu+drzdm+ch0OHG/s=;
 b=ra/oNYFGnMo6duF91uXLgTAry4T5GH1dkXy7YBsWhJSDnF+mWPsfCVtAEDIYjj/uXZRv8TwSJ9AYuWHIrRemnznXmxnuV6UvCm1rXPVz6AX6p0ncSzTTNxFvzwTyj/9pEV04S5gptWfXFIRsz2TsREZnrcnJfqwoCi/9HV1Zx4S2fTHE4UZTtm0apHZuT3iiDlQG1uaNbtaZeD1yyyw7U1iN56FEaXunip3RbrOM3RVZl6kywQDZryS+8OVANNp/Tb0MpXbgxrV3hgZXs9VrNPKq0qPITyJV5dfqR1TzrHStUDwmm7p9NlJqCnThKqatnWCxDGkxKkYiHIL6aM5i/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X8JJ4TnxNOpqI2TFu4BHwvUBTFvu+drzdm+ch0OHG/s=;
 b=c4ymRomEN+vWkSatZbjwkE7yGQ76HhNrOc6czf5x6t/ZjXvVvUFQiyaszJQfAURB8MZZU6LCpULh06dqMwWPUthPocrWMLoRGFJSMf7YVWXFOBHlqdyZa9HTdqhm2J7Ulet6S3hP89zj+QYZiNMn8gQoM2xalW7cDwmWwMg7H0XCbz6V2RU3AUMJy5ps+v/pTFtQS6wwp5BvroCzHraEvQ0c5kVI35uNfF0/9p6IyVhCZlA2k18HoYhCszsPmmi1KfhEF5RtRiHgDlyz9DIf2UfzxK+EUYjKZJR0tKGPR9c3iT8fMIliC+qzxU+/tPCkFCp8+5pNeYWoBDG2AXtllQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by CY8PR12MB7146.namprd12.prod.outlook.com (2603:10b6:930:5e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 20:58:14 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 20:58:14 +0000
From: David Cemin <dcemin@nvidia.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bharat Dintakurti <bdintakurti@nvidia.com>
Subject: [PATCH 2/2] watchdog: sbsa_gwdt: Stop the keepalive worker during system sleep
Date: Fri, 18 Dec 2026 12:58:06 -0800
Message-ID: <20261218205806.1983388-3-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218205806.1983388-1-dcemin@nvidia.com>
References: <20261218205806.1983388-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0114.namprd05.prod.outlook.com
 (2603:10b6:a03:334::29) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 31d83633-3511-4598-4b78-08df5d49a1de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	g3am/Q3fQl/5O3tHDUCqgJs+AeP8d8S5NBiDKX8OH2Oicnts279lRO/QwngD9VUtwu/LZKKBD8pWOhq2fkXK3d3Q24iY555ZUoJ8yYp7g5EBOW7t8/pOC5RcSvqV45mQVBtk15m+8U+YhTUAZjxhs6SczNh624zjiDiYoFPRblGuUgTz0GosLvssBhCVGj1BDNjdOp8TmsWyd3CRMk5tFGLP4oz0UeKbv3nFp11XQDTk17lerm009aYordg8xGNHmcRAedbMTl82mDiwGujUcUdHGvfzysaT6AmgJQNv+0IpkBBai1QwdnkLLZ0s2BLNnOt00V+jKmlsSnfHFSJ7y+Rw1A4TGjtOKjc+TqyIKJ3d2o7yx0a/qoVSrjoIMDBBuq9CZ5/Mi0PnkH/aF6tifuoca4fc5/7bI+HG+Yv19kUEuPx/a46efqCQC0v8UD1n9H0pf06LaoXE2OoOvH9Ya0c35RnL7PVHxNpJfTAmv29FwMMWrntbF0SuFjdSsjM57Ls3NYYk73ixOCmHIwRd82QEk5TAFdWOVvzL59pCiN5miEnTraQ7L3mUqchpgWkjsL+hImB6u9764xKLI/RAz2YN508gnVUdKZfODIljDFuA6JvErObnlckyqM5xTaEU8CVKdRG7qFFVnr1q2T7YjA41i0A3hd3qmYZH+GnQbWc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YGbvc9NuNu0tMzhjDe09nsZ4EObdAZfc0Oe6UuNDm3GUCKNP6aft9eJlGUh7?=
 =?us-ascii?Q?gCEjP8QqTSAGktMaytnuPF2QYCeehu9proxTcTskU8AXgi/fz/DaAdjj7JxD?=
 =?us-ascii?Q?A4ULqL00kUir4HOJEju54N1jSJx4i8fJ+K8B1b+1RiDEIkxWO5GQwoQOYkH/?=
 =?us-ascii?Q?0cKgz7dgnOXN1yRfEnqLRijdzSJSyXS8gP/oSjijtbjhX+U1w3KjqnVvNt71?=
 =?us-ascii?Q?6h0gP0JvQ7oKOEcQhWYJN3jJQyrrPD9IEYlJl19xewsl3sGOOnL39CmTypXv?=
 =?us-ascii?Q?CmKAbLmq2n0T/pLBduY9A0jKa3Uz4dno2T4ziCjDQaML91yfIoB43LfHkOAp?=
 =?us-ascii?Q?Yr1KKRRD0q3G4ZgmTOfArFN4ZCsjNoLYNdX0XEFnYIfdZRLwoM/gcD4KnOm5?=
 =?us-ascii?Q?V2hlYzDUPaSLsCFNHWNkC69Q0/jrpAWpR7HY9CGujUbIaL9dMaI1D8j2tKii?=
 =?us-ascii?Q?TAZmyvfxTz1eWwDN2Z4ejFomJIPBIpOpgQkNVMTucnjxDswebL2X0hfMOAam?=
 =?us-ascii?Q?GaCLZrvRJro84Sv5gb8dKoguYxfukjz+tG/khiH9qwtOeLduq3d+vQfFPDnZ?=
 =?us-ascii?Q?BGN/cY44MWCFyK2I8Tiv8c8uG6ctMjX+mkAPfsNSASpbzZpbeYgUxrgkhGaY?=
 =?us-ascii?Q?ulcLChfp+LiHNRikniXhQIuaxvzFz3k50/SSE2CFGNrINGQVBIZ6Bo02X8ul?=
 =?us-ascii?Q?Aq/55II/sadjX0BBlYO2Fv6Fw1vbG+qTP2oD7HYEBKYkvZW1aVK+TJO/RuL8?=
 =?us-ascii?Q?0rvtBbJEppcrGpszCVdmAPxZ0rJKmh+MoRo2F8PCc3CA1h2X1JO/T9Hee5RY?=
 =?us-ascii?Q?aSb8QnkQLk7XP4z70612Sbh22seAm/m6RGnAnxOApcRCPQh0DQmvsTcXxCm2?=
 =?us-ascii?Q?N/H6z2CkOPbh/X4NynLO6g7zyWl9wEWvDVG3hkCiiuVUhXZPzuHmlNH78k4E?=
 =?us-ascii?Q?1NOgIl7AKNEX9/KxxXtUgFP0dMnuJuRZBC7FZ8TrRhiF5eCcvKqBaromaanM?=
 =?us-ascii?Q?/MdrNeuL4YFkh9yQ+0AQM49nGuQfJSfERznsEHXVXxcm9dcJMBXrA9wlufBp?=
 =?us-ascii?Q?zby2JUK1LpGb5OdIrNGiuGRJdW4aGItOH0/BH621eBerE00UTmjIYnii04in?=
 =?us-ascii?Q?hMKeWtzogGIm3SWVAdB8HVAOZS9VnXZ1x56EuVVslfuNlR2mn3h9ohjrrkAq?=
 =?us-ascii?Q?RQJF5wIPW2rdNsIVfFurM/px/xWpq6NeCH76pCk+Wq1KIBHUXqZt/1wlQAMc?=
 =?us-ascii?Q?1mLoyDk8aRjVY87wTY04PoFSaj0/eLyqkLJZ/wqE9RlD3KyvtdWTIg+0XXyi?=
 =?us-ascii?Q?dU3pRxe7upPxP7wib4P92fB3pkZUJAw1WEvUAjwuy0GRlh8W+QxsZw+nKkkx?=
 =?us-ascii?Q?p5oQbIRmXMvHdP9JgMyCN7VBIRfmR6d1E4tejlgNkuTHQkUFQh5nOlKHXljn?=
 =?us-ascii?Q?Ix1v7GkywyAxeErMXEqt8ihVL23lnCoo+OSRGvuXI2tQJ3OHS61cBCdG1q7A?=
 =?us-ascii?Q?4ieKa4HOOSuxe6AHhQsRUwacTpeKCquH+sCGerc96mzKAz1Lu9Sgb1b4v8SS?=
 =?us-ascii?Q?P2jfe5ik2nrwxTHFuS6BEJuXqotmz3CkpbOGJjzMmTxA8bOslDQ42bIyZhWK?=
 =?us-ascii?Q?l7KaGB36Eo1hrm2WVVTUG6xcdWiozhUxYjfRpnz72JuSFP2/1B6UMHFAw8KE?=
 =?us-ascii?Q?dJRvYi9xKDUeFbKRkBF6D6VMhhthj+EC8PJtMT0i/xfMR99LEqnXzQxZwLm/?=
 =?us-ascii?Q?4dnLjXaayA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31d83633-3511-4598-4b78-08df5d49a1de
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:58:14.0920
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q1lVozLvz+GfD7aat2SlLhfLUnl8IOIA6qxmzfZ8c5Ug9dCuevduv5KtKd3hieQi8+z+z44IL0HihT0MW8plaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7146

The driver stops the watchdog in its suspend callback and starts it
again on resume. The keepalive worker of the watchdog core is left
alone, so its timer stays armed while the system goes to sleep, with
nothing to refresh.

On systems where a pending timer is a wake source this ends the sleep:
on a laptop with the MediaTek implementation the system resumes by
itself after a few seconds, when the next keepalive is due.

Ask the core to stop the worker across system sleep. The core sends a
last keepalive before it stops the worker and restarts it on resume,
after the driver has started the hardware again.

Co-developed-by: Bharat Dintakurti <bdintakurti@nvidia.com>
Signed-off-by: Bharat Dintakurti <bdintakurti@nvidia.com>
Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 drivers/watchdog/sbsa_gwdt.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index 10aaec2b9f40..30291c6a6f57 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -426,6 +426,13 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 	}
 
 	watchdog_stop_on_reboot(wdd);
+	/*
+	 * The hardware is stopped across system sleep, see sbsa_gwdt_suspend().
+	 * Stop the keepalive worker of the core as well: it has nothing to
+	 * refresh, and its timer can end the sleep on systems where a pending
+	 * timer is a wake source.
+	 */
+	watchdog_stop_ping_on_suspend(wdd);
 	ret = devm_watchdog_register_device(dev, wdd);
 	if (ret) {
 		if (early_action)
-- 
2.56.1

