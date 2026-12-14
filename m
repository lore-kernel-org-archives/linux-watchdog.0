Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237962;
	b=KxP989SVUJm0vMOE3K6dJ5p0ca/rwS+GHcrZGZl8tJUCdclhYWHKmxrdtXtHY6c7nZ3+
	 RIQ3H97CwznjV/F1KLh3Q+GFmU7lGw5FcC1S0Fvv89jh8OnHGox/ZNIIRBErV47Odb4D0
	 u1bSM0xxrqiaixNlMIpRImAw2gx7jcHGKTaoHYDdWMCdWEr2ezH3GfAqmMHmiEUG+xLpl
	 PsRCKI0uRVICGTsO6pZ4TYjhLUiPvYRjFj55mOvzYiOON3bSfLqgTZN9bJYyqkN9a9rxj
	 HRqjvQcmz0bX6mLqgb6KpP4kbx44ZG6zpaGbLaKmefC0ZBXl49G5jwLhTC0e1OmRgdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237962;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ziYtUwqxBFxnVXhhjmTQiK/HxWfyTjCuJrNoFnyAk7Y=;
	b=MjSo2xZpQPlhun/MGeTG3HqZU1YRXaqDuskd94XuF/jCMySMeff51yohB36eVmE7NfqV
	 zQYyjaKAocCiSLvxClqZBSB+PZIu69BmBaZF/yyWUnbD18XiTY8grxu1e+f6ftIFL/nK1
	 +s134WKPtPO163GVPNEmdQJdGhwicJR4/oNZ/NQWXWHS24wfxdbYRwzjGFNMh3VOyiFSY
	 tuREAFpusM/PFCC+lmigZuEQLItST+iCF6wcbajEa5YiSylDu0HczzLycewvWzACXwqrF
	 SaF+3s+0cKlmf0xQ9Z1ycGiUA02UBjFOJU0Py2c0AspLmFYDHkIotZ+sxXRArXWhNfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="V/hBlpeA";
	arc=none smtp.remote-ip=115.124.28.76
Received: from out28-76.mail.aliyun.com (out28-76.mail.aliyun.com [115.124.28.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8196E606A327;
	Mon, 14 Dec 2026 08:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8196E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=V/hBlpeA
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797237957; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ziYtUwqxBFxnVXhhjmTQiK/HxWfyTjCuJrNoFnyAk7Y=;
	b=V/hBlpeAiMDMSCe5ZQ0N7P+SakxztzuooGQ+R+x6oTB3aYfZy2SLotyX7Qu5nPaRgysmFNrV1VEIUFUazW4eOTme49TmPcxhT3u8tZC4+7iA7/bn6gMm3drCawWpOXjmCOGwLHBzpEjN/jijP7oIf2Tb6LIIkVVD1Hmzv1YTMhA=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07561092|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0160388-0.000654204-0.983307;FP=7449749244173512083|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kNL.UvV_1797237956;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNL.UvV_1797237956 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:45:57 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Liu Chao <liuc63@xiaopeng.com>
Subject: [PATCH v2] watchdog: aspeed: bound the pretimeout before scaling it
Date: Mon, 14 Dec 2026 16:45:56 +0800
Message-ID: <20261214084556.59287-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101656.1859897-1-zhugl3@xiaopeng.com>
References: <20261211101656.1859897-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The driver stores the pretimeout of the watchdog in the interrupt field
of the control register as a number of 1MHz ticks:

    u32 actual = pretimeout * WDT_RATE_1MHZ;
    ...
    wdt->ctrl |= ((actual << s) & m) | WDT_CTRL_WDT_INTR;

The field is narrower than the register: 20 bits on the AST2500 and 22
bits on the AST2600 and the AST2700.  The pretimeout comes from user
space, and the core only checks that it stays below the timeout of the
watchdog.  The timeout itself may be as large as UINT_MAX / 1000 seconds,
because the driver advertises max_hw_heartbeat_ms.

A pretimeout that does not fit the field is truncated by the shift and
the mask.  On the AST2500 any value of 2 seconds or more programs a
threshold below 1.05 seconds, while wdd->pretimeout still reports the
value that was asked for, so the interrupt fires much earlier than the
user asked for.

Reject a pretimeout that the field cannot hold, as the watchdog API
expects, instead of programming a truncated threshold.

Fixes: 9ec0b7e06835 ("watchdog: aspeed: Enable pre-timeout interrupt")
Cc: stable@vger.kernel.org
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/watchdog/aspeed_wdt.c | 14 +++++++++++++-

Changes since v1, which was applied with a Fixes tag:

 - Bound the pretimeout by what the interrupt field can hold instead of
   by max_hw_heartbeat_ms, and return -EINVAL for a larger value instead
   of clamping it.  On the AST2500 the clamped value was still truncated
   to a threshold of 81 ms.
 - State the widths of the field instead of calling it 32 bits wide.
 - Correct the note below the diffstat: v1 claimed a compile test in an
   x86-64 allmodconfig build, which does not include this driver.

Compiled in an arm64 allmodconfig build (zero warnings).  The thresholds
written for a range of pretimeouts were replayed with the expressions of
the function in a userspace program.  No AST2500 board was available and
the change was not exercised at runtime.

diff --git a/drivers/watchdog/aspeed_wdt.c b/drivers/watchdog/aspeed_wdt.c
@@ -229,10 +229,22 @@
 				     unsigned int pretimeout)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
-	u32 actual = pretimeout * WDT_RATE_1MHZ;
+	u32 actual;
 	u32 s = wdt->cfg->irq_shift;
 	u32 m = wdt->cfg->irq_mask;
 
+	/*
+	 * The pretimeout is stored in the interrupt field of the control
+	 * register as a number of 1MHz ticks, and the field is narrower
+	 * than the register: 20 bits on the AST2500 and 22 bits on the
+	 * AST2600 and AST2700.  The shift and the mask below truncate
+	 * anything wider, and the interrupt then fires much earlier than
+	 * the user asked for.
+	 */
+	if (pretimeout > ((m >> s) / WDT_RATE_1MHZ))
+		return -EINVAL;
+
+	actual = pretimeout * WDT_RATE_1MHZ;
 	wdd->pretimeout = pretimeout;
 	wdt->ctrl &= ~m;
 	if (pretimeout)
