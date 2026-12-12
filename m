Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050687;
	b=kwkqAWSc0eA9mW4Kk3deY66LGl1VFaURy+0fQgmwSDU8rJLbiaC3UX4HMYQAtMxEBBio
	 D66QF+VMo/djS1gPH9Fec7mVXHvS/HzYsL5e7A0xKhYhc0BNgs08Iy8MczyqyJuapiBKx
	 dV3OvRTpoD1cetBW/9N6f2l0cjzqiE3g96sgX19R9qdg3wpDNLdI+1VR50BX7F9qRrv6r
	 8FaR3qM8RqqGKIUoaj+gdr36g+xMUKvl3J/QKOwEDZYVQUSCP8toHvhwMmQm6weBw5hDy
	 sWWY3eEAzSfJVVC9b97Tup/+v8NDRBNEWb8HeNCSisFTo6StpWrFrtrkrBuoQe6MDuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LF0P+63452f72fMm3yNXc0WWcT0f+IfKC3qfneBj/yQ=;
	b=cFEAYcJtP0oF9SPyu5kwDhf0yldyi5/DjODmQgEzNO0pltzss1bY2ddRPnIRZyMA7mAJ
	 4WE6MN5M19k0vmbAXTstxYGdieTZHA3sqO3Nn5VgssXfLcqN9Ii/JIBydunoj7s1Y1yzW
	 7qeqI6y8QO64+0759YWegRZ/GTnatTf0LUs1Szh6EmZGI2js8Qi30wSna1a2FP0iaxdof
	 Spo0R9VFG84ucKTJJLG1QRHiz59Nyvs91kPBfSyZlvnRa8ldtidp4wg3rvoz2SVtW+qjw
	 mi1IyDnFhFFiGN3akz1fzfJFg8WSBW//cKoYzomcDCjoJ2xSLEaWNR6+oopBLIPFSLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BudPcWwS;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26F7606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 04:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BudPcWwS
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-170135e43c7so3407788c88.0
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 20:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050686; x=1797655486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LF0P+63452f72fMm3yNXc0WWcT0f+IfKC3qfneBj/yQ=;
        b=BudPcWwSRgOBmLir31AfM+3q1LH6ywxODASfw6CFMbU8tF6hXbXqE7P0dvwMPf8NVv
         HAEzNZvgcj4JJ7Ndq2l4hRHNHOoGF/PhV4gvsmOIeKltRpga/Vat4V2zdNbaMKxtVHcW
         GUGzb0M6wBs7vjIy9383z9PveIjzUz4kGqqHiMpKR1ilGGYvaZQifULYMKYEfKwfw6uP
         r6LvAVrB8+8++MA4lzwkJkRPFP3NN/Y1Q6KgsI+1zAIypy2DTIHCi2jU+3Sca/OtR3Iw
         XaAnA01KrVe2mqMXnR8DMiitwqvO1yl1MlWOtm2lZTAnRd13v/pRrwiC3xP83fIWVbCl
         WVlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050686; x=1797655486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LF0P+63452f72fMm3yNXc0WWcT0f+IfKC3qfneBj/yQ=;
        b=x+SmzeaxET6NAWHVluiWrAvWUXif79Bc/YqPiS9aDgCf2ELL8ykrp1wToQH9P3Es5x
         lx5vopW0heAIfppqlc0hjW6CVBOoPc11ZajIRSdMVp1h2h1gauFvkDQHcOUjxd81bk/0
         kpNxADlfoOb+/zzGFsHFsabCoOqY0XqvowJP5hLsSVbeyYs5tCN0TyfFtEs4e01D3q9N
         mHatjeQlbo896C86+i96wOc3+4HdlbIfGKT/EKHG0Z/yQt7RsxwlDgFKKE97EJYE+2WI
         UYR8I8HLetkp8N6sk+A7Oim55ctddX4urNtZIu+7zF+Nf/TDLJCPdpk8x4ITOIZh5yKv
         ev8Q==
X-Forwarded-Encrypted: i=1; AL+hErF5Y5axXjZa4r3muokmLhgNGcJqhX8hccVXXaRuTqzoDFlgRK5gY6uP8sZQ85NBosTxP1rhqznXgGbYmC8Jmw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/aZOQ/MreMhdqv1AjORGTyog796DbpApX3/qy834gvndt2V0VB
	oNgTThHA6YNSDKoemKUNue5+xqd5albwxnnE9tOD8IGNI5Ow6Ejs3bZS
X-Gm-Gg: AZFdTZdkqbhivIqqu4FJxCmWegmQnMWcu1skC+dsrCJcgbSmhSE5poTGwR0EjBa6YpJ
	XJR9gwTVLdWpYXgXUYvsmf3Q+djzcD6heJEdX6vojvKwUm2Y1vFZp5wncCJW8OeRHR/waN1Egm1
	cRzm0Whp7hOTilGz+1V2VD0ybA7W5rTesDGpBCRg1KM3HFzNTgHiwRZP8HiBomcgJQbUGuMa4/T
	KFTNf5UTF+zN9FQPKKpm1uZMB32no0lsR6QVyQTCdMQD6frQyKBX4gPLAOloR5DYeBzygSRISNB
	FPp7wMWSrAq02qsh+WZza+WFEiE1lJQfSF7cM/iS3FiyeqecQpO0adLl0BdLdJufi1rFurBB1m5
	2yg+PpOD3NZcukSXlBwCLYQKQ7RjQA7AqB/l/tQfh4vt5qxpIS+IKSla/6QfRZG5VO9ANi76XZI
	SQmWW5DKQSxPYvwiKBeQiuIhsMGkMNwDLz+O1OP9gLdeh/6nmRwbVOX6CHsI1zPfXkcvijULOM0
	a9zWfI6wsCsvEBdqGfnQMOBXsLDDtdJiWPiDwtKykdWQn3gOov8oSz+aQwxlt0dDVFs743PQILo
	4vH7k/qJU+JL123a37LmG9nqa1cblwU7Defs4xW5TrXo8xKnfSGU/nnmZSYN6Uj40em8OVe0W41
	Fc04wPv1+7gUyds8EJ7sZRk7ujgIMAwKa7pndxbzIlNysgEEP25P4qsmalABq6SDkE0QF5tazJq
	2kMiZmCajhrVkNSOR74itymJGwgXEHTAHKYd7oGqoBMdGzm4sRkuxbJR4ov84=
X-Received: by 2002:a05:7023:c9c2:20b0:1b5:f556:f17e with SMTP id a92af1059eb24-1b614d92090mr3532497c88.1.1797050685834;
        Fri, 11 Dec 2026 20:44:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622160283sm2367987c88.14.2026.12.11.20.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:44:45 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 3/6] watchdog: booke_wdt: use seconds for the timeout on 4xx
Date: Fri, 11 Dec 2026 20:44:27 -0800
Message-ID: <20261212044430.1401390-4-rosenp@gmail.com>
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
 drivers/watchdog/booke_wdt.c | 55 ++++++++++++++++++++++++++++++++----
 2 files changed, 52 insertions(+), 7 deletions(-)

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
index d4841c6a9162..a9cc7d1edc9d 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/smp.h>
 #include <linux/stringify.h>
@@ -87,21 +88,53 @@ static unsigned int sec_to_period(unsigned int secs)
 	return 0;
 }
 
+#define MIN_WDT_PERIOD		1
+#define MAX_WDT_PERIOD		63
 #define MAX_WDT_TIMEOUT		period_to_sec(1)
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
 
@@ -203,6 +236,10 @@ static int booke_wdt_stop(struct watchdog_device *wdog)
 static int booke_wdt_set_timeout(struct watchdog_device *wdt_dev,
 				 unsigned int timeout)
 {
+	/* Report the hardware timeout if the core does not handle it */
+	if (timeout * 1000 <= wdt_dev->max_hw_heartbeat_ms)
+		timeout = period_to_sec(sec_to_period(timeout));
+
 	wdt_dev->timeout = timeout;
 	booke_wdt_set(wdt_dev);
 
@@ -268,10 +305,18 @@ static int __init booke_wdt_init(void)
 			booke_wdt_dev.bootstatus = WDIOF_CARDRESET;
 	}
 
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
-			      period_to_sec(booke_wdt_period));
+			      max(period_to_sec(booke_wdt_period), 1ULL));
 	watchdog_set_nowayout(&booke_wdt_dev, nowayout);
-	booke_wdt_dev.max_timeout = MAX_WDT_TIMEOUT;
 	if (booke_wdt_enabled)
 		booke_wdt_start(&booke_wdt_dev);
 
-- 
2.56.1

