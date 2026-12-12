Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112341;
	b=hZNmsJos0OO29WeTDFLlpWsToNaRLpXpWW3h73msqqbY8kOXGkrRFeh/Q+wsXAxosFEC
	 nrKUkHOe8CI/KQVxp1Gz6Q571zJlJXG8sWkvB2NObLI7tDEvBs2SA+zYxbpuM1BUWKr4g
	 zxVcC1Tx82IlbGJYXaCFO+xmwD3Xe7FH52HM26+Q3+gzCPUz3nKwgUb53VqYoRGVKctBx
	 ojPvQbH2AWJov84VG1LQhgjBb7dVC4tOkeA+qIWQpvHN2xQ4TooA4K3gBKDA/GlOE3lyR
	 fVgBLwFws++srVsJLlg73Y3bTZNlvNtE2jiRxgkQbKpPWHVXsk88PZquAVTv2DJP3pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fge7zuV9zRByH2+B9+ZH3Ve4vOP2xAcpJKBnaSuO+/g=;
	b=on2aIwjbI8o5btoHFQFx5TwebAybFEUdVoMc0y5zRr61GMLSBemXIxmFgObHpehzDYcR
	 P6qeAaUgY3HA9ElYeIrobwXTHLtL13dJl5+E3gc0pd0TxDUNugo6at4lLv0WRcZp/5KHO
	 BsHYTSoxo1O42z2OMFNWpuT6eXWd7eCPGjYLmZS33AnPDLgp7iSHQA1gNecPW51zRHtOZ
	 GgcDuoT8sFDd97EanQtIp7VU3NQb7wPVzAq3svxhLd3Sj7EFgB0r+ACUjTFFdt1xN0Jhy
	 coT/Hyu120OrH5RGABxcKlAaOG9z3eAk8tZMbtFxF/OM2/pZRsaMIzaQwnr0EREAWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXggVou6;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB0D606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 21:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXggVou6
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so900806a91.0
        for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 13:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112340; x=1797717140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fge7zuV9zRByH2+B9+ZH3Ve4vOP2xAcpJKBnaSuO+/g=;
        b=LXggVou6nAeNVCyN7IVPfxlfXNcpXAu0iaPJCRJlRZcTJ6Ip1ZXgzIhDPMZwXChR7A
         3alkMoQWf+NJ90n4Lo9xrVrbAAsZs8wEpfn0YKGywYEwL0qV1LTJfhmGURWjlWSuu+nV
         SyJB/1syggGmslZrGI3SY4QqMTVCid0ZbpwqA5Rr8XotW/KoPezFxskauImU3Dp+W+oj
         WjQ8SjVvgMA/jf3IGXeJR/oeQcRbY8QKR3UOStupFA6ZtVF68uazAXn0SS10vasOxJxb
         9RMyiog69TI/+afPKFsnZkgzNvyeMNdXS9j0juSLYsKbnHne07Bfu7Bm3+lNiCcBaWeF
         iSgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112340; x=1797717140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fge7zuV9zRByH2+B9+ZH3Ve4vOP2xAcpJKBnaSuO+/g=;
        b=z96iX+eNMvIBo/KpLLmZcRIcRQcdtMviL//f20LqZDcZuFt119Nq91bX9Fw98Fc2O4
         jxWS+hnEkca7CMABAyqRnuHGnPyPzCCrYdDdlSSLNKUAALuPz6mfrCDG0gV5AtNoouPZ
         cWxEEGLwPRlIDbw8IUjBgI0D2WpWagnysLI51tEcmzrvo/sYn/9q2Ciy9M62kFBweBt1
         7Y86UfMyVmGm8bD6f2l6ItGUCb5J21fyh11ZT22bZ5hOY6YZ//nEuFfFp6sGtGafcZUN
         ww4GAsaEL+Ho7U/6O9QR/zqOck5imq0bkJzVEimC9g374+sW28xah9U18Qehsl96YhaA
         IGaw==
X-Gm-Message-State: AB4q+uHy1EpDpUmTZH6h0ghQMN5T0MC1Y7pIpSraNcGyJQ8Drv2WtHFK
	1fkAOXIv51s7RWoMuJYVshK5hN3WJVC0G/PzjRRXpEPe/L/bJ+ZdHWlXmMoVxA==
X-Gm-Gg: AZFdTZdzssradypBpOiUaXJ/O+e9IWWTXsU2ZsICucyNcl+Kr6VDKI1fhHfjvE4qfdy
	pCa/lJaAus7t69qAKDAH5tHdgt+HcPDSBqWKeDMbKNcl2CP2DEC7s87IGW+yqby8d+Yp9wSRan0
	PbdtHgYmE2Vhbk0MNiV3qEsJnsMArgI8FppxMZqnQjBcfCSJiDjPVMyepMbMc6MlbJA9cZdTVM5
	Q62J6huco1i+1NXfyy/khn0CHxXIRM5DGhb9/cAjZe4RJYpnVuil0G5C75Ujm5lwLAaHPcn3TxW
	T8BoOZi0I0a09ZkshKI/ujI+XrbBx0o5/R8/9tYeim4WzAXfQAK3rsihqn/OK8OpRETgx438aWx
	BdxOFoVqGbflo1ef0cTYIWMyPoN74K8dvuwEf+HyQIU66gYDiQh0pucp/vYEpthevUiOiC5qFUa
	Y4eWtyZGdSs+3TtJkmxdEVd9jhLMtop2JvZJjHGWT8XO2lnJ6WBHubtA2CETXYsAC6wnAvufPQu
	2ZJYLVhZO8gZ0NfjrCicRBB7TZ93l03wtKLoGc4HY9RafUpc42zIy8SThZKRso+CMMzNJHJ2DXD
	rxXA5UVc9T0Qfv7VAhy65zquTODEAgiDq5fvgSBGQn8Izs5n0iQVN0KaG2WRdgmBWjjFxsXiIQE
	HAF4WtT1Kfd2tOU6V+dIvhz9yFuxfe5LDbUw9B34tfv2XIcWR7TE3hP/0oAcPO/4oGTFRrd70fy
	yrAjDKM1UFYZWfkab0XiJ/Zcw5iMBbs1rEbHZYOX/x4kcBqfV514wqMIhk2L4=
X-Received: by 2002:a17:90b:2d07:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b8e06969acmr1821574a91.29.1797112339875;
        Sat, 12 Dec 2026 13:52:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm9952327a91.8.2026.12.12.13.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:52:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v5 3/5] watchdog: booke_wdt: convert the timeout with the time base frequency
Date: Sat, 12 Dec 2026 13:52:02 -0800
Message-ID: <20261212215204.66788-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212215204.66788-1-rosenp@gmail.com>
References: <20261212215204.66788-1-rosenp@gmail.com>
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

booke_wdt_period keeps selecting the default timeout, as the length of
that period, rounded up to the one second minimum timeout. Check its
range, as larger values now overflow the conversion. Period 0 already
did on e500, so its Kconfig range now starts at 1. Update the Kconfig
help and the comment describing the parameters accordingly.

The 47x cores use the 4xx code, but I could not find their TCR[WP]
definition, so the 47x periods are unverified.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/Kconfig     |  19 ++++--
 drivers/watchdog/booke_wdt.c | 123 +++++++++++++++++++++--------------
 2 files changed, 86 insertions(+), 56 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index f65b1e487373..f0a17bfe5699 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2121,18 +2121,23 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
 	int "PowerPC Book-E Watchdog Timer Default Timeout"
 	depends on BOOKE_WDT
 	default 38 if PPC_E500
-	range 0 63 if PPC_E500
+	range 1 63 if PPC_E500
 	default 3 if !PPC_E500
 	range 0 3 if !PPC_E500
 	help
-	  Select the default watchdog timer period to be used by the PowerPC
-	  Book-E watchdog driver.  A watchdog "event" occurs when the bit
-	  position represented by this number transitions from zero to one.
+	  Select the default timeout of the PowerPC Book-E watchdog driver,
+	  given as a watchdog period: the default timeout is the length of
+	  that period in seconds, at least one second. The hardware period
+	  used follows the timeout, and the watchdog core handles timeouts
+	  longer than the longest period.
 
-	  For Freescale Book-E processors, this is a number between 0 and 63.
-	  For other Book-E processors, this is a number between 0 and 3.
+	  For Freescale Book-E processors, this is a number between 1 and 63,
+	  a period of 2^(64 - value) time base clocks.
+	  For 4xx processors, this is a number between 0 and 3, a period of
+	  2^(21 + 4 * value) time base clocks.
 
-	  The value can be overridden by the wdt_period command-line parameter.
+	  The value can be overridden by the booke_wdt.booke_wdt_period
+	  parameter.
 
 config MEN_A21_WDT
 	tristate "MEN A21 VME CPU Carrier Board Watchdog Timer"
diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1c8861ebfc09..769e5a99f6d6 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/smp.h>
 #include <linux/stringify.h>
@@ -17,16 +18,12 @@
 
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
+ * booke_wdt.booke_wdt_period sets the default timeout as the length of a
+ * watchdog period, below. The hardware period used follows the timeout.
+ */
 
 /*
  * The driver builds for e500 and for 44x/47x only. TCR[WRC] cannot be
@@ -55,64 +52,81 @@ MODULE_PARM_DESC(nowayout,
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
 
-#else /* CONFIG_PPC_E500 */
+/* The watchdog core works in unsigned int milliseconds */
+static unsigned int period_to_ms(unsigned int period)
+{
+	u64 ms = mul_u64_u32_div(period_to_ticks(period), 1000, ppc_tb_freq);
+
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
@@ -210,6 +224,10 @@ static int booke_wdt_stop(struct watchdog_device *wdog)
 static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 				 unsigned int timeout)
 {
+	/* Report the hardware timeout if the core does not handle it */
+	if (timeout * 1000ULL <= wdt_dev->max_hw_heartbeat_ms)
+		timeout = period_to_sec(sec_to_period(timeout));
+
 	wdt_dev->timeout = timeout;
 	booke_wdt_set(wdt_dev);
 
@@ -275,10 +293,17 @@ static int __init booke_wdt_init(void)
 			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
 	}
 
+	if (booke_wdt_period < MIN_WDT_PERIOD ||
+	    booke_wdt_period > MAX_WDT_PERIOD) {
+		pr_warn("invalid booke_wdt_period %d, using %d\n",
+			booke_wdt_period, CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT);
+		booke_wdt_period = CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
+	}
+
+	booke_wdt_dev.max_hw_heartbeat_ms = MAX_HW_HEARTBEAT_MS;
 	booke_wdt_set_timeout(&booke_wdt_dev,
-			      period_to_sec(booke_wdt_period));
+			      max(period_to_sec(booke_wdt_period), 1U));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
 	if (booke_wdt_enabled)
 		booke_wdt_start(&booke_wdt_dev);
 
-- 
2.56.1

