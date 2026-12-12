Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118646;
	b=Fd8gH2ylGuFNEJa9NmyhWWhsIAagt/QuGDB7uj1texbBMmdFuZAG39Cmi689YGjwvMzQ
	 nZKu9kJHcv6BGwoxc/zn1lQv4JIWIi9C8ifwXy1KH73JJ9kZuYGRG7/Ul/PuEuxsIJAbE
	 1lqsEAaKuYcLlHfa0LPqUNPzSwSJQujj6Brh4jN3IJhcjzHDwW9jxEXErLMBjT/ivB431
	 OlVRSNL6MWjbOkCvHX2TDJi8dDIo/H2uV/PGc02SEO4u4Xb/K7gHpi4a/r4EougIBC5CU
	 WDtIpOjUUxIJjX2yHQVX8EivTBJBD3OYq7Nnx4jv/dcqFUeaCeV4M7GM74xnmplpW0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i+nG7COp7Gt+g8QO0VVLBwmEQyuyERQWJ76gO0wfZv8=;
	b=WhjFfVM4uzcl1zQqQmbbSYWAJ0DjoWuvyevcBpJ52wTe04lUd4I76JUjTT87w4Fs9TJa
	 3JWyuiV3YX35dXVsIHK6dhmE8Y7nmqjnSNHVrE0/qLw4uLmDqjQJUu0E/bb5ky5T9LaPB
	 ehhWBq/R5aCzF1KvQ1ieQbtuphR49VTjIt1jLS3jeWJIiypKRyJZclnOQADYUWRQhcLUF
	 F1jRLLhUG60QuPwwBOdI5ZVgnvfIJ2/o6mLOCsKUrJa2+RrIohRM9R1UZEhnjgZhy1obz
	 PG+IgDfB2zJue2kqdZJmkqX9OGmi0BCsZJBgEwaEyExtqgR24RSMHUxIr8WiKFSnGkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulImnMkU;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BC6606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 23:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulImnMkU
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5373410eec.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 15:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118645; x=1797723445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i+nG7COp7Gt+g8QO0VVLBwmEQyuyERQWJ76gO0wfZv8=;
        b=ulImnMkUfD/9nVl+L/BTgiuZpoZIkG/Kck3fQLdYfc9mQu6qFlwldNwDSzWqMAjTQU
         CcOE2PVQCRkmOrXDhkUi7aSAH8Zqs9rZ+vUF5A0WuepNAJidroiPrHztNYO4a7LfnUQ3
         DyIlxQSXlXyiWr+uQX7E7716EVfYEYkouzRm/OYa4UnvM5qnb5o/QoUUX8Jrc++RrPmA
         FqOUE09V/o2nRbTbVkQg2fqXhaEW5mEjWLSdFWM49fwvAJZ3cWep5sdWbqxyUq2TeQLd
         cApZkx8gA465JsS+HaW1+A39ZjFkS09O6J1/sIKfWXJRop0PIxyHuD4T61t2sSYmg+Bv
         cRNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118645; x=1797723445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i+nG7COp7Gt+g8QO0VVLBwmEQyuyERQWJ76gO0wfZv8=;
        b=1Igu2DmpgrD8h47mxekxsKZJ9tSOUZw9iizTTBYplxHVA5FCkwEQuFfkXyaPd52X/Q
         id+vGILBZrmdVU8TFyBtmlGiM4W4+e6PJo/plKTlUYSksPxX/fCVkcF8gPhxyMn7ZsHI
         0lS3cUwJVc9fiVFVfUhTewpNGJpyhZY3rECB2RGVYGIulcBfNeUBbcD5Bmucj05Q0YIA
         y65GE/voCEgEm0HQvRtAADuU7iHhf5VxcdIhrDCzpif9oySNKA+7gMF/EHpTgQ+7g6ig
         knFpxr0BKmoWqOqCIfj+IBVaItVgtlFvGIQCq08Rg6byHapVss0IReNh43YRhRPIRxQe
         gWiQ==
X-Gm-Message-State: AB4q+uGwjZf87XrYoCC5b3mP1FNQkrn/WP4LSKoyo5fpK6N7qDDsSM6y
	gqfQwVsfUujt3Z0rLW1G8uT5k3MWljUSTkheK854IHWCh1LM2JfMESjc4tTyZw==
X-Gm-Gg: AZFdTZd04k7nvBYdkrhpZdVdJR349IzXRBUt2hWyUPbJl304QjWrJAWolhieZe9mpKU
	LKooeWqkFNi2/LX+QxiRiXFDxGCIBkAdkB8E7igi1h5IDEuKvRsSI/MFcnxmBPr145Df6HlNewQ
	WdOeVcehmp97i0crnNUZgprioxISIradlx8D0r0wZtj05A1bkl1026FDlqBxRVwvDdhO0cGq3DP
	xq42Uc0xOzFFJ8gwXoXQltra0jsNj2Sr3YNzb/8PvWOsy9woM9OgzY438/webuxGdA8LPg8GUKh
	kDOCi1sOLMYcvpvopL2G0ehHeqsgMn6kS3lLEuIPBzYuAtJYeE+/aHtYX3snERmIWs9e/xYySWZ
	3xF5kQLJWgvonrX0CyKp1GXwFyRzVqu+24CVppNLwv058fTmt00DvLaG9izT2wL+0PTr7Dtv7Qo
	5z690Zx/8Lr2Dtes5Z8XhACuFN29fsWWDJUqyJyBm/2simgt3ga9SKjwyeg4u9nXTCu0ZT8eMDU
	shT3Z3obngkbfBu5YbHs9PV+f27QqoQb+CqO7W6u1pgU5K0sOnJtjGqeWcc4Cqeet4RJMYWUXxg
	MSw1Z5ZfQKPoZmSu8T4PTEGtC3+36EUrt5AhjSCFVb7sfY9TisSGVKOymecDpe2U4dxnHmN64lO
	YoTYGZNqLBNIsXe26Iv46MmYW4FHoOSVz4RV/HXn/NeOrmru2BypZYf00YRr4ViwxcfRlPUlCuZ
	rmdkZOCecr4sqj2B+Tclho7YuCzaYhMvsW5vTiysU9oOtl9dqYSozSSmJJFjA=
X-Received: by 2002:a05:7300:4350:b0:387:4d80:eebf with SMTP id 5a478bee46e88-389fc804ef9mr2346082eec.5.1797118644835;
        Sat, 12 Dec 2026 15:37:24 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758ec66sm11305996eec.8.2026.12.12.15.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:37:24 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v6 3/6] watchdog: booke_wdt: convert the timeout with the time base frequency
Date: Sat, 12 Dec 2026 15:37:07 -0800
Message-ID: <20261212233710.415874-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212233710.415874-1-rosenp@gmail.com>
References: <20261212233710.415874-1-rosenp@gmail.com>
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

On 4xx the driver passes the timeout in seconds straight through as the
TCR[WP] period index, so the timeout is 1 to 3 "seconds". The 440 core
manuals (PPC440x5, 440x6, 440) define the periods as 2^21, 2^25, 2^29 and
2^33 time base clocks, and the board resets two to three periods after
the last ping. On a Meraki MX60 (APM82181, 800 MHz time base) the
measured periods match: 2.6 ms, 42 ms, 0.67 s and 10.7 s. A timeout of
"3" is really 21 to 32 seconds there, and userspace that asks for one or
two seconds gets a reset within 0.1 or 2 seconds. procd asks for 30
seconds, which fails with -EINVAL.

On e500 the timeout is 2.5 periods, but the reset comes two to three
periods after the last ping, so it can come before the timeout, and the
watchdog exception comes one to two periods after the last ping. A
watchdog daemon pinging every half timeout, 1.25 periods, can thus raise
the exception, which clears TCR[WIE], so a real hang is no longer
reported. The driver also stores period_to_sec(1), which is far beyond
32 bits, in the unsigned int max_timeout.

Convert between seconds and periods with the time base frequency on
both, using one period as the hardware timeout: a ping within it, from
the watchdog core or from userspace, always comes before the exception,
and the board resets two to three hardware timeouts after the last ping.
Set max_hw_heartbeat_ms to the longest hardware timeout, limited to the
unsigned int milliseconds the watchdog core works in, instead of
max_timeout, so the core handles longer timeouts. The hardware timeout
is the shortest one of at least the requested timeout, or the longest
one for longer timeouts, and set_timeout() reports it as the achieved
timeout when it is the hardware timeout. At an 800 MHz time base on
4xx, timeouts of one to 10 seconds use period 3 and report 10, and
longer timeouts are handled by the core, which pings every 5.4 seconds.

As the timeout is no longer bound by the hardware periods, make
CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT a timeout in seconds, 30 by default,
instead of a period number, and add the usual timeout module parameter.
No defconfig sets it, and an existing .config keeps its period number,
which is then read as seconds: 3 on 4xx, 38 on e500, both usable
timeouts. booke_wdt_period still sets the timeout, as the length of that
period rounded up to the one second minimum timeout, for existing
command lines, but only when timeout is not given. An out-of-range
period is ignored, as it now overflows the conversion. Update the
Kconfig help and the comment describing the parameters accordingly.

The 47x cores use the 4xx code, but I could not find their TCR[WP]
definition, so the 47x periods are unverified.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/Kconfig     |  17 ++---
 drivers/watchdog/booke_wdt.c | 135 ++++++++++++++++++++++-------------
 2 files changed, 90 insertions(+), 62 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index f65b1e487373..304628c4074d 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2120,19 +2120,14 @@ config BOOKE_WDT
 config BOOKE_WDT_DEFAULT_TIMEOUT
 	int "PowerPC Book-E Watchdog Timer Default Timeout"
 	depends on BOOKE_WDT
-	default 38 if PPC_E500
-	range 0 63 if PPC_E500
-	default 3 if !PPC_E500
-	range 0 3 if !PPC_E500
+	default 30
+	range 1 4294967
 	help
-	  Select the default watchdog timer period to be used by the PowerPC
-	  Book-E watchdog driver.  A watchdog "event" occurs when the bit
-	  position represented by this number transitions from zero to one.
+	  Select the default timeout of the PowerPC Book-E watchdog driver,
+	  in seconds. The hardware period used follows the timeout, and the
+	  watchdog core handles timeouts longer than the longest period.
 
-	  For Freescale Book-E processors, this is a number between 0 and 63.
-	  For other Book-E processors, this is a number between 0 and 3.
-
-	  The value can be overridden by the wdt_period command-line parameter.
+	  The value can be overridden by the booke_wdt.timeout parameter.
 
 config MEN_A21_WDT
 	tristate "MEN A21 VME CPU Carrier Board Watchdog Timer"
diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index e9f049b2a883..9120fa96d101 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/smp.h>
 #include <linux/stringify.h>
@@ -17,16 +18,14 @@
 
 #include <asm/reg_booke.h>
 #include <asm/time.h>
-#include <asm/div64.h>
-
-/* If the kernel parameter wdt=1, the watchdog will be enabled at boot.
- * Also, the wdt_period sets the watchdog timer period timeout.
- * For E500 cpus the wdt_period sets which bit changing from 0->1 will
- * trigger a watchdog timeout. This watchdog timeout will occur 3 times, the
- * first time nothing will happen, the second time a watchdog exception will
- * occur, and the final time the board will reset.
- */
 
+/*
+ * booke_wdt.booke_wdt_enabled=1 starts the watchdog at boot, and
+ * booke_wdt.timeout sets the timeout in seconds. The hardware period used
+ * follows the timeout. The older booke_wdt.booke_wdt_period sets the timeout
+ * as the length of a watchdog period, below, and is only used without
+ * booke_wdt.timeout.
+ */
 
 /*
  * The driver builds for e500 and for 44x/47x only. TCR[WRC] cannot be
@@ -47,72 +46,95 @@
 
 static bool booke_wdt_enabled;
 module_param(booke_wdt_enabled, bool, 0);
-static int  booke_wdt_period = CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
+static unsigned int timeout;
+module_param(timeout, uint, 0);
+MODULE_PARM_DESC(timeout, "Watchdog timeout in seconds (default="
+		 __stringify(CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT) ")");
+static int booke_wdt_period = -1;
 module_param(booke_wdt_period, int, 0);
+MODULE_PARM_DESC(booke_wdt_period,
+		 "Watchdog timeout as the length of this watchdog period, if timeout is not set");
 static bool nowayout = WATCHDOG_NOWAYOUT;
 module_param(nowayout, bool, 0);
 MODULE_PARM_DESC(nowayout,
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
+#ifdef CONFIG_PPC_E500
 
-	/* tmp may be a very large number and we don't want to overflow,
-	 * so divide the timebase freq instead of multiplying tmp
-	 */
-	tmp2 = tmp2 / 5 * 2;
+/*
+ * The period is the time base bit counted from the most significant one,
+ * so the event comes every 2^(64 - period) time base clocks. Period 0
+ * practically never expires and is only used to stop the watchdog.
+ */
+#define MIN_WDT_PERIOD		1
+#define MAX_WDT_PERIOD		63
+#define SHORTEST_WDT_PERIOD	MAX_WDT_PERIOD
+#define LONGEST_WDT_PERIOD	MIN_WDT_PERIOD
 
-	do_div(tmp, tmp2);
-	return tmp;
+static u64 period_to_ticks(unsigned int period)
+{
+	return 1ULL << (64 - period);
 }
 
+#else /* CONFIG_PPC_E500 */
+
 /*
- * This procedure will find the highest period which will give a timeout
- * greater than the one required. e.g. for a bus speed of 66666666 and
- * a parameter of 2 secs, then this procedure will return a value of 38.
+ * TCR[WP] selects time base bit 2^(21 + 4 * WP), so the event comes every
+ * 2^21, 2^25, 2^29 or 2^33 time base clocks.
  */
-static unsigned int sec_to_period(unsigned int secs)
+#define MIN_WDT_PERIOD		0
+#define MAX_WDT_PERIOD		3
+#define SHORTEST_WDT_PERIOD	MIN_WDT_PERIOD
+#define LONGEST_WDT_PERIOD	MAX_WDT_PERIOD
+
+static u64 period_to_ticks(unsigned int period)
 {
-	unsigned int period;
-	for (period = 63; period > 0; period--) {
-		if (period_to_sec(period) >= secs)
-			return period;
-	}
-	return 0;
+	return 1ULL << (21 + 4 * period);
 }
 
-#define MAX_WDT_TIMEOUT		period_to_sec(1)
+#endif /* !CONFIG_PPC_E500 */
+
+/* The watchdog core works in unsigned int milliseconds */
+static unsigned int period_to_ms(unsigned int period)
+{
+	u64 ms = mul_u64_u32_div(period_to_ticks(period), 1000, ppc_tb_freq);
 
-#else /* CONFIG_PPC_E500 */
+	return min_t(u64, ms, UINT_MAX);
+}
 
-static unsigned long long period_to_sec(unsigned int period)
+static unsigned int period_to_sec(unsigned int period)
 {
-	return period;
+	return period_to_ms(period) / 1000;
 }
 
+/* Shortest period with a hardware timeout of at least secs */
 static unsigned int sec_to_period(unsigned int secs)
 {
-	return secs;
-}
+	unsigned int period = SHORTEST_WDT_PERIOD;
 
-#define MAX_WDT_TIMEOUT		3	/* from Kconfig */
+	while (period != LONGEST_WDT_PERIOD &&
+	       period_to_ms(period) < secs * 1000ULL)
+		period = IS_ENABLED(CONFIG_PPC_E500) ? period - 1 : period + 1;
 
-#endif /* !CONFIG_PPC_E500 */
+	return period;
+}
+
+/* Longer timeouts are handled by the watchdog core */
+#define MAX_HW_HEARTBEAT_MS	period_to_ms(LONGEST_WDT_PERIOD)
 
 static void __booke_wdt_set(void *data)
 {
@@ -210,6 +232,10 @@ static int booke_wdt_stop(struct watchdog_device *wdog)
 static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 				 unsigned int timeout)
 {
+	/* Report the hardware timeout if the core does not handle it */
+	if (timeout * 1000ULL <= wdt_dev->max_hw_heartbeat_ms)
+		timeout = period_to_sec(sec_to_period(timeout));
+
 	wdt_dev->timeout = timeout;
 	booke_wdt_set(wdt_dev);
 
@@ -275,10 +301,17 @@ static int __init booke_wdt_init(void)
 			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
 	}
 
-	booke_wdt_set_timeout(&booke_wdt_dev,
-			      period_to_sec(booke_wdt_period));
+	booke_wdt_dev.max_hw_heartbeat_ms = MAX_HW_HEARTBEAT_MS;
+	booke_wdt_dev.timeout = CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
+	if (booke_wdt_period >= MIN_WDT_PERIOD &&
+	    booke_wdt_period <= MAX_WDT_PERIOD)
+		booke_wdt_dev.timeout = max(period_to_sec(booke_wdt_period), 1U);
+	else if (booke_wdt_period != -1)
+		pr_warn("invalid booke_wdt_period %d, ignored\n",
+			booke_wdt_period);
+	watchdog_init_timeout(&booke_wdt_dev, timeout, NULL);
+	booke_wdt_set_timeout(&booke_wdt_dev, booke_wdt_dev.timeout);
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
 	if (booke_wdt_enabled)
 		booke_wdt_start(&booke_wdt_dev);
 
-- 
2.56.1

