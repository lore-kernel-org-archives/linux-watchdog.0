Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046443;
	b=zGvFPbxetfE9kQi8NOwUKyyiaLg3d749cZONBSOAHgpi2NQDxFmX1kyojrpUGpI1sTwB
	 LYVx+OeLXbV0QXDXoppdl02Bsja4/Zgyp1Alz/ZH8dll1fqaDfTEdg1RKGs65QnYFYqx5
	 mTEyK857kIOBv2TR5ucZSTxVJJJPoAC8iKWkTqBv1SM6r+zJU1tcG4ib0r3PVKlS4cSTU
	 38uT4sY2kMbmejzOk2KaNdiJL26NgUwF5T8yIwSO8dYl+AS0X9ta7GNQAwVgG44XuwmUF
	 eeOG184MChHsg8cmmawwf/ckcvi8ZzbH4Lo0dDNiLAcDYHvVBc7yOQztTvrIfgEnkbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rLh7WqyyqV2vaYvtCMZjuWJ+MHoHjHRrUhJXEfCsTXA=;
	b=CVAFr66fqgUNcopt2WZrSZw+extlnGn+UWM+tBR9iwyl500BVW9/DQjs6YTEcWDK4FCx
	 YC0mFcg6rY3X9/jHmYAY87VLXtfO8M4WiY6+brUEDBMRJWbKzQIl3z9Hw2H8+g8DQalGW
	 mEPGUm1ptX/UpwUl/bw50WxsDnZ0zr3hv56pXvF9MNfw+Hk/xuz4UT/D7bBobg83uJeqa
	 c3Ml2VcYoTtcZ2NYJ7C8EIKK8Z9h5U6LYuX/YDl+7RaPlXJnFntPzED6cwcJ9R1fCDPFx
	 4JUyrnOMowkT7ztp1q3ak6qmm2IiEtS/DhLqKkHX2RRfyA4YmCgAjz5WRSmqaCK3PYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o6f/nzDa";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6810E606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 03:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6810E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6f/nzDa
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04bea9a93so13998555ad.3
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 19:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046443; x=1797651243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rLh7WqyyqV2vaYvtCMZjuWJ+MHoHjHRrUhJXEfCsTXA=;
        b=o6f/nzDacaOzhEMfhgxtDasGjKL+KNLMqlKglSgP1xz67pOiYx9JJa7vYpMJZx6XOC
         /k1BAeFcEpYkH5P/POsh7dAPB2wG1xBrA7YsxzxCoekF1bOQOs4y2XBJqUm9nnG5CfeM
         sv+hwSlEG47EeIgzaMbgPoJ8YiGsjNcodDl4FF+1W67xFRCcmiQgL229PqdloZldybFr
         1EVg1TH/6HUwFSfb7S7b9k6ZpncUVyy5zTdK3uklN+IQT/Mn7SRUYDpkjTECv4Nz2qyp
         O1dYJ3s+h+Tt5ppRh1rOJA1qXqt6MUVDbiyQSzq/4gnckTD+/aDVDxX8dSAtwNcaQrJW
         AOhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046443; x=1797651243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rLh7WqyyqV2vaYvtCMZjuWJ+MHoHjHRrUhJXEfCsTXA=;
        b=g3d+xI6o2v9UgcqplVtXjVlq5KPCPK377638/iOp4r86WD4w2anmq9Vvrym5nyoMkU
         EQ4MwtDEJoY1kY/BHXUhmo7RaC9xSrQRsGy9NopHTAaUs9VRLJAS//t+LzyvodZYq1/u
         d+qsr2w5PH5e/s/KksJjXT46q3WWaG1Es8PlkKqlQjEJn0+1Olt9lkskI1VME6uXTLcp
         +g8u5t8ri3qIWbY4ZWuNkwwUw/zbnp+CIwCvjkoFkKlm//3LsDa7F4+4Qh2l5QjIk+T7
         SZ2vxN7nfTECtS4Nu+weyFG7JJhwG8hBdvrExqkTskzGR8zJ7UC8DE1+BJ9jKrFvfrJC
         qfeA==
X-Forwarded-Encrypted: i=1; AL+hErGS/PG9DW1rFhhK5GuI4RmjQIoCyvWo5E/ZQ+u103WFWVsPV4ssQRxiIyGoeLao/6xw5vXDDawX3E2f7A6Jyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFv8TnUtBa+SEh7eTLrL0T+T5k9MbIk1sKgDmeTfYLDl5EB1TQw
	26nZznI3rJHUB4gqK/IBAsvzdv5EBR7Aguoj93ivy6QtPclawIo8Fjr2INqJGg==
X-Gm-Gg: AZFdTZfSfkKlCCMCn9GnMOvRVV/+vgrY43CUHRv5aiEQj0TFoG/DInSL8ZS0YgL/YxQ
	b7Y2aReytVmnXa+VPQvDVQi+tlwvracb0JQacPJcKhragV+BxEP5IaT6PGlDZt1JB1vONx/zeZT
	p70Z7NR+vtvlFVE7Ydo0X1pM9/zWYXF6/U9lKn8j+IHqhuheX7zCXgj2lK/wqyX64+LJC1yEScY
	JT8ge7VjDCI6B+doW8UuTsSyKIaBd9cQgxbyBPienJN7+4XwYCUbqAdsfhx9rU8GfmtKYiQegm7
	M3GPoJOJPEGlHsSleUZ4kryi1wln9+Pg/2vN4AIIZKwEUPG5wTTQN9RzEAGiVH9Tlyab1X9Nwfp
	XeN4Hlex+EwtZnuApRkOE1u3GUmZAczBgOTTJhGmqnMmG9PXcAvCRc6QZP0YvfVg865T4UCW7tm
	8+OBwKG1z1adwpfLwVq1aelbjToubFnH0OpToJZJt/RLohglNBWhAwEaQtFpPbqf/+mRIJtEzS+
	WPqeP1weQ0ETF/28Zmb/MqMU/AJUJCeRlIJqEDo5+q59H8ydCVqcHUT5ys7vp00QB+gw5rf5dup
	cQ52PZ1a4ucGgdzpTkWNJyYGYxgkot6dICa74KrL5vNFYgJlM7k/AAEBUxumoGQNx1J70D9XNxg
	Ci/7BsiI2Nh5DuATU574x6M99uLjoCF7Ahp02cvKlFAXxY4R1JB5zOHPsI0AFcBQzEuG2VblV6J
	2TA9ApQviqmTYDDVOILVinnhAE/vKfjnqXRHz/bPvU7Wr0u8MyItSOQz6x3QU=
X-Received: by 2002:a17:902:fd90:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f49703a24cmr14114555ad.18.1797046442683;
        Fri, 11 Dec 2026 19:34:02 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm29707945ad.40.2026.12.11.19.34.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:34:01 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v2 5/6] watchdog: booke_wdt: use seconds for the timeout on 4xx
Date: Fri, 11 Dec 2026 19:33:45 -0800
Message-ID: <20261212033346.1029423-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212033346.1029423-1-rosenp@gmail.com>
References: <20261212033346.1029423-1-rosenp@gmail.com>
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

Convert between seconds and periods with the time base frequency. Use
1.5 periods as the hardware timeout: the board does not reset before it,
and the watchdog core, which pings every half timeout, then pings before
the second event raises the watchdog exception. Use the shortest period
whose hardware timeout is at least the requested timeout, and report the
hardware timeout as the timeout. Set max_hw_heartbeat_ms to the longest
hardware timeout instead of a maximum timeout, so the watchdog core
handles longer timeouts. At an 800 MHz time base, a timeout of one
second uses period 2, two to 16 seconds use period 3 and report 16, and
longer timeouts are handled by the core, which pings every 8 seconds. The
booke_wdt_period parameter still selects the initial period, except that
periods shorter than the one second minimum timeout are rounded up to
it. Check its range, as larger values now overflow the conversion
(period 0 already did on e500, so its Kconfig range now starts at 1).

The 47x cores use the same code, but I could not find their TCR[WP]
definition, so the 47x periods are unverified.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/Kconfig     |  4 +--
 drivers/watchdog/booke_wdt.c | 57 ++++++++++++++++++++++++++++++++----
 2 files changed, 53 insertions(+), 8 deletions(-)

diff --git a/drivers/watchdog/Kconfig b/drivers/watchdog/Kconfig
index f65b1e487373..f72a11b407d5 100644
--- a/drivers/watchdog/Kconfig
+++ b/drivers/watchdog/Kconfig
@@ -2121,7 +2121,7 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
 	int "PowerPC Book-E Watchdog Timer Default Timeout"
 	depends on BOOKE_WDT
 	default 38 if PPC_E500
-	range 0 63 if PPC_E500
+	range 1 63 if PPC_E500
 	default 3 if !PPC_E500
 	range 0 3 if !PPC_E500
 	help
@@ -2129,7 +2129,7 @@ config BOOKE_WDT_DEFAULT_TIMEOUT
 	  Book-E watchdog driver.  A watchdog "event" occurs when the bit
 	  position represented by this number transitions from zero to one.
 
-	  For Freescale Book-E processors, this is a number between 0 and 63.
+	  For Freescale Book-E processors, this is a number between 1 and 63.
 	  For other Book-E processors, this is a number between 0 and 3.
 
 	  The value can be overridden by the wdt_period command-line parameter.
diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 83b63144825e..f51861e68d1b 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/smp.h>
 #include <linux/stringify.h>
@@ -87,22 +88,54 @@ static unsigned int sec_to_period(unsigned int secs)
 	return 0;
 }
 
+#define MIN_WDT_PERIOD		1
+#define MAX_WDT_PERIOD		63
 /* The watchdog core works in unsigned int milliseconds */
 #define MAX_WDT_TIMEOUT		min(period_to_sec(1), UINT_MAX / 1000ULL)
+#define MAX_HW_HEARTBEAT_MS	0
 
 #else /* CONFIG_PPC_E500 */
 
+/*
+ * TCR[WP] selects time base bit 2^(21 + 4 * WP), so the watchdog period is
+ * 2^21, 2^25, 2^29 or 2^33 time base clocks. The first watchdog event after
+ * a ping comes up to one period later and only sets TSR[ENW], the second one
+ * sets TSR[WIS] and raises the watchdog exception, and the third one resets
+ * the board. The exception thus comes one to two periods after the last
+ * ping, and the reset two to three periods.
+ *
+ * Use 1.5 periods as the hardware timeout: the board does not reset before
+ * it, and the watchdog core, which pings every half timeout, pings before
+ * the exception.
+ */
+#define MIN_WDT_PERIOD		0
+#define MAX_WDT_PERIOD		3
+
+static unsigned int period_to_ms(unsigned int period)
+{
+	return div_u64(1500ULL << (21 + 4 * period), ppc_tb_freq);
+}
+
 static unsigned long long period_to_sec(unsigned int period)
 {
-	return period;
+	return period_to_ms(period) / 1000;
 }
 
+/* Shortest period with a hardware timeout of at least secs */
 static unsigned int sec_to_period(unsigned int secs)
 {
-	return secs;
+	unsigned int period;
+
+	for (period = 0; period < MAX_WDT_PERIOD; period++)
+		if (period_to_ms(period) >= secs * 1000)
+			break;
+
+	return period;
 }
 
-#define MAX_WDT_TIMEOUT		3	/* from Kconfig */
+/* Longer timeouts are handled by the watchdog core */
+#define MAX_WDT_TIMEOUT		0
+#define MAX_HW_HEARTBEAT_MS	period_to_ms(MAX_WDT_PERIOD)
 
 #endif /* !CONFIG_PPC_E500 */
 
@@ -207,6 +240,10 @@ static int booke_wdt_stop(struct watchdog_device *wdog)
 static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 				 unsigned int timeout)
 {
+	/* Report the hardware timeout if the core does not handle it */
+	if (timeout * 1000 <= wdt_dev->max_hw_heartbeat_ms)
+		timeout = period_to_sec(sec_to_period(timeout));
+
 	wdt_dev->timeout = timeout;
 	/*
 	 * On e500 a stopped watchdog keeps TCR[WRC] set, so writing the
@@ -297,11 +334,19 @@ static int __init booke_wdt_init(void)
 	/* TCR is per CPU, and a bootloader may only start it on one of them */
 	on_each_cpu(__booke_wdt_check_running, &running, 1);
 
+	if (booke_wdt_period < MIN_WDT_PERIOD ||
+	    booke_wdt_period > MAX_WDT_PERIOD) {
+		pr_warn("invalid booke_wdt_period %d, using %d\n",
+			booke_wdt_period, CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT);
+		booke_wdt_period = CONFIG_BOOKE_WDT_DEFAULT_TIMEOUT;
+	}
+
+	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
+	booke_wdt_dev.max_hw_heartbeat_ms = MAX_HW_HEARTBEAT_MS;
 	booke_wdt_set_timeout(&booke_wdt_dev,
-			      min(period_to_sec(booke_wdt_period),
-				  UINT_MAX / 1000ULL));
+			      clamp(period_to_sec(booke_wdt_period), 1ULL,
+				    UINT_MAX / 1000ULL));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
 
 	/*
 	 * Start a running watchdog again, to set it up the same way on all
-- 
2.56.1

