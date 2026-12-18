Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797627495;
	b=gnAd8umszWbA2nGXgqpul8yVqsM0HmVsA6j+KBNQrMV2tufk4IIg/zkWb+f7cv8Ur+EK
	 z5z5glMuaONoIngXz6ZBRomXaV3GphJ5cXR1xkonoln/EehuoPgc21l8GftIuhLzyM6/b
	 dOwm2uI9PCsqw4pVhP/GNpr5rpkZy8HLq3bDrN2DMPTG7evrV4JOM5m1GpbS4Od8XMe9U
	 Rth5i8gczYK/E5E+QudsSxZPe+Ft9EtIHx92zTZ5rPpeooPYd6zhaLnmejm5hydXEEj/H
	 6obRXeiid5novWxMof2Nz+SiqovWhVe0i2/fWyaRbsf5841UoyjsEckaWoO5WqcGOKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797627495;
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
	bh=QBQ2QzjswoR4+Bwo0ZQ9ecrkMJDd/fEjZopAun3VU14=;
	b=La4JPR1QE4RuUJDqnY+LxjEDu7EqZUIjnjhdv4j6wcS3CegMqozscp5PQqIlfD5ydTWB
	 JGNYn+RcJu8S++dUqyXmTzHQN1waeD2ZqwFmF4h5MlgpFTisAyRF68j6vG9slKDrulcuh
	 W+BHdbpAM3qqge4Ea21EolnMFKL4NJfbBtpGMJg/rC9zO5wn7FJOEqcB+kD8gywxp7yKe
	 LEHvM1tD9IsJ2g79ig3dNg03Y+T9oq3dvw9T6AicxpPOK/QDRdO2ETY2ByuRo3+bsCxVT
	 YhNA34rbtXLyvnhbvBsEUEw0fUR6mfQCeZS+NOOK/PqLCkuyYHnHrwmqp0hBa8IfQ2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=toBAnHqO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.45
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013045.outbound.protection.outlook.com [40.93.196.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73899606A332;
	Fri, 18 Dec 2026 20:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73899606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=toBAnHqO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NtW3+P6cMVGTTX0a+vX+PMv68qgrk/S3SJtQCWdep+ZVMsHFaqST+kffrssOJLdAfcvtj1L7ubn5Ab3WkISKmlOXhUB3h9P2YeeTD9c707waPodKM0GMvA4whhS3AjbMbTqOa9tTQpfm3+j36zgpNiB5UPkIJVaF5qUIdggIzW8BiRHltGDCSbU8NjShA+D5IiYRcoIzN/I0/GBqtNbl8S33/lanIRWznA9stCrxONuTEKxGOHk5mm+OTPlvcpsGBHDcCgmNMfKktC6o+KqbnI2Odj6w3rxw2HxNe05V2ul3ZxAdd3+BnmFDgqdaWFbIfJJj4iINg5tuumtKbaX8NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QBQ2QzjswoR4+Bwo0ZQ9ecrkMJDd/fEjZopAun3VU14=;
 b=P9Hp5KYBPYDf6mGAdmlw1S+UlGhiAklOCz+ifxZNkEd7T5dhx0z6ovntV25fkRcIKPghTQmoeG+5iSIbS2sMn8iPIK2R0JRlcW3qB2BFQ4K6BisGowhzwY2pUbk6fsJ5gXTMz4EGfAK65e5xq+m407Nb8JBDmEr5Ck7ELLic1Z0lzNQNmcupfp+CT7O7FNLvycVWEZLF7+b7rU5YxvHr1uMp71cPlywlmJriz8fqLTh46dWHivFHqfF0koMvTFX/xC7ghp0o2YDDRy5q3CTCF+7DoYJyV1MEgFi7kwbjbxLlvk5JJCHwc4lPgeb5m8TR8Hcy83BFioSspIeqU0JsHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QBQ2QzjswoR4+Bwo0ZQ9ecrkMJDd/fEjZopAun3VU14=;
 b=toBAnHqOz6cXBqZgrh1TxhbhncFgS4wsjDZotu1oqLe5FAj/6ePGVsk702+xxBOXfe3jix2yURvKQsJavJ7UmrV62zA45TFIoOSj8rGRRuv+vm2enwf7YekAZPDcdSFhem8BeyYkD7qd4oIsgj/RCChiw7XwHya9HXvRClVDtwxkZRnyyELVBSNouZz49Z4zRNZnZp4My8lHMPKDwviCy6RRZAeUkooQEG/2Ci3M/gzZi/5GN6MDZwxf+BuOhS7ZS5nZUskMUXcUXXW0OdFkJp4ttvtj9phatdODnaiw9D2r+NuNqddb+v5c1fy+aQAUuvccKVykUZJtWhIZyfcMMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CH0PR12MB5089.namprd12.prod.outlook.com (2603:10b6:610:bc::8)
 by CY8PR12MB7146.namprd12.prod.outlook.com (2603:10b6:930:5e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 18 Dec
 2026 20:58:12 +0000
Received: from CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6]) by CH0PR12MB5089.namprd12.prod.outlook.com
 ([fe80::cb31:7ebf:51e3:d9f6%4]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 20:58:12 +0000
From: David Cemin <dcemin@nvidia.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bharat Dintakurti <bdintakurti@nvidia.com>
Subject: [PATCH 1/2] watchdog: sbsa_gwdt: Default to the two stages mode on MediaTek
Date: Fri, 18 Dec 2026 12:58:05 -0800
Message-ID: <20261218205806.1983388-2-dcemin@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218205806.1983388-1-dcemin@nvidia.com>
References: <20261218205806.1983388-1-dcemin@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0005.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::15) To CH0PR12MB5089.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: ee8d2a25-a221-4479-64d7-08df5d49a0d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261021123027099003|261021121427099003|261021135927099003|261022075727099003|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	WExad8N1tBVeLF6762qt0skoups0Ve65czVfL5imTmAdVrAeU3wsbmhN5kjanf3Xt1wFFGGVhkwbFR99+48+anHr4u1Y1Vn8ZgYJWPvJ4nY5pPTWj2ArdkbpqeL2Rz7MULBJ247Ve/5e/y8gW/4ZEzeft4OKed57rn/muNz+EVh/ddQBrXQEz5GOqKRxNOc+9AiIPXZZAzVmNJ1f5X1O7V4RCAp5r3gUOFvZC1VXCv7AF5939v2ZZFJRtoS3v9YNPVA5WuCaNPoOfPWnBVhFs1UcfH7ffy2SgbMYvSifX7vGtnq8jpS306cnAu5E7k/Yrg4ub40K2LY/0FoQ63NIbaK/unzWruba5xiOZpqC0qGxGdwtVhP1q1SqsqeuBr+R1Vh9wl+DykmOsUf/RyzBCw13V3cOGvcJzmIgrMjkAQs/SRm+99/gHLfTCxFCDH2aGJK58Dhrs/RfdSZeVg9gigStPOdm3cN1dbattXBWT9Itcri+vyq5MzFEzlqoAQ1XXpoAxgOnQpTM5+Q6nq2jePQ8qC64tDX5XoDpp/ZbqKmb1913hUya5iRzjrPVrGcz9flcGVV0nntjcuVnvd6850lofYFBYW5Ld5IbUIP40qc7q2bsac1medWMJMnaKcP0f72I0W14GJvr0QqkMMU3mk6X6w0qF0cfbXWp7GNZo/4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5089.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?e+gCkXVQYUQrugy7IlhTQo5hXg75s1n/yvBYy2tJd5+qbzlNcVPEHCGAlLD1?=
 =?us-ascii?Q?1B5tNbmnnrnyZg9M7A1uHtwcn2yGgk4XiZVcZ+HXzhnKKMZ4yppaCaLzq0kr?=
 =?us-ascii?Q?bgFUnuk5/Dq+hiiuMEHYRl0irKkSm8foaI/1a+xoyHVk/JJp6pmkpITzHLlL?=
 =?us-ascii?Q?LTdZczFYJC8k0Up7fqI8tBM4oK+ebbcU1SxIWOQWKGgJYcXxX1zyDrUP/iDM?=
 =?us-ascii?Q?/rOgz/MlBNeLwsMD56BE+PG5m9SBlS3gN1fIR0xCi+d/Vk2j2zUh/mMYp+le?=
 =?us-ascii?Q?nXMLk40Yt35TJ0Jm37sT+vozf64ET1Wox4H/V38+yjEvt0qB2rxTxYbYz5GF?=
 =?us-ascii?Q?0LgQRP+GyQn9t7GPrL3b1cgbLzWRsLHpxJe7LWr08H2+Mm5VkHaXUGrGnIpo?=
 =?us-ascii?Q?F3vtbGRxwI2qp70bfyJHWqU6A56nHlPaxFoNcR8KHlX6yLcBZoTSGtIwjvgR?=
 =?us-ascii?Q?JgzmO2vUcdbQGH2hrDq+6aZ0lF2Ivn7QmSu6IbsU3MEJW2pgmT3oon9orblR?=
 =?us-ascii?Q?pEVB5iUOK+dgzvj+sYViEMuPk9jLBn7iy/IHpRQVCgmfjw1D4ubXz42ZrXCh?=
 =?us-ascii?Q?sP5l9+ZXY79PvC747AMQN3DoAj0kVr+3aoKIKhDjj7wSW9HKlugTugZCyP7o?=
 =?us-ascii?Q?308dgY+k1bPfadzXr2bNiTw7+bEWCeuvHf7IcrO2IB96Bqm/wZtCmccdMsOX?=
 =?us-ascii?Q?gq/VpcQpsaOvk12Fd4cVYwV0oGJPY2rv4RQetR/OGtLOhJiQF1rQikA5NpRF?=
 =?us-ascii?Q?CDSHO3XsdeMTRA5Fs+feEpC5aUZ65oN3r7XIKTojEBz1xpgUmDBJJwnpjfru?=
 =?us-ascii?Q?EiY0Odna32WxuHaXZOzj39KvKqldQuIwv/0fn9wYHihuw+QN+Rmc6oTemEYc?=
 =?us-ascii?Q?YEeATt5yMiNkF91fLc/T+apw1fbMwrjmPu0jQfOLn0JXbeFAk7AJ7KnHKWlQ?=
 =?us-ascii?Q?uPNkbYlqgXLV0Rda4YWRVIspT8J97zdEoYyt7VFXgLK+qsuVvxqWX4KEJTzW?=
 =?us-ascii?Q?gPdFqK6YY0LjZdJ9VL3I6lViQnWg7EKtqWfZhjstrztMwSuARBWrZSongHtn?=
 =?us-ascii?Q?fs79TY5lAkapshoPJPs2SvqNAX0bFweEM+itwxn5B+A/OHLN8yWzRCyBxf+N?=
 =?us-ascii?Q?0jQQfkpYdIuhMaxOUhWhUsXPOPHSNe0YdHe2sR8L2ShkZOcnpaTO2xldOgXt?=
 =?us-ascii?Q?C1emdEOAL6YmS0xR5xCV9aGKXVLS7w7tPpNzrd7UOfTFSRrAy905j0PdMLPL?=
 =?us-ascii?Q?L0TZayskNshPDCh//Cn3SfaE0qxURKt87J5ydHezkfhvvS3zVo8WHsGgKW1Y?=
 =?us-ascii?Q?ttgERYUnrhNFPj+8wjx93W2nUHuHZe05IOEnACiCQsgxNnXVBWcMW0rN8ijP?=
 =?us-ascii?Q?7FxAtUZ2Buh/TrMhBPWL3uI/g/DE25k2dOURoie/mi+ybTgqsTNPAtRkT3AJ?=
 =?us-ascii?Q?Cao/5scj47bZYEdLlpzH3h7sYSOwEVPFyuQGQMtS0dL1STnb7Q51CHiR8ane?=
 =?us-ascii?Q?ARRRixPhyW+XOFMSRiKG+Uf4gVGdNymSvJkxgCTszmpHLBTXQ5kj0+kjUnOY?=
 =?us-ascii?Q?IZctiK+VpD4rOHyaZCsL/Vo5us8VDpxmIeBCdv0Wa9Cw1dX3LPaMWL7RfDEM?=
 =?us-ascii?Q?GXgUekBxF8avTpiZtPEn8gpeccsakFgC7dNXsqZK/WPpX5Eghk/XngmqIErt?=
 =?us-ascii?Q?GuIkUGR9tto1E9n5R9ourFfdjTbsjMdlkyeJ3G9mvJCIp7Oeq3m7BX6xa152?=
 =?us-ascii?Q?1c7ioE1qMQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee8d2a25-a221-4479-64d7-08df5d49a0d5
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5089.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:58:12.4033
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ux8+/2tzMDLSy/sXroI3auEr6e5J8OQ9TUO9uBrY1pTi58OSNsSZlR3jdXxs3eKU/9GRYk0uHY+gmB18ZvVKGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7146

The MediaTek implementation of the SBSA Generic Watchdog takes WS0 as a
secure interrupt and treats it as a system event: the firmware flags a
wake source and arms a timer that survives system sleep. The firmware
expects the OS to run the watchdog in the two stages mode, where WS0
only asserts when the system is in trouble.

In the single stage mode WOR is programmed to half the timeout, so WS0
asserts in normal operation. With the WS0 race workaround the keepalive
is deliberately sent after WS0, which makes WS0 assert on every refresh
cycle. A WS0 shortly before suspend leaves the firmware timer armed and
the system resumes on its own a few seconds after entering sleep, with
no wake source visible to the kernel.

Make the two stages mode the default on the MediaTek implementation when
the action parameter is not given, and keep the single stage default
everywhere else. An explicit action=0 is still honored. As documented
for the two stages mode, WS0 then triggers a panic and the maximum
timeout is half of the single stage one.

The mode decides whether the WS0 interrupt is requested, so the default
is settled in probe before that, from the implementer field of W_IIDR.
The fallback to the single stage mode when the interrupt is not
available is unchanged, and the WS0 race workaround is still evaluated
after it.

Signed-off-by: David Cemin <dcemin@nvidia.com>
---
 drivers/watchdog/sbsa_gwdt.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/watchdog/sbsa_gwdt.c b/drivers/watchdog/sbsa_gwdt.c
index b91f4c372783..10aaec2b9f40 100644
--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -114,12 +114,13 @@ MODULE_PARM_DESC(timeout,
  * action refers to action taken when watchdog gets WS0
  * 0 = skip
  * 1 = panic
- * defaults to skip (0)
+ * defaults to skip (0), except on the MediaTek implementation, where the
+ * firmware expects the two stages mode, see sbsa_gwdt_default_action().
  */
-static int action;
+static int action = -1;
 module_param(action, int, 0);
 MODULE_PARM_DESC(action, "after watchdog gets WS0 interrupt, do: "
-		 "0 = skip(*)  1 = panic");
+		 "0 = skip  1 = panic (default: 1 on MediaTek, 0 otherwise)");
 
 static bool nowayout = WATCHDOG_NOWAYOUT;
 module_param(nowayout, bool, S_IRUGO);
@@ -240,12 +241,24 @@ static int sbsa_gwdt_keepalive(struct watchdog_device *wdd)
 	return 0;
 }
 
-static void sbsa_gwdt_get_version(struct watchdog_device *wdd)
+/*
+ * The MediaTek firmware takes WS0 as a secure interrupt and treats it as a
+ * system event that also wakes the system from sleep. In the single stage
+ * mode WS0 asserts in normal operation, on every refresh cycle with the WS0
+ * race workaround, so that mode is not usable as a default there.
+ */
+static int sbsa_gwdt_default_action(u32 iidr)
+{
+	u32 impl = (iidr >> SBSA_GWDT_IMPL_SHIFT) & SBSA_GWDT_IMPL_MASK;
+
+	return impl == SBSA_GWDT_IMPL_MEDIATEK;
+}
+
+static void sbsa_gwdt_get_version(struct watchdog_device *wdd, u32 iidr)
 {
 	struct sbsa_gwdt *gwdt = watchdog_get_drvdata(wdd);
-	int iidr, ver, rev, impl;
+	int ver, rev, impl;
 
-	iidr = readl(gwdt->control_base + SBSA_GWDT_W_IIDR);
 	ver = (iidr >> SBSA_GWDT_VERSION_SHIFT) & SBSA_GWDT_VERSION_MASK;
 	rev = (iidr >> SBSA_GWDT_REVISION_SHIFT) & SBSA_GWDT_REVISION_MASK;
 	impl = (iidr >> SBSA_GWDT_IMPL_SHIFT) & SBSA_GWDT_IMPL_MASK;
@@ -307,7 +320,7 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 	struct watchdog_device *wdd;
 	struct sbsa_gwdt *gwdt;
 	int ret, irq;
-	u32 status;
+	u32 status, iidr;
 	bool early_action;
 
 	gwdt = devm_kzalloc_obj(dev, *gwdt);
@@ -349,6 +362,11 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 	if (status & SBSA_GWDT_WCS_EN)
 		set_bit(WDOG_HW_RUNNING, &wdd->status);
 
+	/* The mode decides about the WS0 interrupt, so settle the default first */
+	iidr = readl(cf_base + SBSA_GWDT_W_IIDR);
+	if (action < 0)
+		action = sbsa_gwdt_default_action(iidr);
+
 	if (action) {
 		irq = platform_get_irq(pdev, 0);
 		if (irq < 0) {
@@ -371,7 +389,7 @@ static int sbsa_gwdt_probe(struct platform_device *pdev)
 			dev_warn(dev, "falling back to single stage mode.\n");
 	}
 
-	sbsa_gwdt_get_version(wdd);
+	sbsa_gwdt_get_version(wdd, iidr);
 	if (gwdt->version == 0)
 		wdd->max_hw_heartbeat_ms = U32_MAX / gwdt->clk * 1000;
 	else
-- 
2.56.1

