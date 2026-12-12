Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068945;
	b=tJ44HB4cLVwaIVdWKHLBTPvL327XPbsyNxk0RCcKjo4TogtGVAmIjT8NxqHHqlTLKObS
	 pfHoD4n1nN94dBP68LvPlH1i89+/FKzUepnqbFu256uRAo2HpHy7kWWLynfMqqA43XzJp
	 B1fXmEavhN4cLdeX+Ltpo1DX4EDQ2OuboEKVEWXkPBepu++8q0azpza9n7KgwXXId6CEL
	 WdbXeZdLSnueucgo5k2GgOrXmqOpDXfGGjEO8SWj2HnHRNUBP/oib8L7GMMHyT7q+3MV5
	 4ZSrvzkZtluZ6PgyectakdYWeL4wTissw4vOkRYxuCuHGhqVrK5eOR0X/aHq2rcttGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fAaZ7pRvwR78XylFLxWHCSYFmFkF2Y1jVFfiaRVvik4=;
	b=WEAde+9W0oXY7s7vwk7TuXFIVDwzha9sWX4whBRmENr7FMEEq/rTjxqmW6IN2maNkIVv
	 rmWawTsm7KvostepPsTT11nymP5R0lXsTA8wuI2Xe6W5jDZWE/6CNjo2cprEn89gP1lkP
	 YHepJXZAhsnojbbnp8hSgM2H8jAz9ROjUqhdt8lD08/+gKf/uJfIl7LTobu8xqghb0R8e
	 039V4wu/CeG0H1rCn4MQZGUbOpuKHBDl3FVRGSx5BaWB8CKKi9ARXSvj1R8XXCGSGjDyc
	 K5mugURwhDQysDE1tgw2ICMCRn6Ujs98U/p1aY6rou+qdh+Jgcvn+p8eh4msVxET4fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kE3Hptah;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3396606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 09:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3396606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kE3Hptah
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1363477a12.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 01:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797068944; x=1797673744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAaZ7pRvwR78XylFLxWHCSYFmFkF2Y1jVFfiaRVvik4=;
        b=kE3Hptahz9YO1I+leod2++rtj5M2UZefJpGz3N6HWX2GTGJowXdEzk215QAAXMJvOP
         QDAt52cuDYwHys5zoOj6Kb+WzNU13A+9yGY81qPpLrsVAnKtDhpKveRSjKyLMctJ8y0L
         /vIbfBn213DcG48v4E2offwdTSREtsJL0ta8xkNw2sFNJV3Dxc9KOWpqORogFJkbXRks
         m65O3qXpARCvQ2XxKa08pOsRsKHQq3u6NdZnYBQHsBOwDZi6htjds4dS5ng31l4xqREz
         Ma0DZDhIhTqgieekFmTu5fj1tLqDPZ1a0Ot4BXFlQQKktQsFbDCJvDw7kRXDjltNSrOW
         b03w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068944; x=1797673744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fAaZ7pRvwR78XylFLxWHCSYFmFkF2Y1jVFfiaRVvik4=;
        b=UU55tGuwMBmMQNCl9XU9C4PbyA+0XgA31+kgP4wKtathtIfUEBfkfR+X/swBOTMzcg
         Keq3vCN1V/Bpeprt65ixcEJ9WvExn6iGVwYmjq8KoQkFlLTCmkQenhO+IYGVTfO8dw//
         9Er0guvZKU91vGK3em4+PkNQSmDtrF0WFD5MqNYjYj2IODbnFvYY2XxFkVc4g/0x5aPV
         s/8ZFJ/Ak6Nvg8iWo+gKIYA8hPIfxPJLmYUPLXjsd62r6WlwV8AAPhnNNnv45RZwWtq3
         QxbLLf2TyKp085gUMG7Q0wNT6eBfgwrBldzt42ZNNM4QVaV8whOruK5dE2FUFkX6Evce
         Ue9A==
X-Forwarded-Encrypted: i=1; AL+hErG50TYXTug56GPePn4Rhks2nwHje1nTqxPUrnODkqlz5DSQIKpoRjNcA1lzOQlGZTh0XdN4oY9bkRIa7X88Uw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwsjXk3mFdpHn+6gyIDmV8wEUGfdZ9jOBFmiBVCr7qmioua9j6
	LdvzGQ4XsIoJT5vlmG8LQJjHaCF/9SH4EQG6GIbBq2k6FciC7/9kaj+OH3jiwQ==
X-Gm-Gg: AZFdTZfHxzePlaDk8DzWMZ0QvLQRZX4kMjLHgI1m56tYmtWnSpPjhUBVq5Tv+rNsWOO
	Vvn+0djK/ORmDjN2he7x/SardvHzuJv7cQ31BdOgbLSGMdM2kzFSkhkM+FG+iaH2fJPEMBBwBYN
	xkdWp1H5FeADJU+6LOFPj2lyKqGteplMKEEnTMnzkdR2p02hgw1M0pEA74IaTt/CD24Wzj2+5jI
	U6VBYXjv7Umg717PIzrDBeaZW+8An+q/TBOz0DoeztDZkMlo2X3iotSquBtbYPiFCndhv9QGiNy
	sjSHF88p2CPbUnhPkWlMvK8a1Lv9s9ZEsWoI1+j1bXEF3YPKNo8sGNirqpfjIoxzf7fNTowseAJ
	3PlJN+7ols5TVr4F3wWdHoEx1sSRS91fbOU/jptK354gaJ42sO6RIItmS+GSh+4RBc2TRUtMAV8
	LwKS6PrO5VaO+j6dYE78wWLwStNWEr0LzNlpAHyyhQ1nL5oK/G6Ir6lqDXrSlXdZS0cRRgGZXoN
	PqpD+udCnPjxmdEH1AN8tSWQHJBZ7ReT2AmFrIgDmjIBuQ/wX0edsp1S4HRKjlEL2BtsyyBmkSo
	v5ieZqX0SLdYXl8pO895NnmzQY7ACHQt4TgNq8hxII07XIgd8gnnsojdeE62Q2C5zbH2aakwWGY
	TZUw1laODY0Jmijj4EdItii9nq2JRvQEXXPQLwZFxnHH+GrlWrNsnW5KIcK8a/+DRK+D/bUlVR9
	wGPJMyf/9/8qLvgklDrgLSvupaN4qeeaGVz8TpFA6w96WGjhwnAWyIwdize5NNw4xAuM3RIl8Jz
	2KtF1+7
X-Received: by 2002:a17:90b:1807:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b8e9fd33ddmr289395a91.27.1797068943985;
        Sat, 12 Dec 2026 01:49:03 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm7636075a91.16.2026.12.12.01.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:49:03 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v4 4/6] watchdog: booke_wdt: use the 4xx timeout handling on e500 too
Date: Sat, 12 Dec 2026 01:48:43 -0800
Message-ID: <20261212094845.605218-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212094845.605218-1-rosenp@gmail.com>
References: <20261212094845.605218-1-rosenp@gmail.com>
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

On e500 the timeout is 2.5 periods, the average time from a ping to the
reset, but the reset comes two to three periods after the last ping, so
it can come before the timeout. The watchdog exception comes one to two
periods after the last ping. A watchdog daemon or the watchdog core that
pings every half timeout, 1.25 periods, can thus raise the exception,
which clears TCR[WIE], so a real hang is no longer reported.

The driver also stores period_to_sec(1), which is far beyond 32 bits,
in the unsigned int max_timeout, and does not limit the initial timeout
to the unsigned int milliseconds the watchdog core works in.

Handle e500 as 4xx: use one period, limited to UINT_MAX milliseconds,
as the hardware timeout, choose the shortest period with a hardware
timeout of at least the requested one, report the hardware timeout, and
set max_hw_heartbeat_ms instead of max_timeout. Only the time base bit
a period selects differs.

Fixes: fa928ee8d4af ("watchdog: booke_wdt: Use infrastructure to check timeout limits")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 108 +++++++++++++++--------------------
 1 file changed, 45 insertions(+), 63 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 6f4de76406c9..6974d4e76059 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -18,7 +18,6 @@
 
 #include <asm/reg_booke.h>
 #include <asm/time.h>
-#include <asm/div64.h>
 
 /* If the kernel parameter wdt=1, the watchdog will be enabled at boot.
  * Also, the wdt_period sets the watchdog timer period timeout.
@@ -56,76 +55,63 @@ MODULE_PARM_DESC(nowayout,
 		"Watchdog cannot be stopped once started (default="
 				__stringify(WATCHDOG_NOWAYOUT) ")");
 
-#ifdef CONFIG_PPC_E500
-
-/* For the specified period, determine the number of seconds
- * corresponding to the reset time.  There will be a watchdog
- * exception at approximately 3/5 of this time.
- *
- * The formula to calculate this is given by:
- * 2.5 * (2^(63-period+1)) / timebase_freq
+/*
+ * A watchdog event is a 0 to 1 transition of the time base bit selected by
+ * the period. The first event after a ping comes up to one period later and
+ * only sets TSR[ENW], the second one sets TSR[WIS] and raises the watchdog
+ * exception, and the third one resets the board. The exception thus comes
+ * one to two periods after the last ping, and the reset two to three
+ * periods.
  *
- * In order to simplify things, we assume that period is
- * at least 1.  This will still result in a very long timeout.
+ * Use one period as the hardware timeout: a ping within it always comes
+ * before the second event, so neither the watchdog core nor userspace
+ * pinging in time raises the exception, and the board resets two to three
+ * timeouts after the last ping.
  */
-static unsigned long long period_to_sec(unsigned int period)
-{
-	unsigned long long tmp = 1ULL << (64 - period);
-	unsigned long tmp2 = ppc_tb_freq;
-
-	/* tmp may be a very large number and we don't want to overflow,
-	 * so divide the timebase freq instead of multiplying tmp
-	 */
-	tmp2 = tmp2 / 5 * 2;
-
-	do_div(tmp, tmp2);
-	return tmp;
-}
+#ifdef CONFIG_PPC_E500
 
 /*
- * This procedure will find the highest period which will give a timeout
- * greater than the one required. e.g. for a bus speed of 66666666 and
- * a parameter of 2 secs, then this procedure will return a value of 38.
+ * The period is the time base bit counted from the most significant one,
+ * so the event comes every 2^(64 - period) time base clocks. Period 0
+ * practically never expires and is only used to stop the watchdog.
  */
-static unsigned int sec_to_period(unsigned int secs)
-{
-	unsigned int period;
-	for (period = 63; period > 0; period--) {
-		if (period_to_sec(period) >= secs)
-			return period;
-	}
-	return 0;
-}
-
 #define MIN_WDT_PERIOD		1
 #define MAX_WDT_PERIOD		63
-#define MAX_WDT_TIMEOUT		period_to_sec(1)
-#define MAX_HW_HEARTBEAT_MS	0
+#define SHORTEST_WDT_PERIOD	MAX_WDT_PERIOD
+#define LONGEST_WDT_PERIOD	MIN_WDT_PERIOD
+
+static u64 period_to_ticks(unsigned int period)
+{
+	return 1ULL << (64 - period);
+}
 
 #else /* CONFIG_PPC_E500 */
 
 /*
- * TCR[WP] selects time base bit 2^(21 + 4 * WP), so the watchdog period is
- * 2^21, 2^25, 2^29 or 2^33 time base clocks. The first watchdog event after
- * a ping comes up to one period later and only sets TSR[ENW], the second one
- * sets TSR[WIS] and raises the watchdog exception, and the third one resets
- * the board. The exception thus comes one to two periods after the last
- * ping, and the reset two to three periods.
- *
- * Use one period as the hardware timeout: a ping within it always comes
- * before the second event, so neither the watchdog core nor userspace
- * pinging in time raises the exception, and the board resets two to three
- * timeouts after the last ping.
+ * TCR[WP] selects time base bit 2^(21 + 4 * WP), so the event comes every
+ * 2^21, 2^25, 2^29 or 2^33 time base clocks.
  */
 #define MIN_WDT_PERIOD		0
 #define MAX_WDT_PERIOD		3
+#define SHORTEST_WDT_PERIOD	MIN_WDT_PERIOD
+#define LONGEST_WDT_PERIOD	MAX_WDT_PERIOD
 
+static u64 period_to_ticks(unsigned int period)
+{
+	return 1ULL << (21 + 4 * period);
+}
+
+#endif /* !CONFIG_PPC_E500 */
+
+/* The watchdog core works in unsigned int milliseconds */
 static unsigned int period_to_ms(unsigned int period)
 {
-	return div_u64(1000ULL << (21 + 4 * period), ppc_tb_freq);
+	u64 ms = mul_u64_u32_div(period_to_ticks(period), 1000, ppc_tb_freq);
+
+	return min_t(u64, ms, UINT_MAX);
 }
 
-static unsigned long long period_to_sec(unsigned int period)
+static unsigned int period_to_sec(unsigned int period)
 {
 	return period_to_ms(period) / 1000;
 }
@@ -133,20 +119,17 @@ static unsigned long long period_to_sec(unsigned int period)
 /* Shortest period with a hardware timeout of at least secs */
 static unsigned int sec_to_period(unsigned int secs)
 {
-	unsigned int period;
+	unsigned int period = SHORTEST_WDT_PERIOD;
 
-	for (period = 0; period < MAX_WDT_PERIOD; period++)
-		if (period_to_ms(period) >= secs * 1000)
-			break;
+	while (period != LONGEST_WDT_PERIOD &&
+	       period_to_ms(period) < secs * 1000ULL)
+		period = IS_ENABLED(CONFIG_PPC_E500) ? period - 1 : period + 1;
 
 	return period;
 }
 
 /* Longer timeouts are handled by the watchdog core */
-#define MAX_WDT_TIMEOUT		0
-#define MAX_HW_HEARTBEAT_MS	period_to_ms(MAX_WDT_PERIOD)
-
-#endif /* !CONFIG_PPC_E500 */
+#define MAX_HW_HEARTBEAT_MS	period_to_ms(LONGEST_WDT_PERIOD)
 
 static void __booke_wdt_set(void *data)
 {
@@ -245,7 +228,7 @@ static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 				 unsigned int timeout)
 {
 	/* Report the hardware timeout if the core does not handle it */
-	if (timeout * 1000 <= wdt_dev->max_hw_heartbeat_ms)
+	if (timeout * 1000ULL <= wdt_dev->max_hw_heartbeat_ms)
 		timeout = period_to_sec(sec_to_period(timeout));
 
 	wdt_dev->timeout = timeout;
@@ -320,10 +303,9 @@ static int __init booke_wdt_init(void)
 		booke_wdt_period = CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
 	}
 
-	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
 	booke_wdt_dev.max_hw_heartbeat_ms = MAX_HW_HEARTBEAT_MS;
 	booke_wdt_set_timeout(&booke_wdt_dev,
-			      max(period_to_sec(booke_wdt_period), 1ULL));
+			      max(period_to_sec(booke_wdt_period), 1U));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
 	if (booke_wdt_enabled)
 		booke_wdt_start(&booke_wdt_dev);
-- 
2.56.1

