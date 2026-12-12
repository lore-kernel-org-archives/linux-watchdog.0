Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050688;
	b=bv6agosBjDWWYpGG7vDkvG4cA9TDlwe4OmsgiabhToPPSLXEza3ByNt/s/CboiQS27gF
	 Ceg8PkII4iSz1mmToKj1nK82YJAU8KyO7nMq1SzjOd6Dp2D+VDOqqtwInr3xEww+tKn4b
	 gmlDjLHLYNzFkwr9aODR7miRkkrki6ia0EWDPDI7vMEUkdnZewaGc2szM2NfdQz9y++Ay
	 UPYl4ZGJCqUwNnN+p6hGa5Ds+UXxT7J8rGpuWH1w64vSYdE4JvTFDSRP03qlqTre59Fe+
	 /jyaAJkttRpPNXfoG59TTFe0WnqJ3rFgk7NZyHkOPXvFcys0ocA95f/MkWFkdnfnnSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6hxkvCy9u2V5F+tW07dPZ/EiXIK2lWF5ryEsq5rmDfw=;
	b=Zw4pNcoMzjcbZcnYei0REUX1XpQUkvlPSVfiRYvgF59DUfKlmLC6z9Tkzbd2D1hIhOoW
	 QCvfHv7bt7d52evMRpbv8b66drzMorUXV93gHDB7537HBB1fUICL6yXOWxfit/6GPcO67
	 oxmD0GoysSdawSH2S+POSqZ9wtOwTYQfV+bxo4zMcOhol88KwuixelqSuQjq8M0KUyfRG
	 bIz+QCfoKEB104NVfz/IzEZk7CA7MimNhvKxnD9v6SeDW8f+SsurfCseq2pIAX+GRJQVR
	 gmMawDSr9HvzQxGtHQWdI01biGRKcCw+Kh5JQx3Gkbw/KBXRVjb0PA/Jwb+UqdRNj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OebEH7n1;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CF4606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 04:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05CF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OebEH7n1
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2761c69fbso2433550c88.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 20:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050687; x=1797655487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hxkvCy9u2V5F+tW07dPZ/EiXIK2lWF5ryEsq5rmDfw=;
        b=OebEH7n1PMCfTm17XNa7BLvr02GFkx4NeRwexSbu4b5xAdqChrMr6L9XDqNaqlHcTy
         YcCfgq1MSEFeQYVqZqKPF2WdZYRC2rerIEHkS2oWqIfefPrLF8ZBdlyVCvHq9hL+TshC
         q57cwFiuAD2lkaJOmO+v0mcqU/SpXfYECB36OxaiMATiyVeoeBsr4stbreiBipmKW3pW
         f6/6CcgqyJLtrYYBYL2R7hrvzpB1O9mjg09WX7GKizpzmp/ZVGFLS2QBqWF/EeHG6KZ0
         IG9bKpdgzOfSdz4wIuMftA+nyXO56t3HC602Od393kVaD89koDPQF79nEUuVtSdZAg70
         B0BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050687; x=1797655487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hxkvCy9u2V5F+tW07dPZ/EiXIK2lWF5ryEsq5rmDfw=;
        b=I4Cf9o966BIGmvOuvf4Hyyg3m6vz64d3Vsr8Lmbb3pSnQpYMZM+/nQb1Y98uaqbL8y
         lKUAT9RYSdzj9SQtBZpgMedd3BrdZwW3hY9T8NJmHhH1NHWte6A7BMyPmyRXdl+aiaLg
         x66HQJGqyNUiu6RN31fO6A6DlOmq7jUDqPYMGK8P2942T3071ZfI8fMBBBD8loDVKwLc
         CyYutY742Q3Kgc+DCu/eYDmtrmEUBYXopxdSEqJL3YbJdrbvVm3ofGjwcORnleuVUqtn
         UgWArAQS2GUddFV+Bb/oqX9Q6jnf1o9oLz2WJN8KZhNCogXKqNmxbngN4Id18jCOnd1I
         v6hg==
X-Forwarded-Encrypted: i=1; AL+hErGh/u8lUVIQ7sxCV+1BL0GFSKGpVBqp2cJJRsksZ1UPJYJSbLThH23XuZBVzzsazYYV2VdkW2/luu9kgxyKPQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+H6Ada3D9+1DEuinLgJivPXmcny3S5zvL9sTAMsl7gIEIzXtv6
	N14648PFt0rvUAMNJRdamIOB94wXIQNN+wvT0/5dlVbYgpXEIHzTUiRi
X-Gm-Gg: AZFdTZdiCEERAAD5/xInmJbdm3F74ekw35hk1ERoJk2nQuzW9VZ90aiIo8O1vMBYZMn
	4XMve/1dfuC8umGiOyx5vX5dmEy1iqnhMXavi6Q1yf7FK9SlM59YdQmuLbqF7R9jzdxSjYHynOu
	pcFTQAllQDuS723hzE1/CwjTQyWt00Pg/JHIbrfuXoiHHYB0MnZLiGVGULXplNU+481RTwv4L0m
	NpxVuhx51Wo9Nj3jDX3QykkCCvMXLsWa7D86QdTC1ocGY0KZdrFepOkh5N8LUAWbUooe9obkvp1
	RGQH5O/RVMTPfaNzgIBGeDKCdRTjfbTtwx7w5VlHqCK5LgP7OMSLIko9FenexH4DT38FtUzi8ZE
	QfAMU0gBUEXwxOso8JapXtAy1F5zc1+xgthdxdn7qXDBFa/0/JRS/AZtBldgCmKXmFArRJitHn9
	1WPo1Dt0iqC9EnwXxZVB5oPHUa0vTRY9rT0CQYJS75CNhPQkmq/xap5wTDvianjm932P4yNjDV/
	ggk9d6zEoFkE/ClWbbFkOe76/4cdvhMzDF2b/txUljjNUL40M0bg6eSE3NSzJXVLGN7QuWHC9rW
	A85GnSORMH4S40droYhWlmWcWG7yrPnKY+IVWRzKCz4ALdVBuFosLZz6kRT7SHZVoEhpbddAWCc
	h8ihfm++L+x3MS9ag7mUvaMccYGABGZ+4VEe/y5a2WfzpqX5kZts5hAGHCy0gb8twHSDaPPPwZO
	/lsEc8fxxHoeibgYenwkbfEzdMysSXEWaBdOOgen4A/r3OXZu6rt7u1ZUNTP0=
X-Received: by 2002:a05:701b:4646:b0:15a:2b63:a0cb with SMTP id a92af1059eb24-1b621b86ba5mr637596c88.13.1797050686886;
        Fri, 11 Dec 2026 20:44:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm2367987c88.14.2026.12.11.20.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:44:46 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 4/6] watchdog: booke_wdt: use the 4xx timeout handling on e500 too
Date: Fri, 11 Dec 2026 20:44:28 -0800
Message-ID: <20261212044430.1401390-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212044430.1401390-1-rosenp@gmail.com>
References: <20261212044430.1401390-1-rosenp@gmail.com>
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

Handle e500 as 4xx: use 1.5 periods, limited to UINT_MAX milliseconds,
as the hardware timeout, choose the shortest period with a hardware
timeout of at least the requested one, report the hardware timeout, and
set max_hw_heartbeat_ms instead of max_timeout. Only the time base bit
a period selects differs.

Fixes: fa928ee8d4af ("watchdog: booke_wdt: Use infrastructure to check timeout limits")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 106 +++++++++++++++--------------------
 1 file changed, 44 insertions(+), 62 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index a9cc7d1edc9d..db4c838129af 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -18,7 +18,6 @@
 
 #include <asm/reg_booke.h>
 #include <asm/time.h>
-#include <asm/div64.h>
 
 /* If the kernel parameter wdt=1, the watchdog will be enabled at boot.
  * Also, the wdt_period sets the watchdog timer period timeout.
@@ -47,75 +46,62 @@ MODULE_PARM_DESC(nowayout,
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
+ * Use 1.5 periods as the hardware timeout: the board does not reset before
+ * it, and the watchdog core, which pings every half timeout, pings before
+ * the exception.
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
- * Use 1.5 periods as the hardware timeout: the board does not reset before
- * it, and the watchdog core, which pings every half timeout, pings before
- * the exception.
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
-	return div_u64(1500ULL << (21 + 4 * period), ppc_tb_freq);
+	u64 ms = mul_u64_u32_div(period_to_ticks(period), 1500, ppc_tb_freq);
+
+	return min_t(u64, ms, UINT_MAX);
 }
 
-static unsigned long long period_to_sec(unsigned int period)
+static unsigned int period_to_sec(unsigned int period)
 {
 	return period_to_ms(period) / 1000;
 }
@@ -123,20 +109,17 @@ static unsigned long long period_to_sec(unsigned int period)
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
@@ -237,7 +220,7 @@ static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 				 unsigned int timeout)
 {
 	/* Report the hardware timeout if the core does not handle it */
-	if (timeout * 1000 <= wdt_dev->max_hw_heartbeat_ms)
+	if (timeout * 1000ULL <= wdt_dev->max_hw_heartbeat_ms)
 		timeout = period_to_sec(sec_to_period(timeout));
 
 	wdt_dev->timeout = timeout;
@@ -312,10 +295,9 @@ static int __init booke_wdt_init(void)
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

